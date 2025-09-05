Use master
Go

Drop Database IF Exists dbMovies
Go 

Create Database dbMovies
Go

Use dbMovies
Go

Create Table Users(
	UserId int primary key NOT NULL,
	FirstName nvarchar(50) NOT NULL,
	LastName nvarchar(50) NOT NULL,
	MobileNumber char(11) NOT NULL,
	[Password] nvarchar(50) NULL,
	RegisterDate datetime NULL,
	IsActive bit NULL Default(1),
)
Go

Insert INTO Users(UserId, FirstName, LastName, MobileNumber, [Password], RegisterDate, IsActive)
			Values(1,N'Ramtin',N'Ebrahimi','091111111','1234',GETDATE(),1),
				  (2,N'Mojtaba',N'Mohammadie','0912222222','1212',GETDATE(),0),
				  (3,N'Sara',N'Amini','0915555555','3221',GETDATE(),0),
				  (4,N'Reza',N'Gholamie','0912002200','2422',GETDATE(),1),
				  (5,N'Amir Ali',N'Sajedie','091100000','1352',GETDATE(),0),
				  (6,N'Amir Mohammad',N'HajiZadeh','0912000000','1423',GETDATE(),1),
				  (7,N'Hosain',N'TaghiZadeh','0912000000','1423',GETDATE(),0),
				  (8,N'Hasan',N'Nasiri','0912000000','1423',GETDATE(),1),
				  (9,N'Ahmad',N'Abdollahi','0912000000','1423',GETDATE(),1),
				  (10,N'Sanaz',N'AmeriFar','0912000000','1423',GETDATE(),0)
Go

Create Table MovieTypes(
	MovieTypeId int primary key NOT NULL,
	MovieTypeTitle nvarchar(50) NOT NULL,
)
Go

Insert INTO MovieTypes 
			Values (1,N'Series'), (2,N'Movie' )
Go

Create Table MovieGenres(
	MovieGenreId int primary key NOT NULL,
	MovieGenreTitle nvarchar(25) NOT NULL,
)
Go

Insert INTO MovieGenres
			Values (1, N'Comedy'), (2, N'Action'), (3, N'Romance'), (4, N'Horror'), (5, N'Science Fiction'),
				   (6, N'Animation'), (7, N'Historical'), (8, N'Drama'), (9, N'Documentary'), (10, N'Social'),
				   (11, N'Crime'), (12, N'War'), (13, N'Family'), (14, N'Fantasy'), (15, N'Adventure')
Go

Create Table Movies(
	MovieId int primary key NOT NULL,
	MovieTitle nvarchar(100) NOT NULL,
	MovieDirector nvarchar(50) NOT NULL,
	MovieWriter nvarchar(50) NOT NULL,
	MovieAgeRange nvarchar(20) NULL,
	MovieYearMade date NOT NULL,
	MovieCountryMade nvarchar(50) NOT NULL,
	MovieImage char(100) NULL,
	MovieGenreId int NOT NULL,
	MovieTypeId int NOT NULL,
	Constraint FK_Movie_MovieGenres Foreign Key(MovieGenreId) References MovieGenres(MovieGenreId),
	Constraint FK_Movie_MovieTypes Foreign Key(MovieTypeId) References MovieTypes(MovieTypeId)
)
Go

Insert INTO Movies([MovieId], [MovieTitle], [MovieDirector], [MovieWriter], [MovieAgeRange], [MovieYearMade], [MovieCountryMade], [MovieImage], [MovieGenreId], [MovieTypeId])
			Values (1, N'DeadPool', N'Tim Miller', N'Paul Wernick', '+18', '2016', 'USA', 'DeadPool.png', 2, 2),			
				   (2, N'The Home', N'James DeMonaco', N'James DeMonaco', '+17', '2025', 'USA', 'TheHome.png', 4, 2),
				   (3, N'Enemigos', N'David Valero', N'Alfonso Amador', '+16', '2025', 'USA', 'Enemigos.png', 8, 1),
				   (4, N'Loving The Lie', N'Jiang Tian Hang', N'Jiang Tian Hang', NULL, '2025', 'China', 'LovingTheLie.png', 3, 1),
				   (5, N'Medusa', N'Said Chamie', N'Said Chamie', '+17', '2025', 'Colombia', 'Medusa.png', 8, 1),
				   (6, N'F1 The Movie', N'joseph kosinski', N'Brad Pitt', '+16', '2025', 'USA', 'F1TheMovie.png', 1, 1),
				   (7, N'Chief Of War', N'jason Momoa', N'Thomas Pa`a Sibbett', '+16', '2025', 'USA', 'ChiefOfWar.png', 7, 2),
				   (8, N'The Rainmaker', N'Francis Ford Coppola', N'Matt Damon', '+16', '2025', 'USA', 'TheRainmaker.png', 11, 1),
				   (9, N'The Winning Try', N'Kim Yo-han', N'Lim Jin-ha', NULL, '2025', 'South Korea', 'TheWinningTry.png', 8, 1),
				   (10,N'King Dom', N'Gowtam Tinnanuri', N'Rukamini Vasanth', '+16', '2024', 'India', 'KingDom.png', 1, 2)
