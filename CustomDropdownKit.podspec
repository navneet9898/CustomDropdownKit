#
# Be sure to run `pod lib lint CustomDropdownKit.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'CustomDropdownKit'
  s.version          = '1.0.0'
  s.summary          = 'A customizable dropdown library for iOS supporting UIKit and SwiftUI.'
  s.description      = <<-DESC
    CustomDropdownKit is a powerful and flexible dropdown library for iOS that supports:
    - UIKit and SwiftUI
    - Single and multi-selection
    - Anchor-based positioning (UITextField, UIButton, or any UIView)
    - Keyboard-aware positioning
    - Highly customizable appearance
    - Production-ready with comprehensive configuration options
  DESC

  s.homepage         = 'https://github.com/navneet9898/CustomDropdownKit'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Navneet Kumar' => 'navneetjaiswal1998@gmail.com' }
  s.source           = { :git => 'https://github.com/navneet9898/CustomDropdownKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '13.0'
  s.swift_versions = ['5.0', '5.5', '5.6', '5.7', '5.8', '5.9']

  s.source_files = 'Sources/CustomDropdownKit/**/*.swift'
  
  s.frameworks = 'UIKit', 'SwiftUI'
end
