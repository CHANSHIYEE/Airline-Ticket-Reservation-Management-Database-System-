/*==============================================================*/
/* Database name:  Database_flightsystem                        */
/* DBMS name:      Microsoft SQL Server 2017                    */
/* Created on:     4/21/2024 9:49:23 PM                         */
/*==============================================================*/


drop database Database_flightsystem
go

/*==============================================================*/
/* Database: Database_flightsystem                              */
/*==============================================================*/
create database Database_flightsystem
on (
    name= flightsystem,
    filename= 'D:\Program Files\POWERDESIGNER\flightsystem_db',
    size= 8,
    maxsize= 50,
    filegrowth= 10
),
filegroup 2
(
    name= flightsystem2,
    filename= 'D:\Program Files\POWERDESIGNER\flightsystem_db2',
    size= 8,
    maxsize= 10,
    filegrowth= 50
)
go

use Database_flightsystem
go

create rule R_domain_birth as
      @column between '1940/01/01' and 'sysdate'
go

create rule R_domain_class as
      @column in ('FirstCLass','BussinessClass','EconomicClass')
go

create rule R_domain_gate as
      @column in ('A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','<Val29>')
go

create rule R_domain_gender as
      @column in ('F','M')
go

create rule R_domain_luggage as
      @column in ('Y','N')
go

create rule R_domain_overweight as
      @column in ('Y','N')
go

create rule R_luggage_num as
      @column between 1 and 4
go

/*==============================================================*/
/* Domain: domain_birth                                         */
/*==============================================================*/
create type domain_birth
   from datetime
go

execute sp_bindrule R_domain_birth, domain_birth
go

/*==============================================================*/
/* Domain: domain_class                                         */
/*==============================================================*/
create type domain_class
   from char(10)
go

execute sp_bindrule R_domain_class, domain_class
go

/*==============================================================*/
/* Domain: domain_gate                                          */
/*==============================================================*/
create type domain_gate
   from char(10)
go

execute sp_bindrule R_domain_gate, domain_gate
go

/*==============================================================*/
/* Domain: domain_gender                                        */
/*==============================================================*/
create type domain_gender
   from char(10)
go

execute sp_bindrule R_domain_gender, domain_gender
go

/*==============================================================*/
/* Domain: domain_luggage                                       */
/*==============================================================*/
create type domain_luggage
   from char(256)
go

execute sp_bindrule R_domain_luggage, domain_luggage
go

/*==============================================================*/
/* Domain: domain_overweight                                    */
/*==============================================================*/
create type domain_overweight
   from char(10)
go

execute sp_bindrule R_domain_overweight, domain_overweight
go

/*==============================================================*/
/* Domain: luggage_num                                          */
/*==============================================================*/
create type luggage_num
   from int
go

execute sp_bindrule R_luggage_num, luggage_num
go

/*==============================================================*/
/* Table: BoardingPass                                          */
/*==============================================================*/
create table BoardingPass (
   Pname                char(20)             not null,
   Ppassport             char(20)             not null,
   ClassNum             char(11)             not null,
   Account              char(11)             not null,
   BookingRef           char(20)             not null,
   Pas_BookingRef       char(20)             null,
   DepartureTime        datetime             null,
   BoardingTime         datetime             null,
   DepartureCity        char(20)             null,
   ArrivalCity          char(20)             null,
   Class                domain_class         null,
   Seat                 char(10)             null,
   Gate                 domain_gate          null,
   Luggage              domain_luggage       null
)
textimage_on BoardingPass_info
go

alter table BoardingPass
   add constraint PK_BOARDINGPASS primary key (Pname, Ppassport  , ClassNum)
go

/*==============================================================*/
/* Index:    2_FK                                                */
/*==============================================================*/




create nonclustered index    2_FK on BoardingPass (Pas_BookingRef ASC)
go

/*==============================================================*/
/* Index: " ǻ -    _FK"                                            */
/*==============================================================*/




create nonclustered index " ǻ -    _FK" on BoardingPass (Account ASC,
  BookingRef ASC)
go

/*==============================================================*/
/* Table: City                                                  */
/*==============================================================*/
create table City (
   City                 char(20)             not null,
   Cityid               char(20)             null
)
textimage_on city_info
go

alter table City
   add constraint PK_CITY primary key (City)
go

/*==============================================================*/
/* Table: Classes                                               */
/*==============================================================*/
create table Classes (
   ClassesNum           char(11)             not null,
   Account              char(11)             null,
   Fli_FlightNum        char(11)             null,
   FlightNum            char(11)             null,
   DepartureTime        datetime             null,
   ArrivalTime          datetime             null,
   DepartureAirport     char(20)             null,
   ArrivalAirport       char(20)             null,
   FirstClassPrice      float                null,
   FirstClassStock      int                  null,
   BussinessClassPrice  float                null,
   BussinessClassStock  int                  null,
   EconomicClassPrice   float                null,
   EconomicClassStock   int                  null,
   Delay                char(4)              null
)
textimage_on Class_info
go

