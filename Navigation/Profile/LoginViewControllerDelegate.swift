//
//  LoginViewControllerDelegate.swift
//  Navigation
//

import Foundation

protocol LoginViewControllerDelegate {
    // true, если логин и пароль верные
    func check(login: String, password: String) -> Bool
}
