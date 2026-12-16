CREATE DATABASE EventEaseDB;

USE EventEaseDB;

CREATE TABLE Venue
(
	VenueId INT IDENTITY(1,1) PRIMARY KEY,
    VenueName NVARCHAR(150) NOT NULL,
    Location NVARCHAR(250) NOT NULL, 
    Capacity INT NOT NULL,
    ImageUrl NVARCHAR(500) NULL,
    
    CONSTRAINT CK_Venue_Capacity
		CHECK (Capacity > 0)
);

CREATE TABLE Event
( 
	EventId INT IDENTITY(1,1) PRIMARY KEY,
    EventName NVARCHAR(150) NOT NULL, 
    EventDate DATETIME NOT NULL,
    Description NVARCHAR(1000) NULL,
);

CREATE TABLE Booking
(
	BookingId INT IDENTITY(1,1) PRIMARY KEY,
    EventId INT NOT NULL,
    VenueId INT NOT NULL,
    
    BookingDate DATETIME NOT NULL
		DEFAULT GETDATE(),
        
    StartDateTime DATETIME NOT NULL, 
    EndDateTime DATETIME NOT NULL,
    
    Status NVARCHAR(30) NOT NULL
		DEFAULT 'Pending', 
        
    CONSTRAINT FK_Booking_Event
		FOREIGN KEY (EventId)
        REFERENCES Event(EventId),
        
	CONSTRAINT FK_Booking_Venue
		FOREIGN KEY (VenueId)
        REFERENCES Venue(VenueId),
        
    CONSTRAINT CK_Booking_Dates
		CHECK (EndDateTime > StartDateTime),
        
    CONSTRAINT CK_Booking_Status
		CHECK (Status IN ('Pending', 'Confirmed', 'Cancelled'))
); 

INSERT INTO VENUE
		(VenueName, Location, Capacity, ImageURL)
VALUES
	('Grand Ballroom',
    'Johannesburg',
    500,
    'https://images.unsplash.com/photo-1519167758481-83f550bb49b3'),
    
    ('Rose Gardan Hall',
    'Pretoria',
    250,
    'https://images.unsplash.com/photo-1507504031003-b417219a0fde'),
    
    ('City Conference Centre',
    'Cape Town',
    800,
    'https://images.unsplash.com/photo-1505373877841-8d25f7d46678');
    
    INSERT INTO EVENT
		(EventName, EventDate, Description)
    VALUES
		('Annual Business Conference',
        '2026-09-15',
        'Annual conference for business professionals'),
        
        ('Wedding Reception', 
        '2026-11-20',
        'Technology exhibition and networking event');
        
     INSERT INTO Booking
		(EventId, VenueId, BookingDate, StartDateTime, EndDateTime, Status)
     VALUES
		(1, 1, GETDATE(),
        '2026-09-15 09:00',
        '2026-09-15 17:00',
        'Confirmed'),
        
        (2, 2, GETDATE(),
        '2026-10-10 14:00',
        '2026-10-10 23:00',
        'Pending');
