CREATE TABLE reference_data.users
(
    id         UUID PRIMARY KEY,
    first_name VARCHAR,
    last_name  VARCHAR,
    username   VARCHAR   NOT NULL,
    auth_id    VARCHAR   NOT NULL,
    auth_iss   VARCHAR   NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_users_auth_iss_auth_id UNIQUE (auth_iss, auth_id)
);

CREATE TABLE reference_data.groups
(
    id          UUID PRIMARY KEY,
    name        VARCHAR(255) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reference_data.permissions
(
    id          UUID PRIMARY KEY,
    name        VARCHAR(255) NOT NULL UNIQUE,
    description VARCHAR(255),
    can_read    BOOLEAN      NOT NULL DEFAULT FALSE,
    can_write   BOOLEAN      NOT NULL DEFAULT FALSE,
    is_admin    BOOLEAN      NOT NULL DEFAULT FALSE,
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reference_data.group_users
(
    group_id      UUID      NOT NULL REFERENCES reference_data.groups (id) ON DELETE CASCADE,
    user_id       UUID      NOT NULL REFERENCES reference_data.users (id) ON DELETE CASCADE,
    permission_id UUID      NOT NULL REFERENCES reference_data.permissions (id),
    created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (group_id, user_id)
);

CREATE INDEX idx_group_users_user_id ON reference_data.group_users (user_id);
