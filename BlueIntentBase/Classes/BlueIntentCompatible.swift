//
//  BlueIntentCompatible.swift
//  BlueIntent
//
//  Created by project contributors on 2020/10/8.
//  Copyright © 2020 CocoaPods. All rights reserved.
//

import Foundation
import CoreGraphics

public protocol BlueIntentCompatible {
  associatedtype BlueIntentCompatibleType
  
  var bi: BlueIntentCompatibleType { get }
  
  static var bi: BlueIntentCompatibleType.Type { get }
}

public extension BlueIntentCompatible {
  var bi: BlueIntentExtension<Self> {
    return BlueIntentExtension(self)
  }
  
  static var bi: BlueIntentExtension<Self>.Type {
    return BlueIntentExtension<Self>.self
  }
}

public class BlueIntentExtension<Base> {
  public let base: Base
  
  init(_ base: Base) {
    self.base = base
  }
}

extension NSObject: BlueIntentCompatible { }
extension CGRect: BlueIntentCompatible { }
extension URL: BlueIntentCompatible { }

// 作用域函数,参照 kotlin https://www.kotlincn.net/docs/reference/scope-functions.html
extension BlueIntentExtension {
  @discardableResult
  public func `let`(_ block: ((_ it: Base) -> Void)?) -> Self {
    block?(base)
    return self
  }
  
  @discardableResult
  public func `var`(_ block: ((_ it: Base) -> Base)?) -> Base {
    return block?(base) ?? base
  }
}
