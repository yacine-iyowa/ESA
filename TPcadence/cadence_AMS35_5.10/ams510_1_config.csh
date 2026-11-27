 #!/bin/tcsh -f

# setenv SHELL /bin/tcsh


##--------------------------------------------------------------------
## File Name : .cshrc_ams510_1 
## Date      : April 22nd 2026
## Version   : 5.10.1
## Authors   : A. AITOUMERI, C. Rabache, K. Torki
## Support   : Please contact your CIME-P representative through https://crm-cime-p.cime.grenoble-inp.fr/helpdesk/ticket/add
##--------------------------------------------------------------------
#
#####################################################
#		PDK Set-up
#####################################################

###################################################################
# HIT-Kit AMS 5.10.1 environment for CDS virtuoso IC 23
###################################################################

setenv TECHUP H35B4                                #  <-- Set this variable to the seleceted technology
setenv PROCESSOPTION   H35B4D3                     #  <-- Set this variable to the seleected process option
setenv AMS_DIR  /users/soft/techno/dev/vienne/035.HK5.10.1                  #  <-- Set this variable to your installation path
alias amsOSRAM_pdk $AMS_DIR/start_up/amsOSRAM_pdk  #  <-- Add this line
#setenv AMS_DB cds

setenv bold  "\033[1m"
setenv normal  "\033[0m"

echo " " 
echo "Please always start the PDK with the command ${bold}amsOSRAM_pdk${normal} otherwise, some features of the PDK might not be working properly."
echo "It is possible to put the process amsOSRAM_pdk in background by using the following sequence:"
echo "#  CTRL + Z "
echo "#  bg "
echo " " 

setenv PATH "${PATH}:${AMS_DIR}/programs/bin:${AMS_DIR}/cds/bin:${AMS_DIR}/start_up"
 
# defining project working directory 
setenv lpjSecDir `pwd` ; 
setenv projectDir $lpjSecDir

setenv WDIR `pwd`
alias amsdoc 'cd ${AMS_DIR} ; firefox index.html & ; cd ${WDIR}'

# For mor details please refer to the readme file. 


#####################################################
#		Tools Set-up
#####################################################

#
##--------------------------------------------------------------------
#		Info
##--------------------------------------------------------------------
##OS: Red Hat 8

setenv LANG C
setenv LC_COLLATE C
setenv LC_CTYPE C
setenv LC_MESSAGES C
setenv LC_MONETARY C
setenv LC_NUMERIC C
setenv LC_TIME C

##########################################################
# CDS IC 23.10.110-isr11-29 configuration
##########################################################

setenv OPUS_ARCH     Linux 
setenv OPUS_TOP      "/users/soft/opus/$OPUS_ARCH/"
 
setenv CDS_ROOT $OPUS_TOP/IC-23.10.120/
 
setenv CDSDIR ${CDS_ROOT}
setenv CDS_INST_DIR ${CDSDIR}
setenv PATH "${PATH}:${CDS_INST_DIR}/bin:${CDS_INST_DIR}/tools/bin:${CDS_INST_DIR}/tools/dfII/bin"

if ( $?LD_LIBRARY_PATH == 0 ) then
   setenv LD_LIBRARY_PATH "${CDSDIR}/tools/lib"
else
   setenv LD_LIBRARY_PATH "${CDSDIR}/tools/lib:${LD_LIBRARY_PATH}"
endif


setenv CDS_AUTO_64BIT ALL

#  If you are using CentOS instead of ReadHat
setenv W3264_NO_HOST_CHECK 1

setenv  DD_DONT_DO_OS_LOCKS set

##########################################################
# Setting the ADE netlisting mode to Analog
##########################################################
setenv CDS_Netlisting_Mode Analog


##########################################################
# CDS MMSIM version 23.10. configuration
##########################################################
setenv CDS_MMSIM_DIR $OPUS_TOP/SPECTRE-24.10.03.198/
setenv SPECTRE_ROOT ${CDS_MMSIM_DIR}
setenv MMSIMHOME ${SPECTRE_ROOT}

# setenv PATH "${PATH}:${MMSIMHOME}/tools/bin"
setenv PATH "${MMSIMHOME}/tools/bin:${MMSIMHOME}/tools.lnx86/bin:${PATH}"
# setenv PATH "${MMSIMHOME}/tools.lnx86/bin:${PATH}"

if ( $?LD_LIBRARY_PATH == 0 ) then
setenv LD_LIBRARY_PATH "${MMSIMHOME}/tools/lib"
else
setenv LD_LIBRARY_PATH "${MMSIMHOME}/tools/lib:${LD_LIBRARY_PATH}"
endif

