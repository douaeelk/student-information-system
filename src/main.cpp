#include <iostream>
#include <pqxx/pqxx> 

   int main() {
       std::cout << "Student Information System\n";
       
       try {
            pqxx::connection db("connect_timeout=5");
            pqxx::work tx(db);
            tx.exec("SELECT 1;");
            tx.commit();

            std::cout << "Database connected successfully!\n";
            return 0;
         } catch (const std::exception& e) {
            std::cerr << e.what() << "\n";
            return 1;
         }
}
