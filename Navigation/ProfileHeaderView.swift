import UIKit
import SnapKit

class ProfileHeaderView: UIView {

    static let avatarSize: CGFloat = 100

    private var statusText = ""

    // Начальное положение аватара. Отключаем их, когда аватар увеличивается
    private(set) var avatarSmallConstraints: [NSLayoutConstraint] = []

    let avatarImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "avatar") ?? UIImage(systemName: "person.crop.circle.fill")
        imageView.tintColor = .systemGray
        imageView.backgroundColor = .white
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = ProfileHeaderView.avatarSize / 2
        imageView.layer.borderWidth = 3
        imageView.layer.borderColor = UIColor.white.cgColor
        imageView.isUserInteractionEnabled = true
        return imageView
    }()

    private let fullNameLabel: UILabel = {
        let label = UILabel()
        label.text = "Иван Иванов"
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .black
        return label
    }()

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Жду чего-нибудь..."
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .darkGray
        return label
    }()

    private let statusTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Введите статус"
        textField.font = .systemFont(ofSize: 15)
        textField.backgroundColor = .white
        textField.textColor = .black
        textField.layer.cornerRadius = 12
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor.black.cgColor
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        textField.leftViewMode = .always
        return textField
    }()

    private let setStatusButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Установить статус", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 4
        button.layer.shadowOffset = CGSize(width: 4, height: 4)
        button.layer.shadowRadius = 4
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOpacity = 0.7
        return button
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .lightGray

        addSubview(avatarImageView)
        addSubview(fullNameLabel)
        addSubview(statusLabel)
        addSubview(statusTextField)
        addSubview(setStatusButton)

        statusTextField.addTarget(self, action: #selector(statusTextChanged(_:)), for: .editingChanged)
        setStatusButton.addTarget(self, action: #selector(buttonPressed), for: .touchUpInside)

        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupConstraints() {
        // Аватар: запоминаем констрейнты, чтобы ProfileViewController мог их отключать
        var smallConstraints: [Constraint] = []
        avatarImageView.snp.makeConstraints { make in
            smallConstraints.append(make.top.leading.equalToSuperview().offset(16).constraint)
            smallConstraints.append(make.size.equalTo(ProfileHeaderView.avatarSize).constraint)
        }
        avatarSmallConstraints = smallConstraints.flatMap { $0.layoutConstraints }

        fullNameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(27)
            make.leading.equalToSuperview().offset(132)
            make.trailing.equalToSuperview().offset(-16)
        }

        statusLabel.snp.makeConstraints { make in
            make.leading.trailing.equalTo(fullNameLabel)
            make.bottom.equalTo(statusTextField.snp.top).offset(-8)
        }

        statusTextField.snp.makeConstraints { make in
            make.leading.trailing.equalTo(fullNameLabel)
            make.top.equalToSuperview().offset(76)
            make.height.equalTo(40)
        }

        setStatusButton.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(132)
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().offset(-16)
            make.height.equalTo(50)
        }
    }

    @objc private func statusTextChanged(_ textField: UITextField) {
        statusText = textField.text ?? ""
    }

    @objc private func buttonPressed() {
        guard !statusText.isEmpty else { return }
        statusLabel.text = statusText
        print(statusText)
        endEditing(true)
    }
}
