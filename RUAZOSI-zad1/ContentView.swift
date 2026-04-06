
import SwiftUI

struct ContentView: View {
    
    let clanci = Article.clanci
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(clanci) {
                        clanak in HStack(alignment: .top, spacing: 16) {
                            AsyncImage(url: URL(string: clanak.slika)) { image in image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 110, height: 140)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            
                            VStack(alignment: .leading, spacing: 18) {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack(spacing: 8) {
                                        Text(clanak.kategorija.naziv)
                                            .font(.caption)
                                            .bold()
                                            .foregroundStyle(.white)
                                            .padding(.vertical, 4)
                                            .padding(.horizontal, 10)
                                            .background(clanak.kategorija.color)
                                            .clipShape(Capsule())
                                        if let subcategory = clanak.kategorija.podnaziv {
                                            Text(subcategory)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                    Text(clanak.title)
                                        .font(.title2)
                                        .bold()
                                        .lineLimit(2)
                                        .foregroundStyle(clanak.kategorija.color)
                                }
                                Text(clanak.sazetak)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(2)
                                
                                VStack(alignment: .leading){
                                    if let autor = clanak.autor {
                                        Text(autor)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    HStack(spacing: 23) {
                                        Text(clanak.datum, format: .dateTime.day().month(.abbreviated).year())
                                            .environment(\.locale, Locale(identifier: "hr_HR"))
                                            .font(.caption)
                                            .bold()
                                            .foregroundStyle(.secondary)
                                        
                                        Text(String(format: "%.1f", clanak.calcAvg))
                                            .font(.caption)
                                        
                                    }
                                }
                                
                            }.frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }.padding()
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .shadow(radius: 2)
                        .padding(.horizontal)
                }
            }
        }
    
    }

}

#Preview {
    ContentView()
}
