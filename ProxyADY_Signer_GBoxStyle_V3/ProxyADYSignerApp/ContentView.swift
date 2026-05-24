
import SwiftUI
import UniformTypeIdentifiers

struct AppItem: Identifiable {
    let id = UUID()
    let title: String
    let source: String
    let version: String
    let size: String
    let subtitle: String
    let color: Color
    let icon: String
}

struct FileItem: Identifiable {
    let id = UUID()
    let name: String
    let size: String
    let date: String
}

struct ContentView: View {
    @State private var tab = 0
    @State private var showSigner = false
    @State private var selectedFile = "Nenhuma IPA selecionada"
    @State private var selectedCert = "Nenhum .p12 selecionado"
    @State private var selectedProfile = "Nenhum mobileprovision selecionado"
    @State private var status = "Pronto"

    let apps = [
        AppItem(title: "ProxyADY App", source: "ProxyADY Repo", version: "V1.0", size: "69 KB", subtitle: "Assinatura automática", color: .green, icon: "bolt.fill"),
        AppItem(title: "Free Client", source: "Private Library", version: "V2.1", size: "145 MB", subtitle: "Importe suas próprias IPAs", color: .blue, icon: "app.gift.fill"),
        AppItem(title: "Toolbox", source: "Local", version: "V3.8", size: "130 MB", subtitle: "Gerenciador de arquivos", color: .purple, icon: "shippingbox.fill"),
        AppItem(title: "Signer Pack", source: "Certificates", version: "Last", size: "24 KB", subtitle: "P12 + provision", color: .orange, icon: "checkmark.seal.fill")
    ]

    let files = [
        FileItem(name: "unsigned.ipa", size: "69 KB", date: "Hoje 23:13"),
        FileItem(name: "signed.ipa", size: "70 KB", date: "Hoje 23:18"),
        FileItem(name: "certificado.p12", size: "8 KB", date: "Hoje"),
        FileItem(name: "profile.mobileprovision", size: "24 KB", date: "Hoje")
    ]

    var body: some View {
        TabView(selection: $tab) {
            appsView.tabItem { Label("Apps", systemImage: "square.stack.3d.up.fill") }.tag(0)
            sourcesView.tabItem { Label("Fontes", systemImage: "curlybraces") }.tag(1)
            filesView.tabItem { Label("Arquivos", systemImage: "folder") }.tag(2)
            downloadsView.tabItem { Label("Downloads", systemImage: "arrow.down") }.tag(3)
            settingsView.tabItem { Label("Configurações", systemImage: "gearshape") }.tag(4)
        }
        .tint(.green)
        .sheet(isPresented: $showSigner) { signerView }
    }

