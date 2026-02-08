# CustomDropdownKit

A powerful, customizable dropdown library for iOS that supports both UIKit and SwiftUI.

## Features

- ✅ **UIKit & SwiftUI Support** - Use with both frameworks seamlessly
- ✅ **Single & Multi-Selection** - Configure selection mode with optional limits
- ✅ **Anchor-Based Architecture** - Attach to UITextField, UIButton, or any UIView
- ✅ **Keyboard-Aware Positioning** - Automatically adjusts to avoid keyboard
- ✅ **Highly Customizable** - Extensive configuration options
- ✅ **Production Ready** - Well-tested and documented
- ✅ **iOS 13+** - Minimum deployment target

## Installation

### Swift Package Manager

Add the following to your `Package.swift` file:

```swift
dependencies: [
    .package(url: "https://github.com/navneet9898/CustomDropdownKit.git", from: "1.0.0")
]
```

Or in Xcode:
1. Go to **File > Add Package Dependencies**
2. Enter: `https://github.com/navneet9898/CustomDropdownKit.git`
3. Select version requirements and add to your target

### CocoaPods

Add to your `Podfile`:

```ruby
pod 'CustomDropdownKit', '~> 1.0'
```

Then run:

```bash
pod install
```

## Quick Start

### UIKit

```swift
import CustomDropdownKit

class ViewController: UIViewController {
    
    let dropdown = Dropdown()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Create items
        let items = [
            DropdownItem(title: "Option 1"),
            DropdownItem(title: "Option 2"),
            DropdownItem(title: "Option 3")
        ]
        
        // Configure dropdown
        dropdown.items = items
        dropdown.anchor(to: myButton)
        
        dropdown.selectionChanged = { selectedItems in
            print("Selected: \(selectedItems.map { $0.title })")
        }
    }
    
    @IBAction func buttonTapped(_ sender: UIButton) {
        dropdown.show()
    }
}
```

### SwiftUI

```swift
import SwiftUI
import CustomDropdownKit

struct ContentView: View {
    @State private var showDropdown = false
    @State private var selectedItems: [DropdownItem] = []
    
    let items = [
        DropdownItem(title: "Option 1"),
        DropdownItem(title: "Option 2"),
        DropdownItem(title: "Option 3")
    ]
    
    var body: some View {
        Button("Select Option") {
            showDropdown.toggle()
        }
        .dropdown(
            isPresented: $showDropdown,
            items: items
        ) { selected in
            selectedItems = selected
        }
    }
}
```

## Usage Examples

### Basic Dropdown with Button

```swift
// Setup
let button = UIButton(type: .system)
button.setTitle("Select", for: .normal)

let dropdown = button.setupDropdown(
    items: [
        DropdownItem(title: "Apple"),
        DropdownItem(title: "Banana"),
        DropdownItem(title: "Cherry")
    ]
) { selected in
    button.setTitle(selected.first?.title ?? "Select", for: .normal)
}
```

### Dropdown with TextField

```swift
let textField = UITextField()
textField.placeholder = "Select country..."

let dropdown = textField.setupDropdown(
    items: [
        DropdownItem(title: "United States"),
        DropdownItem(title: "Canada"),
        DropdownItem(title: "United Kingdom")
    ]
) { selected in
    // TextField text is automatically updated
}

// Show when editing begins
textField.addTarget(self, action: #selector(textFieldTapped), for: .editingDidBegin)

@objc func textFieldTapped() {
    dropdown.show()
}
```

### Multi-Selection

```swift
var config = DropdownConfiguration()
config.selectionMode = .multiple(max: 3) // Limit to 3 selections
config.dismissOnSelection = false // Keep open after selection

let dropdown = Dropdown(configuration: config)
dropdown.items = items
dropdown.anchor(to: myView)

dropdown.selectionChanged = { selected in
    print("Selected \(selected.count) items")
}
```

### Custom Styling

