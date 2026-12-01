Pod::Spec.new do |s|
  s.name             = 'cw_store_checker'
  s.version          = '1.0.1'
  s.summary          = 'Detect APK/IPA install source with Swift Package Manager support.'
  s.description      = <<-DESC
Maintained fork of store_checker with SPM support.
                       DESC
  s.homepage         = 'https://github.com/coffeewebtech/cw_store_checker'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'CoffeeWeb' => 'coffeewebtech@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'cw_store_checker/Sources/cw_store_checker/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