alter table Classes
   add constraint PK_CLASSES primary key (ClassesNum)
go

/*==============================================================*/
/* Index: "    -   _FK"                                            */
/*==============================================================*/




create nonclustered index "    -   _FK" on Classes (Fli_FlightNum ASC)
go

/*==============================================================*/
/* Index: " û -   _FK"                                            */
/*==============================================================*/




create nonclustered index " û -   _FK" on Classes (Account ASC)
go

/*==============================================================*/
/* Table: Flight                                                */
/*==============================================================*/
create table Flight (
   FlightNum            char(11)             not null,
   Airline              char(15)             null,
   Models               char(20)             null,
   DepartureCity        char(30)             null,
   ArrivalCity          char(30)             null
)
textimage_on Flight_info
go

alter table Flight
   add constraint PK_FLIGHT primary key (FlightNum)
go

/*==============================================================*/
/* Table: Luggage                                               */
/*==============================================================*/
create table Luggage (
   BookingRef           char(20)             not null,
   Account              char(11)             not null,
   Boa_Pname            char(20)             null,
   Boa_Ppassport         char(20)             null,
   ClassNum             char(11)             null,
   LuggageNum           luggage_num          null,
   overweight           domain_overweight    null,
   Pname                char(20)             null,
   Ppassport             char(20)             null,
   overweightnum        char(256)            null
)
textimage_on Luggage_info
go

alter table Luggage
   add constraint PK_LUGGAGE primary key (Account, BookingRef)
go

/*==============================================================*/
/* Index:  Ƿ Υ 泬  _FK                                             */
/*==============================================================*/




create nonclustered index  Ƿ Υ 泬  _FK on Luggage (Boa_Pname ASC,
  Boa_Ppassport   ASC,
  ClassNum ASC)
go

/*==============================================================*/
/* Table: Passenger                                             */
/*==============================================================*/
create table Passenger (
   BookingRef           char(20)             not null,
   OrderDate            timestamp            null,
   Account              char(11)             null,
   Pname                char(20)             null,
   Ppassport             char(20)             null,
   Seat                 char(10)             null,
   Class                domain_class         null,
   Luggage              luggage_num          null,
   ClassNum             char(11)             null
)
go

alter table Passenger
   add constraint PK_PASSENGER primary key (BookingRef)
go

/*==============================================================*/
/* Table: Passenger2                                            */
/*==============================================================*/
create table Passenger2 (
   BookingRef           char(20)             not null,
   Boa_Pname            char(20)             not null,
   Boa_Ppassport         char(20)             not null,
   Boa_ClassNum         char(11)             not null,
   OrderDate            timestamp            null,
   Account              char(11)             null,
   Pname                char(20)             null,
   Ppassport             char(20)             null,
   Seat                 char(10)             null,
   Class                domain_class         null,
   Luggage              luggage_num          null,
   ClassNum             char(11)             null
)
textimage_on Passenger_info
go

alter table Passenger2
   add constraint PK_PASSENGER2 primary key (BookingRef)
go

/*==============================================================*/
/* Index: " ˿ - ǻ   _FK"                                           */
/*==============================================================*/




create nonclustered index " ˿ - ǻ   _FK" on Passenger2 (Boa_Pname ASC,
  Boa_Ppassport   ASC,
  Boa_ClassNum ASC)
go

/*==============================================================*/
/* Table: "User"                                                */
/*==============================================================*/
create table "User" (
   Account              char(11)             not null,
   BookingRef           char(20)             not null,
   Accpwd               char(8)              null,
   Name                 char(20)             null,
   Nation               char(20)             null,
   PassportID           char(20)             null,
   Gender               domain_gender        null,
   Birthday             domain_birth         null,
   Tel                  char(30)             null,
   Email                char(30)             null
)
go

alter table "User"
   add constraint PK_USER primary key (Account)
go

/*==============================================================*/
/* Index: " û - ˿ _FK"                                            */
/*==============================================================*/




create nonclustered index " û - ˿ _FK" on "User" (BookingRef ASC)
go

/*==============================================================*/
/* Table: User2                                                 */
/*==============================================================*/
create table User2 (
   Account              char(11)             not null,
   BookingRef           char(20)             not null,
   Accpwd               char(8)              null,
   Name                 char(20)             null,
   Nation               char(20)             null,
   PassportID           char(20)             null,
   Gender               domain_gender        null,
   Birthday             domain_birth         null,
   Tel                  char(30)             null,
   Email                char(30)             null
)
textimage_on User_info
go

alter table User2
   add constraint PK_USER2 primary key (Account)
go

/*==============================================================*/
/* Index: " û - ˿ 2_FK"                                           */
/*==============================================================*/




create nonclustered index " û - ˿ 2_FK" on User2 (BookingRef ASC)
go

/*==============================================================*/
/* Table: " ˿ -   "                                               */
/*==============================================================*/
create table " ˿ -   " (
   BookingRef           char(20)             not null,
   ClassesNum           char(11)             not null
)
textimage_on flightticket_info
go

