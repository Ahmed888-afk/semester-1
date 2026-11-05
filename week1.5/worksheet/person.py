# Worksheet 1.5: Person class

from datetime import date

class Person:
    """
    A Person, with a name and a date of birth.
    """

    def __init__(self, name, birth):
        """
        Creates a Person, given a name and a date of birth.
        """
        if not isinstance(name, str):
            raise TypeError("name must be a string")
        if name == "":
            raise ValueError("name cannot be empty")
        if not isinstance(birth, date):
            raise TypeError("birth must be a date object")
        self.name = name
        self.birth = birth

    def initials(self):
        """
        Returns the uppercased initials of each part of this person's name.
        """
        return "".join(part[0].upper() for part in self.name.split())

    def is_birthday(self):
        """
        Returns True if today is this person's birthday, False otherwise.
        """
        today = date.today()
        return (self.birth.month, self.birth.day) == (today.month, today.day)