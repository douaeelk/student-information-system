#pragma once

#include <string_view>

inline bool is_blank(std::string_view value) {
    return value.find_first_not_of(" \t\r\n") == std::string_view::npos;
}

inline bool is_valid_email(std::string_view email) {
    const auto at = email.find('@');
    return at != std::string_view::npos &&
           at > 0 &&
           at + 1 < email.size() &&
           email.find('@', at + 1) == std::string_view::npos &&
           email.find_first_of(" \t\r\n") == std::string_view::npos;
}
