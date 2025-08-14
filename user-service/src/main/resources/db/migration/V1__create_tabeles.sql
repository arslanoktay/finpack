CREATE TABLE user_profiles (
    id UUID PRIMARY KEY,
    user_id UUID UNIQUE NOT NULL, -- Auth & IAM Service'deki user_id'ye karşılık gelir
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    national_id_number VARCHAR(20) UNIQUE, -- TC Kimlik No/Pasaport No gibi
    phone_number VARCHAR(20),
    address TEXT,
    kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING', -- 'PENDING', 'APPROVED', 'REJECTED', 'IN_REVIEW'
    kyc_last_updated TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE kyc_documents (
    id UUID PRIMARY KEY,
    user_profile_id UUID REFERENCES user_profiles(id),
    document_type VARCHAR(50) NOT NULL, -- 'IDENTITY_CARD', 'PROOF_OF_ADDRESS', 'BANK_STATEMENT'
    file_reference VARCHAR(255) NOT NULL, -- Dosya depolama sistemindeki referans (örn: S3 URL)
    upload_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL -- 'UPLOADED', 'VALIDATED', 'INVALID'
);