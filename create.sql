CREATE TABLE correspondence (
    track_number VARCHAR(20) PRIMARY KEY,
    mail_type_code INT NOT NULL,
    weight NUMERIC(10, 2) NOT NULL,
    length NUMERIC(10, 2) NOT NULL,
    width NUMERIC(10, 2) NOT NULL,
    height NUMERIC(10, 2) NOT NULL,
    sender_code INT NOT NULL,
    stamps_amount NUMERIC(10, 2) NOT NULL
);

CREATE TABLE mail_reception (
    reception_id SERIAL PRIMARY KEY,
    post_office_code INT NOT NULL,
    track_number VARCHAR(20) NOT NULL,
    reception_datetime TIMESTAMP NOT NULL,
    declared_value NUMERIC(10, 2),
    total_cost NUMERIC(10, 2) NOT NULL,
    is_paid BOOLEAN NOT NULL,
    dispatch_datetime TIMESTAMP,
    FOREIGN KEY (track_number) REFERENCES correspondence(track_number)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