##########################################################
# CDS Assura 4.17.239.231 configuration 
##########################################################
#setenv ASSURAHOME $OPUS_TOP/ASSURA41_USR7/
setenv ASSURAHOME $OPUS_TOP/ASSURA231/
setenv PATH  "${PATH}:${ASSURAHOME}/tools/bin:${ASSURAHOME}/tools/assura/bin"

#if ( $?LD_LIBRARY_PATH == 0 ) then
  #    setenv LD_LIBRARY_PATH "${ASSURAHOME}/tools/lib:${ASSURAHOME}/tools/assura/lib"
  # else
  #setenv LD_LIBRARY_PATH "${ASSURAHOME}/tools/lib:${ASSURAHOME}/tools/assura/lib:${LD_LIBRARY_PATH}"
  #endif

##########################################################
# CDS Xcelium 22.09.005 configuration 
##########################################################
#
setenv IUSDIR $OPUS_TOP/XCELIUM-23.03-013/
setenv LDVDIR $IUSDIR
setenv PATH "${PATH}:${IUSDIR}/tools/dfII/bin:${IUSDIR}/tools/bin"

##########################################################
# CDS PVS 22.22.000-isr2 configuration 
##########################################################
#
setenv PVS_HOME $OPUS_TOP/PVS231/ 
# setenv PATH "${PVS_HOME}/tools/dfII/bin:${PVS_HOME}/tools/bin:${PATH}"
 setenv PATH "${PATH}:${PVS_HOME}/tools/dfII/bin:${PVS_HOME}/tools/bin"

##########################################################
# CDS Quantus 22.11.000 configuration 
##########################################################
#
setenv QRC_HOME $OPUS_TOP/QUANTUS241/
setenv PATH "${PATH}:${QRC_HOME}/tools/dfII/bin:${QRC_HOME}/tools/bin"

##########################################################
# CDS innovus 23.12-s091.1 configuration
##########################################################
setenv INNOVUS $OPUS_TOP/INNOVUS-21.18-000/

setenv PATH "${PATH}:${INNOVUS}/bin:${INNOVUS}/tools/bin"
if ( $?LD_LIBRARY_PATH == 0 ) then
setenv LD_LIBRARY_PATH ${INNOVUS}/tools/lib/64bit
else
setenv LD_LIBRARY_PATH ${INNOVUS}/tools/lib/64bit:${LD_LIBRARY_PATH}
endif

##########################################################
# CDS genus 21.18.000-isr8 configuration
##########################################################
setenv CDN_SYNTH_ROOT $OPUS_TOP/INNOVUS-21.18-000

setenv PATH "${PATH}:${CDN_SYNTH_ROOT}/bin:${CDN_SYNTH_ROOT}/tools/bin"
if ( $?LD_LIBRARY_PATH == 0 ) then
setenv LD_LIBRARY_PATH ${CDN_SYNTH_ROOT}/tools/lib
else
setenv LD_LIBRARY_PATH ${CDN_SYNTH_ROOT}/tools/lib:${LD_LIBRARY_PATH}
endif

##########################################################
# CDS Licenses
##########################################################
 if ( ! ${?LM_LICENSE_FILE} ) then
   setenv LM_LICENSE_FILE "30000@cadence.cnfm.fr"
 else
   setenv LM_LICENSE_FILE "30000@cadence.cnfm.fr:${LM_LICENSE_FILE}"
 endif

##########################################################
## MGC Calibre version 2024.3.37.19 aoj configuration
##########################################################
setenv MGC_HOME /users/soft/mentor/Calibre2025.3_34/aok_cal_2025.3_34.23/
setenv CALIBRE_HOME /users/soft/mentor/Calibre2025.3_34/aok_cal_2025.3_34.23/
setenv USE_CALIBRE_VCO aok
setenv PATH "${PATH}:${MGC_HOME}/bin"

##########################################################
# MGC Eldo 2024.1,2 configuration 
##########################################################
 setenv MGC_AMS_HOME /users/soft/mentor/amsv-2024.1_2/
 setenv PATH "${PATH}:${MGC_AMS_HOME}/bin"
# 
 setenv opusver 618
 setenv amsdbtype OpenAccess
##########################################################
# MGC Licenses
##########################################################
setenv PATH ${MGC_AMS_HOME}/bin:${PATH}
if ( $?LM_LICENSE_FILE ) then
  setenv LM_LICENSE_FILE 5280@siemens.cnfm.fr:$LM_LICENSE_FILE
else
  setenv LM_LICENSE_FILE 5280@siemens.cnfm.fr
endif

##########################################################
## SNPS design compiler version S2021.06-SP4
##########################################################
#setenv SYNOPSYS /cad/synthesisvS2021_06_sp4
#setenv PATH "${PATH}:${SYNOPSYS}/bin"


##########################################################
# SNPS Licenses
##########################################################
#setenv LM_LICENSE_FILE ${LM_LICENSE_FILE}:1721@cimekey1

setenv lpjProjectPath .
