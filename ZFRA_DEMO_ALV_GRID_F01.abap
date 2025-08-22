*&---------------------------------------------------------------------*
*& Include          ZFRA_DEMO_ALV_GRID_F01
*&---------------------------------------------------------------------*

TABLES sflight.
DATA: it_sflight TYPE STANDARD TABLE OF sflight,
      lo_alv     TYPE REF TO cl_salv_table,
      lcx_msg    TYPE REF TO cx_salv_msg.

PARAMETERS p_carrid TYPE s_carrid.

"Seleção dos dados de Vôo
SELECT * FROM sflight INTO TABLE it_sflight WHERE carrid EQ p_carrid.

"Preenchendo Objeto de ALV
TRY.
    CALL METHOD cl_salv_table=>factory
      IMPORTING
        r_salv_table = lo_alv
      CHANGING
        t_table      = it_sflight.

  CATCH cx_salv_msg.

ENDTRY.

"Implementando Funções no ALV (Botões no header)
DATA: lo_functions TYPE REF TO cl_salv_functions_list.
lo_functions = lo_alv->get_functions( ).
lo_functions->set_default( abap_true ).

"Mostrando ALV com todos os dados
lo_alv->display( ).

"Definindo Status
*lo_alv->set_screen_status(
*report = 'ZDEMO_INTERACTIVE_REPORT'
*pfstatus = 'GUIALV').
"Esse código não funciona pois não existe PFSTATUS GUIALV
