from faker import Faker
import random
import psycopg2

fake = Faker('pt_BR')

conn = psycopg2.connect(
    host="localhost",
    database="clinica",
    user="postgres",
    password="123456"
)

cursor = conn.cursor()

# Inserir médicos
especialidades = [
    'Cardiologia', 'Dermatologia', 'Ortopedia', 'Pediatria',
    'Neurologia', 'Ginecologia', 'Oftalmologia', 'Psiquiatria',
    'Endocrinologia', 'Urologia'
]

total_medicos = 100

for i in range(total_medicos):
    nome = fake.name()
    crm = f"CRM-{random.randint(10000, 99999)}-{i}"
    especialidade = random.choice(especialidades)
    telefone = fake.phone_number()
    status = random.choice(['ATIVO', 'ATIVO', 'ATIVO', 'INATIVO'])

    cursor.execute("""
        INSERT INTO medicos (nome, crm, especialidade, telefone, status)
        VALUES (%s, %s, %s, %s, %s)
    """, (nome, crm, especialidade, telefone, status))

conn.commit()
print("Médicos inseridos.")

# Inserir pacientes
total_pacientes = 10000

for i in range(total_pacientes):
    nome = fake.name()
    cpf = str(i).zfill(14)
    data_nascimento = fake.date_between(start_date='-80y', end_date='-1y')
    telefone = fake.phone_number()
    email = f"paciente{i}@email.com"
    status = random.choice(['ATIVO', 'ATIVO', 'INATIVO'])

    cursor.execute("""
        INSERT INTO pacientes (nome, cpf, data_nascimento, telefone, email, status)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (nome, cpf, data_nascimento, telefone, email, status))

    if i % 1000 == 0:
        conn.commit()
        print(f"{i} pacientes inseridos...")

conn.commit()
print("Pacientes inseridos.")

# Buscar IDs gerados
cursor.execute("SELECT id FROM medicos WHERE status = 'ATIVO'")
medicos_ids = [row[0] for row in cursor.fetchall()]

cursor.execute("SELECT id FROM pacientes WHERE status = 'ATIVO'")
pacientes_ids = [row[0] for row in cursor.fetchall()]

# Inserir consultas
total_consultas = 100000
status_opcoes = ['AGENDADA', 'REALIZADA', 'REALIZADA', 'REALIZADA', 'CANCELADA']

for i in range(total_consultas):
    medico_id = random.choice(medicos_ids)
    paciente_id = random.choice(pacientes_ids)
    data_consulta = fake.date_time_between(start_date='-2y', end_date='+3m')
    valor = round(random.uniform(150, 800), 2)
    status = random.choice(status_opcoes)
    observacoes = fake.sentence() if random.random() > 0.6 else None

    cursor.execute("""
        INSERT INTO consultas (medico_id, paciente_id, data_consulta, valor, status, observacoes)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (medico_id, paciente_id, data_consulta, valor, status, observacoes))

    if i % 5000 == 0:
        conn.commit()
        print(f"{i} consultas inseridas...")

conn.commit()
print("Consultas inseridas.")

cursor.close()
conn.close()

print("Base da clínica populada com sucesso.")