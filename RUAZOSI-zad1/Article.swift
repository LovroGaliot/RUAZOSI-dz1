
import Foundation
import SwiftUI

enum Kategorija: Equatable {
    case sport(sub: Sport?)
    case lifestyle(sub: Lifestyle?)
    case tech(sub: Tech?)
    case show
    
    var naziv: String {
        switch self {
        case .sport: return "Sport"
        case .lifestyle: return "Lifestyle"
        case .tech: return "Tehnologija"
        case .show: return "Show"
        }
    }
    
    var podnaziv: String? {
        switch self {
        case .sport(let podKategorija): return podKategorija?.rawValue
        case .lifestyle(let podKategorija): return podKategorija?.rawValue
        case .tech(let podKategorija): return podKategorija?.rawValue
        case .show: return nil
        }
    }
    
    var color: Color {
        switch self {
        case .sport: return .sport
        case .lifestyle: return .lifeStyle
        case .tech: return .tech
        case .show: return .show
        }
    }
}

enum Sport : String {
    case nogomet = "Nogomet"
    case rukomet = "Rukomet"
}

enum Lifestyle : String {
    case kuhanje = "Kuhanje"
    case moda = "Moda"
}

enum Tech : String {
    case hardware = "Hardware"
    case software = "Software"
}

struct Article: Identifiable {
    let id: UUID
    let title: String
    let content: String
    let sazetak: String
    let slika: String
    let datum: Date
    let kategorija: Kategorija
    let autor: String?
    private(set) var ocjene: [Int]
    
    var calcAvg: Double {
        
        if ocjene.count == 0 {
            return 0;
        }
        
        var rez = 0
        for oc in ocjene {
            rez = rez + oc;
        }
        
        return Double(rez) / Double(ocjene.count);
    }
    
    init(
        id: UUID = UUID(),
        title: String,
        content: String,
        sazetak: String,
        slika: String,
        datum: Date,
        kategorija: Kategorija,
        autor: String?,
        ocjene: [Int] = []
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.sazetak = sazetak
        self.slika = slika
        self.datum = datum
        self.kategorija = kategorija
        self.autor = autor
        self.ocjene = ocjene
    }

    
}

extension Article {
    static let a1 = Article(
        title: "Dinamo",
        content: "Dinamo je ponovno osvojio prvenstvo",
        sazetak: "Dinamo prvak",
        slika:"https://plus.unsplash.com/premium_photo-1661868926397-0083f0503c07?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        datum: Date().addingTimeInterval(-84000),
        kategorija: .sport(sub: .nogomet),
        autor: "Lovro Galiot",
        ocjene: [5, 5, 5, 5]
    )
    
    static let a2 = Article(
        title: "Cipele",
        content: "clanak o modi",
        sazetak: "Sezonsko snjizenje u web shopu na sav asortiman",
        slika:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        datum: Date(),
        kategorija: .lifestyle(sub: .moda),
        autor: nil,
        ocjene: [2, 3, 3, 4, 4]
    )
    
    static let a3 = Article(
        title: "Iphone 17",
        content: "novi linija",
        sazetak: "Novi Iphone 17",
        slika:"https://images.unsplash.com/photo-1759203302534-c6e71c93e886?q=80&w=930&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        datum: Date().addingTimeInterval(-840000),
        kategorija: .tech(sub: .hardware),
        autor: nil,
        ocjene: [2, 3, 3, 4, 5, 5]
    )
    
    static let a4 = Article(
        title: "Dodjela Oscara",
        content: "Dodjela Oscara 2026 godine",
        sazetak: "Dodjela Oscara u 2026 godini",
        slika:"https://images.unsplash.com/photo-1706880311656-1bfd265d4703?q=80&w=660&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        datum: Date().addingTimeInterval(-440000),
        kategorija: .show,
        autor: nil,
        ocjene: [2, 3, 3, 4, 5, 5, 1, 1]
    )
    
    static let clanci: [Article] = [a1, a2, a3, a4];
}
