package com.app.model;

public class Account {
    private int id;
    private int usuarioId;
    private String nombre;
    private String tipo;
    private double saldo;

    public Account() {
    }

    public Account(int id, int usuarioId, String nombre, String tipo, double saldo) {
        this.id = id;
        this.usuarioId = usuarioId;
        this.nombre = nombre;
        this.tipo = tipo;
        this.saldo = saldo;
    }

    public Account(int usuarioId, String nombre, String tipo, double saldo) {
        this(0, usuarioId, nombre, tipo, saldo);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public double getSaldo() {
        return saldo;
    }

    public void setSaldo(double saldo) {
        this.saldo = saldo;
    }
}
