# Guía de Configuración de Integraciones - Sistema de Agente Atendedor

## Configuración de APIs y Credenciales

### 1. Google Calendar API
**Propósito:** Agendamiento automático de citas

**Configuración:**
1. Ir a [Google Cloud Console](https://console.cloud.google.com/)
2. Crear un nuevo proyecto o seleccionar uno existente
3. Habilitar la API de Google Calendar
4. Crear credenciales OAuth 2.0
5. Configurar pantalla de consentimiento OAuth
6. Descargar el archivo JSON de credenciales

**Variables de entorno necesarias:**
```bash
GOOGLE_CALENDAR_CLIENT_ID=tu_client_id
GOOGLE_CALENDAR_CLIENT_SECRET=tu_client_secret
GOOGLE_CALENDAR_REFRESH_TOKEN=tu_refresh_token
```

### 2. WhatsApp Business API
**Propósito:** Mensajería instantánea con clientes

**Configuración:**
1. Crear cuenta en [Meta for Developers](https://developers.facebook.com/)
2. Crear una aplicación de WhatsApp Business
3. Configurar el número de teléfono de WhatsApp Business
4. Obtener el token de acceso permanente

**Variables de entorno necesarias:**
```bash
WHATSAPP_PHONE_NUMBER_ID=tu_phone_number_id
WHATSAPP_ACCESS_TOKEN=tu_access_token
WHATSAPP_VERIFY_TOKEN=tu_verify_token
```

### 3. Facebook Messenger API
**Propósito:** Integración con Facebook Messenger

**Configuración:**
1. En la misma aplicación de Meta, habilitar Messenger
2. Configurar webhook para recibir mensajes
3. Obtener el token de acceso de la página

**Variables de entorno necesarias:**
```bash
FACEBOOK_PAGE_ACCESS_TOKEN=tu_page_access_token
FACEBOOK_VERIFY_TOKEN=tu_verify_token
```

### 4. Instagram API
**Propósito:** Integración con Instagram Direct Messages

**Configuración:**
1. En la aplicación de Meta, habilitar Instagram Basic Display
2. Conectar la cuenta de Instagram Business
3. Configurar webhook para mensajes directos

**Variables de entorno necesarias:**
```bash
INSTAGRAM_ACCESS_TOKEN=tu_instagram_access_token
INSTAGRAM_VERIFY_TOKEN=tu_verify_token
```

### 5. Gmail API
**Propósito:** Gestión de correos entrantes y salientes

**Configuración:**
1. En Google Cloud Console, habilitar Gmail API
2. Crear credenciales OAuth 2.0 para Gmail
3. Configurar permisos para leer y enviar correos

**Variables de entorno necesarias:**
```bash
GMAIL_CLIENT_ID=tu_gmail_client_id
GMAIL_CLIENT_SECRET=tu_gmail_client_secret
GMAIL_REFRESH_TOKEN=tu_gmail_refresh_token
```

### 6. Twilio API (SMS)
**Propósito:** Envío de notificaciones SMS

**Configuración:**
1. Crear cuenta en [Twilio](https://www.twilio.com/)
2. Obtener Account SID y Auth Token
3. Comprar un número de teléfono

**Variables de entorno necesarias:**
```bash
TWILIO_ACCOUNT_SID=tu_account_sid
TWILIO_AUTH_TOKEN=tu_auth_token
TWILIO_PHONE_NUMBER=tu_phone_number
```

### 7. Base de Datos PostgreSQL
**Propósito:** Almacenamiento de todos los datos del sistema

**Configuración:**
1. Instalar PostgreSQL o usar un servicio en la nube
2. Crear la base de datos
3. Ejecutar el script `database-schema.sql`

**Variables de entorno necesarias:**
```bash
DB_HOST=localhost
DB_PORT=5432
DB_NAME=agent_system
DB_USER=tu_usuario
DB_PASSWORD=tu_password
```

## Configuración en n8n

### 1. Credenciales en n8n
Para cada integración, crear las credenciales correspondientes en n8n:

**Google Calendar:**
- Tipo: Google Calendar OAuth2 API
- Client ID: `{{ $env.GOOGLE_CALENDAR_CLIENT_ID }}`
- Client Secret: `{{ $env.GOOGLE_CALENDAR_CLIENT_SECRET }}`

**Gmail:**
- Tipo: Gmail OAuth2 API
- Client ID: `{{ $env.GMAIL_CLIENT_ID }}`
- Client Secret: `{{ $env.GMAIL_CLIENT_SECRET }}`

**PostgreSQL:**
- Tipo: PostgreSQL
- Host: `{{ $env.DB_HOST }}`
- Port: `{{ $env.DB_PORT }}`
- Database: `{{ $env.DB_NAME }}`
- User: `{{ $env.DB_USER }}`
- Password: `{{ $env.DB_PASSWORD }}`

### 2. Variables de Entorno en n8n
Configurar las siguientes variables en n8n:

```bash
# Configuración del negocio
BUSINESS_NAME="Tu Empresa de Servicios"
BUSINESS_EMAIL="contacto@tuempresa.com"
BUSINESS_PHONE="+1234567890"

# URLs de webhooks
WEBHOOK_BASE_URL="https://tu-dominio.com/webhook"
N8N_BASE_URL="https://tu-n8n-instance.com"

# Configuración de notificaciones
NOTIFICATION_EMAIL_FROM="noreply@tuempresa.com"
NOTIFICATION_EMAIL_REPLY_TO="contacto@tuempresa.com"

# Configuración de horarios
WORKING_HOURS_START="09:00"
WORKING_HOURS_END="18:00"
TIMEZONE="America/Mexico_City"
```

## Configuración de Webhooks

### 1. WhatsApp Webhook
**URL:** `{{ $env.N8N_BASE_URL }}/webhook/whatsapp`
**Método:** POST
**Verificación:** GET con verify_token

### 2. Facebook Messenger Webhook
**URL:** `{{ $env.N8N_BASE_URL }}/webhook/messenger`
**Método:** POST
**Verificación:** GET con verify_token

### 3. Instagram Webhook
**URL:** `{{ $env.N8N_BASE_URL }}/webhook/instagram`
**Método:** POST
**Verificación:** GET con verify_token

### 4. Email Webhook (para correos entrantes)
**URL:** `{{ $env.N8N_BASE_URL }}/webhook/email`
**Método:** POST

## Configuración de Dominio y SSL

### 1. Dominio
- Configurar un dominio para tu instancia de n8n
- Ejemplo: `n8n.tuempresa.com`

### 2. SSL Certificate
- Obtener certificado SSL (Let's Encrypt recomendado)
- Configurar HTTPS en n8n

### 3. Proxy Reverso (Opcional)
Configurar Nginx como proxy reverso:

```nginx
server {
    listen 80;
    server_name n8n.tuempresa.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl;
    server_name n8n.tuempresa.com;
    
    ssl_certificate /path/to/certificate.crt;
    ssl_certificate_key /path/to/private.key;
    
    location / {
        proxy_pass http://localhost:5678;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## Configuración de Monitoreo

### 1. Logs
Configurar logging en n8n:

```bash
N8N_LOG_LEVEL=info
N8N_LOG_OUTPUT=file
N8N_LOG_FILE=/var/log/n8n/agent-system.log
```

### 2. Monitoreo de Salud
Crear endpoint de health check:

```bash
# En n8n, crear un webhook simple que responda con status
curl -X GET https://n8n.tuempresa.com/webhook/health
```

### 3. Alertas
Configurar alertas para:
- Fallos en webhooks
- Errores en base de datos
- Tiempo de respuesta alto
- Flujos que no se ejecutan

## Configuración de Seguridad

### 1. Autenticación
- Configurar autenticación básica en n8n
- Usar credenciales seguras

### 2. Rate Limiting
Configurar límites de tasa para webhooks:

```bash
# En n8n
N8N_RATE_LIMIT_WINDOW=900000
N8N_RATE_LIMIT_MAX=100
```

### 3. Validación de Webhooks
Implementar validación de firmas para webhooks de Meta:

```javascript
// Ejemplo de validación para WhatsApp
const crypto = require('crypto');

function verifyWebhookSignature(body, signature, appSecret) {
    const expectedSignature = crypto
        .createHmac('sha256', appSecret)
        .update(body, 'utf8')
        .digest('hex');
    
    return signature === expectedSignature;
}
```

## Configuración de Backup

### 1. Base de Datos
Configurar backup automático de PostgreSQL:

```bash
# Script de backup diario
#!/bin/bash
pg_dump -h localhost -U usuario -d agent_system > /backup/agent_system_$(date +%Y%m%d).sql
```

### 2. Flujos de n8n
Exportar flujos regularmente:

```bash
# Exportar todos los flujos
n8n export:workflow --all --output=/backup/flows/
```

### 3. Configuración
Hacer backup de archivos de configuración:

```bash
# Backup de variables de entorno
cp .env /backup/env_$(date +%Y%m%d)
```

## Pruebas y Validación

### 1. Pruebas de Webhooks
Usar herramientas como ngrok para pruebas locales:

```bash
ngrok http 5678
```

### 2. Pruebas de Integración
Crear flujos de prueba para cada integración:

- Envío de mensaje de prueba por WhatsApp
- Creación de evento de prueba en Google Calendar
- Envío de email de prueba
- Verificación de conexión a base de datos

### 3. Pruebas de Carga
Usar herramientas como Apache Bench para probar rendimiento:

```bash
ab -n 1000 -c 10 https://n8n.tuempresa.com/webhook/reception
```

## Mantenimiento

### 1. Actualizaciones
- Mantener n8n actualizado
- Actualizar dependencias regularmente
- Revisar logs de errores

### 2. Monitoreo de Rendimiento
- Monitorear uso de CPU y memoria
- Revisar tiempos de respuesta de webhooks
- Verificar espacio en disco

### 3. Limpieza de Datos
Configurar limpieza automática de datos antiguos:

```sql
-- Limpiar historial de chat antiguo (más de 1 año)
DELETE FROM chat_history WHERE timestamp < NOW() - INTERVAL '1 year';

-- Limpiar notificaciones enviadas (más de 6 meses)
DELETE FROM notifications WHERE sent_at < NOW() - INTERVAL '6 months';
```