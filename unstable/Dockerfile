FROM manjarolinux/base:latest

RUN pacman-mirrors -c Germany -a -B unstable && \
    pacman -Syuu --noconfirm --noprogressbar --needed base-devel && \
    pacman -Scc --noconfirm --noprogressbar && \
    rm -fr /var/cache/pacman/pkg/* && \
    rm -f /var/lib/pacman/sync/*

RUN rm -fr /var/cache/pacman/pkg && \
    ln -s /pkgcache /var/cache/pacman/pkg

RUN rm -f /etc/locale.conf && \
    echo "LANG=en_US.UTF-8" > /etc/locale.conf && \
    rm -f /etc/locale.gen && \
    echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && \
    /usr/bin/locale-gen en_US.UTF-8

RUN /usr/bin/useradd -m builder && \
    echo 'builder ALL=(root) NOPASSWD:/usr/bin/pacman' > /etc/sudoers.d/makepkg

RUN sed -i '115cPKGDEST=/build/packages'                    /etc/makepkg.conf && \
    sed -i '117cSRCDEST=/build/sources'                     /etc/makepkg.conf && \
    sed -i '119cSRCPKGDEST=/build/srcpackages'              /etc/makepkg.conf && \
    sed -i '121cLOGDEST=/build/makepkglogs'                 /etc/makepkg.conf && \
    sed -i '134cCOMPRESSZST=(zstd -c -T0 --ultra -20 -)'    /etc/makepkg.conf && \
    sed -i "145cPKGEXT=\'.pkg.tar.zst\'"                    /etc/makepkg.conf

RUN sed -i "/\[core\]/ { N; s|\[core\]\n|\
\[packages\]\n\
SigLevel = Optional TrustAll\n\
Server = file:///build/packages\n\n&| } " /etc/pacman.conf

RUN rm /usr/sbin/pinentry && \
    ln -s /usr/sbin/pinentry-curses /usr/sbin/pinentry

ADD makepackage.sh /makepackage.sh
RUN chmod a+rx /makepackage.sh

VOLUME [ '/build' '/gpg' '/pkgcache' ]

CMD [ "/makepackage.sh" ]
