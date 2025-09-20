# Insurance Self-Service Microfrontend App

## Architecture Overview

This project demonstrates a **microfrontend architecture** using Flutter packages where components are imported as libraries rather than running as separate applications.

### 🏗️ **Package-Based Microfrontend Structure**

#### Main Application (`insurance_selfservice_main`)
- **Port**: 8080
- **Purpose**: Main shell application with navigation, dashboard, and component integration
- **Features**:
  - Unified dashboard with insurance statistics
  - Seamless navigation between microfrontend components
  - Consistent theming across all components
  - Direct widget integration (no iframes)

#### Component Packages (`/packages/`)

##### 1. Policy Carousel Package (`policy_carousel`)
- **Purpose**: Reusable policy management widget
- **Features**:
  - Interactive carousel with swipeable policy cards
  - Detailed policy information display
  - Premium payment and document download actions
  - Support for Health, Auto, and Life insurance
  - Configurable callbacks for actions

##### 2. Hospital Partners Package (`hospital_partners`)
- **Purpose**: Hospital directory and search widget
- **Features**:
  - Advanced search with specialty and location filters
  - Hospital list with detailed profiles
  - Doctor information and specialties
  - Insurance plan compatibility
  - Appointment booking and directions integration

##### 3. Claims Form Package (`claims_form`)
- **Purpose**: Multi-step claims submission widget
- **Features**:
  - 4-step guided form (Personal Info → Details → Documents → Review)
  - Real-time form validation
  - Document upload simulation
  - Progress tracking and completion states
  - Configurable submission callbacks

## 🚀 **Microfrontend Benefits**

### True Package Architecture
- **Library Integration**: Components imported as Flutter packages
- **Shared Dependencies**: Consistent ForUI theming and state management
- **Type Safety**: Full Dart type checking across components
- **Performance**: No iframe overhead, native Flutter rendering
- **Development**: Hot reload works across all components

### Independent Development
- **Separate Teams**: Each package can be developed independently
- **Version Control**: Independent versioning for each package
- **Testing**: Components can be tested in isolation
- **Reusability**: Packages can be used in other Flutter applications

## Tech Stack

- **Framework**: Flutter Web 3.9.2+
- **UI Library**: ForUI.dev 0.15.1 (Shadcn-inspired components)
- **Architecture**: Package-based microfrontends
- **State Management**: Local state with configurable callbacks
- **Styling**: Consistent theming with ForUI and custom colors

## Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Web browser for testing

### Quick Start

1. **Install dependencies:**
   ```bash
   cd insurance_selfservice_main
   flutter pub get
   ```
   This will automatically resolve all package dependencies.

2. **Run the integrated application:**
   ```bash
   flutter run -d web-server --web-port 8080
   ```

3. **Access the application:**
   - Open your browser and navigate to `http://localhost:8080`
   - All components are integrated into a single application

### Development Mode (Component Isolation)

For component development, you can still run components independently:

```bash
# Policy carousel component
cd policy_carousel_component
flutter run -d web-server --web-port 8081

# Hospital partners component
cd hospital_partners_component
flutter run -d web-server --web-port 8082

# Claims form component
cd claims_form_component
flutter run -d web-server --web-port 8083
```

## 📱 **Features Showcase**

### Integrated Dashboard
- **Statistics Cards**: Active policies, hospital partners, claims count
- **Quick Actions**: Direct navigation to component features
- **Unified Navigation**: Seamless switching between components
- **Consistent Theming**: ForUI design system throughout

### Policy Management Component
- **Interactive Carousel**: Smooth animations and responsive design
- **Policy Cards**: Color-coded by insurance type with status indicators
- **Detailed Information**: Coverage, premiums, payment dates, provider info
- **Action Callbacks**: Configurable download and payment handlers

### Hospital Directory Component
- **Smart Search**: Real-time filtering by specialty, location, ratings
- **Hospital Profiles**: Comprehensive information including doctor listings
- **Insurance Integration**: Shows accepted insurance plans
- **Interactive Actions**: Directions and appointment booking

