# Refactor Plan - Ecommerce Mobile App Widget Separation

## Initial State Analysis
- **Current Architecture**: Single main.dart file containing all app widgets and screens
- **Problem Areas**: 411 lines in single file, multiple responsibilities mixed
- **Dependencies**: ForUI, Insurance SDK, Material Design
- **Test Coverage**: No tests currently present
- **File Size**: Large monolithic main.dart (411 lines)

## Current Widget Structure
```
main.dart (411 lines)
├── EcommerceApp (StatelessWidget) - App root with theme
├── MainScreen (StatefulWidget) - Main navigation container
│   ├── _buildContent() - Content router
│   ├── _buildHomeScreen() - Home screen with banner, categories, products
│   ├── _buildCategoriesScreen() - Categories placeholder
│   ├── _buildProtectionScreen() - Insurance SDK wrapper
│   ├── _buildCartScreen() - Cart placeholder
│   ├── _buildProfileScreen() - Profile placeholder
│   ├── _buildQuickCategories() - Horizontal category list
│   ├── _buildFeaturedProducts() - Product grid
│   └── _buildBottomNav() - Bottom navigation
└── NavItem (Data class) - Navigation item model
```

## Refactoring Tasks

### Phase 1: Quick Wins (Low Risk)
1. **Extract NavItem model** → `lib/models/nav_item.dart`
   - Simple data class extraction
   - Risk: Very Low

2. **Extract Constants** → `lib/constants/app_colors.dart` & `lib/constants/app_dimensions.dart`
   - Extract color constants and dimension values
   - Risk: Very Low

### Phase 2: Screen Extraction (Medium Risk)
3. **Extract HomeScreen** → `lib/screens/home_screen.dart`
   - Move _buildHomeScreen() and its components
   - Include quick categories and featured products
   - Risk: Medium (complex UI with multiple components)

4. **Extract CategoriesScreen** → `lib/screens/categories_screen.dart`
   - Simple placeholder screen
   - Risk: Low

5. **Extract CartScreen** → `lib/screens/cart_screen.dart`
   - Simple placeholder screen
   - Risk: Low

6. **Extract ProfileScreen** → `lib/screens/profile_screen.dart`
   - Simple placeholder screen
   - Risk: Low

7. **Extract ProtectionScreen** → `lib/screens/protection_screen.dart`
   - Wrapper for Insurance SDK
   - Risk: Low

### Phase 3: Component Extraction (Medium Risk)
8. **Extract Home Components** → `lib/widgets/home/`
   - `hero_banner.dart` - Welcome banner
   - `quick_categories.dart` - Horizontal category list
   - `featured_products.dart` - Product grid
   - Risk: Medium (nested components)

9. **Extract BottomNavigation** → `lib/widgets/common/bottom_navigation_widget.dart`
   - Reusable bottom navigation
   - Risk: Low

### Phase 4: Main Screen Refactoring (High Risk)
10. **Refactor MainScreen** → Clean up main screen to use extracted screens
    - Update imports
    - Simplify _buildContent method
    - Risk: High (central navigation logic)

## File Structure After Refactoring
```
lib/
├── main.dart (simplified)
├── constants/
│   ├── app_colors.dart
│   └── app_dimensions.dart
├── models/
│   └── nav_item.dart
├── screens/
│   ├── home_screen.dart
│   ├── categories_screen.dart
│   ├── protection_screen.dart
│   ├── cart_screen.dart
│   └── profile_screen.dart
└── widgets/
    ├── common/
    │   └── bottom_navigation_widget.dart
    └── home/
        ├── hero_banner.dart
        ├── quick_categories.dart
        └── featured_products.dart
```

## Validation Checklist
- [ ] All old patterns removed from main.dart
- [ ] No broken imports
- [ ] All screens accessible via navigation
- [ ] Insurance SDK integration preserved
- [ ] ForUI theme applied correctly
- [ ] App functionality identical
- [ ] Build successful
- [ ] Hot reload working
- [ ] No orphaned code
- [ ] Proper widget hierarchy maintained

## De-Para Mapping
| Before | After | Status |
|--------|-------|--------|
| main.dart:NavItem | models/nav_item.dart | Pending |
| main.dart:_buildHomeScreen | screens/home_screen.dart | Pending |
| main.dart:_buildCategoriesScreen | screens/categories_screen.dart | Pending |
| main.dart:_buildProtectionScreen | screens/protection_screen.dart | Pending |
| main.dart:_buildCartScreen | screens/cart_screen.dart | Pending |
| main.dart:_buildProfileScreen | screens/profile_screen.dart | Pending |
| main.dart:_buildQuickCategories | widgets/home/quick_categories.dart | Pending |
| main.dart:_buildFeaturedProducts | widgets/home/featured_products.dart | Pending |
| main.dart:_buildBottomNav | widgets/common/bottom_navigation_widget.dart | Pending |
| Color constants | constants/app_colors.dart | Pending |
| Dimension constants | constants/app_dimensions.dart | Pending |

## Risk Assessment
- **Low Risk**: Model extraction, simple screens, constants
- **Medium Risk**: Complex home screen, component extraction
- **High Risk**: Main screen refactoring, navigation changes

## Rollback Strategy
- Git checkpoints after each phase
- Keep original main.dart as backup until validation complete
- Test each phase before proceeding

## Success Criteria
- Main.dart reduced from 411 lines to ~50-80 lines
- Clear separation of concerns
- Maintainable widget structure
- No functionality loss
- Improved code organization