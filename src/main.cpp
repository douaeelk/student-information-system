#include <iostream>
#include <pqxx/pqxx>
#include <string> 

   int main(int argc, char* argv[]) {
       std::cout << "Student Information System\n";
       
       try {
            pqxx::connection db("connect_timeout=5");
            pqxx::work tx(db);
            
            if (argc == 1) {
               tx.exec("SELECT 1;");
            } else {
                if (argc !=7 || std::string(argv[1]) != "add") {
                    std::cerr << "USAGE: sis add ID NAME SURNAME DEPARTMENT EMAIL\n";
                    return 1;
                }
                tx.exec_params(
                    "INSERT INTO students (id, name, surname, department, email) "
                    "VALUES ($1, $2, $3, $4, $5)",
                    argv[2], argv[3], argv[4], argv[5], argv[6]
                );
}
            tx.commit();

            std::cout << "Database connected successfully!\n";
            return 0;
         } catch (const std::exception& e) {
            std::cerr << e.what() << "\n";
            return 1;
         }
}
