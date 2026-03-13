from repository import TicketRepository

def main():
    repo = TicketRepository()
    
    while True:
        print("\n--- СИСТЕМА УПРАВЛІННЯ КВИТКАМИ ---")
        print("1. Додати квиток\n2. Показати всі\n3. Оновити квиток\n4. Видалити квиток\n0. Вихід")
        choice = input("Ваш вибір: ")

        if choice == '1':
            e_name = input("Назва події: ")
            v_name = input("Ім'я відвідувача: ")
            price = float(input("Ціна: "))
            date = input("Дата (РРРР-ММ-ДД): ")
            repo.create(e_name, v_name, price, date)
        
        elif choice == '2':
            page = int(input("Номер сторінки: ") or 1)
            tickets = repo.get_all(page=page, page_size=5)
            if not tickets:
                print("--- На цій сторінці немає записів або список порожній ---")
            else:
              for t in tickets:
                print(f"ID: {t.id} | {t.event_name} | {t.visitor_name} | {t.price} UAH | {t.date}")

        elif choice == '3':
            try:
                tid = int(input("Введіть ID квитка для оновлення: "))
                
                ticket_exists = any(t.id == tid for t in repo.get_all(page=1, page_size=1000))
                
                if not ticket_exists:
                    print("Квиток з таким ID не знайдено.")
                else:
                    new_v_name = input("Нове ім'я (Enter, щоб не змінювати): ")
                    new_price_str = input("Нова ціна (Enter, щоб не змінювати): ")

                    update_data = {}
                    if new_v_name:
                        update_data['visitor_name'] = new_v_name
                    if new_price_str:
                        update_data['price'] = float(new_price_str)

                    if update_data:
                        repo.update(tid, **update_data)
                        print("Дані оновлено!")
                    else:
                        print("Змін не введено.")
            except ValueError:
                print("Помилка: введіть коректне число.")

        elif choice == '4':
            try:
                tid = int(input("Введіть ID для видалення: "))
    
                ticket_exists = any(t.id == tid for t in repo.get_all(page=1, page_size=1000))
                
                if not ticket_exists:
                    print(f"Помилка: Квитка з ID {tid} не існує.")
                else:
                    if repo.delete(tid):
                        print(f"Квиток з ID {tid} успішно видалено.")
                    else:
                        print("Сталася непередбачувана помилка при видаленні.")
            except ValueError:
                print("Помилка: введіть коректне числове значення ID.")

        elif choice == '0':
            break

if __name__ == "__main__":
    main()