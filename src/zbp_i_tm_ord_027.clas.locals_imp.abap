CLASS lcl_buffer DEFINITION.
  PUBLIC SECTION.
    CLASS-DATA mt_order_buffer TYPE TABLE OF ztm_ord_027.
    CLASS-DATA mt_item_buffer  TYPE TABLE OF ztm_itm_027.
ENDCLASS.

" ====================================================================
" 1. HANDLER DEFINITIONS
" ====================================================================
CLASS lhc_Order DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Order RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE Order.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE Order.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE Order.

    METHODS read FOR READ
      IMPORTING keys FOR READ Order RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Order.

    METHODS rba_Items FOR READ
      IMPORTING keys_rba FOR READ Order\_Items FULL result_requested RESULT result LINK association_links.

    METHODS cba_Items FOR MODIFY
      IMPORTING entities_cba FOR CREATE Order\_Items.
ENDCLASS.

CLASS lhc_OrderItem DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE OrderItem.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE OrderItem.

    METHODS read FOR READ
      IMPORTING keys FOR READ OrderItem RESULT result.

    METHODS rba_Order FOR READ
      IMPORTING keys_rba FOR READ OrderItem\_Order FULL result_requested RESULT result LINK association_links.
ENDCLASS.

CLASS lsc_ZI_TM_ORD_027 DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS finalize REDEFINITION.
    METHODS check_before_save REDEFINITION.
    METHODS save REDEFINITION.
    METHODS cleanup REDEFINITION.
    METHODS cleanup_finalize REDEFINITION.
ENDCLASS.

" ====================================================================
" 2. IMPLEMENTATIONS
" ====================================================================
CLASS lhc_Order IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.
    LOOP AT entities INTO DATA(ls_entity).
      DATA(ls_db) = CORRESPONDING ztm_ord_027( ls_entity MAPPING FROM ENTITY ).

      IF ls_db-order_id IS INITIAL.
        TRY.
            ls_db-order_id = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
        ENDTRY.
      ENDIF.

      ls_db-created_by = cl_abap_context_info=>get_user_technical_name( ).
      GET TIME STAMP FIELD ls_db-created_at.

      " Buffering for Save phase
      APPEND ls_db TO lcl_buffer=>mt_order_buffer.

      APPEND VALUE #( %cid = ls_entity-%cid
                      orderid = ls_db-order_id ) TO mapped-order.
    ENDLOOP.
  ENDMETHOD.

  METHOD update.
    " For strict mode update, logic would typically also go to buffer
  ENDMETHOD.

  METHOD delete.
    " Logic for unmanaged delete
  ENDMETHOD.

  METHOD read.
    SELECT * FROM ztm_ord_027 FOR ALL ENTRIES IN @keys
      WHERE order_id = @keys-orderid INTO TABLE @DATA(lt_db).
    result = CORRESPONDING #( lt_db MAPPING TO ENTITY ).
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_Items.
    SELECT * FROM ztm_itm_027 FOR ALL ENTRIES IN @keys_rba
      WHERE order_id = @keys_rba-orderid INTO TABLE @DATA(lt_items).
    result = CORRESPONDING #( lt_items MAPPING TO ENTITY ).
  ENDMETHOD.

  METHOD cba_Items.
    LOOP AT entities_cba INTO DATA(ls_cba).
      LOOP AT ls_cba-%target INTO DATA(ls_target).
        DATA(ls_db) = CORRESPONDING ztm_itm_027( ls_target MAPPING FROM ENTITY ).
        TRY.
            ls_db-item_id = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
        ENDTRY.
        ls_db-order_id = ls_cba-orderid.

        APPEND ls_db TO lcl_buffer=>mt_item_buffer.

        APPEND VALUE #( %cid = ls_target-%cid
                        itemid = ls_db-item_id ) TO mapped-orderitem.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

CLASS lhc_OrderItem IMPLEMENTATION.
  METHOD update.
  ENDMETHOD.
  METHOD delete.
  ENDMETHOD.
  METHOD read.
  ENDMETHOD.
  METHOD rba_Order.
  ENDMETHOD.
ENDCLASS.

" ====================================================================
" 3. SAVER IMPLEMENTATION (The only legal place for INSERT)
" ====================================================================
CLASS lsc_ZI_TM_ORD_027 IMPLEMENTATION.
  METHOD save.
    IF lcl_buffer=>mt_order_buffer IS NOT INITIAL.
      INSERT ztm_ord_027 FROM TABLE @lcl_buffer=>mt_order_buffer.
    ENDIF.

    IF lcl_buffer=>mt_item_buffer IS NOT INITIAL.
      INSERT ztm_itm_027 FROM TABLE @lcl_buffer=>mt_item_buffer.
    ENDIF.
  ENDMETHOD.

  METHOD finalize. ENDMETHOD.
  METHOD check_before_save. ENDMETHOD.
  METHOD cleanup.
    CLEAR: lcl_buffer=>mt_order_buffer, lcl_buffer=>mt_item_buffer.
  ENDMETHOD.
  METHOD cleanup_finalize. ENDMETHOD.
ENDCLASS.