```swift
var config = DropdownConfiguration()

// Colors
config.backgroundColor = .systemBackground
config.textColor = .label
config.selectedBackgroundColor = .systemBlue.withAlphaComponent(0.1)
config.checkmarkColor = .systemBlue

// Layout
config.rowHeight = 50
config.cornerRadius = 12
config.maxHeight = 250

// Shadow
config.showsShadow = true
config.shadowOpacity = 0.2
config.shadowRadius = 10

// Behavior
config.animationDuration = 0.3
config.dismissOnTapOutside = true
config.keyboardAware = true
config.preferredDirection = .automatic

let dropdown = Dropdown(configuration: config)
```

### Items with Subtitles and Icons

```swift
let items = [
    DropdownItem(
        title: "Home",
        subtitle: "Go to home screen",
        imageName: "house.fill"
    ),
    DropdownItem(
        title: "Settings",
        subtitle: "App configuration",
        imageName: "gear"
    ),
    DropdownItem(
        title: "Disabled Option",
        isEnabled: false,
        imageName: "xmark.circle"
    )
]
```

### SwiftUI DropdownPicker

```swift
struct FormView: View {
    @State private var selectedCountries: [DropdownItem] = []
    
    let countries = [
        DropdownItem(id: "us", title: "United States"),
        DropdownItem(id: "ca", title: "Canada"),
        DropdownItem(id: "uk", title: "United Kingdom"),
        DropdownItem(id: "de", title: "Germany")
    ]
    
    var body: some View {
        VStack {
            DropdownPicker(
                "Select Country",
                selectedItems: $selectedCountries,
                items: countries
            )
        }
        .padding()
    }
}
```

### SwiftUI DropdownButton

```swift
struct CustomButtonView: View {
    @State private var selected: [DropdownItem] = []
    
    var body: some View {
        DropdownButton(
            selectedItems: $selected,
            items: items
        ) {
            HStack {
                Text(selected.first?.title ?? "Choose...")
                Image(systemName: "chevron.down")
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
    }
}
```

## API Reference

### DropdownItem

| Property | Type | Description |
|----------|------|-------------|
| `id` | `String` | Unique identifier (auto-generated if not provided) |
| `title` | `String` | Main display text |
| `subtitle` | `String?` | Optional secondary text |
| `isEnabled` | `Bool` | Whether item can be selected (default: true) |
| `imageName` | `String?` | SF Symbol or asset name for icon |

### SelectionMode

| Case | Description |
|------|-------------|
| `.single` | Only one item can be selected |
| `.multiple(max: Int?)` | Multiple selections, optional limit |

### DropdownConfiguration

| Property | Type | Default |
|----------|------|---------|
| `selectionMode` | `SelectionMode` | `.single` |
| `rowHeight` | `CGFloat` | `44` |
| `cornerRadius` | `CGFloat` | `8` |
| `maxHeight` | `CGFloat?` | `300` |
| `dismissOnSelection` | `Bool` | `true` |
| `showsCheckmark` | `Bool` | `true` |
| `keyboardAware` | `Bool` | `true` |
| `preferredDirection` | `DropdownDirection` | `.bottom` |

### Dropdown Methods

| Method | Description |
|--------|-------------|
| `anchor(to:)` | Set the anchor view |
| `show()` | Display the dropdown |
| `dismiss()` | Hide the dropdown |
| `select(item:)` | Programmatically select an item |
| `select(byIds:)` | Select items by their IDs |
| `clearSelection()` | Clear all selections |
| `reloadData()` | Refresh the dropdown data |

### Dropdown Callbacks

| Property | Type | Description |
|----------|------|-------------|
| `selectionChanged` | `(([DropdownItem]) -> Void)?` | Called when selection changes |
| `willShow` | `(() -> Void)?` | Called before showing |
| `didShow` | `(() -> Void)?` | Called after showing |
| `willHide` | `(() -> Void)?` | Called before hiding |
| `didHide` | `(() -> Void)?` | Called after hiding |

## Requirements

- iOS 13.0+
- Swift 5.5+
- Xcode 13.0+

## License

CustomDropdownKit is available under the MIT license. See the LICENSE file for more info.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
