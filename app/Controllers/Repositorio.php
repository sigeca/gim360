<?php

namespace App\Controllers;

use CodeIgniter\Exceptions\PageNotFoundException;

class Repositorio extends BaseController
{
    /**
     * Sirve archivos multimedia directamente desde el directorio repositorio/
     * Permite soportar tanto servidores locales como entornos en la nube (cPanel, Nginx, Docker)
     * donde el DocumentRoot apunta a /public o donde los symlinks no están permitidos.
     *
     * @param string ...$params Segmentos de la ruta solicitada (ej. 'imagen', 'archivo.jpg')
     * @return \CodeIgniter\HTTP\ResponseInterface
     */
    public function index(...$params)
    {
        if (empty($params)) {
            throw PageNotFoundException::forPageNotFound("Recurso no especificado en el repositorio.");
        }

        // Unir parámetros y sanitizar para evitar Directory Traversal
        $subPath = implode('/', $params);
        $subPath = str_replace(['../', '..\\'], '', $subPath);
        $subPath = ltrim($subPath, '/\\');

        $baseDir = defined('ROOTPATH') ? rtrim(ROOTPATH, '/\\') : dirname(__DIR__, 2);

        $candidates = [
            $baseDir . '/repositorio/' . $subPath,
            $baseDir . '/' . $subPath,
            FCPATH . 'repositorio/' . $subPath,
            FCPATH . $subPath,
        ];

        $targetPath = null;
        foreach ($candidates as $cand) {
            if (file_exists($cand) && is_file($cand)) {
                $targetPath = $cand;
                break;
            }
        }

        if (!$targetPath) {
            throw PageNotFoundException::forPageNotFound("Archivo no encontrado en repositorio: " . $subPath);
        }

        $extension = strtolower(pathinfo($targetPath, PATHINFO_EXTENSION));
        $mimeTypes = [
            'webp' => 'image/webp',
            'png'  => 'image/png',
            'jpg'  => 'image/jpeg',
            'jpeg' => 'image/jpeg',
            'gif'  => 'image/gif',
            'svg'  => 'image/svg+xml',
            'bmp'  => 'image/bmp',
            'ico'  => 'image/x-icon',
            'pdf'  => 'application/pdf',
            'mp4'  => 'video/mp4',
            'webm' => 'video/webm',
            'ogg'  => 'video/ogg',
        ];

        $contentType = $mimeTypes[$extension] ?? (mime_content_type($targetPath) ?: 'application/octet-stream');
        $fileSize    = filesize($targetPath);

        // Soporte HTTP Range (206 Partial Content) para reproducción y adelanto fluido de videos HTML5
        $rangeHeader = $this->request->getHeaderLine('Range');
        if (!empty($rangeHeader) && in_array($extension, ['mp4', 'webm', 'ogg'], true)) {
            if (preg_match('/bytes=(\d*)-(\d*)/i', $rangeHeader, $matches)) {
                $start = ($matches[1] !== '') ? (int)$matches[1] : 0;
                $end   = ($matches[2] !== '') ? (int)$matches[2] : ($fileSize - 1);
                if ($end >= $fileSize) {
                    $end = $fileSize - 1;
                }
                if ($start <= $end && $start < $fileSize) {
                    $length = $end - $start + 1;
                    $fp = fopen($targetPath, 'rb');
                    fseek($fp, $start);
                    $chunk = fread($fp, $length);
                    fclose($fp);

                    return $this->response
                        ->setStatusCode(206)
                        ->setHeader('Content-Type', $contentType)
                        ->setHeader('Accept-Ranges', 'bytes')
                        ->setHeader('Content-Range', "bytes {$start}-{$end}/{$fileSize}")
                        ->setHeader('Content-Length', (string)$length)
                        ->setHeader('Cache-Control', 'public, max-age=86400')
                        ->setBody($chunk);
                }
            }
        }

        return $this->response
            ->setHeader('Content-Type', $contentType)
            ->setHeader('Accept-Ranges', 'bytes')
            ->setHeader('Content-Length', (string)$fileSize)
            ->setHeader('Cache-Control', 'public, max-age=86400')
            ->setBody(file_get_contents($targetPath));
    }
}
