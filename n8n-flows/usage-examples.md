# Ejemplos de Uso y Casos de Prueba - Sistema de Agente Atendedor

## Ejemplos de Uso por Canal

### 1. WhatsApp Business

#### Consulta de Precios
```bash
curl -X POST https://n8n.tuempresa.com/webhook/reception \
  -H "Content-Type: application/json" \
  -d '{
    "channel": "whatsapp",
    "phone": "+1234567890",
    "name": "Juan Pérez",
    "message": "Hola, necesito saber el precio de un diseño web",
    "message_id": "msg_123456"
  }'
```

#### Agendamiento de Cita
```bash
curl -X POST https://n8n.tuempresa.com/webhook/appointment-scheduling \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "customer_name": "Juan Pérez",
    "customer_email": "juan@email.com",
    "customer_phone": "+1234567890",
    "service_type": "Diseño Web Básico",
    "preferred_date": "2024-02-15",
    "preferred_time": "14:00",
    "duration": 60,
    "notes": "Cliente nuevo, necesita sitio web para restaurante"
  }'
```

#### Consulta de Estado de Pedido
```bash
curl -X POST https://n8n.tuempresa.com/webhook/order-management \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "action": "check_status"
  }'
```

### 2. Facebook Messenger

#### Solicitud de Cotización
```bash
curl -X POST https://n8n.tuempresa.com/webhook/pricing-query \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "service_type": "Desarrollo de Aplicación Web",
    "service_description": "Aplicación web para gestión de inventario",
    "quantity": 1,
    "urgency": "normal",
    "message": "Necesito una cotización para una aplicación web de inventario"
  }'
```

### 3. Email

#### Correo Entrante (Procesado Automáticamente)
```bash
curl -X POST https://n8n.tuempresa.com/webhook/email \
  -H "Content-Type: application/json" \
  -d '{
    "from": "maria@email.com",
    "subject": "Consulta sobre mantenimiento web",
    "body": "Hola, tengo un sitio web y necesito servicios de mantenimiento. ¿Cuáles son sus tarifas?",
    "message_id": "email_123456"
  }'
```

### 4. Instagram Direct Messages

#### Consulta General
```bash
curl -X POST https://n8n.tuempresa.com/webhook/reception \
  -H "Content-Type: application/json" \
  -d '{
    "channel": "instagram",
    "phone": "+1234567890",
    "name": "Ana García",
    "message": "Hola! Vi su trabajo en Instagram y me interesa mucho. ¿Trabajan con empresas pequeñas?",
    "message_id": "ig_msg_123456"
  }'
```

## Casos de Prueba

### 1. Flujo de Nuevo Cliente

#### Escenario: Cliente nuevo consulta por WhatsApp
1. **Entrada:** Mensaje de WhatsApp de cliente nuevo
2. **Proceso:**
   - Sistema detecta que es cliente nuevo
   - Crea registro en base de datos
   - Procesa la consulta
   - Genera respuesta personalizada
3. **Salida:** Respuesta con información y opciones

#### Prueba:
```bash
curl -X POST https://n8n.tuempresa.com/webhook/reception \
  -H "Content-Type: application/json" \
  -d '{
    "channel": "whatsapp",
    "phone": "+1987654321",
    "name": "Carlos López",
    "message": "Hola! Soy nuevo cliente y necesito ayuda con mi sitio web",
    "message_id": "new_customer_001"
  }'
```

### 2. Flujo de Cliente Existente

#### Escenario: Cliente existente consulta estado de pedido
1. **Entrada:** Consulta de cliente existente
2. **Proceso:**
   - Sistema identifica cliente en base de datos
   - Busca pedidos activos
   - Genera respuesta con estado actual
3. **Salida:** Información detallada del pedido

#### Prueba:
```bash
curl -X POST https://n8n.tuempresa.com/webhook/order-management \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "action": "check_status"
  }'
```

### 3. Flujo de Agendamiento

#### Escenario: Cliente agenda cita
1. **Entrada:** Solicitud de agendamiento
2. **Proceso:**
   - Verifica disponibilidad en Google Calendar
   - Crea evento si hay disponibilidad
   - Guarda cita en base de datos
   - Envía confirmación