alter table " ˿ -   "
   add constraint "PK_ ˿ -   " primary key (BookingRef, ClassesNum)
go

/*==============================================================*/
/* Index: " ˿ -   _FK"                                            */
/*==============================================================*/




create nonclustered index " ˿ -   _FK" on " ˿ -   " (BookingRef ASC)
go

/*==============================================================*/
/* Index: Ԥ  _FK                                                 */
/*==============================================================*/




create nonclustered index Ԥ  _FK on " ˿ -   " (ClassesNum ASC)
go

/*==============================================================*/
/* Table: "   - ǻ   "                                              */
/*==============================================================*/
create table "   - ǻ   " (
   ClassesNum           char(11)             not null,
   Pname                char(20)             not null,
   Ppassport             char(20)             not null,
   ClassNum             char(11)             not null,
   BookingRef           char(20)             not null
)
textimage_on BoardingPassPrinting_info
go

alter table "   - ǻ   "
   add constraint "PK_   - ǻ   " primary key (ClassesNum, Pname, Ppassport  , ClassNum, BookingRef)
go

/*==============================================================*/
/* Index: "   - ǻ   _FK"                                           */
/*==============================================================*/




create nonclustered index "   - ǻ   _FK" on "   - ǻ   " (ClassesNum ASC)
go

/*==============================================================*/
/* Index:    _FK                                                 */
/*==============================================================*/




create nonclustered index    _FK on "   - ǻ   " (Pname ASC,
  Ppassport   ASC,
  ClassNum ASC)
go

/*==============================================================*/
/* Table: "    -    "                                               */
/*==============================================================*/
create table "    -    " (
   FlightNum            char(11)             not null,
   City                 char(20)             not null
)
textimage_on city_info2
go

alter table "    -    "
   add constraint "PK_    -    " primary key (FlightNum, City)
go

/*==============================================================*/
/* Index: "    -    _FK"                                            */
/*==============================================================*/




create nonclustered index "    -    _FK" on "    -    " (FlightNum ASC)
go

/*==============================================================*/
/* Index: "    -    2_FK"                                           */
/*==============================================================*/




create nonclustered index "    -    2_FK" on "    -    " (City ASC)
go

/*==============================================================*/
/* View: flightsystem                                           */
/*==============================================================*/
create view flightsystem as
select DepartureCity  Destination from Flight
go

alter table BoardingPass
   add constraint "FK_BOARDING_ ǻ -    _LUGGAGE" foreign key (Account, BookingRef)
      references Luggage (Account, BookingRef)
go

alter table BoardingPass
   add constraint FK_BOARDING_   2_PASSENGE foreign key (Pas_BookingRef)
      references Passenger2 (BookingRef)
go

alter table Classes
   add constraint "FK_CLASSES_ û -   _USER2" foreign key (Account)
      references User2 (Account)
go

alter table Classes
   add constraint "FK_CLASSES_    -   _FLIGHT" foreign key (Fli_FlightNum)
      references Flight (FlightNum)
go

alter table Luggage
   add constraint FK_LUGGAGE_ Ƿ Υ 泬  _BOARDING foreign key (Boa_Pname, Boa_Ppassport  , ClassNum)
      references BoardingPass (Pname, Ppassport  , ClassNum)
go

alter table Passenger2
   add constraint "FK_PASSENGE_ ˿ - ǻ   _BOARDING" foreign key (Boa_Pname, Boa_Ppassport  , Boa_ClassNum)
      references BoardingPass (Pname, Ppassport  , ClassNum)
go

alter table "User"
   add constraint "FK_USER_ û - ˿ _PASSENGE" foreign key (BookingRef)
      references Passenger (BookingRef)
go

alter table User2
   add constraint "FK_USER2_ û - ˿ 2_PASSENGE" foreign key (BookingRef)
      references Passenger2 (BookingRef)
go

alter table " ˿ -   "
   add constraint "FK_ ˿ -   _ ˿ -   _PASSENGE" foreign key (BookingRef)
      references Passenger2 (BookingRef)
go

alter table " ˿ -   "
   add constraint "FK_ ˿ -   _Ԥ  _CLASSES" foreign key (ClassesNum)
      references Classes (ClassesNum)
go

alter table "   - ǻ   "
   add constraint "FK_   - ǻ   _   - ǻ   _CLASSES" foreign key (ClassesNum)
      references Classes (ClassesNum)
go

alter table "   - ǻ   "
   add constraint "FK_   - ǻ   _   _BOARDING" foreign key (Pname, Ppassport  , ClassNum)
      references BoardingPass (Pname, Ppassport  , ClassNum)
go

alter table "    -    "
   add constraint "FK_    -    _    -    _FLIGHT" foreign key (FlightNum)
      references Flight (FlightNum)
go

alter table "    -    "
   add constraint "FK_    -    _    -    2_CITY" foreign key (City)
      references City (City)
go


create procedure Procedure_1 () as
declare <@var> <type>
begin

end
go