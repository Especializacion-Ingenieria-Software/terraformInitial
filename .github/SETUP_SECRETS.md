# Configuración de GitHub Actions Secrets

Para que los workflows de despliegue y destrucción funcionen correctamente, necesitas configurar los siguientes secrets en tu repositorio de GitHub.

## Secrets Requeridos

Navega a: `Settings` → `Secrets and variables` → `Actions` → `New repository secret`

### 1. AWS_ACCESS_KEY_ID
- **Descripción**: AWS Access Key ID para autenticación
- **Valor**: Tu AWS Access Key ID
- **Ejemplo**: `AKIAIOSFODNN7EXAMPLE`

### 2. AWS_SECRET_ACCESS_KEY
- **Descripción**: AWS Secret Access Key para autenticación
- **Valor**: Tu AWS Secret Access Key
- **Ejemplo**: `wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY`

### 3. AWS_SESSION_TOKEN
- **Descripción**: AWS Session Token (requerido para credenciales temporales de AWS Academy)
- **Valor**: Tu AWS Session Token
- **Ejemplo**: `IQoJb3JpZ2luX2VjEF8aC...` (token largo)

## Cómo obtener las credenciales de AWS Academy

1. Inicia sesión en AWS Academy
2. Ve a tu curso → AWS Academy Learner Lab
3. Haz clic en "Start Lab"
4. Espera a que el círculo se ponga verde
5. Haz clic en "AWS Details"
6. Haz clic en "Show" en AWS CLI credentials
7. Copia los valores de:
   - `aws_access_key_id`
   - `aws_secret_access_key`
   - `aws_session_token`

## Nota Importante sobre Session Tokens

Las credenciales de AWS Academy son **temporales** y expiran después de algunas horas. Necesitarás:

- Actualizar los secrets cada vez que inicies una nueva sesión de lab
- Renovar el token antes de ejecutar los workflows si han pasado varias horas

## Uso de los Workflows

### Desplegar Infraestructura

1. Ve a la pestaña `Actions` en tu repositorio
2. Selecciona el workflow `Deploy Infrastructure`
3. Haz clic en `Run workflow`
4. Selecciona el workspace (default, dev, prod)
5. Haz clic en `Run workflow`

### Destruir Infraestructura

1. Ve a la pestaña `Actions` en tu repositorio
2. Selecciona el workflow `Destroy Infrastructure`
3. Haz clic en `Run workflow`
4. Selecciona el workspace
5. Escribe `destroy` en el campo de confirmación
6. Haz clic en `Run workflow`

## Solución de Problemas

### Error: "ExpiredToken"
- **Causa**: Las credenciales temporales han expirado
- **Solución**: Actualiza los secrets con nuevas credenciales de AWS Academy

### Error: "Access Denied"
- **Causa**: Los secrets no están configurados correctamente o el token es incorrecto
- **Solución**: Verifica que todos los tres secrets estén configurados con los valores correctos

### Error: "Backend initialization failed"
- **Causa**: No se puede acceder al bucket S3 del backend
- **Solución**: Verifica que el bucket `ppmarl1.terraform.itm` exista y que tengas permisos de acceso