3. **Salida:** Confirmación de cita con detalles

#### Prueba:
```bash
curl -X POST https://n8n.tuempresa.com/webhook/appointment-scheduling \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "customer_name": "María González",
    "customer_email": "maria@email.com",
    "customer_phone": "+1234567890",
    "service_type": "Consultoría Tecnológica",
    "preferred_date": "2024-02-20",
    "preferred_time": "10:00",
    "duration": 60,
    "notes": "Consulta sobre proyecto de e-commerce"
  }'
```

### 4. Flujo de Cotización

#### Escenario: Cliente solicita cotización
1. **Entrada:** Solicitud de cotización
2. **Proceso:**
   - Busca servicios relacionados
   - Calcula precios con modificadores
   - Genera cotización personalizada
   - Guarda en base de datos
3. **Salida:** Cotización detallada

#### Prueba:
```bash
curl -X POST https://n8n.tuempresa.com/webhook/pricing-query \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "service_type": "Desarrollo de Aplicación Móvil",
    "service_description": "App para delivery de comida",
    "quantity": 1,
    "urgency": "high",
    "message": "Necesito cotización urgente para app de delivery"
  }'
```

### 5. Flujo de Notificaciones

#### Escenario: Envío de notificación de confirmación
1. **Entrada:** Solicitud de notificación
2. **Proceso:**
   - Genera contenido según tipo
   - Envía por canales configurados
   - Registra en base de datos
3. **Salida:** Confirmación de envío

#### Prueba:
```bash
curl -X POST https://n8n.tuempresa.com/webhook/send-notification \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "type": "appointment_confirmation",
    "message": "Tu cita ha sido confirmada exitosamente",
    "channels": ["email", "whatsapp"],
    "template_data": {
      "date": "2024-02-15",
      "time": "14:00",
      "service": "Diseño Web Básico"
    }
  }'
```

## Casos de Error y Manejo

### 1. Cliente No Encontrado
```bash
curl -X POST https://n8n.tuempresa.com/webhook/order-management \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 999999,
    "action": "check_status"
  }'
```

### 2. Datos Faltantes
```bash
curl -X POST https://n8n.tuempresa.com/webhook/appointment-scheduling \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1
  }'
```

### 3. Conflicto de Horario
```bash
curl -X POST https://n8n.tuempresa.com/webhook/appointment-scheduling \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "customer_name": "Test User",
    "customer_email": "test@email.com",
    "service_type": "Consultoría",
    "preferred_date": "2024-02-15",
    "preferred_time": "09:00",
    "duration": 120
  }'
```

## Pruebas de Integración

### 1. Prueba de Base de Datos
```sql
-- Verificar cliente creado
SELECT * FROM customers WHERE phone = '+1987654321';

-- Verificar historial de chat
SELECT * FROM chat_history WHERE customer_id = 1 ORDER BY timestamp DESC;

-- Verificar pedidos
SELECT * FROM orders WHERE customer_id = 1;

-- Verificar citas
SELECT * FROM appointments WHERE customer_id = 1;
```

### 2. Prueba de Google Calendar
```bash
# Verificar evento creado
curl -X GET "https://www.googleapis.com/calendar/v3/calendars/primary/events" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### 3. Prueba de WhatsApp
```bash
# Enviar mensaje de prueba
curl -X POST "https://graph.facebook.com/v18.0/YOUR_PHONE_NUMBER_ID/messages" \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "messaging_product": "whatsapp",
    "to": "+1234567890",
    "type": "text",
    "text": {"body": "Mensaje de prueba del sistema"}
  }'
```

## Monitoreo y Métricas

### 1. Métricas de Rendimiento
```sql
-- Mensajes procesados por hora
SELECT 
    DATE_TRUNC('hour', timestamp) as hour,
    COUNT(*) as messages_processed
FROM chat_history 
WHERE timestamp >= NOW() - INTERVAL '24 hours'
GROUP BY hour
ORDER BY hour;

-- Tiempo promedio de respuesta
SELECT 
    AVG(EXTRACT(EPOCH FROM (next_message.timestamp - ch.timestamp))) as avg_response_time_seconds
