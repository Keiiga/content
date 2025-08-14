-- Esquema de Base de Datos para Sistema de Agente Atendedor
-- PostgreSQL

-- Tabla de Clientes
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50) UNIQUE,
    address TEXT,
    company VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_contact TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active',
    notes TEXT
);

-- Tabla de Servicios
CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    price DECIMAL(10,2) NOT NULL,
    estimated_duration INTEGER, -- en minutos
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Pedidos
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    service_id INTEGER REFERENCES services(id),
    description TEXT,
    status VARCHAR(50) DEFAULT 'open', -- 'open', 'in_progress', 'completed', 'cancelled'
    priority VARCHAR(50) DEFAULT 'normal', -- 'low', 'normal', 'high', 'urgent'
    price DECIMAL(10,2),
    estimated_duration INTEGER, -- en minutos
    actual_duration INTEGER, -- en minutos
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    cancelled_at TIMESTAMP,
    notes TEXT
);

-- Tabla de Citas
CREATE TABLE appointments (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    service_id INTEGER REFERENCES services(id),
    google_calendar_id VARCHAR(255),
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    duration INTEGER NOT NULL, -- en minutos
    status VARCHAR(50) DEFAULT 'confirmed', -- 'confirmed', 'cancelled', 'completed', 'no_show'
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Cotizaciones
CREATE TABLE quotes (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    service_id INTEGER REFERENCES services(id),
    base_price DECIMAL(10,2) NOT NULL,
    final_price DECIMAL(10,2) NOT NULL,
    quantity INTEGER DEFAULT 1,
    urgency VARCHAR(50) DEFAULT 'normal',
    status VARCHAR(50) DEFAULT 'pending', -- 'pending', 'accepted', 'rejected', 'expired'
    valid_until TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Historial de Chat
CREATE TABLE chat_history (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    channel VARCHAR(50) NOT NULL, -- 'whatsapp', 'messenger', 'instagram', 'email', 'web'
    message TEXT NOT NULL,
    intent VARCHAR(255),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    external_id VARCHAR(255), -- ID del mensaje en la plataforma externa
    is_from_customer BOOLEAN DEFAULT true,
    processed BOOLEAN DEFAULT false
);

-- Tabla de Notificaciones
CREATE TABLE notifications (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    type VARCHAR(100) NOT NULL, -- 'appointment_confirmation', 'order_update', 'price_quote', 'general'
    message TEXT NOT NULL,
    channels TEXT, -- 'email,whatsapp,sms'
    status VARCHAR(50) DEFAULT 'pending', -- 'pending', 'sent', 'failed'
    priority VARCHAR(50) DEFAULT 'normal',
    sent_at TIMESTAMP,
    scheduled_time TIMESTAMP,
    external_id VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Configuración del Sistema
CREATE TABLE system_config (
    id SERIAL PRIMARY KEY,
    key VARCHAR(255) UNIQUE NOT NULL,
    value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índices para mejorar el rendimiento
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_customers_phone ON customers(phone);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_appointments_customer_id ON appointments(customer_id);
CREATE INDEX idx_appointments_start_time ON appointments(start_time);
CREATE INDEX idx_quotes_customer_id ON quotes(customer_id);
CREATE INDEX idx_quotes_status ON quotes(status);
CREATE INDEX idx_chat_history_customer_id ON chat_history(customer_id);
CREATE INDEX idx_chat_history_timestamp ON chat_history(timestamp);
CREATE INDEX idx_notifications_customer_id ON notifications(customer_id);
CREATE INDEX idx_notifications_status ON notifications(status);

-- Datos iniciales de servicios
INSERT INTO services (name, description, category, price, estimated_duration) VALUES
('Diseño Web Básico', 'Diseño de sitio web responsivo con hasta 5 páginas', 'web_design', 500.00, 240),
('Diseño Web Avanzado', 'Diseño de sitio web con funcionalidades avanzadas y hasta 10 páginas', 'web_design', 1200.00, 480),
('Desarrollo de Aplicación Web', 'Desarrollo de aplicación web completa con base de datos', 'web_development', 2500.00, 960),
('Desarrollo de Aplicación Móvil', 'Desarrollo de aplicación móvil nativa o híbrida', 'mobile_development', 3500.00, 1200),
('Mantenimiento Web', 'Mantenimiento mensual de sitio web existente', 'maintenance', 150.00, 60),
('Consultoría Tecnológica', 'Sesión de consultoría para proyectos tecnológicos', 'consulting', 200.00, 120),
('Marketing Digital', 'Campaña de marketing digital completa', 'marketing', 800.00, 480),
('SEO Básico', 'Optimización básica para motores de búsqueda', 'seo', 300.00, 180),
('SEO Avanzado', 'Optimización avanzada con análisis completo', 'seo', 600.00, 360),
('Gestión de Redes Sociales', 'Gestión mensual de redes sociales', 'social_media', 400.00, 240);

-- Configuración inicial del sistema
INSERT INTO system_config (key, value, description) VALUES
('business_name', 'Tu Empresa de Servicios', 'Nombre de la empresa'),
('business_email', 'contacto@tuempresa.com', 'Email principal de la empresa'),
('business_phone', '+1234567890', 'Teléfono principal de la empresa'),
('business_address', 'Dirección de la empresa', 'Dirección física de la empresa'),
('working_hours', '{"monday": {"start": "09:00", "end": "18:00"}, "tuesday": {"start": "09:00", "end": "18:00"}, "wednesday": {"start": "09:00", "end": "18:00"}, "thursday": {"start": "09:00", "end": "18:00"}, "friday": {"start": "09:00", "end": "18:00"}}', 'Horarios de trabajo'),
('appointment_duration_default', '60', 'Duración por defecto de las citas en minutos'),
('quote_validity_days', '7', 'Días de validez de las cotizaciones'),
('auto_reply_enabled', 'true', 'Habilitar respuestas automáticas'),
('notification_channels', '["email", "whatsapp"]', 'Canales de notificación disponibles');

-- Función para actualizar timestamp automáticamente
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers para actualizar updated_at automáticamente
CREATE TRIGGER update_customers_updated_at BEFORE UPDATE ON customers FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_services_updated_at BEFORE UPDATE ON services FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_appointments_updated_at BEFORE UPDATE ON appointments FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_quotes_updated_at BEFORE UPDATE ON quotes FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_system_config_updated_at BEFORE UPDATE ON system_config FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Vista para estadísticas de clientes
CREATE VIEW customer_stats AS
SELECT 
    c.id,
    c.name,
    c.email,
    c.phone,
    COUNT(DISTINCT o.id) as total_orders,
    COUNT(DISTINCT a.id) as total_appointments,
    COUNT(DISTINCT q.id) as total_quotes,
    SUM(CASE WHEN o.status = 'completed' THEN 1 ELSE 0 END) as completed_orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) as cancelled_orders,
    MAX(c.last_contact) as last_contact_date,
    c.created_at as customer_since
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN appointments a ON c.id = a.customer_id
LEFT JOIN quotes q ON c.id = q.customer_id
GROUP BY c.id, c.name, c.email, c.phone, c.created_at;

-- Vista para resumen de servicios
CREATE VIEW service_summary AS
SELECT 
    s.id,
    s.name,
    s.category,
    s.price,
    s.estimated_duration,
    COUNT(o.id) as total_orders,
    AVG(o.actual_duration) as avg_actual_duration,
    SUM(CASE WHEN o.status = 'completed' THEN 1 ELSE 0 END) as completed_orders,
    SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) as cancelled_orders
FROM services s
LEFT JOIN orders o ON s.id = o.service_id
GROUP BY s.id, s.name, s.category, s.price, s.estimated_duration;