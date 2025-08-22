FROM ubuntu:12.04.5

# EOL upgrade sources.list
RUN sed -i 's/archive/old-releases/g' /etc/apt/sources.list

# Install apache webserver
RUN apt-get update && \
    RUNLEVEL=1 apt-get install -y --no-install-recommends \
        apache2 apache2-mpm-prefork apache2-utils apache2.2-bin apache2.2-common \
        libapr1 libaprutil1 libaprutil1-dbd-sqlite3 libaprutil1-ldap \
        libasn1-8-heimdal libcap2 libclass-isa-perl libexpat1 libgcrypt11 libgdbm3 \
        libgnutls26 libgpg-error0 libgssapi3-heimdal libhcrypto4-heimdal \
        libheimbase1-heimdal libheimntlm0-heimdal libhx509-5-heimdal \
        libkrb5-26-heimdal libldap-2.4-2 libp11-kit0 libroken18-heimdal libsasl2-2 \
        libsqlite3-0 libswitch-perl libtasn1-3 libwind0-heimdal mime-support perl \
        perl-modules \
    && \
    apt-get clean && \
    rm -Rf /var/lib/apt/lists/* && \
    rm -Rf /var/cache/* && \
    a2enmod rewrite

EXPOSE 80

WORKDIR /var/www

CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]