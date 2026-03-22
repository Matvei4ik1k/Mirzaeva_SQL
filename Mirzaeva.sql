create database Mirzaeva;
use Mirzaeva;

CREATE TABLE Clients (
    ClientID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(15),
    Email NVARCHAR(100),
    [Address] NVARCHAR(255)
);
GO

INSERT INTO Clients (FirstName, LastName, Phone, Email, [Address]) VALUES
('Анна', 'Иванова', '+79123456789', 'anna@example.com', 'Москва, ул. Ленина, 15'),
('Сергей', 'Петров', '+79234567890', 'sergey@example.com', 'Санкт-Петербург, Невский пр., 5'),
('Елена', 'Сидорова', '+79345678901', 'elena@example.com', 'Казань, ул. Баумана, 22'),
('Дмитрий', 'Кузнецов', '+79456789012', 'dmitry@example.com', 'Новосибирск, ул. Ленина, 100'),
('Ольга', 'Морозова', '+79567890123', 'olga@example.com', 'Екатеринбург, ул. Мира, 33'),
('Алексей', 'Смирнов', '+79678901234', 'alex@example.com', 'Самара, ул. Кирова, 45'),
('Наталья', 'Федорова', '+79789012345', 'natalya@example.com', 'Челябинск, ул. Свободы, 12'),
('Игорь', 'Волков', '+79890123456', 'igor@example.com', 'Ростов-на-Дону, ул. Пушкина, 7'),
('Мария', 'Алексеева', '+79901234567', 'maria@example.com', 'Уфа, ул. Ленина, 88'),
('Владимир', 'Белов', '+79012345678', 'vlad@example.com', 'Краснодар, ул. Гоголя, 17');
GO

CREATE TABLE [Events] (
    EventID INT PRIMARY KEY IDENTITY(1,1),
    ClientID INT FOREIGN KEY REFERENCES Clients(ClientID),
    EventName NVARCHAR(100) NOT NULL,
    EventDate DATE NOT NULL,
    [Location] NVARCHAR(255),
    Budget DECIMAL(10,2),
    [Status] NVARCHAR(20) DEFAULT 'Planned'
);
GO

INSERT INTO [Events] (ClientID, EventName, EventDate, [Location], Budget, [Status]) VALUES
(1, 'День рождения Анны', '2026-05-15', 'Москва, ресторан "Лотос"', 50000.00, 'Planned'),
(2, 'Свадьба Сергея и Ольги', '2026-06-20', 'СПб, Дворец бракосочетаний', 120000.00, 'Confirmed'),
(3, 'Корпоратив Елены', '2026-04-10', 'Казань, отель "Кремль"', 35000.00, 'Planned'),
(4, 'Юбилей Дмитрия', '2026-07-05', 'Новосибирск, банкетный зал "Версаль"', 45000.00, 'Confirmed'),
(5, 'Детский праздник Ольги', '2026-08-12', 'Екатеринбург, парк "Город мастеров"', 20000.00, 'Planned'),
(6, 'Выпускной Алексея', '2026-06-25', 'Самара, клуб "Мечта"', 30000.00, 'Confirmed'),
(7, 'Свадебный вечер Натальи', '2026-09-01', 'Челябинск, ресторан "Белый лебедь"', 80000.00, 'Planned'),
(8, 'Новогодний корпоратив Игоря', '2026-12-20', 'Ростов-на-Дону, отель "Премьер"', 60000.00, 'Planned'),
(9, 'День рождения Марии', '2026-03-30', 'Уфа, кафе "Счастье"', 25000.00, 'Confirmed'),
(10, 'Юбилей Владимира', '2026-11-15', 'Краснодар, банкетный зал "Золотой век"', 55000.00, 'Planned');
GO

CREATE TABLE [Services] (
    ServiceID INT PRIMARY KEY IDENTITY(1,1),
    ServiceName NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
GO

INSERT INTO [Services] (ServiceName, Price) VALUES
('Оформление зала', 15000.00),
('Фотосъемка', 10000.00),
('Видеосъемка', 12000.00),
('Ведущий', 8000.00),
('Музыканты', 20000.00),
('Кейтеринг', 25000.00),
('Аниматоры', 7000.00),
('Транспорт', 5000.00),
('Цветы и декор', 9000.00),
('Пиротехника', 18000.00);
GO

CREATE TABLE EventServices (
    EventID INT FOREIGN KEY REFERENCES [Events](EventID),
    ServiceID INT FOREIGN KEY REFERENCES [Services](ServiceID),
    Quantity INT DEFAULT 1,
    PRIMARY KEY (EventID, ServiceID)
);
GO

INSERT INTO EventServices (EventID, ServiceID, Quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 1, 1),
(2, 3, 1),
(2, 4, 1),
(3, 5, 1),
(3, 6, 1),
(4, 7, 2),
(5, 8, 1),
(6, 9, 1);
GO

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Position NVARCHAR(50),
    Phone NVARCHAR(15),
    Email NVARCHAR(100)
);
GO

INSERT INTO Employees (FirstName, LastName, Position, Phone, Email) VALUES
('Андрей', 'Козлов', 'Менеджер по мероприятиям', '+79112223344', 'andrey@party.com'),
('Татьяна', 'Лебедева', 'Дизайнер оформления', '+79223334455', 'tanya@party.com'),
('Роман', 'Соколов', 'Видеограф', '+79334445566', 'roman@party.com'),
('Екатерина', 'Васильева', 'Фотограф', '+79445556677', 'katya@party.com'),
('Михаил', 'Петров', 'Ведущий', '+79556667788', 'misha@party.com'),
('Оксана', 'Иванова', 'Аниматор', '+79667778899', 'oksana@party.com'),
('Денис', 'Смирнов', 'Кейтеринг-менеджер', '+79778889900', 'denis@party.com'),
('Алина', 'Федорова', 'Логист', '+79889990011', 'alina@party.com'),
('Павел', 'Морозов', 'Музыкант', '+79990001122', 'pavel@party.com'),
('Нина', 'Белова', 'Организатор', '+79001112233', 'nina@party.com');
GO

CREATE TABLE EventAssignments (
    EventID INT FOREIGN KEY REFERENCES Events(EventID),
    EmployeeID INT FOREIGN KEY REFERENCES Employees(EmployeeID),
    [Role] NVARCHAR(50),
    PRIMARY KEY (EventID, EmployeeID)
);
GO

INSERT INTO EventAssignments (EventID, EmployeeID, [Role]) VALUES
(1, 1, 'Главный менеджер'),
(1, 2, 'Дизайнер'),
(2, 1, 'Главный менеджер'),
(2, 3, 'Видеограф'),
(2, 4, 'Фотограф'),
(3, 5, 'Ведущий'),
(4, 6, 'Аниматор'),
(5, 7, 'Кейтеринг'),
(6, 8, 'Логист'),
(7, 9, 'Музыкант');
GO

CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    [Login] NVARCHAR(100) NOT NULL UNIQUE,
    [Password] NVARCHAR(255) NOT NULL,   -- в реальном проекте хранить хэш пароля
    ClientID INT NULL,
    EmployeeID INT NULL,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
GO