    var appsView: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(apps) { app in
                            HStack(spacing: 14) {
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(app.color.gradient)
                                    .frame(width: 74, height: 74)
                                    .overlay(Image(systemName: app.icon).font(.system(size: 28, weight: .bold)).foregroundStyle(.white))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(app.title).font(.title3.bold())
                                    Text(app.source).font(.subheadline).foregroundStyle(.secondary)
                                    Text("\(app.version)  \(app.size) atualizado agora").font(.caption).foregroundStyle(.secondary)
                                    Text(app.subtitle).font(.caption).foregroundStyle(.secondary).padding(.top, 4)
                                }
                                Spacer()
                                Button("Download") { showSigner = true }
                                    .font(.caption.bold())
                                    .padding(.horizontal, 14).padding(.vertical, 8)
                                    .background(Color.blue.opacity(0.9))
                                    .foregroundStyle(.white)
                                    .clipShape(Capsule())
                            }
                            .padding(14)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .shadow(color: .black.opacity(0.05), radius: 8, y: 3)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Apps")
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button { } label: { Image(systemName: "magnifyingglass") } } }
        }
    }

    var sourcesView: some View {
        NavigationStack {
            List {
                Section("Fontes") {
                    sourceRow("ProxyADY Oficial", "https://seu-dominio.com/apps.json", true)
                    sourceRow("CyPwn IPA Library", "Somente exemplo visual", false)
                    sourceRow("AppTesters Repo", "Somente exemplo visual", false)
                }
                Section("Adicionar") {
                    Label("Adicionar fonte", systemImage: "plus.circle.fill")
                }
            }
            .navigationTitle("Fontes")
        }
    }

    func sourceRow(_ name: String, _ url: String, _ ok: Bool) -> some View {
        HStack {
            Image(systemName: ok ? "checkmark.circle.fill" : "link.circle.fill").foregroundStyle(ok ? .green : .blue)
            VStack(alignment: .leading) { Text(name).font(.headline); Text(url).font(.caption).foregroundStyle(.secondary) }
        }
    }

    var filesView: some View {
        NavigationStack {
            List {
                ForEach(files) { file in
                    HStack {
                        RoundedRectangle(cornerRadius: 8).fill(file.name.hasSuffix(".ipa") ? .blue : .red).frame(width: 42, height: 48).overlay(Text(file.name.hasSuffix(".ipa") ? "IPA" : "FILE").font(.caption2.bold()).foregroundStyle(.white))
                        VStack(alignment: .leading) { Text(file.name).font(.headline); Text(file.size).font(.caption).foregroundStyle(.secondary) }
                        Spacer(); Text(file.date).font(.caption).foregroundStyle(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { showSigner = true }
                }
            }
            .navigationTitle("Arquivos")
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button { } label: { Image(systemName: "square.and.arrow.down") } } }
        }
    }

    var downloadsView: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Image(systemName: "arrow.down.circle.fill").font(.system(size: 80)).foregroundStyle(.green)
                Text("Downloads").font(.largeTitle.bold())
                Text("As IPAs assinadas aparecem aqui depois do processo.").foregroundStyle(.secondary).multilineTextAlignment(.center)
                Button("Abrir Assinador") { showSigner = true }.buttonStyle(.borderedProminent).tint(.green)
                Spacer()
            }.padding().navigationTitle("Downloads")
        }
    }

    var settingsView: some View {
        NavigationStack {
            List {
                Section("Certificados") {
                    NavigationLink { certificateView } label: { Label("Gerenciamento de certificados", systemImage: "person.text.rectangle") }
                    Text("UDID: 00008120-0001455A28834032").font(.caption).foregroundStyle(.secondary)
                }
                Section("Opções") {
                    Toggle(isOn: .constant(false)) { Label("Face ID", systemImage: "faceid") }
                    Label("Video Tutoriais", systemImage: "play.circle")
                    Label("Compartilhar com amigos", systemImage: "square.and.arrow.up")
                    Label("Junte-se ao grupo TG", systemImage: "paperplane")
                }
                Section("Avançado") {
                    Toggle(isOn: .constant(true)) { Label("Modo inteligente em segundo plano", systemImage: "link") }
                    Toggle(isOn: .constant(true)) { Label("Modo de Depuração Avançado", systemImage: "doc.text") }
                }
                Section("Outros") { Label("Limpar", systemImage: "trash"); Label("Sobre nós", systemImage: "info.circle") }
            }
            .navigationTitle("Configurações")
        }
    }

    var certificateView: some View {
        List {
            Section("Certificado ativo") {
                Label("Apple Distribution", systemImage: "checkmark.seal.fill").foregroundStyle(.green)
                Text("Use apenas certificado e provisionamento próprios.").font(.caption).foregroundStyle(.secondary)
            }
            Section("Importar") {
                Label("Importar .p12", systemImage: "lock.doc")
                Label("Importar mobileprovision", systemImage: "doc.badge.gearshape")
            }
        }.navigationTitle("Certificados")
    }

    var signerView: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 16) {
                        Image("Logo").resizable().scaledToFit().frame(width: 86, height: 86).clipShape(RoundedRectangle(cornerRadius: 22)).shadow(radius: 10)
                        Text("ProxyADY Signer").font(.largeTitle.bold())
                        Text("Assine IPA com certificado e provisionamento próprios").foregroundStyle(.secondary).multilineTextAlignment(.center)

                        infoCard
                        actionCard

                        Button { status = "Assinatura enviada ao backend /sign" } label: {
                            Label("Assinar", systemImage: "checkmark.seal.fill").font(.headline).frame(maxWidth: .infinity).padding().background(Color.green).foregroundStyle(.white).clipShape(RoundedRectangle(cornerRadius: 18))
                        }.padding(.top, 4)

                        Text(status).font(.footnote.bold()).foregroundStyle(.green).multilineTextAlignment(.center)
                        Text("Use arquivo .ipa + .p12 + senha + mobileprovision compatível com o Bundle ID.").font(.footnote).foregroundStyle(.secondary).multilineTextAlignment(.center)
                    }.padding()
                }
            }
            .navigationTitle("Configuração de assinatura")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarLeading) { Button("Fechar") { showSigner = false } } }
        }
    }

    var infoCard: some View {
        VStack(spacing: 0) {
            row("Nome", "ProxyADY Signer")
            Divider()
            row("ID do Pacote", "com.proxyady.signer")
            Divider()
            row("Versão", "1.0")
            Divider()
            HStack { Text("Ícone"); Spacer(); Image("Logo").resizable().scaledToFit().frame(width: 56, height: 56).clipShape(RoundedRectangle(cornerRadius: 14)) }.padding()
        }.background(.white).clipShape(RoundedRectangle(cornerRadius: 24))
    }

    var actionCard: some View {
        VStack(spacing: 0) {
            actionRow("Selecionar IPA", selectedFile, "doc.badge.plus")
            Divider()
            actionRow("Selecionar certificado .p12", selectedCert, "lock.doc")
            Divider()
            actionRow("Selecionar mobileprovision", selectedProfile, "doc.badge.gearshape")
            Divider()
            actionRow("Selecionar bibliotecas", "dylib, framework, deb", "puzzlepiece.extension")
            Divider()
            actionRow("Editar arquivo do aplicativo", "Info.plist, Bundle ID, Nome", "slider.horizontal.3")
        }.background(.white).clipShape(RoundedRectangle(cornerRadius: 24))
    }

    func row(_ a: String, _ b: String) -> some View { HStack { Text(a); Spacer(); Text(b).foregroundStyle(.secondary) }.padding() }
    func actionRow(_ title: String, _ sub: String, _ icon: String) -> some View { HStack { Image(systemName: icon).foregroundStyle(.green).frame(width: 28); VStack(alignment: .leading) { Text(title); Text(sub).font(.caption).foregroundStyle(.secondary).lineLimit(1) }; Spacer(); Image(systemName: "chevron.right").font(.caption).foregroundStyle(.secondary) }.padding() }
}
