# Laboratorio 5 · Público con `main` protegida

## Configuración
- **Visibilidad:** público. Cualquiera lo ve; solo los colaboradores suben cambios.
- **Tu permiso:** escritura (`write`).
- **Regla sobre `main`:** nadie sube directo. Todo cambio entra por PR, con:
  1. la prueba automática `validar` aprobada (GitHub Actions, `.github/workflows/validar.yml`);
  2. la aprobación de Julián.

**Por qué así:** es el flujo que tendrá la fábrica. El PR llega con su evaluación y una persona da el visto bueno. En repos públicos el plan gratuito sí aplica estas reglas.

## La prueba automática
`scripts/validar.sh` revisa `participantes.md`: cada línea de la lista debe tener la forma

```
- Nombre Apellido · AAAA-MM-DD · una frase de máximo 80 caracteres
```
