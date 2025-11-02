//
//  JewelryMarketView.swift
//  JewelryMarket
//
//  Market product detail view
//

import SwiftUI

struct JewelryMarketView: View {
    let specification: MarketSpecification
    private let verticalSpacing: CGFloat = 8

    init(specification: MarketSpecification) {
        self.specification = specification
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                // Image Section with Pagination
                ZStack(alignment: .top) {
                    actionButtonsView
                        .frame(maxWidth: .infinity, alignment: .trailing)

                    imageSectionView
                }

                Spacer()
                    .frame(height: verticalSpacing)

                paginationDots

                // Category Buttons
                categoryButtonsView

                Spacer()
                    .frame(height: verticalSpacing)

                // Title Section
                titleSectionView
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()
                    .frame(height: verticalSpacing)

                // Description
                descriptionView
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()
                    .frame(height: 16)

                // Informer Section
                informerView

                Spacer()
                    .frame(height: 16)

                // Item Options Title
                itemOptionsTitleView

                Spacer()
                    .frame(height: verticalSpacing)

                // Item Options Buttons
                itemOptionsButtonsView
            }
        }
        .padding(.horizontal, 12)
        .background(Color(hex: specification.styles.backgroundColor)!)
    }
    
    // MARK: - Action Buttons
    
    private var actionButtonsView: some View {
        HStack(spacing: specification.styles.actionButtons.spacing) {
            ForEach(specification.actionButtons.indices, id: \.self) { index in
                Button(action: {}) {
                    Image.fromIconName(specification.actionButtons[index].systemIcon)
                        .font(.system(size: specification.styles.actionButtons.iconSize))
                        .foregroundColor(Color(hex: specification.styles.actionButtons.tintColor)!)
                        .frame(width: specification.styles.actionButtons.iconSize * 2, height: specification.styles.actionButtons.iconSize * 2)
                        .background(Color(hex: specification.styles.actionButtons.backgroundColor)!)
                        .clipShape(Circle())
                }
            }
        }
    }
    
    // MARK: - Image Section
    
    private var imageSectionView: some View {
        ZStack(alignment: .bottom) {
            Image(specification.imageSection.imageResourceName)
                .resizable()
                .scaledToFit()
        }
        .frame(height: specification.styles.imageSection.imageHeight)
    }

    // MARK: - Pagination Dots

    private var paginationDots: some View {

        // Pagination Dots (Overlay)
        HStack(spacing: specification.styles.imageSection.pagination.spacing) {
            ForEach(0..<specification.imageSection.totalPages, id: \.self) { index in
                Circle()
                    .fill(Color(hex: specification.styles.imageSection.pagination.dotColor)!)
                    .frame(
                        width: index == specification.imageSection.activePage ? specification.styles.imageSection.pagination.activeDotSize : specification.styles.imageSection.pagination.inactiveDotSize,
                        height: index == specification.imageSection.activePage ? specification.styles.imageSection.pagination.activeDotSize : specification.styles.imageSection.pagination.inactiveDotSize
                    )
                    .opacity(index == specification.imageSection.activePage ? 1.0 : specification.styles.imageSection.pagination.inactiveOpacity)
            }
        }
        .padding(.bottom, 16)
    }

    // MARK: - Category Buttons
    
    private var categoryButtonsView: some View {
        HStack(spacing: specification.styles.categoryButtons.spacing) {
            ForEach(specification.categories, id: \.self) { category in
                Text(category)
                    .font(.system(size: specification.styles.categoryButtons.fontSize, weight: Font.fontWeight(from: specification.styles.categoryButtons.fontWeight)))
                    .foregroundColor(Color(hex: specification.styles.categoryButtons.tintColor)!)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color(hex: specification.styles.categoryButtons.backgroundColor)!)
                    .cornerRadius(specification.styles.categoryButtons.cornerRadius)
            }
            Spacer()
        }
    }
    
    // MARK: - Title Section
    
    private var titleSectionView: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(specification.title.firstLine)
                .font(.system(size: specification.styles.title.firstLineFontSize, weight: Font.fontWeight(from: specification.styles.title.firstLineFontWeight)))
                .foregroundColor(Color(hex: specification.styles.title.firstLineColor)!)

            Text(specification.title.secondLine)
                .font(.system(size: specification.styles.title.secondLineFontSize, weight: Font.fontWeight(from: specification.styles.title.secondLineFontWeight)))
                .foregroundColor(Color(hex: specification.styles.title.secondLineColor)!)
        }
    }
    
    // MARK: - Description
    
    private var descriptionView: some View {
        Text(specification.description)
            .font(.system(size: specification.styles.description.fontSize, weight: Font.fontWeight(from: specification.styles.description.fontWeight)))
            .foregroundColor(Color(hex: specification.styles.description.textColor)!)
    }
    
    // MARK: - Informer Section
    
    private var informerView: some View {
        HStack(spacing: 18) {
            Image.fromIconName(specification.informer.systemLeftIcon)
                .font(.system(size: 20))
                .foregroundColor(Color(hex: specification.styles.informerSection.tintColor)!)

            Text(specification.informer.text)
                .font(.system(size: specification.styles.informerSection.fontSize, weight: Font.fontWeight(from: specification.styles.informerSection.fontWeight)))
                .foregroundColor(Color(hex: specification.styles.informerSection.tintColor)!)

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .background(Color(hex: specification.styles.informerSection.backgroundColor)!)
        .cornerRadius(specification.styles.informerSection.cornerRadius)
    }
    
    // MARK: - Item Options Section
    
    private var itemOptionsTitleView: some View {
        Text(specification.itemOptions.title)
            .font(.system(size: specification.styles.itemOptionsSection.titleSection.fontSize))
            .foregroundColor(Color(hex: specification.styles.itemOptionsSection.titleSection.tintColor)!)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(4)
            .background(Color(hex: specification.styles.itemOptionsSection.titleSection.backgroundColor)!)
            .cornerRadius(specification.styles.itemOptionsSection.titleSection.cornerRadius)
    }
    
    private var itemOptionsButtonsView: some View {
        HStack(spacing: specification.styles.itemOptionsSection.buttons.spacing) {
            ForEach(specification.itemOptions.items.indices, id: \.self) { index in
                let item = specification.itemOptions.items[index]
                
                VStack(spacing: 0) {
                    Text(item.title)
                        .font(.system(size: specification.styles.itemOptionsSection.buttons.titleFontSize))
                        .fontWeight(.semibold)
                        .foregroundColor(Color(hex: specification.styles.itemOptionsSection.buttons.titleTextColor)!)

                    Text(item.subtitle)
                        .font(.system(size: specification.styles.itemOptionsSection.buttons.subtitleFontSize))
                        .foregroundColor(Color(hex: specification.styles.itemOptionsSection.buttons.subtitleTextColor)!)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: specification.styles.itemOptionsSection.buttons.cornerRadius)
                        .strokeBorder(
                            Color(
                                hex: item.isSelected
                                    ? specification.styles.itemOptionsSection.buttons.selectedBorderColor
                                    : specification.styles.itemOptionsSection.buttons.unselectedBorderColor
                            )!,
                            lineWidth: item.isSelected
                                ? specification.styles.itemOptionsSection.buttons.selectedBorderWidth
                                : specification.styles.itemOptionsSection.buttons.unselectedBorderWidth
                        )
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - Preview

struct JewelryMarketView_Previews: PreviewProvider {
    static var previews: some View {
        if let specification = loadMarketSpecification() {
            JewelryMarketView(specification: specification)
                .previewDevice(PreviewDevice(rawValue: "iPhone 16 Pro"))
        } else {
            Text("Failed to load specification")
        }
    }
    
    static func loadMarketSpecification() -> MarketSpecification? {
        guard let url = Bundle.main.url(forResource: "market_specification", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let specification = try? JSONDecoder().decode(MarketSpecification.self, from: data) else {
            return nil
        }
        return specification
    }
}

