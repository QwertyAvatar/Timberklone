import SwiftUI

struct ContentView: View {
    @State private var branchOffsets: [CGFloat] = []
    @State private var selectedHeights: [CGFloat] = []
    @State private var drwalPosition: CGFloat = 0
    @State private var score: Int = 0
    @State private var showStartMessage: Bool = true
    @State private var progress: CGFloat = 1
    @State private var timer: Timer? = nil
    @State private var isGameOver: Bool = false
    @State private var isPaused: Bool = false
    @State private var remainingProgress: CGFloat = 1

    let branchHeights: [CGFloat] = [-380, -280, -185, -80, 20, 110, 210]
    let firstSegmentHeight: CGFloat = UIScreen.main.bounds.height * 4 / 5 / 7
    let reducedDrwalHeight: CGFloat
    init() {
        reducedDrwalHeight = UIScreen.main.bounds.height * 4 / 5 / 7 * 0.8
    }

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                TloView()
                Button(action: {
                    isPaused = true
                    timer?.invalidate()
                    remainingProgress = progress
                }) {
                    Text("Pause")
                        .font(.title3)
                        .padding(10)
                        .background(Color.gray.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .position(x: geometry.size.width - 60, y: 40)
                .zIndex(9)
                ZStack {
                    PienDrzewaView()
                    ForEach(0..<selectedHeights.count, id: \ .self) { index in
                        GalazView()
                            .offset(x: branchOffsets[index], y: selectedHeights[index])
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                .onAppear {
                    let availableHeights = Array(0..<branchHeights.count - 1)
                    let numberOfBranches = Int.random(in: 2...3)
                    selectedHeights = generateUniqueHeights(from: availableHeights, count: numberOfBranches)
                    branchOffsets = selectedHeights.map { _ in Bool.random() ? -50 : 50 }
                }
                HStack {
                    VStack {
                        DrwalView()
                            .frame(height: reducedDrwalHeight)
                            .scaleEffect(0.7)
                            .offset(x: drwalPosition, y: 235)
                        SiekieraView()
                            .offset(x: drwalPosition > 0 ? -230 : 20, y: 170)
                            .scaleEffect(x: drwalPosition > 0 ? -1 : 1, y: 1)
                    }
                    Spacer()
                }
                .padding(.leading, 60)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if isGameOver {
                                return
                            }
                            checkGameOverCondition()
                            for i in 0..<selectedHeights.count {
                                let branchY = selectedHeights[i]
                                let branchX = branchOffsets[i]
                                if branchY == branchHeights[6] {
                                    let isSameSide = (drwalPosition == 0 && branchX < 0) || (drwalPosition == 250 && branchX > 0)
                                    if isSameSide {
                                        isGameOver = true
                                        timer?.invalidate()
                                        progress = 0
                                        DispatchQueue.main.async {
                                            self.timer?.invalidate()
                                            self.progress = 0
                                        }
                                        return
                                    }
                                }
                            }
                        }
                        .onEnded { value in
                            if isGameOver {
                                return
                            }
                            let screenWidth = geometry.size.width
                            if value.location.x < screenWidth / 2 {
                                drwalPosition = 0
                            } else {
                                drwalPosition = 250
                            }
                            score += 1
                            for i in 0..<selectedHeights.count {
                                if let currentIndex = branchHeights.firstIndex(of: selectedHeights[i]) {
                                    if currentIndex + 1 < branchHeights.count {
                                        selectedHeights[i] = branchHeights[currentIndex + 1]
                                    } else {
                                        selectedHeights[i] = CGFloat.infinity
                                    }
                                }
                            }
                            selectedHeights = selectedHeights.filter { branchHeights.contains($0) }
                            branchOffsets = branchOffsets.prefix(selectedHeights.count).map { $0 }
                            if selectedHeights.count < 3 {
                                let highestPosition = branchHeights[0]
                                if !selectedHeights.contains(highestPosition) {
                                    selectedHeights.insert(highestPosition, at: 0)
                                    branchOffsets.insert(Bool.random() ? -50 : 50, at: 0)
                                }
                            }
                            if showStartMessage {
                                startProgressBar()
                                showStartMessage = false
                            } else {
                                resetProgressBar()
                            }
                            guard !isPaused else { return }
                        }
                )
                if showStartMessage {
                    Text("Tap left / right to start!")
                        .font(.title)
                        .foregroundColor(.white)
                        .offset(y: 350)
                        .opacity(showStartMessage ? 1 : 0)
                    Text("(5 seconds to move)")
                        .font(.title)
                        .foregroundColor(.white)
                        .offset(y: 380)
                        .opacity(showStartMessage ? 1 : 0)
                }
                VStack(spacing: -10) {
                    Text("Score")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                    Text("\(score)")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .scaleEffect(0.7)
                }.offset(y: -300)
                ProgressBarView(progress: $progress)
                    .frame(width: geometry.size.width, height: 10)
                    .padding(.top, 50)
                if isGameOver {
                    ZStack {
                        Color.black.opacity(0.8)
                            .edgesIgnoringSafeArea(.all)
                        VStack(spacing: 20) {
                            Text("Game Over")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                            Text("Score: \(score)")
                                .font(.title)
                                .foregroundColor(.white)
                            Button(action: resetGame) {
                                Text("Restart")
                                    .font(.title2)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                        .padding()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle())
                    .onTapGesture { }
                    .zIndex(10)
                }
                if isPaused {
                    ZStack {
                        Color.black.opacity(0.8)
                            .edgesIgnoringSafeArea(.all)
                        VStack(spacing: 20) {
                            Text("Paused")
                                .font(.largeTitle)
                                .foregroundColor(.white)
                            HStack(spacing: 20) {
                                Button(action: resetGame) {
                                    Text("Restart")
                                        .font(.title2)
                                        .padding()
                                        .background(Color.blue)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                                Button(action: {
                                    isPaused = false
                                    progress = remainingProgress
                                    showStartMessage = false
                                    if !showStartMessage {
                                        startProgressBar()
                                    }
                                }) {
                                    Text("Continue")
                                        .font(.title2)
                                        .padding()
                                        .background(Color.green)
                                        .foregroundColor(.white)
                                        .cornerRadius(10)
                                }
                            }
                        }
                        .padding()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .contentShape(Rectangle())
                    .onTapGesture { }
                    .zIndex(10)
                }
            }
        }
    }
    private func generateUniqueHeights(from availableHeights: [Int], count: Int) -> [CGFloat] {
        var heights: [Int] = []
        var available = Set(availableHeights)
        while heights.count < count {
            var selected: Int?
            if heights.isEmpty {
                selected = available.randomElement()
                if let selectedIndex = selected {
                    available.remove(selectedIndex)
                    if selectedIndex - 1 >= 0 { available.remove(selectedIndex - 1) }
                    if selectedIndex + 1 < branchHeights.count { available.remove(selectedIndex + 1) }
                    heights.append(selectedIndex)
                }
            }
            if heights.count == 1 {
                selected = available.randomElement()
                if let selectedIndex = selected {
                    available.remove(selectedIndex)
                    if selectedIndex - 1 >= 0 { available.remove(selectedIndex - 1) }
                    if selectedIndex + 1 < branchHeights.count { available.remove(selectedIndex + 1) }
                    heights.append(selectedIndex)
                }
            }
            if heights.count == 2 {
                selected = available.randomElement()
                if let selectedIndex = selected {
                    available.remove(selectedIndex)
                    if selectedIndex - 1 >= 0 { available.remove(selectedIndex - 1) }
                    if selectedIndex + 1 < branchHeights.count { available.remove(selectedIndex + 1) }
                    heights.append(selectedIndex)
                }
            }
        }
        return heights.map { branchHeights[$0] }
    }
    private func startProgressBar() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1/60, repeats: true) { _ in
            if progress > 0 {
                progress -= 1 / 300
            } else {
                self.timer?.invalidate()
                progress = 0
                isGameOver = true
            }
        }
        checkGameOverCondition()
    }
    private func resetProgressBar() {
        progress = 1
        startProgressBar()
    }
    private func resetGame() {
        score = 0
        progress = 1
        remainingProgress = 1
        isGameOver = false
        isPaused = false
        showStartMessage = true
        drwalPosition = 0
        timer?.invalidate()
        let availableHeights = Array(0..<branchHeights.count - 1)
        let numberOfBranches = Int.random(in: 2...3)
        selectedHeights = generateUniqueHeights(from: availableHeights, count: numberOfBranches)
        branchOffsets = selectedHeights.map { _ in Bool.random() ? -50 : 50 }
    }

    private func checkGameOverCondition() {
        if isGameOver { return }
        for i in 0..<selectedHeights.count {
            let branchY = selectedHeights[i]
            let branchX = branchOffsets[i]
            if branchY == branchHeights[6] {
                let isSameSide = (drwalPosition == 0 && branchX < 0) || (drwalPosition == 250 && branchX > 0)
                if isSameSide {
                    isGameOver = true
                    timer?.invalidate()
                    progress = 0
                    DispatchQueue.main.async {
                        self.timer?.invalidate()
                        self.progress = 0
                    }
                    return
                }
            }
        }
    }
}