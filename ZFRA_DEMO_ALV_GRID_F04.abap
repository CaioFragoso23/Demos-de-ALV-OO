*&---------------------------------------------------------------------*
*& Include          ZFRA_DEMO_ALV_GRID_F04
*&---------------------------------------------------------------------*

*--------------------------------------------------------------------*
" CL_GUI_ALV_GRID
" Referência: https://sapcodes.com/2015/11/20/oo-alv-using-custom-container/
*--------------------------------------------------------------------*
"Consultar tela 0100 deste programa para melhor compreensão
DATA : o_cust   TYPE REF TO cl_gui_custom_container,

       o_alv    TYPE REF TO cl_gui_alv_grid,
       it_spfli TYPE TABLE OF spfli,
       wa_spfli TYPE spfli,
       ok_code  TYPE sy-ucomm.

SELECT-OPTIONS  : p_carr FOR wa_spfli-carrid.

START-OF-SELECTION.
  PERFORM data_fetch.
  CALL SCREEN '0100'.

FORM data_fetch .
  SELECT * FROM spfli INTO TABLE it_spfli WHERE carrid IN p_carr.
ENDFORM.                    " DATA_FETCH


MODULE status_0100 OUTPUT.
  SET PF-STATUS 'STATUS'.
  SET TITLEBAR 'TITLE'.

ENDMODULE.                 " STATUS_0100  OUTPUT


MODULE user_command_0100 INPUT.
  CASE ok_code.
    WHEN 'BACK' OR 'EXIT' OR 'CANCEL'.
      LEAVE TO SCREEN 0.
  ENDCASE.
ENDMODULE.                 " USER_COMMAND_0100  INPUT

MODULE display_alv OUTPUT.

  CREATE OBJECT o_cust
    EXPORTING
      container_name = 'CUSTOM'.

  CREATE OBJECT o_alv
    EXPORTING
      i_parent = o_cust.

  CALL METHOD o_alv->set_table_for_first_display
    EXPORTING
      i_structure_name = 'SPFLI'
    CHANGING
      it_outtab        = it_spfli.

ENDMODULE.                 "DISPLAY_ALV  OUTPUT
