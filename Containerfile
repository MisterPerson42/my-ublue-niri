# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

# Base Image
FROM ghcr.io/ublue-os/silverblue-main:latest

### MODIFICATIONS
## make modifications desired in your image and install packages by modifying the build.sh script
## the following RUN directive does all the things required to run "build.sh" as recommended.

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build.sh && \
    # dnf copr
    dnf copr enable -y duxlabs/dms && \
# Install niri + DMS + whatever else you want
dnf install -y acpica-tools ddcutil dms edid-decode fuse fuse-libs ghostty \
                           gnome-boxes gparted gstreamer-plugins-espeak ibus-speech-to-text \
                           java-latest-openjdk kvantum libpng12 libusb mailx matugen \
                           nautilus-python python3-pygit2 qt5ct quickshell \
                           rpmfusion-free-release rpmfusion-nonfree-release tailscale uxplay \
                           vulkan-tools xwayland-satellite \
    && dnf clean all






### LINTING
## Verify final image and contents are correct.
RUN bootc container lint
