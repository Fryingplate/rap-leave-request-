CLASS lhc_LeaveRequest DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR LeaveRequest RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR LeaveRequest RESULT result.

    METHODS approveLeave FOR MODIFY
      IMPORTING keys FOR ACTION LeaveRequest~approveLeave RESULT result.

    METHODS setInitialStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR LeaveRequest~setInitialStatus.

    METHODS validateDates FOR VALIDATE ON SAVE
      IMPORTING keys FOR LeaveRequest~validateDates.

ENDCLASS.

CLASS lhc_LeaveRequest IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
      result-%create = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD setInitialStatus.
    READ ENTITIES OF zi_leave_req_99 IN LOCAL MODE
      ENTITY LeaveRequest
        FIELDS ( Status ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_leaves).

    DELETE lt_leaves WHERE Status IS NOT INITIAL.
    CHECK lt_leaves IS NOT INITIAL.

    MODIFY ENTITIES OF zi_leave_req_99 IN LOCAL MODE
      ENTITY LeaveRequest
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR ls_leave IN lt_leaves
                      ( %tky   = ls_leave-%tky
                        Status = 'N' ) ).
  ENDMETHOD.

  METHOD validateDates.
    READ ENTITIES OF zi_leave_req_99 IN LOCAL MODE
      ENTITY LeaveRequest
        FIELDS ( StartDate EndDate ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_leaves).

    LOOP AT lt_leaves INTO DATA(ls_leave).
      IF ls_leave-EndDate < ls_leave-StartDate.
        APPEND VALUE #( %tky = ls_leave-%tky ) TO failed-leaverequest.
        APPEND VALUE #( %tky             = ls_leave-%tky
                        %msg             = new_message_with_text(
                                             severity = if_abap_behv_message=>severity-error
                                             text     = 'End Date cannot be earlier than Start Date.' )
                        %element-EndDate = if_abap_behv=>mk-on ) TO reported-leaverequest.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD approveLeave.
    MODIFY ENTITIES OF zi_leave_req_99 IN LOCAL MODE
      ENTITY LeaveRequest
        UPDATE FIELDS ( Status )
        WITH VALUE #( FOR key IN keys
                      ( %tky   = key-%tky
                        Status = 'A' ) ).

    READ ENTITIES OF zi_leave_req_99 IN LOCAL MODE
      ENTITY LeaveRequest
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_leaves).

    result = VALUE #( FOR ls_leave IN lt_leaves
                      ( %tky   = ls_leave-%tky
                        %param = ls_leave ) ).
  ENDMETHOD.

ENDCLASS.
