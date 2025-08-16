# Dockerfile

# 1. Imagem Base: Começamos com uma imagem oficial do Python 3.11.
# A tag "-slim" é uma versão mais leve, ótima para desenvolvimento.
FROM python:3.11-slim

# 2. Argumento para evitar prompts interativos durante a instalação de pacotes
ARG DEBIAN_FRONTEND=noninteractive

# 3. Instalação de Ferramentas Essenciais:
#    - git: para controle de versão
#    - bash: um shell comum e robusto
#    - curl, wget: para baixar arquivos via linha de comando
RUN apt-get update && apt-get install -y \
    git \
    bash \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# 4. Define o diretório de trabalho padrão dentro do container.
#    Todo comando a partir daqui será executado neste diretório.
WORKDIR /workspace

# 5. Mantém o container rodando:
#    Este comando impede que o container pare imediatamente após ser criado,
#    permitindo que o VS Code se conecte a ele.
CMD ["sleep", "infinity"]