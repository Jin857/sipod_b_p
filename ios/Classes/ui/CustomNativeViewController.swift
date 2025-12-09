import UIKit
import Flutter // 导入 Flutter 是为了访问 SipodBPPlugin 类

class CustomNativeViewController: UIViewController {
    
    // 接收从 Flutter 传递来的参数
    var argumentFromFlutter: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        setupUI()
    }
    
    private func setupUI() {
        // --- 文本标签显示参数 ---
        let label = UILabel()
        label.text = "Received from Flutter: \(argumentFromFlutter ?? "No Argument")"
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        // --- 关闭按钮 ---
        let closeButton = UIButton(type: .system)
        closeButton.setTitle("Close and Return Result", for: .normal)
        closeButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(closeButton)
        
        // 布局约束 (使用 Auto Layout 简化)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            closeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            closeButton.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 30),
            closeButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc func closeButtonTapped() {
        // 调用插件的静态方法将结果传回 Flutter 端
        SipodBPMethodCallHandler.sendResultBackToFlutter("User tapped close in Native iOS")
        
        // 关闭当前界面 (模态退出)
        self.dismiss(animated: true, completion: nil)
    }
}