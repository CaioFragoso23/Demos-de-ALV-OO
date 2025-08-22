*&---------------------------------------------------------------------*
*& Include          ZFRA_DEMO_ALV_GRID_F02
*&---------------------------------------------------------------------*

TYPES: BEGIN OF ty_vbrk,
         vbeln TYPE vbeln_vf, "Document Number
         kunrg TYPE kunrg,    "Payer
         fkdat TYPE fkdat,    "Billing Date
         netwr TYPE netwr,    "Net Value
       END OF ty_vbrk.

TYPES: BEGIN OF ty_vbrp,
         vbeln TYPE vbeln_vf, "Document Number
         posnr TYPE posnr_vf, "Billing ITEM
         arktx TYPE arktx,    "Description of Item
         fkimg TYPE fkimg,    "Billed Quantity
         vrkme TYPE vrkme,    "Sales Unit
         netwr TYPE netwr_fp, "Net Value
         matnr TYPE matnr,    "Material Number
       END OF ty_vbrp.

DATA: it_vbrk TYPE STANDARD TABLE OF ty_vbrk,
      it_vbrp TYPE STANDARD TABLE OF ty_vbrp,
      lo_alv  TYPE REF TO cl_salv_hierseq_table,
      v_vbeln TYPE vbeln_vf.

SELECT-OPTIONS s_vbeln FOR v_vbeln.

START-OF-SELECTION.
  PERFORM get_data.

END-OF-SELECTION.
  PERFORM show_output.

*&---------------------------------------------------------------------*
*& Form get_data
*&---------------------------------------------------------------------*

FORM get_data .
  SELECT vbeln
         kunrg
         fkdat
         netwr
  FROM   vbrk
  INTO TABLE it_vbrk
  WHERE vbeln IN s_vbeln.

  SELECT vbeln
         posnr
         arktx
         fkimg
         vrkme
         netwr
         matnr
  FROM   vbrp
  INTO TABLE it_vbrp
  WHERE vbeln IN s_vbeln.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form show_output
*&---------------------------------------------------------------------*

FORM show_output .
  DATA: lt_key        TYPE salv_t_hierseq_binding,
        lw_key        LIKE LINE OF lt_key,
        lcx_data_err  TYPE REF TO cx_salv_data_error,
        lcx_not_found TYPE REF TO cx_salv_not_found.
  lw_key-master = 'VBELN'.
  lw_key-slave = 'VBELN'.
  APPEND lw_key TO lt_key.
  TRY.
      CALL METHOD cl_salv_hierseq_table=>factory
        EXPORTING
          t_binding_level1_level2 = lt_key
        IMPORTING
          r_hierseq               = lo_alv
        CHANGING
          t_table_level1          = it_vbrk
          t_table_level2          = it_vbrp.

    CATCH cx_salv_data_error INTO lcx_data_err.
      DATA(lv_key) = lcx_data_err->get_text( ).
      MESSAGE lv_key TYPE 'E'.
      LEAVE PROGRAM.
    CATCH cx_salv_not_found INTO lcx_not_found.
  ENDTRY.

  lo_alv->display( ).

ENDFORM.