Go

select [MovieTitle], [MovieDirector], [MovieWriter], [MovieAgeRange], [MovieYearMade], [MovieCountryMade], [MovieImage], [MovieGenreTitle], MT.MovieTypeTitle
from Movies M inner join MovieGenres MG 
on M.MovieGenreId=MG.MovieGenreId inner join MovieTypes MT
on M.MovieTypeId=MT.MovieTypeId
Go

Create Table [Views](
	ViewId int primary key NOT NULL,
	MovieId int NOT NULL,
	UserId int NOT NULL,
	Constraint FK_View_MovieId Foreign Key(MovieId) References Movies(MovieId),
	Constraint FK_View_UserId Foreign Key(UserId) References Users(UserId)
)
Go

Insert INTO [Views]
			Values (1, 5, 2), (2, 2, 5), (3, 7, 3), (4, 1, 2), (5, 1, 4), (6, 1, 7),
				   (7, 4, 8), (8, 7, 6), (9, 2, 3), (10, 2, 9), (11, 7, 5), (12, 2, 10),
				   (13, 4, 3), (14, 2, 6), (15, 7, 4), (16, 5, 8), (17, 5, 10), (18, 7, 2),
				   (19, 1, 9), (20, 5, 6), (21, 7, 7), (22, 9, 10)
Go

select [FirstName], [LastName], [MovieTitle]
from Views V inner join Users U
on V.UserId=U.UserId inner join Movies M
on V.MovieId=M.MovieId
Go

---- Query
select MovieId, MovieTitle
from Movies M
Where M.MovieId NOT IN(select MovieId
					   from Views V  )
Go

select M.MovieTitle, COUNT(*) AS ViewCount
from Views V inner join Movies M 
on V.MovieId = M.MovieId
GROUP BY M.MovieTitle
HAVING COUNT(*) >= 2
ORDER BY COUNT(*) DESC
Go

select M.MovieTitle, COUNT(*) AS ViewCount
from Views V inner join Movies M
on V.MovieId = M.MovieId
GROUP BY M.MovieTitle
ORDER BY COUNT(*) DESC
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;
Go

select MG.MovieGenreTitle, COUNT(*) AS ViewCount
from Views V inner join Movies M 
on V.MovieId = M.MovieId inner join MovieGenres MG
on M.MovieGenreId=MG.MovieGenreId
GROUP BY MG.MovieGenreTitle
HAVING COUNT(*) >= 2
ORDER BY COUNT(*) DESC
Go

select MG.MovieGenreTitle, COUNT(*) AS ViewCount
from Views V INNER JOIN Movies M 
on V.MovieId = M.MovieId INNER JOIN MovieGenres MG
on M.MovieGenreId = MG.MovieGenreId
GROUP BY MG.MovieGenreTitle
ORDER BY ViewCount DESC
Go

select [MovieTitle], [MovieDirector], [MovieWriter], [MovieAgeRange], [MovieYearMade], [MovieCountryMade], [MovieImage], [MovieGenreTitle] AS 'Movie Genre', [MovieTypeTitle]
from Movies M inner join MovieGenres MG 
on M.MovieGenreId=MG.MovieGenreId inner join MovieTypes MT
on M.MovieTypeId=MT.MovieTypeId
where [MovieGenreTitle] = N'Comedy' AND [MovieTypeTitle] = N'Series'
Go

Update Users
Set IsActive = 1
where IsActive = 0