FROM chat_history ch
JOIN chat_history next_message ON ch.customer_id = next_message.customer_id 
    AND next_message.timestamp > ch.timestamp
    AND next_message.is_from_customer = false
WHERE ch.is_from_customer = true;
```

### 2. Métricas de Negocio
```sql
-- Conversiones por canal
SELECT 
    channel,
    COUNT(DISTINCT customer_id) as unique_customers,
    COUNT(*) as total_messages
FROM chat_history 
WHERE timestamp >= NOW() - INTERVAL '30 days'
GROUP BY channel;

-- Servicios más consultados
SELECT 
    s.name,
    COUNT(*) as inquiries
FROM chat_history ch
JOIN customers c ON ch.customer_id = c.id
JOIN orders o ON c.id = o.customer_id
JOIN services s ON o.service_id = s.id
WHERE ch.intent LIKE '%pricing%'
GROUP BY s.name
ORDER BY inquiries DESC;
```

## Scripts de Automatización

### 1. Script de Pruebas Automatizadas
```bash
#!/bin/bash

# Script para ejecutar pruebas automatizadas
echo "Iniciando pruebas del sistema de agente atendedor..."

# Prueba 1: Nuevo cliente
echo "Prueba 1: Nuevo cliente"
curl -X POST https://n8n.tuempresa.com/webhook/reception \
  -H "Content-Type: application/json" \
  -d '{
    "channel": "whatsapp",
    "phone": "+1111111111",
    "name": "Test User",
    "message": "Hola, soy nuevo cliente",
    "message_id": "test_001"
  }'

sleep 2

# Prueba 2: Consulta de precios
echo "Prueba 2: Consulta de precios"
curl -X POST https://n8n.tuempresa.com/webhook/pricing-query \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "service_type": "Diseño Web",
    "message": "Necesito precio de diseño web"
  }'

sleep 2

# Prueba 3: Agendamiento
echo "Prueba 3: Agendamiento"
curl -X POST https://n8n.tuempresa.com/webhook/appointment-scheduling \
  -H "Content-Type: application/json" \
  -d '{
    "customer_id": 1,
    "customer_name": "Test User",
    "customer_email": "test@email.com",
    "service_type": "Consultoría",
    "preferred_date": "2024-02-25",
    "preferred_time": "15:00"
  }'

echo "Pruebas completadas"
```

### 2. Script de Monitoreo
```bash
#!/bin/bash

# Script para monitorear el sistema
echo "Monitoreando sistema de agente atendedor..."

# Verificar webhooks
echo "Verificando webhooks..."
curl -s -o /dev/null -w "%{http_code}" https://n8n.tuempresa.com/webhook/health

# Verificar base de datos
echo "Verificando base de datos..."
psql -h localhost -U usuario -d agent_system -c "SELECT COUNT(*) FROM customers;"

# Verificar logs
echo "Verificando logs..."
tail -n 10 /var/log/n8n/agent-system.log

echo "Monitoreo completado"
```

## Configuración de Desarrollo

### 1. Variables de Entorno para Desarrollo
```bash
# .env.development
N8N_BASE_URL=http://localhost:5678
DB_HOST=localhost
DB_PORT=5432
DB_NAME=agent_system_dev
DB_USER=dev_user
DB_PASSWORD=dev_password

# APIs de prueba
GOOGLE_CALENDAR_CLIENT_ID=test_client_id
GOOGLE_CALENDAR_CLIENT_SECRET=test_client_secret
WHATSAPP_PHONE_NUMBER_ID=test_phone_id
WHATSAPP_ACCESS_TOKEN=test_token
```

### 2. Configuración de ngrok para Pruebas
```bash
# Iniciar ngrok para pruebas locales
ngrok http 5678

# Configurar webhooks en Meta con la URL de ngrok
# https://abc123.ngrok.io/webhook/whatsapp
```

### 3. Base de Datos de Pruebas
```sql
-- Crear base de datos de pruebas
CREATE DATABASE agent_system_test;

-- Ejecutar esquema
\i database-schema.sql

-- Insertar datos de prueba
INSERT INTO customers (name, email, phone) VALUES 
('Test User 1', 'test1@email.com', '+1111111111'),
('Test User 2', 'test2@email.com', '+2222222222');
```