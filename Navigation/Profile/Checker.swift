//
//  Checker.swift
//  Navigation
//

import Foundation

// Синглтон: один экземпляр на всё приложение
final class Checker {

    static let shared = Checker()

    // Правильные логин и пароль (пока заданы заранее)
    private let login = "ivan"
    private let password = "12345"

    // Скрытый инициализатор: создать второй Checker снаружи нельзя
    private init() {}

    func check(login: String, password: String) -> Bool {
        login == self.login && password == self.password
    }
}
