from dataclasses import dataclass
from typing import Optional

@dataclass
class EventTicket:
    id: int
    event_name: str
    visitor_name: str
    price: float
    date: str 