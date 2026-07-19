# Wear OS Widget Application (Wereable)

Este repositorio contiene el módulo frontend desarrollado en Flutter para dispositivos wearables. La aplicación implementa interfaces optimizadas para pantallas circulares y un flujo de control de acceso mediante autenticación por PIN que interactúa con una API backend para la validación y consumo de información.

---

## Requisitos Previos

Antes de inicializar el proyecto, asegúrate de contar con el siguiente entorno configurado en tu sistema:

1. **Flutter SDK:** Versión estable instalada y configurada en las variables de entorno.
2. **Android Studio / VS Code:** Con los plugins oficiales de Flutter y Dart activos.
3. **Wear OS Emulator:** Un dispositivo virtual configurado con formato circular (resolución recomendada: 240x240 px, API 30 o superior).
4. **Servidor Backend Activo:** La API local debe estar ejecutándose en tu red local o máquina de desarrollo para permitir el flujo completo de autenticación, el repositorio se encuentra en: https://github.com/Jonathancraxker/backend_wereable.git.

---

## Instrucciones de Inicialización y Ejecución

Sigue estos pasos en tu terminal para clonar el repositorio, configurar el entorno y desplegar la aplicación en el emulador:

### 1. Limpieza y Descarga de Dependencias
Asegúrate de limpiar cualquier caché de compilación previa y descargar todos los paquetes necesarios descritos en el archivo `pubspec.yaml`:

```bash
flutter clean
flutter pub get
```

## 2. Clonar el repositorio
Abre tu terminal y clona este repositorio en tu máquina local:
```bash
git clone https://github.com/Jonathancraxker/widget_wereable.git
```

## Entra al proyecto
```bash
cd widget_wereable
```

## 3. Instalación de Dependencias Adicionales
Si requieres asegurar la instalación del paquete para el consumo de servicios HTTP, ejecuta:
```bash
flutter pub add http
```

## 3. Identificación del Dispositivo Wear OS
Verifica que tu emulador de reloj esté encendido y sea detectado correctamente por el entorno de desarrollo:
```bash
flutter devices
```

## 4. Ejecución en el Emulador
Una vez iniciado en android studio el emulador, lanza la aplicación directamente en el dispositivo wearable utilizando su ID correspondiente, por ejemplo:
```bash
flutter run -d emulator-5554
```
### Configuración de Red Local
Al realizar pruebas locales con el emulador y un servidor backend en la misma máquina, toma en cuenta las siguientes direcciones IP para la base del endpoint:

Emulador de Android / Wear OS: Utiliza la dirección IP de tu máquina para apuntar al localhost de tu computadora de desarrollo (ejemplo: http://192.168.1.100:4000), el puerto se especifica en el backend.