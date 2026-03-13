from typing import List, Optional
from models import EventTicket

class TicketRepository:
    def __init__(self):
        self._tickets: List[EventTicket] = []
        self._current_id = 1

    def create(self, event_name: str, visitor_name: str, price: float, date: str) -> EventTicket:
        ticket = EventTicket(self._current_id, event_name, visitor_name, price, date)
        self._tickets.append(ticket)
        self._current_id += 1
        return ticket

    def get_all(self, page: int = 1, page_size: int = 10) -> List[EventTicket]:
        start = (page - 1) * page_size
        end = start + page_size
        return self._tickets[start:end]

    def update(self, ticket_id: int, **kwargs) -> bool:
        for ticket in self._tickets:
            if ticket.id == ticket_id:
                for key, value in kwargs.items():
                    if hasattr(ticket, key):
                        setattr(ticket, key, value)
                return True
        return False

    def delete(self, ticket_id: int) -> bool:
        initial_len = len(self._tickets)
        self._tickets = [t for t in self._tickets if t.id != ticket_id]
        return len(self._tickets) < initial_len