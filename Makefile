.RECIPEPREFIX := >
CXXFLAGS ?= -std=c++17 -Wall -Wextra -O2
LDLIBS += -lpqxx -lpq

sis: src/main.cpp src/student_validation.hpp
>$(CXX) $(CPPFLAGS) $(CXXFLAGS) $< $(LDFLAGS) $(LDLIBS) -o $@

.PHONY: clean
clean:
>rm -f sis 
