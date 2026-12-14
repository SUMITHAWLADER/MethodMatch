create DATABASE methodmatch;

use methodmatch;

CREATE TABLE methods (
    method_id INT AUTO_INCREMENT PRIMARY KEY,

    method_name VARCHAR(150) NOT NULL,

    method_type ENUM(
        'research_based',
        'practical_heuristic',
        'philosophical',
        'creator_framework'
    ) NOT NULL,

    originator VARCHAR(100),

    evidence_level ENUM(
        'strong',
        'moderate',
        'limited',
        'anecdotal',
        'not_assessed'
    ) not null DEFAULT 'not_assessed',

    core_idea TEXT NOT NULL,

    practical_application TEXT NOT NULL,

    real_life_example TEXT NOT NULL,

    internal_caution TEXT NULL
);

create table problem_tags(
  tag_id int AUTO_INCREMENT primary key,
  tag_name varchar(100) not null unique
);

CREATE TABLE method_steps (
    step_id INT AUTO_INCREMENT PRIMARY KEY,

    method_id INT NOT NULL,

    step_number INT NOT NULL,

    instruction TEXT NOT NULL,

    UNIQUE (method_id, step_number),

    FOREIGN KEY (method_id)
        REFERENCES methods(method_id)
);

CREATE TABLE sources (
    source_id INT AUTO_INCREMENT PRIMARY KEY,
    source_url VARCHAR(2048) NOT NULL
);

CREATE TABLE method_sources (
    method_id INT NOT NULL,
    source_id INT NOT NULL,

    PRIMARY KEY (method_id, source_id),

    FOREIGN KEY (method_id)
        REFERENCES methods(method_id),

    FOREIGN KEY (source_id)
        REFERENCES sources(source_id)
);


CREATE TABLE method_problem_tags (
    method_id INT NOT NULL,

    tag_id INT NOT NULL,

    PRIMARY KEY (method_id, tag_id),

    FOREIGN KEY (method_id)
        REFERENCES methods(method_id),

    FOREIGN KEY (tag_id)
        REFERENCES problem_tags(tag_id)
);


CREATE TABLE recommendation_history (

    history_id INT AUTO_INCREMENT PRIMARY KEY,

    request_id VARCHAR(100) NOT NULL,

    method_id INT NOT NULL,

    feedback ENUM(
        'pending',
        'satisfied',
        'not_satisfied'
    ) not null DEFAULT 'pending',

    UNIQUE (request_id, method_id),

    FOREIGN KEY (method_id)
        REFERENCES methods(method_id)
);
