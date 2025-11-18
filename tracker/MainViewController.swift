//
//  MainViewController.swift
//  tracker
//
//  Created by Эльдар Милкаманавичюс on 18.11.2025.
//

import UIKit

class MainViewController: UIViewController {
    
    // MARK: - UI Elements
    private let addButton: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        button.tintColor = .black
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.text = "14.12.22"
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Трекеры"
        label.font = UIFont.systemFont(ofSize: 34, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let searchTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Поиск"
        textField.backgroundColor = UIColor(red: 0.97, green: 0.97, blue: 0.97, alpha: 1.0)
        textField.layer.cornerRadius = 10
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: textField.frame.height))
        textField.leftViewMode = .always
        textField.clearButtonMode = .whileEditing
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private let emptyStateImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "Star")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "Что будем отслеживать?"
        label.font = UIFont.systemFont(ofSize: 12, weight: .medium)
        label.textColor = .black
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let tabBarView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOffset = CGSize(width: 0, height: -1)
        view.layer.shadowOpacity = 0.1
        view.layer.shadowRadius = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let trackersTabView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let trackersIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "record.circle.fill")
        imageView.tintColor = .blue
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let trackersLabel: UILabel = {
        let label = UILabel()
        label.text = "Трекеры"
        label.font = UIFont.systemFont(ofSize: 10, weight: .medium)
        label.textColor = .blue
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let statisticsTabView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let statisticsIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "hare.fill")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let statisticsLabel: UILabel = {
        let label = UILabel()
        label.text = "Статистика"
        label.font = UIFont.systemFont(ofSize: 10, weight: .medium)
        label.textColor = .gray
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupTabBarActions()
    }
    
    // MARK: - Private Methods
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(addButton)
        view.addSubview(dateLabel)
        view.addSubview(titleLabel)
        view.addSubview(searchTextField)
        view.addSubview(emptyStateImageView)
        view.addSubview(emptyStateLabel)
        view.addSubview(tabBarView)
        
        // Таб Трекеры
        tabBarView.addSubview(trackersTabView)
        trackersTabView.addSubview(trackersIcon)
        trackersTabView.addSubview(trackersLabel)
        
        // Таб Статистика
        tabBarView.addSubview(statisticsTabView)
        statisticsTabView.addSubview(statisticsIcon)
        statisticsTabView.addSubview(statisticsLabel)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Кнопка + слева
            addButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            addButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 1),
            addButton.widthAnchor.constraint(equalToConstant: 24),
            addButton.heightAnchor.constraint(equalToConstant: 24),
            
            // Дата справа
            dateLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            dateLabel.centerYAnchor.constraint(equalTo: addButton.centerYAnchor),
            
            // Заголовок "Трекеры"
            titleLabel.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 13),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            
            // Поле поиска
            searchTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 7),
            searchTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            searchTextField.heightAnchor.constraint(equalToConstant: 36),
            
            // Картинка Star по центру
            emptyStateImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateImageView.widthAnchor.constraint(equalToConstant: 80),
            emptyStateImageView.heightAnchor.constraint(equalToConstant: 80),
            
            // Текст под картинкой
            emptyStateLabel.topAnchor.constraint(equalTo: emptyStateImageView.bottomAnchor, constant: 8),
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Tab Bar
            tabBarView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tabBarView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tabBarView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tabBarView.heightAnchor.constraint(equalToConstant: 83),
            
            // Контейнер Трекеры слева
            trackersTabView.leadingAnchor.constraint(equalTo: tabBarView.leadingAnchor, constant: 60),
            trackersTabView.centerYAnchor.constraint(equalTo: tabBarView.centerYAnchor, constant: -10),
            trackersTabView.widthAnchor.constraint(equalToConstant: 70),
            trackersTabView.heightAnchor.constraint(equalToConstant: 50),
            
            // Иконка Трекеры
            trackersIcon.topAnchor.constraint(equalTo: trackersTabView.topAnchor),
            trackersIcon.centerXAnchor.constraint(equalTo: trackersTabView.centerXAnchor),
            trackersIcon.widthAnchor.constraint(equalToConstant: 24),
            trackersIcon.heightAnchor.constraint(equalToConstant: 24),
            
            // Текст Трекеры
            trackersLabel.topAnchor.constraint(equalTo: trackersIcon.bottomAnchor, constant: 4),
            trackersLabel.centerXAnchor.constraint(equalTo: trackersTabView.centerXAnchor),
            
            // Контейнер Статистика справа
            statisticsTabView.trailingAnchor.constraint(equalTo: tabBarView.trailingAnchor, constant: -60),
            statisticsTabView.centerYAnchor.constraint(equalTo: tabBarView.centerYAnchor, constant: -10),
            statisticsTabView.widthAnchor.constraint(equalToConstant: 70),
            statisticsTabView.heightAnchor.constraint(equalToConstant: 50),
            
            // Иконка Статистика
            statisticsIcon.topAnchor.constraint(equalTo: statisticsTabView.topAnchor),
            statisticsIcon.centerXAnchor.constraint(equalTo: statisticsTabView.centerXAnchor),
            statisticsIcon.widthAnchor.constraint(equalToConstant: 24),
            statisticsIcon.heightAnchor.constraint(equalToConstant: 24),
            
            // Текст Статистика
            statisticsLabel.topAnchor.constraint(equalTo: statisticsIcon.bottomAnchor, constant: 4),
            statisticsLabel.centerXAnchor.constraint(equalTo: statisticsTabView.centerXAnchor)
        ])
    }
    
    private func setupTabBarActions() {
        let trackersTap = UITapGestureRecognizer(target: self, action: #selector(trackersTabTapped))
        trackersTabView.addGestureRecognizer(trackersTap)
        
        let statisticsTap = UITapGestureRecognizer(target: self, action: #selector(statisticsTabTapped))
        statisticsTabView.addGestureRecognizer(statisticsTap)
    }
    
    @objc private func trackersTabTapped() {
        // Уже на экране Трекеров
        trackersIcon.tintColor = .blue
        trackersLabel.textColor = .blue
        statisticsIcon.tintColor = .gray
        statisticsLabel.textColor = .gray
    }
    
    @objc private func statisticsTabTapped() {
        // Переход на экран Статистики
        trackersIcon.tintColor = .gray
        trackersLabel.textColor = .gray
        statisticsIcon.tintColor = .blue
        statisticsLabel.textColor = .blue
        
        // Здесь будет переход на StatisticsViewController
        let statisticsVC = StatisticsViewController()
        statisticsVC.modalPresentationStyle = .fullScreen
        present(statisticsVC, animated: true)
    }
}
