#include <exception>
#include <iostream>
#include <string>

#include <pqxx/pqxx>

int main(int argc, char* argv[]) {
    const std::string command = argc > 1 ? argv[1] : "";

    try {
        pqxx::connection db("connect_timeout=5");
        pqxx::work tx(db);

        if (argc == 1) {
            tx.exec("SELECT 1");
        } else if (command == "add" && argc == 7) {
            tx.exec_params(
                "INSERT INTO students (id, name, surname, department, email) "
                "VALUES ($1, $2, $3, $4, $5)",
                argv[2], argv[3], argv[4], argv[5], argv[6]
            );
        } else if (command == "list" && argc == 2) {
            const auto students = tx.exec(
                "SELECT id, name, surname, department, email FROM students ORDER BY id"
            );
            std::cout << "ID | Name | Surname | Department | Email\n";
            for (const auto& student : students) {
                std::cout << student[0].c_str() << " | "
                          << student[1].c_str() << " | "
                          << student[2].c_str() << " | "
                          << student[3].c_str() << " | "
                          << student[4].c_str() << '\n';
            }
        } else if (command == "update" && argc == 7) {
            const auto result = tx.exec_params(
                "UPDATE students SET name = $2, surname = $3, "
                "department = $4, email = $5 WHERE id = $1",
                argv[2], argv[3], argv[4], argv[5], argv[6]
            );
            if (result.affected_rows() == 0) {
                std::cerr << "Student not found.\n";
                return 1;
            }
        } else if (command == "delete" && argc == 3) {
            const auto result = tx.exec_params(
                "DELETE FROM students WHERE id = $1", argv[2]
            );
            if (result.affected_rows() == 0) {
                std::cerr << "Student not found.\n";
                return 1;
            }
        } else {
            std::cerr << "Usage:\n"
                      << "  sis add ID NAME SURNAME DEPARTMENT EMAIL\n"
                      << "  sis list\n"
                      << "  sis update ID NAME SURNAME DEPARTMENT EMAIL\n"
                      << "  sis delete ID\n";
            return 1;
        }

        tx.commit();

        if (argc == 1) {
            std::cout << "Database connected successfully!\n";
        } else if (command == "add") {
            std::cout << "Student added.\n";
        } else if (command == "update") {
            std::cout << "Student updated.\n";
        } else if (command == "delete") {
            std::cout << "Student deleted.\n";
        }
    } catch (const std::exception& error) {
        std::cerr << error.what() << '\n';
        return 1;
    }

    return 0;
}