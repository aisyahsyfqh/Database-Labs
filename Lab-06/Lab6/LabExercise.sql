CREATE TABLE organiser (
    organiser_id    INT         NOT NULL,
    name            VARCHAR(100) NOT NULL,
    address         VARCHAR(150),
    postcode        VARCHAR(10),
    state           VARCHAR(50),
    contact_person  VARCHAR(100),
    contact_number  VARCHAR(20),
    email           VARCHAR(100),

    PRIMARY KEY (organiser_id)
);

CREATE TABLE venue (
    venue_id        INT NOT NULL,
    venue_name      VARCHAR(100) NOT NULL,
    street          VARCHAR(150),
    city            VARCHAR(100),
    state           VARCHAR(50),
    postcode        VARCHAR(10),

    PRIMARY KEY (venue_id)
);

CREATE TABLE conference (
    conference_id   VARCHAR(20) NOT NULL,
    name            VARCHAR(150) NOT NULL,
    conference_date DATE,
    year            INT,
    theme           VARCHAR(150),
    organiser_id    INT NOT NULL,
    venue_id        INT NOT NULL,

    PRIMARY KEY (conference_id),

    CONSTRAINT fk_conf_org
        FOREIGN KEY (organiser_id)
        REFERENCES organiser(organiser_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,

    CONSTRAINT fk_conf_venue
        FOREIGN KEY (venue_id)
        REFERENCES venue(venue_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE session (
    session_id      INT NOT NULL AUTO_INCREMENT,
    conference_id   VARCHAR(20) NOT NULL,
    session_title   VARCHAR(150),
    speaker         VARCHAR(100),
    time_start      TIME,
    time_end        TIME,

    PRIMARY KEY (session_id),

    CONSTRAINT fk_session_conf
        FOREIGN KEY (conference_id)
        REFERENCES conference(conference_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE participant (
    participant_id  INT NOT NULL AUTO_INCREMENT,
    name            VARCHAR(100) NOT NULL,
    designation     VARCHAR(50) NOT NULL,
    company         VARCHAR(100),
    fees            DECIMAL(10,2),
    conference_id   VARCHAR(20) NOT NULL,

    PRIMARY KEY (participant_id),

    CONSTRAINT fk_part_conf
        FOREIGN KEY (conference_id)
        REFERENCES conference(conference_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

DELIMITER $$

CREATE TRIGGER trg_set_fees_before_insert
BEFORE INSERT ON participant
FOR EACH ROW
BEGIN
    IF LOWER(NEW.designation) = 'professional' THEN
        SET NEW.fees = 3000.00;
    ELSEIF LOWER(NEW.designation) = 'educator' THEN
        SET NEW.fees = 2500.00;
    ELSEIF LOWER(NEW.designation) = 'postgraduate' THEN
        SET NEW.fees = 2000.00;
    ELSE
        SET NEW.fees = 0.00;
    END IF;
END $$

DELIMITER ;

INSERT INTO organiser (organiser_id, name, address, postcode, state, contact_person, contact_number, email)
VALUES
(100, 'ABC Research Corp', 'No.1 Research Ave', '50000', 'Kuala Lumpur', 'Dr. Ahmad', '0123456789', 'info@abcresearch.com'),
(101, 'Partner Research Ltd', '22 Science Park', '11000', 'Penang', 'Ms. Lim', '042233445', 'contact@partner1.com'),
(102, 'Collaborative Research Sdn Bhd', '88 Innovation St', '07000', 'Langkawi', 'Mr. Tan', '043344556', 'hello@collab.com');

INSERT INTO venue (venue_id, venue_name, street, city, state, postcode)
VALUES
(1, 'KL Convention Centre', 'Jalan Sultan Ismail', 'Kuala Lumpur', 'Kuala Lumpur', '50088'),
(2, 'Langkawi Intl Convention Centre', 'Pantai Cenang', 'Langkawi', 'Kedah', '07000'),
(3, 'Penang International Hall', 'Gurney Drive', 'Penang', 'Penang', '10250'),
(4, 'East Coast Conference Hall', 'Kuala Terengganu Road', 'Kuala Terengganu', 'Terengganu', '21000'),
(5, 'Metro City Venue', 'Central Ave', 'Kuala Lumpur', 'Kuala Lumpur', '50100');

INSERT INTO conference (conference_id, name, conference_date, year, theme, organiser_id, venue_id)
VALUES
('DSC2010', 'Data Science Conference 2010', '2010-06-15', 2010, 'Big Data & Analytics', 100, 1),
('IOTC2016', 'IoT Conference 2016', '2016-09-20', 2016, 'Internet of Things', 101, 2),
('CONF2003', 'Conference 2003', '2003-11-10', 2003, 'Early Research', 100, 1),
('CONF2015', 'Conference 2015', '2015-05-05', 2015, 'Innovations 2015', 100, 1),
('CONF2008', 'Conference 2008', '2008-04-20', 2008, 'Research Frontiers', 102, 3);

INSERT INTO session (conference_id, session_title)
VALUES
('DSC2010','Machine Learning'),
('DSC2010','Data Visualization'),
('IOTC2016','Sensor Networks'),
('CONF2003','Keynote'),
('CONF2015','Innovation in Research');

INSERT INTO participant (name, designation, company, conference_id)
VALUES
('Aisyah Ahmad','Professional','TechCorp','DSC2010'),
('Badrul Hassan','Educator','Uni Malaya','DSC2010'),
('Carmen Lee','Postgraduate','Uni Sains','IOTC2016'),
('Daniel Ong','Professional','ResearchX','CONF2003'),
('Ezra Tan','Educator','HighSchool','CONF2015');

SELECT o.name AS organiser_name, c.conference_id, COUNT(p.participant_id) AS num_participants
FROM organiser o
JOIN conference c ON o.organiser_id = c.organiser_id
LEFT JOIN participant p ON c.conference_id = p.conference_id
GROUP BY o.name, c.conference_id
ORDER BY o.name ASC;

SELECT p.company, SUM(p.fees) AS total_fees
FROM participant p
JOIN conference c ON p.conference_id = c.conference_id
WHERE c.year IN (2008,2010,2016)
GROUP BY p.company;

SELECT v.venue_name, COUNT(c.conference_id) 
AS no_of_conference, COALESCE(SUM(p.fees),0) AS total_fees
FROM venue v
JOIN conference c ON v.venue_id = c.venue_id
LEFT JOIN participant p ON c.conference_id = p.conference_id
GROUP BY v.venue_name
HAVING COUNT(c.conference_id) > 1;

SELECT c.conference_id, c.name, c.year, COUNT(s.session_id) AS num_sessions
FROM conference c
LEFT JOIN session s ON c.conference_id = s.conference_id
WHERE c.organiser_id = 100 AND c.year IN (2003,2015)
GROUP BY c.conference_id, c.name, c.year;

SELECT c.conference_id, c.name, MAX(p.fees) AS max_fee
FROM conference c
INNER JOIN participant p USING(conference_id)
WHERE c.conference_id IN ('DSC2010','IOTC2016')
GROUP BY c.conference_id, c.name;

SELECT p.participant_id, p.name, COUNT(DISTINCT c.conference_id) AS no_of_frequent
FROM participant p
JOIN conference c ON p.conference_id = c.conference_id
JOIN venue v ON c.venue_id = v.venue_id
WHERE v.city IN ('Kuala Lumpur','Langkawi','Penang')
GROUP BY p.participant_id, p.name
ORDER BY no_of_frequent DESC;




