FROM manjarolinux/base:latest

RUN pacman-mirrors -c Germany -a -B unstable && \
    pacman -Syuu --noconfirm --noprogressbar --needed base-devel manjaro-chrootbuild && \
    pacman -Scc --noconfirm --noprogressbar && \
    rm -fr /var/cache/pacman/pkg/* && \
    rm -f /var/lib/pacman/sync/*

RUN rm -fr /var/cache/pacman/pkg

RUN rm -f /etc/locale.conf && \
    echo "LANG=en_US.UTF-8" > /etc/locale.conf && \
    rm -f /etc/locale.gen && \
    echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && \
    /usr/bin/locale-gen en_US.UTF-8

RUN useradd -d /builder -m builder && \
    echo "builder ALL=(ALL) NOPASSWD: ALL" >>/etc/sudoers

ADD gpg-keys /gpg-keys
RUN sudo -u builder gpg --recv-key $(cat gpg-keys/*)

RUN rm /usr/sbin/pinentry && \
    ln -s /usr/sbin/pinentry-curses /usr/sbin/pinentry

ADD makepackage.sh /makepackage.sh
RUN chmod a+rx /makepackage.sh

ENTRYPOINT ["/makepackage.sh"]