### Claims Submission Component
- **Multi-Step Wizard**: Guided 4-step process with progress tracking
- **Form Validation**: Real-time validation with helpful error messages
- **Document Management**: Upload and manage supporting documents
- **Review & Submit**: Complete claim summary before submission

## 🎨 **Design System**

### Color Palette
```css
Primary Blue:    #3B82F6
Success Green:   #10B981
Warning Orange:  #F59E0B
Error Red:       #EF4444
Background:      #F8FAFC
Text Primary:    #1E293B
Text Secondary:  #64748B
```

### Component Library
- **ForUI Components**: Buttons, forms, cards, navigation
- **Custom Widgets**: Policy cards, hospital profiles, form steps
- **Responsive Design**: Mobile-first approach with breakpoints
- **Accessibility**: WCAG compliant components

## 🔧 **Package Development**

### Adding New Components

1. **Create Package:**
   ```bash
   cd packages
   flutter create --template=package your_component
   ```

2. **Add Dependencies:**
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     forui: ^0.15.1
   ```

3. **Structure:**
   ```
   packages/your_component/
   ├── lib/
   │   ├── your_component.dart      # Main export
   │   └── src/
   │       ├── your_component_widget.dart
   │       └── models/
   │           └── your_model.dart
   ```

4. **Integrate:**
   ```yaml
   # In main app pubspec.yaml
   dependencies:
     your_component:
       path: ../packages/your_component
   ```

### Component Communication

```dart
// Parent app passes data and callbacks
YourComponentWidget(
  data: yourData,
  onAction: (result) {
    // Handle component actions
  },
)
```

## 🚀 **Production Deployment**

### Build for Production
```bash
flutter build web --release
```

### Package Distribution Options

1. **Git Dependencies:**
   ```yaml
   dependencies:
     policy_carousel:
       git:
         url: https://github.com/your-org/policy_carousel.git
   ```

2. **Private Pub Server:**
   ```yaml
   dependencies:
     policy_carousel: ^1.0.0
   ```

3. **Monorepo Approach:**
   Keep packages in same repository with path dependencies.

## 📊 **Performance Benefits**

- **Bundle Size**: Shared dependencies reduce overall size
- **Loading Speed**: No iframe loading delays
- **Memory Usage**: Single Flutter engine instance
- **Caching**: Efficient asset caching across components
- **Hot Reload**: Development speed improvements

## 🧪 **Testing Strategy**

### Component Testing
```bash
cd packages/policy_carousel
flutter test
```

### Integration Testing
```bash
cd insurance_selfservice_main
flutter test integration_test/
```

### Widget Testing
Each package includes widget tests for isolated component testing.

## 🔮 **Future Enhancements**

### Technical Improvements
- **State Management**: Bloc/Riverpod for complex state
- **Routing**: Package-based navigation with deep linking
- **Internationalization**: Multi-language support
- **Accessibility**: Enhanced screen reader support

### Feature Additions
- **Real-time Updates**: WebSocket integration
- **Offline Support**: Service worker implementation
- **Analytics**: User behavior tracking
- **Push Notifications**: Web notification API

### Architecture Evolution
- **Micro-backend**: Package-specific API endpoints
- **Event Bus**: Cross-package communication
- **Lazy Loading**: Dynamic package loading
- **A/B Testing**: Component-level feature flags

## 📚 **Resources**

- [Flutter Packages Guide](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
- [ForUI Documentation](https://forui.dev/docs)
- [Microfrontend Architecture](https://micro-frontends.org/)
- [Flutter Web Performance](https://docs.flutter.dev/platform-integration/web/performance)

---

**Built with ❤️ using Flutter, ForUI.dev, and modern microfrontend principles**

*This project demonstrates how to build scalable, maintainable microfrontend applications using Flutter's package system for true component reusability and team independence.*
