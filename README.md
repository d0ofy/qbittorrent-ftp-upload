# qbittorrent-lftp-upload
A script to  trigger a cross-seed search then upload the completed torrent
via qBittorrent's "Run external program on completion" feature.

If qbittorrent is running a normal user:

    1) Preferably setup qbittorrent categories matching the folders on the
        FTP site. Ex: the "iSO" category in qbittorrent would match the
        "/iSO" folder on the FTP site.

    2) Connect to ftp and make a bookmark:
        $ lftp <user>:<pass>@ftpsite.com:<port>
        $ bookmark add <bookmark name>

    **  Depending on the ftp daemon you may need to alter your lftp rc file,
        I have included mine for example. **

    3) Move this script somewhere accessable by qbittorrent user, and make
        sure it is the same user lftp uses else your rc file won't matter.

    4) Configure Run external program on torrent finished with:
        /home/scripts/qbittorrent-lftp.sh "%K" "%N" "%R" "%L" "%D" "%I"

    5) Configure your cross-seed webhook as described in
        https://autobrr.com/3rd-party-tools/cross-seed
