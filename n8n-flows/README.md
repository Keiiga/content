# Sistema de Agente Atendedor - Flujos de Trabajo n8n

## Descripción General
Sistema completo de automatización para un agente atendedor de servicios que maneja múltiples canales de comunicación y funcionalidades avanzadas.

## Arquitectura del Sistema

### Flujos Principales:
1. **reception-flow.json** - Punto de entrada principal para recepcionar consultas
2. **customer-identification-flow.json** - Identificación y validación de clientes
3. **order-management-flow.json** - Gestión de pedidos y estados
4. **pricing-query-flow.json** - Consultas de precios y servicios
5. **appointment-scheduling-flow.json** - Agendamiento con Google Calendar
6. **email-management-flow.json** - Gestión de correos entrantes y salientes
7. **social-media-flow.json** - Integración con redes sociales
8. **notification-flow.json** - Sistema de notificaciones y confirmaciones

### Base de Datos:
- **customers** - Información de clientes
- **orders** - Pedidos y estados
- **services** - Servicios y precios
- **appointments** - Citas agendadas
- **chat_history** - Historial de conversaciones
- **quotes** - Cotizaciones

### Integraciones:
- Google Calendar API
- WhatsApp Business API
- Facebook Messenger API
- Instagram API
- Email (SMTP/IMAP)
- Base de datos PostgreSQL/MySQL

## Instalación y Configuración

1. Instalar n8n
2. Importar los flujos JSON
3. Configurar las credenciales de las APIs
4. Configurar la base de datos
5. Activar los webhooks y triggers

## Uso
Los flujos se ejecutan automáticamente basándose en triggers externos (webhooks, cron, etc.)