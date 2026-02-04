FROM nvidia/cuda:12.4.1-base-ubuntu22.04


# Essentials
RUN apt-get update && apt-get install -y --no-install-recommends \
    neovim                                                       \
    sudo                                                         \
    git                                                          \
    curl                                                         \
    ca-certificates                                              \
    locales                                                      \
    gh                                                           \
    tmux                                                         

# Generate UTF-8 locale for proper character support in tmux
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

ENV UV_INSTALL_DIR=/usr/local/bin
RUN curl -LsSf https://astral.sh/uv/install.sh | sh



WORKDIR /workspace

RUN curl -LsSf https://astral.sh/uv/install.sh | sh


# Set up entrypoint
# COPY entrypoint.sh /usr/local/bin/entrypoint.sh
# RUN chmod +x /usr/local/bin/entrypoint.sh

# ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]

