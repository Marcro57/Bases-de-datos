CREATE TABLE CLIENT (
    client_id       int             not null,
    first_name      varchar(100)    not null,
    last_name       varchar(100)    not null,
    reg_date        date            not null,
    email           varchar(100)    not null    unique,
    phone           varchar(20)    not null,
    primary key (client_id)
);

CREATE TABLE EQUIPMENT (
    equipment_id    int             not null,
    name            varchar(100)    not null,
    brand           varchar(100)    not null,
    category        varchar(20)    not null,
    availability    boolean default true    not null,
    quantity        int             not null,
    constraint CH_quantity check (quantity > 0),
    constraint CH_category check (category IN ('Free Weight','Cardio','Strength')),
    primary key (equipment_id)
);

CREATE TABLE RENT (
    rent_id         int             not null,
    client_id       int             not null,
    equipment_id    int             not null,
    start_date      date            not null,
    end_date        date,
    primary key (rent_id),
    foreign key (client_id) references CLIENT (client_id),
    foreign key (equipment_id) references EQUIPMENT (equipment_id)
);