################################################################################
## OCSINVENTORY-NG
## Plugin: kesdbstatus - Kaspersky Endpoint Security DB Status
## Web : http://www.ocsinventory-ng.org
##
## This code is open source and may be copied and modified as long as the source
## code is always made freely available.
## Please refer to the General Public Licence http://www.gnu.org/ or Licence.txt
################################################################################
package Apache::Ocsinventory::Plugins::Kesdbstatus::Map;
use strict;
use Apache::Ocsinventory::Map;

# Plugin kesdbstatus - un solo registro por equipo (multi => 0)
$DATA_MAP{kesdbstatus} = {
    mask         => 0,
    multi        => 0,
    auto         => 1,
    delOnReplace => 1,
    sortBy       => 'KESVERSION',
    writeDiff    => 0,
    cache        => 0,
    fields       => {
        KESVERSION   => {},
        CURRENTTIME  => {},
        TIMESTART    => {},
        TIMEFINISH   => {},
        UPDATEFAILED => {},
        COMPLETION   => {},
        DLSIZE       => {},
    }
};
1;
