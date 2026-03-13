import unittest
from repository import TicketRepository

class TestTicketRepo(unittest.TestCase):
    def setUp(self):
        self.repo = TicketRepository()

    def test_create_and_get(self):
        self.repo.create("Concert", "Gleb", 500, "2026-05-01")
        tickets = self.repo.get_all()
        self.assertEqual(len(tickets), 1)
        self.assertEqual(tickets[0].event_name, "Concert")

    def test_delete(self):
        t = self.repo.create("Test", "User", 100, "2026-01-01")
        self.repo.delete(t.id)
        self.assertEqual(len(self.repo.get_all()), 0)

if __name__ == '__main__':
    unittest.main()