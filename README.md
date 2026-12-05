# Laboratorio 5 · Público con `main` protegida

## Configuración
- **Visibilidad:** público. Cualquiera lo ve; solo los colaboradores suben cambios.
- **Tu permiso:** escritura (`write`).
- **Regla sobre `main`:** nadie sube directo. Todo cambio entra por PR, con:
  1. la prueba automática `validar` aprobada (GitHub Actions, `.github/workflows/validar.yml`);
  2. la aprobación de Julián.

**Por qué así:** el PR llega con su prueba automática y una persona da el visto bueno. La prueba revisa la forma; la persona revisa el sentido. En repos públicos el plan gratuito sí aplica estas reglas.

**Este repo es público:** lo que escribas aquí lo puede leer cualquiera.

## La prueba automática
`scripts/validar.sh` revisa `participantes.md`: cada línea de la lista debe tener la forma

```
- Nombre Apellido · AAAA-MM-DD · una frase de máximo 80 caracteres
```
