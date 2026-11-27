;----------------------------------------------------------------------
;
;   Cadence Library Manager customization loading 
;
;----------------------------------------------------------------------
;
;
;mabh: 03/2025: Loading of cdsLibMgr.il customized. First Design Sync --> PDK -->libmgr
;
; Load cdsLibMgr.il from PDK
when(getShellEnvVar("AMS_DIR")
     if(isReadable(strcat(getShellEnvVar("AMS_DIR") "/start_up/cdsLibMgr.il")) then 
          load(strcat(getShellEnvVar("AMS_DIR") "/start_up/cdsLibMgr.il"))
     )
);when

; Load cdsLibMgr.il from Internal
if(isReadable("/user/libmgr/internal/skill/cdsLibMgr.il") then  ; to enable klayout
     load("/user/libmgr/internal/skill/cdsLibMgr.il")
);when

when(getShellEnvVar("HOME")
     when(isFile(strcat(getShellEnvVar("HOME") "/cdsLibMgr.il") )
          load(strcat(getShellEnvVar("HOME") "/cdsLibMgr.il"))
     )
)

when(getShellEnvVar("CDS_PROJECT")
     when(isFile(strcat(getShellEnvVar("CDS_PROJECT") "/cdsLibMgr.il") )
          load(strcat(getShellEnvVar("CDS_PROJECT") "/cdsLibMgr.il"))
     )
)
; Pulls up design sync level cdsLibMgr.il from $CDS_SITE
when(getShellEnvVar("CDS_SITE")
     when(isFile(strcat(getShellEnvVar("CDS_SITE") "/cdsLibMgr.il") )
          load(strcat(getShellEnvVar("CDS_SITE") "/cdsLibMgr.il"))
     )
)

when(getShellEnvVar("CDS_INST_DIR")
     when(isFile(strcat(getShellEnvVar("CDS_INST_DIR") "/cdsLibMgr.il") )
          load(strcat(getShellEnvVar("CDS_INST_DIR") "/cdsLibMgr.il"))
     )
)
;----------------------------------------------------------------------
