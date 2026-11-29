# 第三方 SDK（原包里这 1,451 个类是真的 SDK 实现，工程里目前是空桩，
# 已被移到 Sources/_ThirdPartyStubs 且不参与编译。装 Pod 后即可删掉对应桩文件）
#
# 注意：版本按原包 2023~2024 年代码风格取，装机后按 Podfile.lock 再校一次
platform :ios, '12.0'
use_frameworks! :linkage => :static
inhibit_all_warnings!

target 'XiuYiXiu' do
  # 网络 / 图片 / 列表 / 布局
  pod 'AFNetworking', '~> 3.2'          # 原包 31 个 AF* 类
  pod 'YYKit', '~> 1.0.9'               # 原包 97 个 YY* 类
  pod 'MJRefresh', '~> 3.6'             # 22 个 MJ* 类
  pod 'Masonry', '~> 1.1'               # 13 个 MAS* 类
  pod 'SDWebImage', '~> 5.0'

  # 数据库
  pod 'FMDB', '~> 2.7'                  # 5 个 FM* 类

  # 图像 / 视频 / 识别
  pod 'GPUImage', '~> 0.1.7'            # 163 个 GPUImage* 类
  pod 'TesseractOCRiOS', '~> 5.0'       # 4 个 G8*/Tesseract 类
  pod 'SJVideoPlayer', '~> 3.0'         # 167 个 SJ* 类
  pod 'TZImagePickerController', '~> 3.8'  # 28 个 TZ* 类

  # 响应式
  pod 'ReactiveObjC', '~> 3.1'          # 56 个 RAC* 类

  # 地图（原包 602 个 Q*/AMap* 类，体积最大，按需）
  pod 'AMap3DMap', '~> 9.0'
  pod 'AMapLocation', '~> 2.0'
  pod 'AMapSearch', '~> 9.0'

  # 支付（需官方 SDK 手动集成，Pod 里通常是官方私有源）
  # pod 'AlipaySDK-iOS'
  # 微信 SDK 无官方 Pod，需手动拖 WeChatOpenSDK.framework 进来
end

post_install do |installer|
  installer.pods_project.targets.each do |t|
    t.build_configurations.each do |cfg|
      cfg.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
      cfg.build_settings['ENABLE_BITCODE'] = 'NO'
    end
  end
end
