#include <cassert>
#include <iostream>

#include "student_validation.hpp"

int main() {
    assert(is_blank(""));
    assert(is_blank(" \t\r\n"));
    assert(!is_blank("Computer Engineering"));

    assert(is_valid_email("lina@example.com"));
    assert(!is_valid_email("lina.example.com"));
    assert(!is_valid_email("@example.com"));
    assert(!is_valid_email("lina@"));
    assert(!is_valid_email("lina@@example.com"));
    assert(!is_valid_email("lina martin@example.com"));

    std::cout << "9 validation tests passed.\n";
}
