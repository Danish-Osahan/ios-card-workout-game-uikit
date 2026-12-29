//
//  CWButton.swift
//  CardGame-Programatic
//
//  Created by Danish Osahan on 01/08/25.
//

import UIKit

class CWButton: UIButton {

    override init(frame: CGRect) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    init(
        color: UIColor, title: String, imageName: String,
        imagePointSize: CGFloat = 16
    ) {
        super.init(frame: .zero)
        configuration = .tinted()
        configuration?.title = title
        configuration?.baseBackgroundColor = color
        configuration?.baseForegroundColor = color

        // Set the SF Symbol image with a specific size
        let symbolConfig = UIImage.SymbolConfiguration(
            pointSize: imagePointSize, weight: .regular)
        configuration?.image = UIImage(
            systemName: imageName, withConfiguration: symbolConfig)
        configuration?.imagePadding = 4
        setTitle(title, for: .normal)
        configuration?.cornerStyle = .medium
        translatesAutoresizingMaskIntoConstraints = false
    }

}
