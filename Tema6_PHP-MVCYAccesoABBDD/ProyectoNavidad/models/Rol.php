<?php
class Rol
{
    private $rol_id;
    private $nombre;

    public function __construct($nombre)
    {
        $this->nombre = $nombre;
    }

    public function getRol_id()
    {
        return $this->rol_id;
    }

    public function setRol_id($rol_id)
    {
        $this->rol_id = $rol_id;
        return $this;
    }

    public function getNombre()
    {
        return $this->nombre;
    }

    public function setNombre($nombre)
    {
        $this->nombre = $nombre;
        return $this;
    }
}