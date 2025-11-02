//
//  MarketSpecification.swift
//  JewelryMarket
//
//  Data model for market specification
//

import Foundation

struct MarketSpecification: Codable {
    let id: Int
    let actionButtons: [ActionButton]
    let title: Title
    let description: String
    let categories: [String]
    let imageSection: ImageSection
    let informer: Informer
    let itemOptions: ItemOptions
    let styles: Styles
    
    enum CodingKeys: String, CodingKey {
        case id
        case actionButtons = "action_buttons"
        case title
        case description
        case categories
        case imageSection = "image_section"
        case informer
        case itemOptions = "item_options"
        case styles
    }
    
    struct ActionButton: Codable {
        let systemIcon: String
        
        enum CodingKeys: String, CodingKey {
            case systemIcon = "system_icon"
        }
    }
    
    struct Title: Codable {
        let firstLine: String
        let secondLine: String
        
        enum CodingKeys: String, CodingKey {
            case firstLine = "first_line"
            case secondLine = "second_line"
        }
    }
    
    struct ImageSection: Codable {
        let imageResourceName: String
        let totalPages: Int
        let activePage: Int
        
        enum CodingKeys: String, CodingKey {
            case imageResourceName = "image_resource_name"
            case totalPages = "total_pages"
            case activePage = "active_page"
        }
    }
    
    struct Informer: Codable {
        let systemLeftIcon: String
        let text: String
        
        enum CodingKeys: String, CodingKey {
            case systemLeftIcon = "system_left_icon"
            case text
        }
    }
    
    struct ItemOptions: Codable {
        let title: String
        let items: [ItemOption]
        
        struct ItemOption: Codable {
            let title: String
            let subtitle: String
            let isSelected: Bool
            
            enum CodingKeys: String, CodingKey {
                case title
                case subtitle
                case isSelected = "is_selected"
            }
        }
    }
    
    struct Styles: Codable {
        let backgroundColor: String
        let actionButtons: ActionButtonStyle
        let imageSection: ImageSectionStyle
        let categoryButtons: CategoryButtonStyle
        let title: TitleStyle
        let description: DescriptionStyle
        let informerSection: InformerStyle
        let itemOptionsSection: ItemOptionsStyle
        
        enum CodingKeys: String, CodingKey {
            case backgroundColor = "background_color"
            case actionButtons = "action_buttons"
            case imageSection = "image_section"
            case categoryButtons = "category_buttons"
            case title
            case description
            case informerSection = "informer_section"
            case itemOptionsSection = "item_options_section"
        }
        
        struct ActionButtonStyle: Codable {
            let backgroundColor: String
            let tintColor: String
            let iconSize: CGFloat
            let spacing: CGFloat
            
            enum CodingKeys: String, CodingKey {
                case backgroundColor = "background_color"
                case tintColor = "tint_color"
                case iconSize = "icon_size"
                case spacing
            }
        }
        
        struct ImageSectionStyle: Codable {
            let imageHeight: CGFloat
            let backgroundColor: String
            let pagination: PaginationStyle
            
            enum CodingKeys: String, CodingKey {
                case imageHeight = "image_height"
                case backgroundColor = "background_color"
                case pagination
            }
            
            struct PaginationStyle: Codable {
                let activeDotSize: CGFloat
                let inactiveDotSize: CGFloat
                let dotColor: String
                let inactiveOpacity: Double
                let spacing: CGFloat
                
                enum CodingKeys: String, CodingKey {
                    case activeDotSize = "active_dot_size"
                    case inactiveDotSize = "inactive_dot_size"
                    case dotColor = "dot_color"
                    case inactiveOpacity = "inactive_opacity"
                    case spacing
                }
            }
        }
        
        struct CategoryButtonStyle: Codable {
            let fontSize: CGFloat
            let fontWeight: String
            let backgroundColor: String
            let tintColor: String
            let cornerRadius: CGFloat
            let spacing: CGFloat
            
            enum CodingKeys: String, CodingKey {
                case fontSize = "font_size"
                case fontWeight = "font_weight"
                case backgroundColor = "background_color"
                case tintColor = "tint_color"
                case cornerRadius = "corner_radius"
                case spacing
            }
        }
        
        struct TitleStyle: Codable {
            let firstLineFontSize: CGFloat
            let firstLineFontWeight: String
            let firstLineColor: String
            let secondLineFontSize: CGFloat
            let secondLineFontWeight: String
            let secondLineColor: String
            
            enum CodingKeys: String, CodingKey {
                case firstLineFontSize = "first_line_font_size"
                case firstLineFontWeight = "first_line_font_weight"
                case firstLineColor = "first_line_color"
                case secondLineFontSize = "second_line_font_size"
                case secondLineFontWeight = "second_line_font_weight"
                case secondLineColor = "second_line_color"
            }
        }
        
        struct DescriptionStyle: Codable {
            let fontSize: CGFloat
            let fontWeight: String
            let textColor: String
            
            enum CodingKeys: String, CodingKey {
                case fontSize = "font_size"
                case fontWeight = "font_weight"
                case textColor = "text_color"
            }
        }
        
        struct InformerStyle: Codable {
            let backgroundColor: String
            let tintColor: String
            let fontSize: CGFloat
            let fontWeight: String
            let cornerRadius: CGFloat
            
            enum CodingKeys: String, CodingKey {
                case backgroundColor = "background_color"
                case tintColor = "tint_color"
                case fontSize = "font_size"
                case fontWeight = "font_weight"
                case cornerRadius = "corner_radius"
            }
        }
        
        struct ItemOptionsStyle: Codable {
            let titleSection: TitleSectionStyle
            let buttons: ButtonsStyle
            
            enum CodingKeys: String, CodingKey {
                case titleSection = "title_section"
                case buttons
            }
            
            struct TitleSectionStyle: Codable {
                let backgroundColor: String
                let tintColor: String
                let fontSize: CGFloat
                let cornerRadius: CGFloat
                
                enum CodingKeys: String, CodingKey {
                    case backgroundColor = "background_color"
                    case tintColor = "tint_color"
                    case fontSize = "font_size"
                    case cornerRadius = "corner_radius"
                }
            }
            
            struct ButtonsStyle: Codable {
                let titleFontSize: CGFloat
                let subtitleFontSize: CGFloat
                let titleTextColor: String
                let subtitleTextColor: String
                let selectedBorderColor: String
                let unselectedBorderColor: String
                let selectedBorderWidth: CGFloat
                let unselectedBorderWidth: CGFloat
                let cornerRadius: CGFloat
                let spacing: CGFloat
                
                enum CodingKeys: String, CodingKey {
                    case titleFontSize = "title_font_size"
                    case subtitleFontSize = "subtitle_font_size"
                    case titleTextColor = "title_text_color"
                    case subtitleTextColor = "subtitle_text_color"
                    case selectedBorderColor = "selected_border_color"
                    case unselectedBorderColor = "unselected_border_color"
                    case selectedBorderWidth = "selected_border_width"
                    case unselectedBorderWidth = "unselected_border_width"
                    case cornerRadius = "corner_radius"
                    case spacing
                }
            }
        }
    }
}

