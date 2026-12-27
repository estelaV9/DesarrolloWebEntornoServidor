<?php
declare(strict_types=1);
include_once 'config.php';

class Conexion
{
    private ?PDO $conn = null;

    public function __construct(
        private readonly string $host = DB_HOST,
        private readonly string $user = DB_USER,
        private readonly string $pass = DB_PASS,
        private readonly string $name = DB_NAME,
        private readonly int $port = DB_PORT,
        private readonly string $charset = 'utf8mb4'
    ) {
        $this->conectar();
    }

    public function getConn(): PDO
    {
        if ($this->conn === null) {
            $this->conectar();
        }
        return $this->conn;
    }

    public function conectar(): void
    {
        $dsn = "mysql:host={$this->host};port={$this->port};dbname={$this->name};charset={$this->charset}";

        $opciones = [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ];

        try {
            $this->conn = new PDO($dsn, $this->user, $this->pass, $opciones);
        } catch (PDOException $e) {
            error_log('Error de conexión PDO: ' . $e->getMessage());
            throw new RuntimeException('No se pudo establecer conexión con la base de datos.', 0, $e);
        }
    }

    public function desconectar(): void
    {
        $this->conn = null;
    }

    public function __destruct()
    {
        $this->desconectar();
    }
}