# APLASM1 runtime-abi=2 target=x86_64-pc-windows-msvc
.intel_syntax noprefix
.text
.globl apl_program_entry
.def apl_program_entry; .scl 2; .type 32; .endef
.p2align 4
apl_program_entry:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  call apl_fn_50
  test eax, eax
  jne .Lapl_epilogue_entry
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_entry
.Lapl_epilogue_entry:
  mov rcx, r12
  call apl_rt_finish
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_0:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_0]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn0_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_2]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_2]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_3]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn0_7]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_5]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_5]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn0_11]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_6]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_2]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn0_14]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_6]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_0
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_0
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_0
.Lapl_epilogue_fn_0:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_1:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_1]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn1_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_8]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_8]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_9]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_10]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn1_7]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_11]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_11]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn1_11]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_12]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_8]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn1_14]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_12]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_1
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_1
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_1
.Lapl_epilogue_fn_1:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_2:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_2]
  mov r8, 4
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn2_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_18]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_18]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_19]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn2_11]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_21]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_21]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_15]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_17]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn2_19]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_22]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_18]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn2_22]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_22]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_2
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_2
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_2
.Lapl_epilogue_fn_2:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_3:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_3]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn3_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_24]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_24]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_25]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn3_8]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_26]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_26]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn3_13]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_27]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_24]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn3_16]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_27]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_3
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_3
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_3
.Lapl_epilogue_fn_3:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_4:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_4]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn4_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_29]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_29]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_30]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn4_7]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_31]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_31]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn4_11]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_32]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_29]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn4_14]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_32]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_4
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_4
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_4
.Lapl_epilogue_fn_4:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_5:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_5]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn5_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_35]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_35]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_36]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn5_8]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_37]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_37]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn5_13]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_38]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_35]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn5_16]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_38]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_5
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_5
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_5
.Lapl_epilogue_fn_5:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_6:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_6]
  mov r8, 6
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn6_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_45]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_45]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_46]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_47]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_47]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_4]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  mov rdx, 6
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn6_13]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_48]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_48]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_40]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_42]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_43]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_44]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  mov rdx, 6
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn6_23]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_49]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_45]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn6_26]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_49]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_6
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_6
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_6
.Lapl_epilogue_fn_6:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_7:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_7]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn7_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_52]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_52]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_53]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_47]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn7_9]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_54]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_54]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_51]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn7_15]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_55]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_52]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn7_18]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_55]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_7
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_7
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_7
.Lapl_epilogue_fn_7:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_8:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_8]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn8_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_57]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_57]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_58]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_47]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn8_8]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_59]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_59]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_51]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn8_13]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_60]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_57]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn8_16]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_60]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_8
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_8
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_8
.Lapl_epilogue_fn_8:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_9:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_9]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_1]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn9_1]
  call apl_rt_builtin_windows_load_library
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_62]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_62]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_63]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_20]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_64]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn9_8]
  call apl_rt_builtin_windows_get_procedure
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_65]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_65]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn9_13]
  call apl_rt_builtin_windows_call
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_66]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_62]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn9_16]
  call apl_rt_builtin_windows_close_library
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_9
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_9
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_9
.Lapl_epilogue_fn_9:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_10:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_10]
  mov r8, 3
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_69]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_70]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_10
  jne .Lapl_block_fn10_0
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_72]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn10_13]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_10
  jmp .Lapl_block_fn10_1
.Lapl_block_fn10_0:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_10
.Lapl_block_fn10_1:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_69]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_10
  jne .Lapl_block_fn10_2
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_69]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_10
  jmp .Lapl_block_fn10_3
.Lapl_block_fn10_2:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_10
.Lapl_block_fn10_3:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_70]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_10
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_10
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_10
.Lapl_epilogue_fn_10:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_11:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_11]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn11_3]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 4
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  lea r8, [rip + .Lapl_pool_78]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_9
.Lapl_block_fn11_6:
  mov rcx, r12
  mov rdx, 4
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_8
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_80]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn11_16]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_81]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_80]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn11_21]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_82]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_11
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_7
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_12
.Lapl_block_fn11_11:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_12:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_5:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  lea r8, [rip + .Lapl_pool_78]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_7
  jmp .Lapl_block_fn11_6
.Lapl_block_fn11_8:
  mov rcx, r12
  mov rdx, 4
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_10
.Lapl_block_fn11_9:
  mov rcx, r12
  mov rdx, 4
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_10
.Lapl_block_fn11_7:
  mov rcx, r12
  mov rdx, 4
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_10:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 13
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_77]
  mov r9, 2
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_18
.Lapl_block_fn11_15:
  mov rcx, r12
  mov rdx, 13
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_17
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_81]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_82]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_16
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_21
.Lapl_block_fn11_20:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_21:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  mov r8, 2
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_14:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_77]
  mov r9, 2
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_11
  jne .Lapl_block_fn11_16
  jmp .Lapl_block_fn11_15
.Lapl_block_fn11_17:
  mov rcx, r12
  mov rdx, 13
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_19
.Lapl_block_fn11_18:
  mov rcx, r12
  mov rdx, 13
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
  jmp .Lapl_block_fn11_19
.Lapl_block_fn11_16:
  mov rcx, r12
  mov rdx, 13
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_11
.Lapl_block_fn11_19:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_11
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_11
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_11
.Lapl_epilogue_fn_11:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_12:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_12]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn12_1]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_12
  jne .Lapl_block_fn12_22
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
  jmp .Lapl_block_fn12_23
.Lapl_block_fn12_22:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
.Lapl_block_fn12_23:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 24
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
.Lapl_block_fn12_25:
  mov rcx, r12
  mov rdx, 24
  lea r8, [rip + .Lapl_pool_86]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_12
  jne .Lapl_block_fn12_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn12_21]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_87]
  mov r8, 9
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 3
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  lea r8, [rip + .Lapl_pool_89]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_12
  jne .Lapl_block_fn12_27
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
  jmp .Lapl_block_fn12_28
.Lapl_block_fn12_27:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
.Lapl_block_fn12_28:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_90]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_91]
  mov r8, 11
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 2
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_12
  jne .Lapl_block_fn12_29
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
  jmp .Lapl_block_fn12_30
.Lapl_block_fn12_29:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
.Lapl_block_fn12_30:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  lea r8, [rip + .Lapl_pool_91]
  mov r9, 10
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
  jmp .Lapl_block_fn12_25
.Lapl_block_fn12_26:
  mov rcx, r12
  mov rdx, 24
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_12
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_12
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_12
.Lapl_epilogue_fn_12:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_13:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_13]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_1]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_95]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_96]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_13
  jne .Lapl_block_fn13_31
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_15]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
  jmp .Lapl_block_fn13_32
.Lapl_block_fn13_31:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
.Lapl_block_fn13_32:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_98]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_99]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_100]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_101]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_13
  jne .Lapl_block_fn13_33
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_43]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
  jmp .Lapl_block_fn13_34
.Lapl_block_fn13_33:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
.Lapl_block_fn13_34:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_102]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_103]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_104]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_105]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_13
  jne .Lapl_block_fn13_35
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_71]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
  jmp .Lapl_block_fn13_36
.Lapl_block_fn13_35:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
.Lapl_block_fn13_36:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_106]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_107]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_13
  jne .Lapl_block_fn13_37
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_91]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
  jmp .Lapl_block_fn13_38
.Lapl_block_fn13_37:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
.Lapl_block_fn13_38:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_108]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_13
  jne .Lapl_block_fn13_39
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_109]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn13_105]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
  jmp .Lapl_block_fn13_40
.Lapl_block_fn13_39:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_13
.Lapl_block_fn13_40:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_13
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_13
.Lapl_epilogue_fn_13:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_14:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_14]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_1]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_111]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_112]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_14
  jne .Lapl_block_fn14_41
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_15]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
  jmp .Lapl_block_fn14_42
.Lapl_block_fn14_41:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
.Lapl_block_fn14_42:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_113]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_114]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_115]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_116]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_14
  jne .Lapl_block_fn14_43
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_43]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
  jmp .Lapl_block_fn14_44
.Lapl_block_fn14_43:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
.Lapl_block_fn14_44:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_117]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_118]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_119]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_120]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_14
  jne .Lapl_block_fn14_45
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_71]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
  jmp .Lapl_block_fn14_46
.Lapl_block_fn14_45:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
.Lapl_block_fn14_46:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_121]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_122]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_14
  jne .Lapl_block_fn14_47
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_97]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_91]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
  jmp .Lapl_block_fn14_48
.Lapl_block_fn14_47:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
.Lapl_block_fn14_48:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  lea r8, [rip + .Lapl_pool_109]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_14
  jne .Lapl_block_fn14_49
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_108]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn14_105]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
  jmp .Lapl_block_fn14_50
.Lapl_block_fn14_49:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_14
.Lapl_block_fn14_50:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_14
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_14
.Lapl_epilogue_fn_14:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_15:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_15]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 51
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn15_8]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_15
  jne .Lapl_block_fn15_56
.Lapl_block_fn15_53:
  mov rcx, r12
  mov rdx, 51
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_15
  jne .Lapl_block_fn15_55
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_126]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn15_17]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_fn_13
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn15_19]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
.Lapl_block_fn15_52:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn15_27]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_15
  jne .Lapl_block_fn15_54
  jmp .Lapl_block_fn15_53
.Lapl_block_fn15_55:
  mov rcx, r12
  mov rdx, 51
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
  jmp .Lapl_block_fn15_57
.Lapl_block_fn15_56:
  mov rcx, r12
  mov rdx, 51
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
  jmp .Lapl_block_fn15_57
.Lapl_block_fn15_54:
  mov rcx, r12
  mov rdx, 51
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_15
.Lapl_block_fn15_57:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn15_46]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_15
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_15
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_15
.Lapl_epilogue_fn_15:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_16:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_16]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 58
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn16_8]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_16
  jne .Lapl_block_fn16_63
.Lapl_block_fn16_60:
  mov rcx, r12
  mov rdx, 58
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_16
  jne .Lapl_block_fn16_62
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_126]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn16_17]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_fn_14
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn16_19]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
.Lapl_block_fn16_59:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_125]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn16_27]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_16
  jne .Lapl_block_fn16_61
  jmp .Lapl_block_fn16_60
.Lapl_block_fn16_62:
  mov rcx, r12
  mov rdx, 58
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
  jmp .Lapl_block_fn16_64
.Lapl_block_fn16_63:
  mov rcx, r12
  mov rdx, 58
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
  jmp .Lapl_block_fn16_64
.Lapl_block_fn16_61:
  mov rcx, r12
  mov rdx, 58
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_16
.Lapl_block_fn16_64:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn16_46]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_16
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_16
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_16
.Lapl_epilogue_fn_16:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_17:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_17]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  mov rdx, 65
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_17
.Lapl_block_fn17_66:
  mov rcx, r12
  mov rdx, 65
  lea r8, [rip + .Lapl_pool_130]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_17
  jne .Lapl_block_fn17_67
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_130]
  lea r8, [rip + .Lapl_pool_131]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_17
  jne .Lapl_block_fn17_68
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn17_13]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_17
  jmp .Lapl_block_fn17_69
.Lapl_block_fn17_68:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_130]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn17_21]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_17
.Lapl_block_fn17_69:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_17
  jmp .Lapl_block_fn17_66
.Lapl_block_fn17_67:
  mov rcx, r12
  mov rdx, 65
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn17_31]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_17
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_17
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_17
.Lapl_epilogue_fn_17:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_18:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_18]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_1]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_70
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_135]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_71
.Lapl_block_fn18_70:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_71:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_20]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_138]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_139]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_72
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_73
.Lapl_block_fn18_72:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_40]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_73:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_141]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_138]
  lea r8, [rip + .Lapl_pool_137]
  mov r9, 2
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_138]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_139]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_74
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_138]
  mov r8, 2
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_141]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_75
.Lapl_block_fn18_74:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_75:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 76
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_81
.Lapl_block_fn18_78:
  mov rcx, r12
  mov rdx, 76
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_80
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_80]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_139]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_83
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_144]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_84
.Lapl_block_fn18_83:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_145]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_85
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_104]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_86
.Lapl_block_fn18_85:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_146]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_87
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_122]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_88
.Lapl_block_fn18_87:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_147]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_89
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_148]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_91
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_149]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_92
.Lapl_block_fn18_91:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_92:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 93
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_98
.Lapl_block_fn18_95:
  mov rcx, r12
  mov rdx, 93
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_97
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_168]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_152]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_100
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_96
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_101
.Lapl_block_fn18_100:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_101:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_94:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_96
  jmp .Lapl_block_fn18_95
.Lapl_block_fn18_97:
  mov rcx, r12
  mov rdx, 93
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_99
.Lapl_block_fn18_98:
  mov rcx, r12
  mov rdx, 93
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_99
.Lapl_block_fn18_96:
  mov rcx, r12
  mov rdx, 93
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_99:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 0
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_102
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_153]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_103
.Lapl_block_fn18_102:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_103:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_154]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_224]
  call apl_rt_builtin_split
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_231]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_104
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_12
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_105
.Lapl_block_fn18_104:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_249]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_106
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_108
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_12
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_109
.Lapl_block_fn18_108:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_109:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_110
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_12
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_111
.Lapl_block_fn18_110:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_111:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_112
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_158]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_113
.Lapl_block_fn18_112:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_113:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_107
.Lapl_block_fn18_106:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_159]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_107:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_105:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_114
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_160]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_115
.Lapl_block_fn18_114:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_115:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  lea r8, [rip + .Lapl_pool_79]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  lea r8, [rip + .Lapl_pool_156]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_116
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_161]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_117
.Lapl_block_fn18_116:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_117:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_370]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_90
.Lapl_block_fn18_89:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_148]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_118
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_162]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_391]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_163]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_120
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_162]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_121
.Lapl_block_fn18_120:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_121:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_164]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 122
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_127
.Lapl_block_fn18_124:
  mov rcx, r12
  mov rdx, 122
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_126
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_419]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_152]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_129
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_125
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_130
.Lapl_block_fn18_129:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_130:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_433]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_13
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_435]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_138]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_165]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_131
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_152]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_133
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_13
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_469]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_134
.Lapl_block_fn18_133:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_134:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_132
.Lapl_block_fn18_131:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_132:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  lea r8, [rip + .Lapl_pool_156]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_135
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_166]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_136
.Lapl_block_fn18_135:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_136:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_164]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_503]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_123:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_125
  jmp .Lapl_block_fn18_124
.Lapl_block_fn18_126:
  mov rcx, r12
  mov rdx, 122
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_128
.Lapl_block_fn18_127:
  mov rcx, r12
  mov rdx, 122
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_128
.Lapl_block_fn18_125:
  mov rcx, r12
  mov rdx, 122
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_128:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 0
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_164]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_531]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_137
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_167]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_138
.Lapl_block_fn18_137:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_138:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_162]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_164]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_551]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_119
.Lapl_block_fn18_118:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_fn_13
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_564]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_119:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_90:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_88:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_86:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_84:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_77:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_138]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_79
  jmp .Lapl_block_fn18_78
.Lapl_block_fn18_80:
  mov rcx, r12
  mov rdx, 76
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_82
.Lapl_block_fn18_81:
  mov rcx, r12
  mov rdx, 76
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_82
.Lapl_block_fn18_79:
  mov rcx, r12
  mov rdx, 76
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_82:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_141]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_139
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_607]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_140
.Lapl_block_fn18_139:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_140:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 141
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_142:
  mov rcx, r12
  mov rdx, 141
  lea r8, [rip + .Lapl_pool_169]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_143
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_170]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_169]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_169]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_169]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_144
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_643]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_146
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_148
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_170]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_149
.Lapl_block_fn18_148:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_149:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_147
.Lapl_block_fn18_146:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_147:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_145
.Lapl_block_fn18_144:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_145:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_170]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_150
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_169]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_698]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_151
.Lapl_block_fn18_150:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_151:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_142
.Lapl_block_fn18_143:
  mov rcx, r12
  mov rdx, 141
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_172]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_173]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_717]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_152
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_174]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_174]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_174]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_174]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_154
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_172]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_155
.Lapl_block_fn18_154:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_155:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_153
.Lapl_block_fn18_152:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_153:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_77]
  mov r9, 2
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_156
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_171]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_158
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_173]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_78]
  mov r8, 2
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_159
.Lapl_block_fn18_158:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_159:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_157
.Lapl_block_fn18_156:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_157:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_175]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_176]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 160
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_176]
  lea r8, [rip + .Lapl_pool_78]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_165
.Lapl_block_fn18_162:
  mov rcx, r12
  mov rdx, 160
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_164
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_177]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_824]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_167
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_168
.Lapl_block_fn18_167:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_168:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_175]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_177]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_845]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_848]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_176]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_161:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_176]
  lea r8, [rip + .Lapl_pool_78]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_163
  jmp .Lapl_block_fn18_162
.Lapl_block_fn18_164:
  mov rcx, r12
  mov rdx, 160
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_166
.Lapl_block_fn18_165:
  mov rcx, r12
  mov rdx, 160
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_166
.Lapl_block_fn18_163:
  mov rcx, r12
  mov rdx, 160
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_166:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_175]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn18_874]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  lea r8, [rip + .Lapl_pool_73]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_172]
  lea r8, [rip + .Lapl_pool_173]
  mov r9, 7
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_169
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_179]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_170
.Lapl_block_fn18_169:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_170:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_172]
  lea r8, [rip + .Lapl_pool_173]
  mov r9, 6
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_171
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_172
.Lapl_block_fn18_171:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_172:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_172]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_173
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_174
.Lapl_block_fn18_173:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_174:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_173]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_18
  jne .Lapl_block_fn18_175
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
  jmp .Lapl_block_fn18_176
.Lapl_block_fn18_175:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_18
.Lapl_block_fn18_176:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_168]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_18
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_18
.Lapl_epilogue_fn_18:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_19:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_19]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn19_1]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_184]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 177
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_19
.Lapl_block_fn19_178:
  mov rcx, r12
  mov rdx, 177
  lea r8, [rip + .Lapl_pool_185]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_19
  jne .Lapl_block_fn19_179
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 4
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_94]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 5
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_19
  jne .Lapl_block_fn19_180
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_184]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_19
  jmp .Lapl_block_fn19_179
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_19
  jmp .Lapl_block_fn19_181
.Lapl_block_fn19_180:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_19
.Lapl_block_fn19_181:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_19
  jmp .Lapl_block_fn19_178
.Lapl_block_fn19_179:
  mov rcx, r12
  mov rdx, 177
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_184]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_19
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_19
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_19
.Lapl_epilogue_fn_19:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_20:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_20]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_179]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_182
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_183
.Lapl_block_fn20_182:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_183:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_19]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_184
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  lea r8, [rip + .Lapl_pool_178]
  mov r9, 0
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_185
.Lapl_block_fn20_184:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_186
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_54]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_187
.Lapl_block_fn20_186:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_188
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_73]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_190
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 4
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_191
.Lapl_block_fn20_190:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_191:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_88]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 3
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_189
.Lapl_block_fn20_188:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_187]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_192
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_178]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_109]
  call apl_rt_builtin_contains
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 4
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_193
.Lapl_block_fn20_192:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_193:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_189:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_187:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_185:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 194
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_199
.Lapl_block_fn20_196:
  mov rcx, r12
  mov rdx, 194
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_198
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_139]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_195:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_197
  jmp .Lapl_block_fn20_196
.Lapl_block_fn20_198:
  mov rcx, r12
  mov rdx, 194
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_200
.Lapl_block_fn20_199:
  mov rcx, r12
  mov rdx, 194
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_200
.Lapl_block_fn20_197:
  mov rcx, r12
  mov rdx, 194
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_200:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 201
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_202:
  mov rcx, r12
  mov rdx, 201
  lea r8, [rip + .Lapl_pool_183]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_203
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_204
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_156]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_190]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 206
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 5
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_211
.Lapl_block_fn20_208:
  mov rcx, r12
  mov rdx, 206
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_210
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_156]
  mov r9, 4
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_213
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_156]
  mov r9, 9
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_190]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_214
.Lapl_block_fn20_213:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_214:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_157]
  lea r8, [rip + .Lapl_pool_79]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_215
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_157]
  mov r9, 2
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_217
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_157]
  mov r9, 9
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 9
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_190]
  mov r8, 2
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_218
.Lapl_block_fn20_217:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_218:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_216
.Lapl_block_fn20_215:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_216:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_190]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_219
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_220
.Lapl_block_fn20_219:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_220:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_261]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_207:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 5
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_209
  jmp .Lapl_block_fn20_208
.Lapl_block_fn20_210:
  mov rcx, r12
  mov rdx, 206
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_212
.Lapl_block_fn20_211:
  mov rcx, r12
  mov rdx, 206
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_212
.Lapl_block_fn20_209:
  mov rcx, r12
  mov rdx, 206
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_212:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_205
.Lapl_block_fn20_204:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_291]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 221
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_226
.Lapl_block_fn20_223:
  mov rcx, r12
  mov rdx, 221
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_225
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_308]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_228
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_230
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_322]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_232
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_233
.Lapl_block_fn20_232:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_233:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_231
.Lapl_block_fn20_230:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_183]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_344]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_fn_19
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_234
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_235
.Lapl_block_fn20_234:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_235:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_231:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_229
.Lapl_block_fn20_228:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_229:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_366]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_222:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_85]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_20
  jne .Lapl_block_fn20_224
  jmp .Lapl_block_fn20_223
.Lapl_block_fn20_225:
  mov rcx, r12
  mov rdx, 221
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_227
.Lapl_block_fn20_226:
  mov rcx, r12
  mov rdx, 221
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_227
.Lapl_block_fn20_224:
  mov rcx, r12
  mov rdx, 221
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_227:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
.Lapl_block_fn20_205:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  jmp .Lapl_block_fn20_202
.Lapl_block_fn20_203:
  mov rcx, r12
  mov rdx, 201
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_188]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_192]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn20_400]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_20
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_20
.Lapl_epilogue_fn_20:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_21:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_21]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_194]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn21_4]
  call apl_rt_builtin_split
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  mov rdx, 236
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_21
.Lapl_block_fn21_237:
  mov rcx, r12
  mov rdx, 236
  lea r8, [rip + .Lapl_pool_17]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_21
  jne .Lapl_block_fn21_238
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_17]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  call apl_fn_18
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn21_11]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_21
  jmp .Lapl_block_fn21_237
.Lapl_block_fn21_238:
  mov rcx, r12
  mov rdx, 236
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_21
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_21
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_21
.Lapl_epilogue_fn_21:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_22:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_22]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_196]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  mov rdx, 239
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_22
.Lapl_block_fn22_240:
  mov rcx, r12
  mov rdx, 239
  lea r8, [rip + .Lapl_pool_136]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_22
  jne .Lapl_block_fn22_241
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_136]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  call apl_fn_20
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_22
  jne .Lapl_block_fn22_242
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_22
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_22
  jmp .Lapl_block_fn22_243
.Lapl_block_fn22_242:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_22
.Lapl_block_fn22_243:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_22
  jmp .Lapl_block_fn22_240
.Lapl_block_fn22_241:
  mov rcx, r12
  mov rdx, 239
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_22
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_22
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_22
.Lapl_epilogue_fn_22:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_23:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_23]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_198]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_fn_16
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_200]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_199]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_244
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_200]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  lea r8, [rip + .Lapl_pool_202]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_251
  jmp .Lapl_block_fn23_249
.Lapl_block_fn23_251:
  jmp .Lapl_block_fn23_250
.Lapl_block_fn23_249:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_203]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_247
.Lapl_block_fn23_250:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  lea r8, [rip + .Lapl_pool_204]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_254
  jmp .Lapl_block_fn23_252
.Lapl_block_fn23_254:
  jmp .Lapl_block_fn23_253
.Lapl_block_fn23_252:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_205]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_247
.Lapl_block_fn23_253:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  lea r8, [rip + .Lapl_pool_206]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_257
  jmp .Lapl_block_fn23_255
.Lapl_block_fn23_257:
  jmp .Lapl_block_fn23_256
.Lapl_block_fn23_255:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_207]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_247
.Lapl_block_fn23_256:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  lea r8, [rip + .Lapl_pool_208]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_260
  jmp .Lapl_block_fn23_258
.Lapl_block_fn23_260:
  jmp .Lapl_block_fn23_259
.Lapl_block_fn23_258:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_209]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_247
.Lapl_block_fn23_259:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_201]
  lea r8, [rip + .Lapl_pool_210]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_263
  jmp .Lapl_block_fn23_261
.Lapl_block_fn23_263:
  jmp .Lapl_block_fn23_262
.Lapl_block_fn23_261:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_211]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_247
.Lapl_block_fn23_262:
.Lapl_block_fn23_247:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_23
.Lapl_block_fn23_248:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_245
.Lapl_block_fn23_244:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_200]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_213]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_269
  jmp .Lapl_block_fn23_267
.Lapl_block_fn23_269:
  jmp .Lapl_block_fn23_268
.Lapl_block_fn23_267:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_268:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_214]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_272
  jmp .Lapl_block_fn23_270
.Lapl_block_fn23_272:
  jmp .Lapl_block_fn23_271
.Lapl_block_fn23_270:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_215]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_271:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_216]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_275
  jmp .Lapl_block_fn23_273
.Lapl_block_fn23_275:
  jmp .Lapl_block_fn23_274
.Lapl_block_fn23_273:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_217]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_274:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_218]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_278
  jmp .Lapl_block_fn23_276
.Lapl_block_fn23_278:
  jmp .Lapl_block_fn23_277
.Lapl_block_fn23_276:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_219]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_277:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_220]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_281
  jmp .Lapl_block_fn23_279
.Lapl_block_fn23_281:
  jmp .Lapl_block_fn23_280
.Lapl_block_fn23_279:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_221]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_280:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_222]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_284
  jmp .Lapl_block_fn23_282
.Lapl_block_fn23_284:
  jmp .Lapl_block_fn23_283
.Lapl_block_fn23_282:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_223]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_283:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_224]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_287
  jmp .Lapl_block_fn23_285
.Lapl_block_fn23_287:
  jmp .Lapl_block_fn23_286
.Lapl_block_fn23_285:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_225]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_286:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_226]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_290
  jmp .Lapl_block_fn23_288
.Lapl_block_fn23_290:
  jmp .Lapl_block_fn23_289
.Lapl_block_fn23_288:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_227]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_289:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_212]
  lea r8, [rip + .Lapl_pool_228]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_23
  jne .Lapl_block_fn23_293
  jmp .Lapl_block_fn23_291
.Lapl_block_fn23_293:
  jmp .Lapl_block_fn23_292
.Lapl_block_fn23_291:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_229]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  jmp .Lapl_block_fn23_265
.Lapl_block_fn23_292:
.Lapl_block_fn23_265:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_23
.Lapl_block_fn23_266:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_23
.Lapl_block_fn23_245:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_23
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_23
.Lapl_epilogue_fn_23:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_24:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_24]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_233]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_234]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_235]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_294
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_295
.Lapl_block_fn24_294:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_295:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_236]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_237]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_238]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_233]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_234]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  lea r8, [rip + .Lapl_pool_235]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_296
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_239]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_79]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_297
.Lapl_block_fn24_296:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_297:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 298
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_101]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_303
.Lapl_block_fn24_300:
  mov rcx, r12
  mov rdx, 298
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_302
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_109]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_112]
  call apl_rt_builtin_ord
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_240]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  lea r8, [rip + .Lapl_pool_87]
  mov r9, 3
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_88]
  lea r8, [rip + .Lapl_pool_241]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_305
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_301
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_306
.Lapl_block_fn24_305:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_306:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_299:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_140]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_301
  jmp .Lapl_block_fn24_300
.Lapl_block_fn24_302:
  mov rcx, r12
  mov rdx, 298
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_304
.Lapl_block_fn24_303:
  mov rcx, r12
  mov rdx, 298
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_304
.Lapl_block_fn24_301:
  mov rcx, r12
  mov rdx, 298
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_304:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_240]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_163]
  call apl_rt_builtin_split
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_12
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_242]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_243]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_244]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_242]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_178]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_307
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_245]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_188]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_308
.Lapl_block_fn24_307:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_308:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_198]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_309
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_12
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_246]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_246]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_214]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_247]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_311
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_248]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_224]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_312
.Lapl_block_fn24_311:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_312:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_246]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_244]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_91]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_155]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_239]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 12
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_243]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_310
.Lapl_block_fn24_309:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_310:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_199]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_fn_23
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_249]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_249]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_313
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_250]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_266]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_314
.Lapl_block_fn24_313:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_314:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_244]
  lea r8, [rip + .Lapl_pool_249]
  mov r9, 10
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_243]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 11
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_251]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_242]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_90]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_251]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_249]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 11
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_24
  jne .Lapl_block_fn24_315
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_252]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn24_294]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
  jmp .Lapl_block_fn24_316
.Lapl_block_fn24_315:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_24
.Lapl_block_fn24_316:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_242]
  lea r8, [rip + .Lapl_pool_249]
  mov r9, 10
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_251]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_244]
  lea r8, [rip + .Lapl_pool_249]
  mov r9, 10
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_243]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 13
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_24
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_24
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_24
.Lapl_epilogue_fn_24:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_25:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_25]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_25
  jne .Lapl_block_fn25_317
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_154]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn25_9]
  call apl_rt_builtin_split
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  mov rdx, 319
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_25
.Lapl_block_fn25_320:
  mov rcx, r12
  mov rdx, 319
  lea r8, [rip + .Lapl_pool_17]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_25
  jne .Lapl_block_fn25_321
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_17]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_199]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_fn_24
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn25_17]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_25
  jmp .Lapl_block_fn25_320
.Lapl_block_fn25_321:
  mov rcx, r12
  mov rdx, 319
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_25
  jmp .Lapl_block_fn25_318
.Lapl_block_fn25_317:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_25
.Lapl_block_fn25_318:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_25
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_25
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_25
.Lapl_epilogue_fn_25:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_26:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_26]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_255]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 322
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
.Lapl_block_fn26_323:
  mov rcx, r12
  mov rdx, 322
  lea r8, [rip + .Lapl_pool_256]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_324
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_325
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_326
.Lapl_block_fn26_325:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 2
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_327
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_328
.Lapl_block_fn26_327:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
.Lapl_block_fn26_328:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
.Lapl_block_fn26_326:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_232]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_236]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_334
  jmp .Lapl_block_fn26_332
.Lapl_block_fn26_334:
  jmp .Lapl_block_fn26_333
.Lapl_block_fn26_332:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_333:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_237]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_337
  jmp .Lapl_block_fn26_335
.Lapl_block_fn26_337:
  jmp .Lapl_block_fn26_336
.Lapl_block_fn26_335:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 3
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_336:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_233]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_340
  jmp .Lapl_block_fn26_338
.Lapl_block_fn26_340:
  jmp .Lapl_block_fn26_339
.Lapl_block_fn26_338:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_339:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_234]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_343
  jmp .Lapl_block_fn26_341
.Lapl_block_fn26_343:
  jmp .Lapl_block_fn26_342
.Lapl_block_fn26_341:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_342:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_238]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_346
  jmp .Lapl_block_fn26_344
.Lapl_block_fn26_346:
  jmp .Lapl_block_fn26_345
.Lapl_block_fn26_344:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_345:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_259]
  lea r8, [rip + .Lapl_pool_235]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_349
  jmp .Lapl_block_fn26_347
.Lapl_block_fn26_349:
  jmp .Lapl_block_fn26_348
.Lapl_block_fn26_347:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_257]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_330
.Lapl_block_fn26_348:
.Lapl_block_fn26_330:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
.Lapl_block_fn26_331:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_258]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_26
  jne .Lapl_block_fn26_350
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_351
.Lapl_block_fn26_350:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
.Lapl_block_fn26_351:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
  jmp .Lapl_block_fn26_323
.Lapl_block_fn26_324:
  mov rcx, r12
  mov rdx, 322
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_26
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_26
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_26
.Lapl_epilogue_fn_26:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_27:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_27]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_134]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn27_1]
  call apl_rt_builtin_windows_utf16
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn27_4]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn27_5]
  call apl_rt_builtin_raw_malloc
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_27
  jne .Lapl_block_fn27_352
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_262]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_27
  jmp .Lapl_block_fn27_353
.Lapl_block_fn27_352:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_27
.Lapl_block_fn27_353:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn27_24]
  call apl_rt_builtin_raw_write
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_27
  jne .Lapl_block_fn27_354
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_263]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_27
  jmp .Lapl_block_fn27_355
.Lapl_block_fn27_354:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_27
.Lapl_block_fn27_355:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_27
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_27
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_27
.Lapl_epilogue_fn_27:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_28:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_28]
  mov r8, 3
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_267]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  mov rdx, 356
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_266]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_28
  jne .Lapl_block_fn28_361
.Lapl_block_fn28_358:
  mov rcx, r12
  mov rdx, 356
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_28
  jne .Lapl_block_fn28_360
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_265]
  lea r8, [rip + .Lapl_pool_137]
  mov r9, 8
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn28_20]
  call apl_rt_builtin_int
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_267]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  mov rdx, 10
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_266]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_28
  jne .Lapl_block_fn28_363
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_269]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_267]
  mov r8, 3
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
  jmp .Lapl_block_fn28_364
.Lapl_block_fn28_363:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
.Lapl_block_fn28_364:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
.Lapl_block_fn28_357:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_266]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_28
  jne .Lapl_block_fn28_359
  jmp .Lapl_block_fn28_358
.Lapl_block_fn28_360:
  mov rcx, r12
  mov rdx, 356
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
  jmp .Lapl_block_fn28_362
.Lapl_block_fn28_361:
  mov rcx, r12
  mov rdx, 356
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
  jmp .Lapl_block_fn28_362
.Lapl_block_fn28_359:
  mov rcx, r12
  mov rdx, 356
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_28
.Lapl_block_fn28_362:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_28
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_28
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_28
.Lapl_epilogue_fn_28:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_29:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_29]
  mov r8, 3
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 365
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_272]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_370
.Lapl_block_fn29_367:
  mov rcx, r12
  mov rdx, 365
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_369
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_271]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 10
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_372
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_368
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_373
.Lapl_block_fn29_372:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_373:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_273]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_274]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_374
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_272]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_376
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_41]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_271]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_83]
  mov r9, 8
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 10
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  lea r8, [rip + .Lapl_pool_275]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  lea r8, [rip + .Lapl_pool_276]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_378
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_277]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_273]
  mov r9, 9
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_217]
  mov r8, 10
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_189]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_275]
  mov r8, 9
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_379
.Lapl_block_fn29_378:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_278]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_379:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_377
.Lapl_block_fn29_376:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_278]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_377:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_375
.Lapl_block_fn29_374:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_275]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_276]
  mov r9, 5
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_380
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_278]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_381
.Lapl_block_fn29_380:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_381:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_375:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn29_125]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn29_126]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_366:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_272]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_29
  jne .Lapl_block_fn29_368
  jmp .Lapl_block_fn29_367
.Lapl_block_fn29_369:
  mov rcx, r12
  mov rdx, 365
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_371
.Lapl_block_fn29_370:
  mov rcx, r12
  mov rdx, 365
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
  jmp .Lapl_block_fn29_371
.Lapl_block_fn29_368:
  mov rcx, r12
  mov rdx, 365
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_29
.Lapl_block_fn29_371:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_129]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn29_152]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_29
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_29
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_29
.Lapl_epilogue_fn_29:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_30:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_30]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_280]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_30
  jne .Lapl_block_fn30_382
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_280]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_281]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn30_12]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_30
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_30
  jmp .Lapl_block_fn30_383
.Lapl_block_fn30_382:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_30
.Lapl_block_fn30_383:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_280]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_281]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn30_25]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_30
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_30
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_30
.Lapl_epilogue_fn_30:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_31:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_31]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_283]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_31
  jne .Lapl_block_fn31_384
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_31
  jmp .Lapl_block_fn31_385
.Lapl_block_fn31_384:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_31
.Lapl_block_fn31_385:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_284]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_31
  jne .Lapl_block_fn31_386
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_285]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn31_34]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_31
  jmp .Lapl_block_fn31_387
.Lapl_block_fn31_386:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_31
.Lapl_block_fn31_387:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_283]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn31_46]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_31
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_31
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_31
.Lapl_epilogue_fn_31:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_32:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_32]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_fn_17
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_287]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_287]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_283]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_287]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_288]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_388
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_289]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_24]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_389
.Lapl_block_fn32_388:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
.Lapl_block_fn32_389:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_287]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_fn_27
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_290]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_277]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_37]
  call apl_rt_builtin_raw_malloc
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_291]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_290]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_292]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_291]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_fn_2
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  lea r8, [rip + .Lapl_pool_292]
  mov r9, 4
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_390
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_293]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_58]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_391
.Lapl_block_fn32_390:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
.Lapl_block_fn32_391:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_291]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 10
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_72]
  call apl_rt_builtin_raw_read
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_85]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_fn_29
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 392
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_80]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_397
.Lapl_block_fn32_394:
  mov rcx, r12
  mov rdx, 392
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_396
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_399
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_395
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_400
.Lapl_block_fn32_399:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
.Lapl_block_fn32_400:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_105]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 9
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
.Lapl_block_fn32_393:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn32_114]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_32
  jne .Lapl_block_fn32_395
  jmp .Lapl_block_fn32_394
.Lapl_block_fn32_396:
  mov rcx, r12
  mov rdx, 392
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_398
.Lapl_block_fn32_397:
  mov rcx, r12
  mov rdx, 392
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
  jmp .Lapl_block_fn32_398
.Lapl_block_fn32_395:
  mov rcx, r12
  mov rdx, 392
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_32
.Lapl_block_fn32_398:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_32
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_32
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_32
.Lapl_epilogue_fn_32:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_33:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_33]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_295]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_296]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn33_3]
  call apl_rt_builtin_raw_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  call apl_fn_32
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_297]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn33_8]
  call apl_rt_builtin_raw_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_297]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_33
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_33
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_33
.Lapl_epilogue_fn_33:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_34:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_34]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_299]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  lea r8, [rip + .Lapl_pool_185]
  mov r9, 0
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_34
  jne .Lapl_block_fn34_401
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_34
  jmp .Lapl_block_fn34_402
.Lapl_block_fn34_401:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_34
.Lapl_block_fn34_402:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  mov r8, 1
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_34
  jne .Lapl_block_fn34_403
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_132]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn34_31]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_34
  jmp .Lapl_block_fn34_404
.Lapl_block_fn34_403:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_34
.Lapl_block_fn34_404:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn34_42]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_34
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_34
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_34
.Lapl_epilogue_fn_34:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_35:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_35]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  mov rdx, 405
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_35
.Lapl_block_fn35_406:
  mov rcx, r12
  mov rdx, 405
  lea r8, [rip + .Lapl_pool_34]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_35
  jne .Lapl_block_fn35_407
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  call apl_fn_34
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_35
  jne .Lapl_block_fn35_408
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_35
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_35
  jmp .Lapl_block_fn35_409
.Lapl_block_fn35_408:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_35
.Lapl_block_fn35_409:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_35
  jmp .Lapl_block_fn35_406
.Lapl_block_fn35_407:
  mov rcx, r12
  mov rdx, 405
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_35
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_35
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_35
.Lapl_epilogue_fn_35:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_36:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_36]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  call apl_fn_31
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  call apl_fn_27
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  call apl_fn_3
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_36
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_36
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_36
.Lapl_epilogue_fn_36:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_37:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_37]
  mov r8, 1
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_295]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_296]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn37_3]
  call apl_rt_builtin_raw_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  call apl_fn_36
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_304]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn37_8]
  call apl_rt_builtin_raw_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_304]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_37
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_37
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_37
.Lapl_epilogue_fn_37:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_38:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_38]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_38
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_93]
  lea r8, [rip + .Lapl_pool_306]
  mov r9, 11
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_38
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  mov r8, 13
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_38
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_38
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_38
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_38
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_38
.Lapl_epilogue_fn_38:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_39:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_39]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_fn_4
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_308]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_309]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 410
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_309]
  mov r9, 3
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_39
  jne .Lapl_block_fn39_415
.Lapl_block_fn39_412:
  mov rcx, r12
  mov rdx, 410
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_39
  jne .Lapl_block_fn39_414
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_308]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_fn_38
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_39
  jne .Lapl_block_fn39_417
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_95]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn39_25]
  call apl_rt_builtin_char
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_310]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn39_29]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_fn_27
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_fn_5
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_311]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_311]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_311]
  lea r8, [rip + .Lapl_pool_181]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_311]
  lea r8, [rip + .Lapl_pool_179]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_311]
  lea r8, [rip + .Lapl_pool_247]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_39
  jne .Lapl_block_fn39_419
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn39_54]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  jmp .Lapl_block_fn39_420
.Lapl_block_fn39_419:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
.Lapl_block_fn39_420:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  jmp .Lapl_block_fn39_418
.Lapl_block_fn39_417:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
.Lapl_block_fn39_418:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_191]
  mov r8, 3
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
.Lapl_block_fn39_411:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_309]
  mov r9, 3
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_39
  jne .Lapl_block_fn39_413
  jmp .Lapl_block_fn39_412
.Lapl_block_fn39_414:
  mov rcx, r12
  mov rdx, 410
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  jmp .Lapl_block_fn39_416
.Lapl_block_fn39_415:
  mov rcx, r12
  mov rdx, 410
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
  jmp .Lapl_block_fn39_416
.Lapl_block_fn39_413:
  mov rcx, r12
  mov rdx, 410
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_39
.Lapl_block_fn39_416:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_39
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_39
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_39
.Lapl_epilogue_fn_39:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_40:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_40]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_295]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_296]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn40_3]
  call apl_rt_builtin_raw_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  call apl_fn_39
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_313]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn40_7]
  call apl_rt_builtin_raw_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_313]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_40
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_40
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_40
.Lapl_epilogue_fn_40:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_41:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_41]
  mov r8, 2
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_421
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_240]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_422
.Lapl_block_fn41_421:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_422:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_231]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_154]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_19]
  call apl_rt_builtin_split
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 423
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_424:
  mov rcx, r12
  mov rdx, 423
  lea r8, [rip + .Lapl_pool_317]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_425
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  lea r8, [rip + .Lapl_pool_73]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_426
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_318]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_427
.Lapl_block_fn41_426:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_427:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_163]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_428
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_slice
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_11
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  lea r8, [rip + .Lapl_pool_73]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_430
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_319]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_431
.Lapl_block_fn41_430:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_431:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_33
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_71]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_429
.Lapl_block_fn41_428:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_320]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_432
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_40
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 434
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_435:
  mov rcx, r12
  mov rdx, 434
  lea r8, [rip + .Lapl_pool_321]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_436
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_321]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_89]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_435
.Lapl_block_fn41_436:
  mov rcx, r12
  mov rdx, 434
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_433
.Lapl_block_fn41_432:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_33
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_102]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_433:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_429:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_424
.Lapl_block_fn41_425:
  mov rcx, r12
  mov rdx, 423
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_113]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_437
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_322]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_438
.Lapl_block_fn41_437:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_438:
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_323]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 439
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_135]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_444
.Lapl_block_fn41_441:
  mov rcx, r12
  mov rdx, 439
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_443
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_143]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_143]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_35
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_324]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 446
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_155]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_451
.Lapl_block_fn41_448:
  mov rcx, r12
  mov rdx, 446
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_450
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  lea r8, [rip + .Lapl_pool_150]
  mov r9, 1
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_453
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_169]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_34
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_455
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_151]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_177]
  call apl_rt_builtin_dict_index_named
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_457
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  lea r8, [rip + .Lapl_pool_137]
  mov r9, 3
  call apl_rt_binary_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_459
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_324]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_460
.Lapl_block_fn41_459:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_460:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_458
.Lapl_block_fn41_457:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_461
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_324]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_462
.Lapl_block_fn41_461:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_462:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_458:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_456
.Lapl_block_fn41_455:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_456:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_454
.Lapl_block_fn41_453:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_454:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_447:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_150]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_230]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_449
  jmp .Lapl_block_fn41_448
.Lapl_block_fn41_450:
  mov rcx, r12
  mov rdx, 446
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_452
.Lapl_block_fn41_451:
  mov rcx, r12
  mov rdx, 446
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_452
.Lapl_block_fn41_449:
  mov rcx, r12
  mov rdx, 446
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_452:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_324]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_463
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_323]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_253]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_464
.Lapl_block_fn41_463:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_464:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_440:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_137]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn41_267]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 3
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_41
  jne .Lapl_block_fn41_442
  jmp .Lapl_block_fn41_441
.Lapl_block_fn41_443:
  mov rcx, r12
  mov rdx, 439
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_445
.Lapl_block_fn41_444:
  mov rcx, r12
  mov rdx, 439
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
  jmp .Lapl_block_fn41_445
.Lapl_block_fn41_442:
  mov rcx, r12
  mov rdx, 439
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_41
.Lapl_block_fn41_445:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_323]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_41
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_41
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_41
.Lapl_epilogue_fn_41:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_42:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_42]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn42_1]
  call apl_rt_builtin_raw_malloc
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  call apl_fn_9
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn42_9]
  call apl_rt_builtin_raw_read
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_42
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_42
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_42
.Lapl_epilogue_fn_42:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_43:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_43]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_295]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_296]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn43_3]
  call apl_rt_builtin_raw_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  call apl_fn_42
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_327]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn43_7]
  call apl_rt_builtin_raw_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_327]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_43
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_43
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_43
.Lapl_epilogue_fn_43:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_44:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_44]
  mov r8, 4
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_22
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_465
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_466
.Lapl_block_fn44_465:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_466:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn44_19]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_467
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_332]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_333]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_333]
  lea r8, [rip + .Lapl_pool_334]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_469
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_470
.Lapl_block_fn44_469:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_470:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_333]
  lea r8, [rip + .Lapl_pool_335]
  mov r9, 10
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_97]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 8
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_26
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_471
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_472
.Lapl_block_fn44_471:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_472:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_468
.Lapl_block_fn44_467:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_468:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn44_76]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_473
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_337]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_26
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_475
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_476
.Lapl_block_fn44_475:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_476:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_474
.Lapl_block_fn44_473:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_474:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn44_111]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_477
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_26
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_479
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_480
.Lapl_block_fn44_479:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_480:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_478
.Lapl_block_fn44_477:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_478:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn44_146]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_481
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_338]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_268]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_fn_26
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_44
  jne .Lapl_block_fn44_483
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_484
.Lapl_block_fn44_483:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_484:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
  jmp .Lapl_block_fn44_482
.Lapl_block_fn44_481:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_44
.Lapl_block_fn44_482:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_44
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_44
.Lapl_epilogue_fn_44:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_45:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_45]
  mov r8, 5
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_145]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_30
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_31
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_27
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_344]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_345]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_13]
  call apl_rt_builtin_raw_malloc
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_344]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_6
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_485
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_347]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_486
.Lapl_block_fn45_485:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_486:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_487
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_0
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_51]
  call apl_rt_builtin_windows_retire_handle
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_349]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_350]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_489
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_344]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_6
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_491
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_347]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_492
.Lapl_block_fn45_491:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_492:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_493
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_0
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_102]
  call apl_rt_builtin_windows_retire_handle
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_495
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_351]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_352]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_113]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_353]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_117]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_496
.Lapl_block_fn45_495:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_496:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_494
.Lapl_block_fn45_493:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_494:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_490
.Lapl_block_fn45_489:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_74]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_497
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_351]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_352]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_151]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_353]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_155]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_498
.Lapl_block_fn45_497:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_498:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_490:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_488
.Lapl_block_fn45_487:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_488:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 499
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_504
.Lapl_block_fn45_501:
  mov rcx, r12
  mov rdx, 499
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_503
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_345]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_188]
  call apl_rt_builtin_raw_read
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_354]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_355]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_29
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  lea r8, [rip + .Lapl_pool_240]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  lea r8, [rip + .Lapl_pool_356]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_506
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_180]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_28
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_30
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_358]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_38
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_508
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_510
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_217]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_38
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_35
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_512
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_234]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_513
.Lapl_block_fn45_512:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_513:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_511
.Lapl_block_fn45_510:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_511:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_509
.Lapl_block_fn45_508:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_35
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_514
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_329]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_71]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_44
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_516
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_269]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_517
.Lapl_block_fn45_516:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_517:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_515
.Lapl_block_fn45_514:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_515:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_509:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_507
.Lapl_block_fn45_506:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_507:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_16]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_7
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 0
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_518
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_0
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  lea r8, [rip + .Lapl_pool_360]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_520
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_361]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_352]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_348]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_311]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_353]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_315]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_521
.Lapl_block_fn45_520:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_521:
  mov rcx, r12
  mov rdx, 2
  call apl_rt_unwind
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_502
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_519
.Lapl_block_fn45_518:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_519:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_500:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_45
  jne .Lapl_block_fn45_502
  jmp .Lapl_block_fn45_501
.Lapl_block_fn45_503:
  mov rcx, r12
  mov rdx, 499
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_505
.Lapl_block_fn45_504:
  mov rcx, r12
  mov rdx, 499
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
  jmp .Lapl_block_fn45_505
.Lapl_block_fn45_502:
  mov rcx, r12
  mov rdx, 499
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_45
.Lapl_block_fn45_505:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_fn_8
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn45_354]
  call apl_rt_builtin_windows_retire_handle
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_341]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_45
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_45
.Lapl_epilogue_fn_45:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_46:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_46]
  mov r8, 5
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_295]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_296]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn46_3]
  call apl_rt_builtin_raw_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_316]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  call apl_fn_45
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_363]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn46_12]
  call apl_rt_builtin_raw_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_363]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_46
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_46
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_46
.Lapl_epilogue_fn_46:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_47:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_47]
  mov r8, 3
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_1
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_364]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_43
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 0
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 522
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_523:
  mov rcx, r12
  mov rdx, 522
  lea r8, [rip + .Lapl_pool_34]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_524
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_37
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  lea r8, [rip + .Lapl_pool_366]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_358]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_38
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 1
  call apl_rt_unary
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_525
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_367]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_34]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_526
.Lapl_block_fn47_525:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_357]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_217]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_38
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_527
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_368]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_52]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_528
.Lapl_block_fn47_527:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_34]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_62]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_528:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_526:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_523
.Lapl_block_fn47_524:
  mov rcx, r12
  mov rdx, 522
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_79]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 529
  call apl_rt_loop_enter_dynamic
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_75]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_534
.Lapl_block_fn47_531:
  mov rcx, r12
  mov rdx, 529
  call apl_rt_loop_check
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_533
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_83]
  call apl_rt_builtin_pop
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_340]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_301]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_331]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_46
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_124]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 536
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_537:
  mov rcx, r12
  mov rdx, 536
  lea r8, [rip + .Lapl_pool_281]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_538
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_281]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_110]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_537
.Lapl_block_fn47_538:
  mov rcx, r12
  mov rdx, 536
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_530:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_365]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_119]
  call apl_rt_builtin_len
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  mov r8, 2
  call apl_rt_binary_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_532
  jmp .Lapl_block_fn47_531
.Lapl_block_fn47_533:
  mov rcx, r12
  mov rdx, 529
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_535
.Lapl_block_fn47_534:
  mov rcx, r12
  mov rdx, 529
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_535
.Lapl_block_fn47_532:
  mov rcx, r12
  mov rdx, 529
  call apl_rt_loop_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_535:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_369]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_342]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_139]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_370]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_142]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_371]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_fn_1
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_364]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 9
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_147]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_372]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 7
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn47_151]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_343]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_47
  jne .Lapl_block_fn47_539
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
  jmp .Lapl_block_fn47_540
.Lapl_block_fn47_539:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_47
.Lapl_block_fn47_540:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_47
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_47
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_47
.Lapl_epilogue_fn_47:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_48:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_48]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_374]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_375]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_374]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_376]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_374]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_377]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_378]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_379]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_378]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_380]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_378]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_381]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_378]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_382]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_383]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_384]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_385]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_384]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_386]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_387]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_388]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_389]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_390]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_391]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_392]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_391]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_393]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_394]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_393]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_395]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_396]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_397]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_398]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_389]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 17
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_399]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_401]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_399]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 541
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_542:
  mov rcx, r12
  mov rdx, 541
  lea r8, [rip + .Lapl_pool_317]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_543
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_401]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_18
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_20
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_544
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_402]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_403]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_105]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_545
.Lapl_block_fn48_544:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_545:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_542
.Lapl_block_fn48_543:
  mov rcx, r12
  mov rdx, 541
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_404]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_405]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_404]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_406]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_407]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_408]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_409]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_410]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_411]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_412]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 4
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 6
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_413]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_413]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 546
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_547:
  mov rcx, r12
  mov rdx, 546
  lea r8, [rip + .Lapl_pool_317]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_548
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_401]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_24
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 1
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_26
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_181]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_549
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_414]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_182]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_550
.Lapl_block_fn48_549:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_550:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_547
.Lapl_block_fn48_548:
  mov rcx, r12
  mov rdx, 546
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_415]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_416]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_417]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_418]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_417]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_16
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_416]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_419]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_15
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_420]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_421]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_17
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_422]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_423]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_424]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_375]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_30
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_425]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_426]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_427]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_375]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_fn_30
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_428]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 6
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_429]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_429]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 551
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_552:
  mov rcx, r12
  mov rdx, 551
  lea r8, [rip + .Lapl_pool_317]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_553
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_401]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_554
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_430]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_317]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_index
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 3
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_252]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  mov r8, 1
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_555
.Lapl_block_fn48_554:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_555:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_552
.Lapl_block_fn48_553:
  mov rcx, r12
  mov rdx, 551
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_431]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_401]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_268]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_432]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_271]
  call apl_rt_builtin_str
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_359]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn48_275]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_400]
  lea r8, [rip + .Lapl_pool_67]
  mov r9, 2
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_48
  jne .Lapl_block_fn48_556
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_83]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
  jmp .Lapl_block_fn48_557
.Lapl_block_fn48_556:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_48
.Lapl_block_fn48_557:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_48
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_48
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_48
.Lapl_epilogue_fn_48:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_49:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_49]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_434]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_435]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_436]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_437]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_438]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_439]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_440]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_441]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_442]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_out
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_67]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_49
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_49
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_49
.Lapl_epilogue_fn_49:
  add rsp, 40
  pop r12
  pop rbp
  ret
.p2align 4
apl_fn_50:
  push rbp
  mov rbp, rsp
  push r12
  sub rsp, 40
  mov r12, rcx
  mov rcx, r12
  lea rdx, [rip + .Lapl_params_50]
  mov r8, 0
  call apl_rt_function_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_249]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_445]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_446]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_77]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_447]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_446]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_76]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_448]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_449]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_169]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_450]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_449]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_451]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_452]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_453]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_451]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_454]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_455]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_456]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_454]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_457]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_458]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_459]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_457]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_460]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_86]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_461]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_460]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_261]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_462]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_44]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_246]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_463]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_44]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_464]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_346]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_465]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_464]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_466]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_185]
  call apl_rt_named_input
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_467]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_10
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_468]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_464]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_558
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_49
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_559
.Lapl_block_fn50_558:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_559:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_460]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_560
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_460]
  lea r8, [rip + .Lapl_pool_469]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_562
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_48
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_563
.Lapl_block_fn50_562:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_563:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_470]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_460]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 2
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_73]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn50_95]
  call apl_rt_builtin_join
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_561
.Lapl_block_fn50_560:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_561:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_14]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_44]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 7
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_564
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_471]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_565
.Lapl_block_fn50_564:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_565:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_468]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 1
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_566
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_468]
  lea r8, [rip + .Lapl_pool_472]
  mov r9, 0
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_568
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_569
.Lapl_block_fn50_568:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_468]
  lea r8, [rip + .Lapl_pool_473]
  mov r9, 1
  call apl_rt_binary_load_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_570
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_474]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_74]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_error_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_571
.Lapl_block_fn50_570:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_571:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_569:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_567
.Lapl_block_fn50_566:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_567:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_446]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_449]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_451]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_454]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_457]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 6
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_572
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_468]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_574
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_49
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 2
  call apl_rt_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_575
.Lapl_block_fn50_574:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_575:
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_573
.Lapl_block_fn50_572:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_573:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_binary
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_branch_false
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_576
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_145]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  mov r8, 0
  call apl_rt_assign
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_577
.Lapl_block_fn50_576:
  mov rcx, r12
  call apl_rt_scope_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_577:
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_449]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_25
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_475]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_454]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_25
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 578
  call apl_rt_pick_enter
  test eax, eax
  jne .Lapl_epilogue_fn_50
.Lapl_block_fn50_579:
  mov rcx, r12
  mov rdx, 578
  lea r8, [rip + .Lapl_pool_256]
  call apl_rt_pick_next
  test eax, eax
  js .Lapl_epilogue_fn_50
  jne .Lapl_block_fn50_580
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_475]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_256]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_targets_fn50_235]
  call apl_rt_builtin_add
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_drop
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_scope_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  jmp .Lapl_block_fn50_579
.Lapl_block_fn50_580:
  mov rcx, r12
  mov rdx, 578
  call apl_rt_pick_exit
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_444]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_21
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_336]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_140]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_25
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_475]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_451]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_25
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_457]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_142]
  call apl_rt_push_const
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_25
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 5
  call apl_rt_list
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_declare_vtime
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_446]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_41
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_330]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  lea rdx, [rip + .Lapl_pool_315]
  call apl_rt_load
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_fn_47
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_50
  mov rcx, r12
  call apl_rt_push_none
  test eax, eax
  jne .Lapl_epilogue_fn_50
  mov rcx, r12
  mov rdx, 0
  call apl_rt_return
  jmp .Lapl_epilogue_fn_50
.Lapl_epilogue_fn_50:
  add rsp, 40
  pop r12
  pop rbp
  ret
.section .rdata,"dr"
.balign 8
.Lapl_pool_0:
  .quad 0
  .quad 21
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 76, 97, 115, 116, 69, 114, 114, 111, 114
  .balign 8
.Lapl_pool_1:
  .quad 3
  .quad 12
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 100, 108, 108
  .balign 8
.Lapl_pool_2:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 48
  .balign 8
.Lapl_pool_3:
  .quad 3
  .quad 12
  .byte 71, 101, 116, 76, 97, 115, 116, 69, 114, 114, 111, 114
  .balign 8
.Lapl_pool_4:
  .quad 3
  .quad 3
  .byte 85, 51, 50
  .balign 8
.Lapl_pool_5:
  .quad 0
  .quad 18
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 49
  .balign 8
.Lapl_pool_6:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 50
  .balign 8
.Lapl_pool_7:
  .quad 0
  .quad 23
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 84, 105, 99, 107, 67, 111, 117, 110, 116, 54, 52
  .balign 8
.Lapl_pool_8:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 51
  .balign 8
.Lapl_pool_9:
  .quad 3
  .quad 14
  .byte 71, 101, 116, 84, 105, 99, 107, 67, 111, 117, 110, 116, 54, 52
  .balign 8
.Lapl_pool_10:
  .quad 3
  .quad 3
  .byte 85, 54, 52
  .balign 8
.Lapl_pool_11:
  .quad 0
  .quad 18
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 52
  .balign 8
.Lapl_pool_12:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 53
  .balign 8
.Lapl_pool_13:
  .quad 0
  .quad 25
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 70, 117, 108, 108, 80, 97, 116, 104, 78, 97, 109, 101, 87
  .balign 8
.Lapl_pool_14:
  .quad 0
  .quad 4
  .byte 112, 97, 116, 104
  .balign 8
.Lapl_pool_15:
  .quad 0
  .quad 8
  .byte 99, 97, 112, 97, 99, 105, 116, 121
  .balign 8
.Lapl_pool_16:
  .quad 0
  .quad 6
  .byte 98, 117, 102, 102, 101, 114
  .balign 8
.Lapl_pool_17:
  .quad 0
  .quad 4
  .byte 112, 97, 114, 116
  .balign 8
.Lapl_pool_18:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 54
  .balign 8
.Lapl_pool_19:
  .quad 3
  .quad 16
  .byte 71, 101, 116, 70, 117, 108, 108, 80, 97, 116, 104, 78, 97, 109, 101, 87
  .balign 8
.Lapl_pool_20:
  .quad 3
  .quad 3
  .byte 80, 116, 114
  .balign 8
.Lapl_pool_21:
  .quad 0
  .quad 18
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 55
  .balign 8
.Lapl_pool_22:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 56
  .balign 8
.Lapl_pool_23:
  .quad 0
  .quad 27
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 70, 105, 108, 101, 65, 116, 116, 114, 105, 98, 117, 116, 101, 115, 87
  .balign 8
.Lapl_pool_24:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 57
  .balign 8
.Lapl_pool_25:
  .quad 3
  .quad 18
  .byte 71, 101, 116, 70, 105, 108, 101, 65, 116, 116, 114, 105, 98, 117, 116, 101, 115, 87
  .balign 8
.Lapl_pool_26:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 49, 48
  .balign 8
.Lapl_pool_27:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 49, 49
  .balign 8
.Lapl_pool_28:
  .quad 0
  .quad 25
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 76, 111, 103, 105, 99, 97, 108, 68, 114, 105, 118, 101, 115
  .balign 8
.Lapl_pool_29:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 49, 50
  .balign 8
.Lapl_pool_30:
  .quad 3
  .quad 16
  .byte 71, 101, 116, 76, 111, 103, 105, 99, 97, 108, 68, 114, 105, 118, 101, 115
  .balign 8
.Lapl_pool_31:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 49, 51
  .balign 8
.Lapl_pool_32:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 49, 52
  .balign 8
.Lapl_pool_33:
  .quad 0
  .quad 22
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 68, 114, 105, 118, 101, 84, 121, 112, 101, 87
  .balign 8
.Lapl_pool_34:
  .quad 0
  .quad 4
  .byte 114, 111, 111, 116
  .balign 8
.Lapl_pool_35:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 49, 53
  .balign 8
.Lapl_pool_36:
  .quad 3
  .quad 13
  .byte 71, 101, 116, 68, 114, 105, 118, 101, 84, 121, 112, 101, 87
  .balign 8
.Lapl_pool_37:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 49, 54
  .balign 8
.Lapl_pool_38:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 49, 55
  .balign 8
.Lapl_pool_39:
  .quad 0
  .quad 25
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 70, 105, 110, 100, 70, 105, 114, 115, 116, 70, 105, 108, 101, 69, 120, 87
  .balign 8
.Lapl_pool_40:
  .quad 0
  .quad 10
  .byte 105, 110, 102, 111, 95, 108, 101, 118, 101, 108
  .balign 8
.Lapl_pool_41:
  .quad 0
  .quad 4
  .byte 100, 97, 116, 97
  .balign 8
.Lapl_pool_42:
  .quad 0
  .quad 6
  .byte 115, 101, 97, 114, 99, 104
  .balign 8
.Lapl_pool_43:
  .quad 0
  .quad 6
  .byte 102, 105, 108, 116, 101, 114
  .balign 8
.Lapl_pool_44:
  .quad 0
  .quad 5
  .byte 102, 108, 97, 103, 115
  .balign 8
.Lapl_pool_45:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 49, 56
  .balign 8
.Lapl_pool_46:
  .quad 3
  .quad 16
  .byte 70, 105, 110, 100, 70, 105, 114, 115, 116, 70, 105, 108, 101, 69, 120, 87
  .balign 8
.Lapl_pool_47:
  .quad 3
  .quad 3
  .byte 73, 51, 50
  .balign 8
.Lapl_pool_48:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 49, 57
  .balign 8
.Lapl_pool_49:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 50, 48
  .balign 8
.Lapl_pool_50:
  .quad 0
  .quad 22
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 70, 105, 110, 100, 78, 101, 120, 116, 70, 105, 108, 101, 87
  .balign 8
.Lapl_pool_51:
  .quad 0
  .quad 6
  .byte 104, 97, 110, 100, 108, 101
  .balign 8
.Lapl_pool_52:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 50, 49
  .balign 8
.Lapl_pool_53:
  .quad 3
  .quad 13
  .byte 70, 105, 110, 100, 78, 101, 120, 116, 70, 105, 108, 101, 87
  .balign 8
.Lapl_pool_54:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 50, 50
  .balign 8
.Lapl_pool_55:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 50, 51
  .balign 8
.Lapl_pool_56:
  .quad 0
  .quad 18
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 70, 105, 110, 100, 67, 108, 111, 115, 101
  .balign 8
.Lapl_pool_57:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 50, 52
  .balign 8
.Lapl_pool_58:
  .quad 3
  .quad 9
  .byte 70, 105, 110, 100, 67, 108, 111, 115, 101
  .balign 8
.Lapl_pool_59:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 50, 53
  .balign 8
.Lapl_pool_60:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 50, 54
  .balign 8
.Lapl_pool_61:
  .quad 0
  .quad 32
  .byte 107, 101, 114, 110, 101, 108, 51, 50, 46, 71, 101, 116, 83, 121, 115, 116, 101, 109, 84, 105, 109, 101, 65, 115, 70, 105, 108, 101, 84, 105, 109, 101
  .balign 8
.Lapl_pool_62:
  .quad 0
  .quad 17
  .byte 97, 112, 108, 100, 108, 108, 95, 108, 105, 98, 114, 97, 114, 121, 95, 50, 55
  .balign 8
.Lapl_pool_63:
  .quad 3
  .quad 23
  .byte 71, 101, 116, 83, 121, 115, 116, 101, 109, 84, 105, 109, 101, 65, 115, 70, 105, 108, 101, 84, 105, 109, 101
  .balign 8
.Lapl_pool_64:
  .quad 3
  .quad 4
  .byte 86, 111, 105, 100
  .balign 8
.Lapl_pool_65:
  .quad 0
  .quad 19
  .byte 97, 112, 108, 100, 108, 108, 95, 112, 114, 111, 99, 101, 100, 117, 114, 101, 95, 50, 56
  .balign 8
.Lapl_pool_66:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 100, 108, 108, 95, 114, 101, 115, 117, 108, 116, 95, 50, 57
  .balign 8
.Lapl_pool_67:
  .quad 1
  .quad 8
  .quad 0
  .balign 8
.Lapl_pool_68:
  .quad 0
  .quad 3
  .byte 97, 114, 103
  .balign 8
.Lapl_pool_69:
  .quad 0
  .quad 4
  .byte 102, 117, 108, 108
  .balign 8
.Lapl_pool_70:
  .quad 0
  .quad 5
  .byte 115, 104, 111, 114, 116
  .balign 8
.Lapl_pool_71:
  .quad 0
  .quad 4
  .byte 110, 97, 109, 101
  .balign 8
.Lapl_pool_72:
  .quad 3
  .quad 18
  .byte 68, 117, 112, 108, 105, 99, 97, 116, 101, 32, 111, 112, 116, 105, 111, 110, 58, 32
  .balign 8
.Lapl_pool_73:
  .quad 3
  .quad 0
  .balign 8
.Lapl_pool_74:
  .quad 1
  .quad 8
  .quad 2
  .balign 8
.Lapl_pool_75:
  .quad 0
  .quad 4
  .byte 116, 114, 105, 109
  .balign 8
.Lapl_pool_76:
  .quad 0
  .quad 1
  .byte 115
  .balign 8
.Lapl_pool_77:
  .quad 0
  .quad 1
  .byte 97
  .balign 8
.Lapl_pool_78:
  .quad 0
  .quad 1
  .byte 98
  .balign 8
.Lapl_pool_79:
  .quad 1
  .quad 8
  .quad -1
  .balign 8
.Lapl_pool_80:
  .quad 3
  .quad 1
  .byte 97
  .balign 8
.Lapl_pool_81:
  .quad 3
  .quad 1
  .byte 32
  .balign 8
.Lapl_pool_82:
  .quad 3
  .quad 1
  .byte 9
  .balign 8
.Lapl_pool_83:
  .quad 1
  .quad 8
  .quad 1
  .balign 8
.Lapl_pool_84:
  .quad 0
  .quad 4
  .byte 117, 105, 110, 116
  .balign 8
.Lapl_pool_85:
  .quad 0
  .quad 1
  .byte 110
  .balign 8
.Lapl_pool_86:
  .quad 0
  .quad 1
  .byte 99
  .balign 8
.Lapl_pool_87:
  .quad 1
  .quad 8
  .quad 48
  .balign 8
.Lapl_pool_88:
  .quad 0
  .quad 1
  .byte 100
  .balign 8
.Lapl_pool_89:
  .quad 1
  .quad 8
  .quad 9
  .balign 8
.Lapl_pool_90:
  .quad 1
  .quad 8
  .quad 9223372036854775807
  .balign 8
.Lapl_pool_91:
  .quad 1
  .quad 8
  .quad 10
  .balign 8
.Lapl_pool_92:
  .quad 0
  .quad 10
  .byte 108, 111, 119, 101, 114, 95, 99, 104, 97, 114
  .balign 8
.Lapl_pool_93:
  .quad 0
  .quad 5
  .byte 118, 97, 108, 117, 101
  .balign 8
.Lapl_pool_94:
  .quad 0
  .quad 4
  .byte 99, 111, 100, 101
  .balign 8
.Lapl_pool_95:
  .quad 1
  .quad 8
  .quad 65
  .balign 8
.Lapl_pool_96:
  .quad 1
  .quad 8
  .quad 90
  .balign 8
.Lapl_pool_97:
  .quad 1
  .quad 8
  .quad 32
  .balign 8
.Lapl_pool_98:
  .quad 1
  .quad 8
  .quad 192
  .balign 8
.Lapl_pool_99:
  .quad 1
  .quad 8
  .quad 214
  .balign 8
.Lapl_pool_100:
  .quad 1
  .quad 8
  .quad 216
  .balign 8
.Lapl_pool_101:
  .quad 1
  .quad 8
  .quad 222
  .balign 8
.Lapl_pool_102:
  .quad 1
  .quad 8
  .quad 913
  .balign 8
.Lapl_pool_103:
  .quad 1
  .quad 8
  .quad 929
  .balign 8
.Lapl_pool_104:
  .quad 1
  .quad 8
  .quad 931
  .balign 8
.Lapl_pool_105:
  .quad 1
  .quad 8
  .quad 939
  .balign 8
.Lapl_pool_106:
  .quad 1
  .quad 8
  .quad 1040
  .balign 8
.Lapl_pool_107:
  .quad 1
  .quad 8
  .quad 1071
  .balign 8
.Lapl_pool_108:
  .quad 1
  .quad 8
  .quad 1025
  .balign 8
.Lapl_pool_109:
  .quad 1
  .quad 8
  .quad 1105
  .balign 8
.Lapl_pool_110:
  .quad 0
  .quad 10
  .byte 117, 112, 112, 101, 114, 95, 99, 104, 97, 114
  .balign 8
.Lapl_pool_111:
  .quad 1
  .quad 8
  .quad 97
  .balign 8
.Lapl_pool_112:
  .quad 1
  .quad 8
  .quad 122
  .balign 8
.Lapl_pool_113:
  .quad 1
  .quad 8
  .quad 224
  .balign 8
.Lapl_pool_114:
  .quad 1
  .quad 8
  .quad 246
  .balign 8
.Lapl_pool_115:
  .quad 1
  .quad 8
  .quad 248
  .balign 8
.Lapl_pool_116:
  .quad 1
  .quad 8
  .quad 254
  .balign 8
.Lapl_pool_117:
  .quad 1
  .quad 8
  .quad 945
  .balign 8
.Lapl_pool_118:
  .quad 1
  .quad 8
  .quad 961
  .balign 8
.Lapl_pool_119:
  .quad 1
  .quad 8
  .quad 963
  .balign 8
.Lapl_pool_120:
  .quad 1
  .quad 8
  .quad 971
  .balign 8
.Lapl_pool_121:
  .quad 1
  .quad 8
  .quad 1072
  .balign 8
.Lapl_pool_122:
  .quad 1
  .quad 8
  .quad 1103
  .balign 8
.Lapl_pool_123:
  .quad 0
  .quad 5
  .byte 108, 111, 119, 101, 114
  .balign 8
.Lapl_pool_124:
  .quad 0
  .quad 6
  .byte 114, 101, 115, 117, 108, 116
  .balign 8
.Lapl_pool_125:
  .quad 0
  .quad 5
  .byte 105, 110, 100, 101, 120
  .balign 8
.Lapl_pool_126:
  .quad 3
  .quad 5
  .byte 105, 110, 100, 101, 120
  .balign 8
.Lapl_pool_127:
  .quad 0
  .quad 5
  .byte 117, 112, 112, 101, 114
  .balign 8
.Lapl_pool_128:
  .quad 0
  .quad 17
  .byte 110, 111, 114, 109, 97, 108, 105, 122, 101, 95, 115, 108, 97, 115, 104, 101, 115
  .balign 8
.Lapl_pool_129:
  .quad 0
  .quad 5
  .byte 99, 104, 97, 114, 115
  .balign 8
.Lapl_pool_130:
  .quad 0
  .quad 2
  .byte 99, 104
  .balign 8
.Lapl_pool_131:
  .quad 3
  .quad 1
  .byte 47
  .balign 8
.Lapl_pool_132:
  .quad 3
  .quad 1
  .byte 92
  .balign 8
.Lapl_pool_133:
  .quad 0
  .quad 12
  .byte 99, 111, 109, 112, 105, 108, 101, 95, 109, 97, 115, 107
  .balign 8
.Lapl_pool_134:
  .quad 0
  .quad 4
  .byte 116, 101, 120, 116
  .balign 8
.Lapl_pool_135:
  .quad 3
  .quad 10
  .byte 69, 109, 112, 116, 121, 32, 109, 97, 115, 107
  .balign 8
.Lapl_pool_136:
  .quad 0
  .quad 6
  .byte 116, 111, 107, 101, 110, 115
  .balign 8
.Lapl_pool_137:
  .quad 0
  .quad 1
  .byte 105
  .balign 8
.Lapl_pool_138:
  .quad 0
  .quad 3
  .byte 101, 110, 100
  .balign 8
.Lapl_pool_139:
  .quad 3
  .quad 1
  .byte 37
  .balign 8
.Lapl_pool_140:
  .quad 4
  .quad 8
  .quad 0
  .balign 8
.Lapl_pool_141:
  .quad 0
  .quad 8
  .byte 97, 110, 99, 104, 111, 114, 101, 100
  .balign 8
.Lapl_pool_142:
  .quad 4
  .quad 8
  .quad 1
  .balign 8
.Lapl_pool_143:
  .quad 3
  .quad 1
  .byte 105
  .balign 8
.Lapl_pool_144:
  .quad 3
  .quad 36
  .byte 37, 32, 105, 115, 32, 97, 108, 108, 111, 119, 101, 100, 32, 111, 110, 108, 121, 32, 97, 116, 32, 109, 97, 115, 107, 32, 98, 111, 117, 110, 100, 97, 114, 105, 101, 115
  .balign 8
.Lapl_pool_145:
  .quad 3
  .quad 1
  .byte 42
  .balign 8
.Lapl_pool_146:
  .quad 3
  .quad 1
  .byte 63
  .balign 8
.Lapl_pool_147:
  .quad 3
  .quad 1
  .byte 36
  .balign 8
.Lapl_pool_148:
  .quad 3
  .quad 1
  .byte 91
  .balign 8
.Lapl_pool_149:
  .quad 3
  .quad 15
  .byte 69, 120, 112, 101, 99, 116, 101, 100, 32, 36, 91, 110, 44, 109, 93
  .balign 8
.Lapl_pool_150:
  .quad 0
  .quad 1
  .byte 106
  .balign 8
.Lapl_pool_151:
  .quad 3
  .quad 1
  .byte 106
  .balign 8
.Lapl_pool_152:
  .quad 3
  .quad 1
  .byte 93
  .balign 8
.Lapl_pool_153:
  .quad 3
  .quad 16
  .byte 85, 110, 99, 108, 111, 115, 101, 100, 32, 36, 32, 114, 97, 110, 103, 101
  .balign 8
.Lapl_pool_154:
  .quad 3
  .quad 1
  .byte 44
  .balign 8
.Lapl_pool_155:
  .quad 0
  .quad 5
  .byte 112, 97, 114, 116, 115
  .balign 8
.Lapl_pool_156:
  .quad 0
  .quad 2
  .byte 108, 111
  .balign 8
.Lapl_pool_157:
  .quad 0
  .quad 2
  .byte 104, 105
  .balign 8
.Lapl_pool_158:
  .quad 3
  .quad 13
  .byte 69, 109, 112, 116, 121, 32, 36, 32, 114, 97, 110, 103, 101
  .balign 8
.Lapl_pool_159:
  .quad 3
  .quad 15
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 36, 32, 114, 97, 110, 103, 101
  .balign 8
.Lapl_pool_160:
  .quad 3
  .quad 15
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 36, 32, 98, 111, 117, 110, 100
  .balign 8
.Lapl_pool_161:
  .quad 3
  .quad 16
  .byte 82, 101, 118, 101, 114, 115, 101, 100, 32, 36, 32, 114, 97, 110, 103, 101
  .balign 8
.Lapl_pool_162:
  .quad 0
  .quad 7
  .byte 110, 101, 103, 97, 116, 101, 100
  .balign 8
.Lapl_pool_163:
  .quad 3
  .quad 1
  .byte 33
  .balign 8
.Lapl_pool_164:
  .quad 0
  .quad 6
  .byte 114, 97, 110, 103, 101, 115
  .balign 8
.Lapl_pool_165:
  .quad 3
  .quad 1
  .byte 45
  .balign 8
.Lapl_pool_166:
  .quad 3
  .quad 24
  .byte 82, 101, 118, 101, 114, 115, 101, 100, 32, 99, 104, 97, 114, 97, 99, 116, 101, 114, 32, 114, 97, 110, 103, 101
  .balign 8
.Lapl_pool_167:
  .quad 3
  .quad 23
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 99, 104, 97, 114, 97, 99, 116, 101, 114, 32, 99, 108, 97, 115, 115
  .balign 8
.Lapl_pool_168:
  .quad 0
  .quad 7
  .byte 99, 111, 109, 112, 97, 99, 116
  .balign 8
.Lapl_pool_169:
  .quad 0
  .quad 1
  .byte 116
  .balign 8
.Lapl_pool_170:
  .quad 0
  .quad 8
  .byte 114, 101, 112, 101, 97, 116, 101, 100
  .balign 8
.Lapl_pool_171:
  .quad 0
  .quad 4
  .byte 108, 97, 115, 116
  .balign 8
.Lapl_pool_172:
  .quad 0
  .quad 7
  .byte 108, 101, 97, 100, 105, 110, 103
  .balign 8
.Lapl_pool_173:
  .quad 0
  .quad 8
  .byte 116, 114, 97, 105, 108, 105, 110, 103
  .balign 8
.Lapl_pool_174:
  .quad 0
  .quad 5
  .byte 102, 105, 114, 115, 116
  .balign 8
.Lapl_pool_175:
  .quad 0
  .quad 13
  .byte 108, 105, 116, 101, 114, 97, 108, 95, 99, 104, 97, 114, 115
  .balign 8
.Lapl_pool_176:
  .quad 0
  .quad 1
  .byte 107
  .balign 8
.Lapl_pool_177:
  .quad 3
  .quad 1
  .byte 107
  .balign 8
.Lapl_pool_178:
  .quad 0
  .quad 7
  .byte 108, 105, 116, 101, 114, 97, 108
  .balign 8
.Lapl_pool_179:
  .quad 1
  .quad 8
  .quad 5
  .balign 8
.Lapl_pool_180:
  .quad 1
  .quad 8
  .quad 4
  .balign 8
.Lapl_pool_181:
  .quad 1
  .quad 8
  .quad 3
  .balign 8
.Lapl_pool_182:
  .quad 0
  .quad 11
  .byte 99, 108, 97, 115, 115, 95, 109, 97, 116, 99, 104
  .balign 8
.Lapl_pool_183:
  .quad 0
  .quad 5
  .byte 116, 111, 107, 101, 110
  .balign 8
.Lapl_pool_184:
  .quad 0
  .quad 5
  .byte 102, 111, 117, 110, 100
  .balign 8
.Lapl_pool_185:
  .quad 0
  .quad 1
  .byte 114
  .balign 8
.Lapl_pool_186:
  .quad 0
  .quad 10
  .byte 109, 97, 115, 107, 95, 109, 97, 116, 99, 104
  .balign 8
.Lapl_pool_187:
  .quad 0
  .quad 8
  .byte 99, 111, 109, 112, 105, 108, 101, 100
  .balign 8
.Lapl_pool_188:
  .quad 0
  .quad 4
  .byte 112, 114, 101, 118
  .balign 8
.Lapl_pool_189:
  .quad 0
  .quad 4
  .byte 110, 101, 120, 116
  .balign 8
.Lapl_pool_190:
  .quad 0
  .quad 6
  .byte 97, 99, 116, 105, 118, 101
  .balign 8
.Lapl_pool_191:
  .quad 0
  .quad 3
  .byte 98, 105, 116
  .balign 8
.Lapl_pool_192:
  .quad 3
  .quad 1
  .byte 110
  .balign 8
.Lapl_pool_193:
  .quad 0
  .quad 13
  .byte 99, 111, 109, 112, 105, 108, 101, 95, 109, 97, 115, 107, 115
  .balign 8
.Lapl_pool_194:
  .quad 3
  .quad 1
  .byte 59
  .balign 8
.Lapl_pool_195:
  .quad 0
  .quad 8
  .byte 97, 110, 121, 95, 109, 97, 115, 107
  .balign 8
.Lapl_pool_196:
  .quad 0
  .quad 5
  .byte 109, 97, 115, 107, 115
  .balign 8
.Lapl_pool_197:
  .quad 0
  .quad 10
  .byte 109, 117, 108, 116, 105, 112, 108, 105, 101, 114
  .balign 8
.Lapl_pool_198:
  .quad 0
  .quad 4
  .byte 117, 110, 105, 116
  .balign 8
.Lapl_pool_199:
  .quad 0
  .quad 7
  .byte 105, 115, 95, 116, 105, 109, 101
  .balign 8
.Lapl_pool_200:
  .quad 0
  .quad 1
  .byte 117
  .balign 8
.Lapl_pool_201:
  .quad 0
  .quad 10
  .byte 64, 109, 97, 116, 99, 104, 95, 50, 52, 54
  .balign 8
.Lapl_pool_202:
  .quad 3
  .quad 1
  .byte 83
  .balign 8
.Lapl_pool_203:
  .quad 1
  .quad 8
  .quad 10000000
  .balign 8
.Lapl_pool_204:
  .quad 3
  .quad 1
  .byte 77
  .balign 8
.Lapl_pool_205:
  .quad 1
  .quad 8
  .quad 600000000
  .balign 8
.Lapl_pool_206:
  .quad 3
  .quad 1
  .byte 72
  .balign 8
.Lapl_pool_207:
  .quad 1
  .quad 8
  .quad 36000000000
  .balign 8
.Lapl_pool_208:
  .quad 3
  .quad 1
  .byte 68
  .balign 8
.Lapl_pool_209:
  .quad 1
  .quad 8
  .quad 864000000000
  .balign 8
.Lapl_pool_210:
  .quad 3
  .quad 1
  .byte 87
  .balign 8
.Lapl_pool_211:
  .quad 1
  .quad 8
  .quad 6048000000000
  .balign 8
.Lapl_pool_212:
  .quad 0
  .quad 10
  .byte 64, 109, 97, 116, 99, 104, 95, 50, 54, 52
  .balign 8
.Lapl_pool_213:
  .quad 3
  .quad 1
  .byte 66
  .balign 8
.Lapl_pool_214:
  .quad 3
  .quad 2
  .byte 75, 66
  .balign 8
.Lapl_pool_215:
  .quad 1
  .quad 8
  .quad 1000
  .balign 8
.Lapl_pool_216:
  .quad 3
  .quad 3
  .byte 75, 73, 66
  .balign 8
.Lapl_pool_217:
  .quad 1
  .quad 8
  .quad 1024
  .balign 8
.Lapl_pool_218:
  .quad 3
  .quad 2
  .byte 77, 66
  .balign 8
.Lapl_pool_219:
  .quad 1
  .quad 8
  .quad 1000000
  .balign 8
.Lapl_pool_220:
  .quad 3
  .quad 3
  .byte 77, 73, 66
  .balign 8
.Lapl_pool_221:
  .quad 1
  .quad 8
  .quad 1048576
  .balign 8
.Lapl_pool_222:
  .quad 3
  .quad 2
  .byte 71, 66
  .balign 8
.Lapl_pool_223:
  .quad 1
  .quad 8
  .quad 1000000000
  .balign 8
.Lapl_pool_224:
  .quad 3
  .quad 3
  .byte 71, 73, 66
  .balign 8
.Lapl_pool_225:
  .quad 1
  .quad 8
  .quad 1073741824
  .balign 8
.Lapl_pool_226:
  .quad 3
  .quad 2
  .byte 84, 66
  .balign 8
.Lapl_pool_227:
  .quad 1
  .quad 8
  .quad 1000000000000
  .balign 8
.Lapl_pool_228:
  .quad 3
  .quad 3
  .byte 84, 73, 66
  .balign 8
.Lapl_pool_229:
  .quad 1
  .quad 8
  .quad 1099511627776
  .balign 8
.Lapl_pool_230:
  .quad 0
  .quad 9
  .byte 99, 111, 110, 100, 105, 116, 105, 111, 110
  .balign 8
.Lapl_pool_231:
  .quad 0
  .quad 3
  .byte 114, 97, 119
  .balign 8
.Lapl_pool_232:
  .quad 0
  .quad 2
  .byte 111, 112
  .balign 8
.Lapl_pool_233:
  .quad 3
  .quad 2
  .byte 62, 61
  .balign 8
.Lapl_pool_234:
  .quad 3
  .quad 2
  .byte 60, 61
  .balign 8
.Lapl_pool_235:
  .quad 3
  .quad 2
  .byte 33, 61
  .balign 8
.Lapl_pool_236:
  .quad 3
  .quad 1
  .byte 62
  .balign 8
.Lapl_pool_237:
  .quad 3
  .quad 1
  .byte 60
  .balign 8
.Lapl_pool_238:
  .quad 3
  .quad 1
  .byte 61
  .balign 8
.Lapl_pool_239:
  .quad 3
  .quad 20
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 99, 111, 109, 112, 97, 114, 105, 115, 111, 110, 58, 32
  .balign 8
.Lapl_pool_240:
  .quad 3
  .quad 1
  .byte 46
  .balign 8
.Lapl_pool_241:
  .quad 1
  .quad 8
  .quad 57
  .balign 8
.Lapl_pool_242:
  .quad 0
  .quad 5
  .byte 119, 104, 111, 108, 101
  .balign 8
.Lapl_pool_243:
  .quad 0
  .quad 5
  .byte 115, 99, 97, 108, 101
  .balign 8
.Lapl_pool_244:
  .quad 0
  .quad 8
  .byte 102, 114, 97, 99, 116, 105, 111, 110
  .balign 8
.Lapl_pool_245:
  .quad 3
  .quad 16
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 110, 117, 109, 98, 101, 114, 58, 32
  .balign 8
.Lapl_pool_246:
  .quad 0
  .quad 1
  .byte 102
  .balign 8
.Lapl_pool_247:
  .quad 1
  .quad 8
  .quad 6
  .balign 8
.Lapl_pool_248:
  .quad 3
  .quad 26
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 102, 114, 97, 99, 116, 105, 111, 110, 97, 108, 32, 118, 97, 108, 117, 101, 58, 32
  .balign 8
.Lapl_pool_249:
  .quad 0
  .quad 1
  .byte 109
  .balign 8
.Lapl_pool_250:
  .quad 3
  .quad 14
  .byte 73, 110, 118, 97, 108, 105, 100, 32, 117, 110, 105, 116, 58, 32
  .balign 8
.Lapl_pool_251:
  .quad 0
  .quad 5
  .byte 101, 120, 116, 114, 97
  .balign 8
.Lapl_pool_252:
  .quad 3
  .quad 20
  .byte 84, 104, 114, 101, 115, 104, 111, 108, 100, 32, 111, 118, 101, 114, 102, 108, 111, 119, 58, 32
  .balign 8
.Lapl_pool_253:
  .quad 0
  .quad 10
  .byte 99, 111, 110, 100, 105, 116, 105, 111, 110, 115
  .balign 8
.Lapl_pool_254:
  .quad 0
  .quad 9
  .byte 115, 97, 116, 105, 115, 102, 105, 101, 115
  .balign 8
.Lapl_pool_255:
  .quad 0
  .quad 5
  .byte 114, 117, 108, 101, 115
  .balign 8
.Lapl_pool_256:
  .quad 0
  .quad 4
  .byte 114, 117, 108, 101
  .balign 8
.Lapl_pool_257:
  .quad 0
  .quad 3
  .byte 99, 109, 112
  .balign 8
.Lapl_pool_258:
  .quad 0
  .quad 2
  .byte 111, 107
  .balign 8
.Lapl_pool_259:
  .quad 0
  .quad 10
  .byte 64, 109, 97, 116, 99, 104, 95, 51, 50, 57
  .balign 8
.Lapl_pool_260:
  .quad 0
  .quad 4
  .byte 119, 105, 100, 101
  .balign 8
.Lapl_pool_261:
  .quad 0
  .quad 1
  .byte 112
  .balign 8
.Lapl_pool_262:
  .quad 3
  .quad 17
  .byte 65, 108, 108, 111, 99, 97, 116, 105, 111, 110, 32, 102, 97, 105, 108, 101, 100
  .balign 8
.Lapl_pool_263:
  .quad 3
  .quad 19
  .byte 77, 101, 109, 111, 114, 121, 32, 119, 114, 105, 116, 101, 32, 102, 97, 105, 108, 101, 100
  .balign 8
.Lapl_pool_264:
  .quad 0
  .quad 2
  .byte 108, 101
  .balign 8
.Lapl_pool_265:
  .quad 0
  .quad 3
  .byte 111, 102, 102
  .balign 8
.Lapl_pool_266:
  .quad 0
  .quad 5
  .byte 119, 105, 100, 116, 104
  .balign 8
.Lapl_pool_267:
  .quad 0
  .quad 6
  .byte 102, 97, 99, 116, 111, 114
  .balign 8
.Lapl_pool_268:
  .quad 1
  .quad 8
  .quad 8
  .balign 8
.Lapl_pool_269:
  .quad 1
  .quad 8
  .quad 256
  .balign 8
.Lapl_pool_270:
  .quad 0
  .quad 11
  .byte 100, 101, 99, 111, 100, 101, 95, 119, 105, 100, 101
  .balign 8
.Lapl_pool_271:
  .quad 0
  .quad 5
  .byte 115, 116, 97, 114, 116
  .balign 8
.Lapl_pool_272:
  .quad 0
  .quad 5
  .byte 117, 110, 105, 116, 115
  .balign 8
.Lapl_pool_273:
  .quad 1
  .quad 8
  .quad 55296
  .balign 8
.Lapl_pool_274:
  .quad 1
  .quad 8
  .quad 56319
  .balign 8
.Lapl_pool_275:
  .quad 1
  .quad 8
  .quad 56320
  .balign 8
.Lapl_pool_276:
  .quad 1
  .quad 8
  .quad 57343
  .balign 8
.Lapl_pool_277:
  .quad 1
  .quad 8
  .quad 65536
  .balign 8
.Lapl_pool_278:
  .quad 1
  .quad 8
  .quad 65533
  .balign 8
.Lapl_pool_279:
  .quad 0
  .quad 9
  .byte 106, 111, 105, 110, 95, 112, 97, 116, 104
  .balign 8
.Lapl_pool_280:
  .quad 0
  .quad 6
  .byte 112, 97, 114, 101, 110, 116
  .balign 8
.Lapl_pool_281:
  .quad 0
  .quad 5
  .byte 99, 104, 105, 108, 100
  .balign 8
.Lapl_pool_282:
  .quad 0
  .quad 11
  .byte 110, 97, 116, 105, 118, 101, 95, 112, 97, 116, 104
  .balign 8
.Lapl_pool_283:
  .quad 3
  .quad 4
  .byte 92, 92, 63, 92
  .balign 8
.Lapl_pool_284:
  .quad 3
  .quad 2
  .byte 92, 92
  .balign 8
.Lapl_pool_285:
  .quad 3
  .quad 8
  .byte 92, 92, 63, 92, 85, 78, 67, 92
  .balign 8
.Lapl_pool_286:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 114, 97, 119, 46, 115, 99, 111, 112, 101, 46, 110, 48
  .balign 8
.Lapl_pool_287:
  .quad 0
  .quad 6
  .byte 110, 111, 114, 109, 97, 108
  .balign 8
.Lapl_pool_288:
  .quad 3
  .quad 4
  .byte 92, 92, 46, 92
  .balign 8
.Lapl_pool_289:
  .quad 3
  .quad 30
  .byte 85, 115, 101, 32, 97, 110, 32, 111, 114, 100, 105, 110, 97, 114, 121, 32, 87, 105, 110, 100, 111, 119, 115, 32, 112, 97, 116, 104, 58, 32
  .balign 8
.Lapl_pool_290:
  .quad 0
  .quad 6
  .byte 115, 111, 117, 114, 99, 101
  .balign 8
.Lapl_pool_291:
  .quad 0
  .quad 4
  .byte 100, 101, 115, 116
  .balign 8
.Lapl_pool_292:
  .quad 1
  .quad 8
  .quad 32768
  .balign 8
.Lapl_pool_293:
  .quad 3
  .quad 21
  .byte 67, 97, 110, 110, 111, 116, 32, 114, 101, 115, 111, 108, 118, 101, 32, 112, 97, 116, 104, 58, 32
  .balign 8
.Lapl_pool_294:
  .quad 0
  .quad 8
  .byte 97, 98, 115, 111, 108, 117, 116, 101
  .balign 8
.Lapl_pool_295:
  .quad 3
  .quad 6
  .byte 109, 97, 114, 107, 101, 100
  .balign 8
.Lapl_pool_296:
  .quad 3
  .quad 4
  .byte 102, 108, 101, 101
  .balign 8
.Lapl_pool_297:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 114, 97, 119, 46, 114, 101, 115, 117, 108, 116, 46, 110, 49
  .balign 8
.Lapl_pool_298:
  .quad 0
  .quad 6
  .byte 105, 110, 115, 105, 100, 101
  .balign 8
.Lapl_pool_299:
  .quad 0
  .quad 9
  .byte 99, 97, 110, 100, 105, 100, 97, 116, 101
  .balign 8
.Lapl_pool_300:
  .quad 0
  .quad 8
  .byte 101, 120, 99, 108, 117, 100, 101, 100
  .balign 8
.Lapl_pool_301:
  .quad 0
  .quad 5
  .byte 114, 111, 111, 116, 115
  .balign 8
.Lapl_pool_302:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 114, 97, 119, 46, 115, 99, 111, 112, 101, 46, 110, 50
  .balign 8
.Lapl_pool_303:
  .quad 0
  .quad 10
  .byte 97, 116, 116, 114, 105, 98, 117, 116, 101, 115
  .balign 8
.Lapl_pool_304:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 114, 97, 119, 46, 114, 101, 115, 117, 108, 116, 46, 110, 51
  .balign 8
.Lapl_pool_305:
  .quad 0
  .quad 7
  .byte 104, 97, 115, 95, 98, 105, 116
  .balign 8
.Lapl_pool_306:
  .quad 0
  .quad 4
  .byte 102, 108, 97, 103
  .balign 8
.Lapl_pool_307:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 114, 97, 119, 46, 115, 99, 111, 112, 101, 46, 110, 52
  .balign 8
.Lapl_pool_308:
  .quad 0
  .quad 4
  .byte 98, 105, 116, 115
  .balign 8
.Lapl_pool_309:
  .quad 1
  .quad 8
  .quad 26
  .balign 8
.Lapl_pool_310:
  .quad 3
  .quad 2
  .byte 58, 92
  .balign 8
.Lapl_pool_311:
  .quad 0
  .quad 4
  .byte 107, 105, 110, 100
  .balign 8
.Lapl_pool_312:
  .quad 0
  .quad 12
  .byte 108, 111, 99, 97, 108, 95, 100, 114, 105, 118, 101, 115
  .balign 8
.Lapl_pool_313:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 114, 97, 119, 46, 114, 101, 115, 117, 108, 116, 46, 110, 53
  .balign 8
.Lapl_pool_314:
  .quad 0
  .quad 5
  .byte 97, 114, 101, 97, 115
  .balign 8
.Lapl_pool_315:
  .quad 0
  .quad 7
  .byte 114, 101, 99, 117, 114, 115, 101
  .balign 8
.Lapl_pool_316:
  .quad 0
  .quad 5
  .byte 115, 107, 105, 112, 115
  .balign 8
.Lapl_pool_317:
  .quad 0
  .quad 4
  .byte 105, 116, 101, 109
  .balign 8
.Lapl_pool_318:
  .quad 3
  .quad 18
  .byte 69, 109, 112, 116, 121, 32, 97, 114, 101, 97, 32, 101, 108, 101, 109, 101, 110, 116
  .balign 8
.Lapl_pool_319:
  .quad 3
  .quad 15
  .byte 69, 109, 112, 116, 121, 32, 101, 120, 99, 108, 117, 115, 105, 111, 110
  .balign 8
.Lapl_pool_320:
  .quad 3
  .quad 3
  .byte 97, 108, 108
  .balign 8
.Lapl_pool_321:
  .quad 0
  .quad 4
  .byte 100, 105, 115, 107
  .balign 8
.Lapl_pool_322:
  .quad 3
  .quad 23
  .byte 78, 111, 32, 105, 110, 99, 108, 117, 100, 101, 100, 32, 115, 101, 97, 114, 99, 104, 32, 97, 114, 101, 97
  .balign 8
.Lapl_pool_323:
  .quad 0
  .quad 6
  .byte 117, 110, 105, 113, 117, 101
  .balign 8
.Lapl_pool_324:
  .quad 0
  .quad 7
  .byte 99, 111, 118, 101, 114, 101, 100
  .balign 8
.Lapl_pool_325:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 114, 97, 119, 46, 115, 99, 111, 112, 101, 46, 110, 54
  .balign 8
.Lapl_pool_326:
  .quad 0
  .quad 9
  .byte 110, 111, 119, 95, 116, 105, 99, 107, 115
  .balign 8
.Lapl_pool_327:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 114, 97, 119, 46, 114, 101, 115, 117, 108, 116, 46, 110, 55
  .balign 8
.Lapl_pool_328:
  .quad 0
  .quad 12
  .byte 102, 105, 108, 101, 95, 109, 97, 116, 99, 104, 101, 115
  .balign 8
.Lapl_pool_329:
  .quad 0
  .quad 6
  .byte 114, 101, 99, 111, 114, 100
  .balign 8
.Lapl_pool_330:
  .quad 0
  .quad 7
  .byte 111, 112, 116, 105, 111, 110, 115
  .balign 8
.Lapl_pool_331:
  .quad 0
  .quad 3
  .byte 110, 111, 119
  .balign 8
.Lapl_pool_332:
  .quad 1
  .quad 8
  .quad 28
  .balign 8
.Lapl_pool_333:
  .quad 0
  .quad 4
  .byte 104, 105, 103, 104
  .balign 8
.Lapl_pool_334:
  .quad 1
  .quad 8
  .quad 2147483647
  .balign 8
.Lapl_pool_335:
  .quad 1
  .quad 8
  .quad 4294967296
  .balign 8
.Lapl_pool_336:
  .quad 0
  .quad 4
  .byte 115, 105, 122, 101
  .balign 8
.Lapl_pool_337:
  .quad 1
  .quad 8
  .quad 20
  .balign 8
.Lapl_pool_338:
  .quad 1
  .quad 8
  .quad 12
  .balign 8
.Lapl_pool_339:
  .quad 0
  .quad 15
  .byte 97, 112, 108, 114, 97, 119, 46, 115, 99, 111, 112, 101, 46, 110, 56
  .balign 8
.Lapl_pool_340:
  .quad 0
  .quad 6
  .byte 102, 111, 108, 100, 101, 114
  .balign 8
.Lapl_pool_341:
  .quad 0
  .quad 8
  .byte 99, 104, 105, 108, 100, 114, 101, 110
  .balign 8
.Lapl_pool_342:
  .quad 0
  .quad 7
  .byte 109, 97, 116, 99, 104, 101, 115
  .balign 8
.Lapl_pool_343:
  .quad 0
  .quad 6
  .byte 101, 114, 114, 111, 114, 115
  .balign 8
.Lapl_pool_344:
  .quad 0
  .quad 7
  .byte 112, 97, 116, 116, 101, 114, 110
  .balign 8
.Lapl_pool_345:
  .quad 1
  .quad 8
  .quad 592
  .balign 8
.Lapl_pool_346:
  .quad 0
  .quad 1
  .byte 104
  .balign 8
.Lapl_pool_347:
  .quad 3
  .quad 26
  .byte 69, 82, 82, 79, 82, 58, 32, 110, 117, 108, 108, 32, 115, 101, 97, 114, 99, 104, 32, 104, 97, 110, 100, 108, 101, 10
  .balign 8
.Lapl_pool_348:
  .quad 0
  .quad 1
  .byte 101
  .balign 8
.Lapl_pool_349:
  .quad 1
  .quad 8
  .quad 87
  .balign 8
.Lapl_pool_350:
  .quad 1
  .quad 8
  .quad 50
  .balign 8
.Lapl_pool_351:
  .quad 3
  .quad 24
  .byte 69, 82, 82, 79, 82, 58, 32, 99, 97, 110, 110, 111, 116, 32, 101, 110, 117, 109, 101, 114, 97, 116, 101, 32
  .balign 8
.Lapl_pool_352:
  .quad 3
  .quad 2
  .byte 32, 40
  .balign 8
.Lapl_pool_353:
  .quad 3
  .quad 2
  .byte 41, 10
  .balign 8
.Lapl_pool_354:
  .quad 1
  .quad 8
  .quad 44
  .balign 8
.Lapl_pool_355:
  .quad 1
  .quad 8
  .quad 260
  .balign 8
.Lapl_pool_356:
  .quad 3
  .quad 2
  .byte 46, 46
  .balign 8
.Lapl_pool_357:
  .quad 0
  .quad 4
  .byte 97, 116, 116, 114
  .balign 8
.Lapl_pool_358:
  .quad 1
  .quad 8
  .quad 16
  .balign 8
.Lapl_pool_359:
  .quad 3
  .quad 1
  .byte 10
  .balign 8
.Lapl_pool_360:
  .quad 1
  .quad 8
  .quad 18
  .balign 8
.Lapl_pool_361:
  .quad 3
  .quad 30
  .byte 69, 82, 82, 79, 82, 58, 32, 105, 110, 99, 111, 109, 112, 108, 101, 116, 101, 32, 101, 110, 117, 109, 101, 114, 97, 116, 105, 111, 110, 32
  .balign 8
.Lapl_pool_362:
  .quad 0
  .quad 8
  .byte 115, 99, 97, 110, 95, 100, 105, 114
  .balign 8
.Lapl_pool_363:
  .quad 0
  .quad 16
  .byte 97, 112, 108, 114, 97, 119, 46, 114, 101, 115, 117, 108, 116, 46, 110, 57
  .balign 8
.Lapl_pool_364:
  .quad 0
  .quad 7
  .byte 115, 116, 97, 114, 116, 101, 100
  .balign 8
.Lapl_pool_365:
  .quad 0
  .quad 5
  .byte 115, 116, 97, 99, 107
  .balign 8
.Lapl_pool_366:
  .quad 1
  .quad 8
  .quad 4294967295
  .balign 8
.Lapl_pool_367:
  .quad 3
  .quad 36
  .byte 69, 82, 82, 79, 82, 58, 32, 110, 111, 116, 32, 97, 110, 32, 97, 99, 99, 101, 115, 115, 105, 98, 108, 101, 32, 100, 105, 114, 101, 99, 116, 111, 114, 121, 58, 32
  .balign 8
.Lapl_pool_368:
  .quad 3
  .quad 42
  .byte 69, 82, 82, 79, 82, 58, 32, 114, 101, 112, 97, 114, 115, 101, 45, 112, 111, 105, 110, 116, 32, 114, 111, 111, 116, 32, 105, 115, 32, 110, 111, 116, 32, 115, 99, 97, 110, 110, 101, 100, 58, 32
  .balign 8
.Lapl_pool_369:
  .quad 3
  .quad 9
  .byte 77, 97, 116, 99, 104, 101, 115, 58, 32
  .balign 8
.Lapl_pool_370:
  .quad 3
  .quad 10
  .byte 59, 32, 101, 114, 114, 111, 114, 115, 58, 32
  .balign 8
.Lapl_pool_371:
  .quad 3
  .quad 11
  .byte 59, 32, 101, 108, 97, 112, 115, 101, 100, 58, 32
  .balign 8
.Lapl_pool_372:
  .quad 3
  .quad 4
  .byte 32, 109, 115, 10
  .balign 8
.Lapl_pool_373:
  .quad 0
  .quad 8
  .byte 115, 101, 108, 102, 116, 101, 115, 116
  .balign 8
.Lapl_pool_374:
  .quad 3
  .quad 6
  .byte 42, 46, 97, 112, 107, 37
  .balign 8
.Lapl_pool_375:
  .quad 3
  .quad 8
  .byte 103, 97, 109, 101, 46, 97, 112, 107
  .balign 8
.Lapl_pool_376:
  .quad 3
  .quad 9
  .byte 103, 97, 109, 101, 46, 97, 112, 107, 115
  .balign 8
.Lapl_pool_377:
  .quad 3
  .quad 12
  .byte 103, 97, 109, 101, 46, 97, 112, 107, 46, 111, 108, 100
  .balign 8
.Lapl_pool_378:
  .quad 3
  .quad 16
  .byte 37, 65, 80, 68, 36, 91, 49, 44, 32, 50, 93, 46, 97, 112, 107, 37
  .balign 8
.Lapl_pool_379:
  .quad 3
  .quad 7
  .byte 65, 80, 68, 46, 97, 112, 107
  .balign 8
.Lapl_pool_380:
  .quad 3
  .quad 9
  .byte 65, 80, 68, 120, 121, 46, 97, 112, 107
  .balign 8
.Lapl_pool_381:
  .quad 3
  .quad 10
  .byte 65, 80, 68, 49, 50, 51, 46, 97, 112, 107
  .balign 8
.Lapl_pool_382:
  .quad 3
  .quad 9
  .byte 120, 65, 80, 68, 49, 46, 97, 112, 107
  .balign 8
.Lapl_pool_383:
  .quad 3
  .quad 3
  .byte 65, 80, 68
  .balign 8
.Lapl_pool_384:
  .quad 3
  .quad 8
  .byte 120, 97, 112, 100, 46, 98, 105, 110
  .balign 8
.Lapl_pool_385:
  .quad 3
  .quad 4
  .byte 37, 65, 80, 68
  .balign 8
.Lapl_pool_386:
  .quad 3
  .quad 5
  .byte 37, 65, 80, 68, 37
  .balign 8
.Lapl_pool_387:
  .quad 3
  .quad 3
  .byte 97, 112, 100
  .balign 8
.Lapl_pool_388:
  .quad 3
  .quad 10
  .byte 37, 97, 36, 91, 48, 44, 50, 93, 98, 37
  .balign 8
.Lapl_pool_389:
  .quad 3
  .quad 2
  .byte 97, 98
  .balign 8
.Lapl_pool_390:
  .quad 3
  .quad 9
  .byte 37, 97, 36, 91, 51, 44, 93, 98, 37
  .balign 8
.Lapl_pool_391:
  .quad 3
  .quad 5
  .byte 97, 49, 50, 51, 98
  .balign 8
.Lapl_pool_392:
  .quad 3
  .quad 9
  .byte 37, 97, 36, 91, 44, 50, 93, 98, 37
  .balign 8
.Lapl_pool_393:
  .quad 3
  .quad 12
  .byte 37, 91, 48, 45, 57, 93, 63, 91, 33, 97, 93, 37
  .balign 8
.Lapl_pool_394:
  .quad 3
  .quad 3
  .byte 50, 120, 98
  .balign 8
.Lapl_pool_395:
  .quad 3
  .quad 3
  .byte 50, 120, 65
  .balign 8
.Lapl_pool_396:
  .quad 3
  .quad 15
  .byte 37, 209, 132, 208, 176, 208, 185, 208, 187, 63, 46, 116, 120, 116, 37
  .balign 8
.Lapl_pool_397:
  .quad 3
  .quad 14
  .byte 208, 164, 208, 144, 208, 153, 208, 155, 209, 143, 46, 84, 88, 84
  .balign 8
.Lapl_pool_398:
  .quad 3
  .quad 5
  .byte 37, 97, 42, 98, 37
  .balign 8
.Lapl_pool_399:
  .quad 0
  .quad 5
  .byte 99, 97, 115, 101, 115
  .balign 8
.Lapl_pool_400:
  .quad 0
  .quad 8
  .byte 102, 97, 105, 108, 117, 114, 101, 115
  .balign 8
.Lapl_pool_401:
  .quad 0
  .quad 5
  .byte 116, 111, 116, 97, 108
  .balign 8
.Lapl_pool_402:
  .quad 3
  .quad 11
  .byte 70, 65, 73, 76, 32, 109, 97, 115, 107, 58, 32
  .balign 8
.Lapl_pool_403:
  .quad 3
  .quad 3
  .byte 32, 47, 32
  .balign 8
.Lapl_pool_404:
  .quad 3
  .quad 6
  .byte 62, 49, 48, 77, 105, 66
  .balign 8
.Lapl_pool_405:
  .quad 1
  .quad 8
  .quad 10485760
  .balign 8
.Lapl_pool_406:
  .quad 1
  .quad 8
  .quad 10485761
  .balign 8
.Lapl_pool_407:
  .quad 3
  .quad 5
  .byte 60, 49, 46, 53, 66
  .balign 8
.Lapl_pool_408:
  .quad 3
  .quad 5
  .byte 61, 49, 46, 53, 66
  .balign 8
.Lapl_pool_409:
  .quad 3
  .quad 5
  .byte 62, 50, 48, 48, 72
  .balign 8
.Lapl_pool_410:
  .quad 1
  .quad 8
  .quad 7200000000001
  .balign 8
.Lapl_pool_411:
  .quad 3
  .quad 6
  .byte 60, 61, 50, 48, 48, 72
  .balign 8
.Lapl_pool_412:
  .quad 1
  .quad 8
  .quad 7200000000000
  .balign 8
.Lapl_pool_413:
  .quad 0
  .quad 6
  .byte 99, 104, 101, 99, 107, 115
  .balign 8
.Lapl_pool_414:
  .quad 3
  .quad 13
  .byte 70, 65, 73, 76, 32, 102, 105, 108, 116, 101, 114, 58, 32
  .balign 8
.Lapl_pool_415:
  .quad 3
  .quad 5
  .byte 108, 111, 119, 101, 114
  .balign 8
.Lapl_pool_416:
  .quad 3
  .quad 7
  .byte 65, 66, 67, 208, 129, 208, 164
  .balign 8
.Lapl_pool_417:
  .quad 3
  .quad 7
  .byte 97, 98, 99, 209, 145, 209, 132
  .balign 8
.Lapl_pool_418:
  .quad 3
  .quad 5
  .byte 117, 112, 112, 101, 114
  .balign 8
.Lapl_pool_419:
  .quad 3
  .quad 5
  .byte 101, 109, 112, 116, 121
  .balign 8
.Lapl_pool_420:
  .quad 3
  .quad 7
  .byte 115, 108, 97, 115, 104, 101, 115
  .balign 8
.Lapl_pool_421:
  .quad 3
  .quad 11
  .byte 68, 58, 47, 112, 114, 106, 47, 103, 97, 109, 101
  .balign 8
.Lapl_pool_422:
  .quad 3
  .quad 11
  .byte 68, 58, 92, 112, 114, 106, 92, 103, 97, 109, 101
  .balign 8
.Lapl_pool_423:
  .quad 3
  .quad 9
  .byte 106, 111, 105, 110, 32, 114, 111, 111, 116
  .balign 8
.Lapl_pool_424:
  .quad 3
  .quad 3
  .byte 68, 58, 92
  .balign 8
.Lapl_pool_425:
  .quad 3
  .quad 11
  .byte 68, 58, 92, 103, 97, 109, 101, 46, 97, 112, 107
  .balign 8
.Lapl_pool_426:
  .quad 3
  .quad 11
  .byte 106, 111, 105, 110, 32, 102, 111, 108, 100, 101, 114
  .balign 8
.Lapl_pool_427:
  .quad 3
  .quad 6
  .byte 68, 58, 92, 112, 114, 106
  .balign 8
.Lapl_pool_428:
  .quad 3
  .quad 15
  .byte 68, 58, 92, 112, 114, 106, 92, 103, 97, 109, 101, 46, 97, 112, 107
  .balign 8
.Lapl_pool_429:
  .quad 0
  .quad 13
  .byte 115, 116, 114, 105, 110, 103, 95, 99, 104, 101, 99, 107, 115
  .balign 8
.Lapl_pool_430:
  .quad 3
  .quad 13
  .byte 70, 65, 73, 76, 32, 115, 116, 114, 105, 110, 103, 58, 32
  .balign 8
.Lapl_pool_431:
  .quad 3
  .quad 7
  .byte 84, 101, 115, 116, 115, 58, 32
  .balign 8
.Lapl_pool_432:
  .quad 3
  .quad 12
  .byte 59, 32, 102, 97, 105, 108, 117, 114, 101, 115, 58, 32
  .balign 8
.Lapl_pool_433:
  .quad 0
  .quad 9
  .byte 104, 101, 108, 112, 95, 116, 101, 120, 116
  .balign 8
.Lapl_pool_434:
  .quad 3
  .quad 37
  .byte 102, 115, 101, 97, 114, 99, 104, 32, 68, 69, 86, 49, 46, 53, 32, 47, 32, 65, 98, 83, 112, 76, 32, 47, 32, 87, 105, 110, 100, 111, 119, 115, 32, 120, 54, 52, 10
  .balign 8
.Lapl_pool_435:
  .quad 3
  .quad 48
  .byte 45, 109, 97, 115, 107, 47, 45, 109, 32, 77, 65, 83, 75, 91, 59, 77, 65, 83, 75, 93, 32, 32, 32, 45, 97, 114, 101, 97, 47, 45, 97, 32, 80, 65, 84, 72, 91, 44, 33, 80, 65, 84, 72, 46, 46, 46, 93, 10
  .balign 8
.Lapl_pool_436:
  .quad 3
  .quad 47
  .byte 45, 115, 105, 122, 101, 47, 45, 115, 32, 67, 79, 77, 80, 65, 82, 73, 83, 79, 78, 83, 32, 32, 32, 45, 116, 105, 109, 101, 47, 45, 116, 32, 65, 71, 69, 32, 40, 109, 111, 100, 105, 102, 105, 101, 100, 41, 10
  .balign 8
.Lapl_pool_437:
  .quad 3
  .quad 65
  .byte 45, 99, 114, 101, 97, 116, 101, 100, 47, 45, 99, 114, 32, 65, 71, 69, 32, 32, 32, 32, 32, 32, 45, 109, 111, 100, 105, 102, 105, 101, 100, 47, 45, 109, 111, 100, 32, 65, 71, 69, 32, 32, 32, 32, 32, 32, 45, 97, 99, 99, 101, 115, 115, 101, 100, 47, 45, 97, 99, 99, 32, 65, 71, 69, 10
  .balign 8
.Lapl_pool_438:
  .quad 3
  .quad 35
  .byte 45, 114, 101, 99, 117, 114, 115, 105, 118, 101, 47, 45, 114, 32, 48, 124, 49, 32, 32, 32, 32, 32, 40, 100, 101, 102, 97, 117, 108, 116, 58, 32, 48, 41, 10
  .balign 8
.Lapl_pool_439:
  .quad 3
  .quad 33
  .byte 45, 99, 109, 100, 47, 45, 99, 32, 115, 101, 108, 102, 116, 101, 115, 116, 32, 32, 32, 32, 32, 32, 45, 104, 101, 108, 112, 47, 45, 104, 32, 49, 10
  .balign 8
.Lapl_pool_440:
  .quad 3
  .quad 45
  .byte 77, 97, 115, 107, 115, 58, 32, 37, 44, 32, 42, 44, 32, 63, 44, 32, 36, 91, 110, 44, 109, 93, 44, 32, 91, 97, 98, 99, 93, 44, 32, 91, 97, 45, 122, 93, 44, 32, 91, 33, 97, 98, 99, 93, 10
  .balign 8
.Lapl_pool_441:
  .quad 3
  .quad 81
  .byte 68, 101, 102, 97, 117, 108, 116, 32, 97, 114, 101, 97, 58, 32, 99, 117, 114, 114, 101, 110, 116, 32, 100, 105, 114, 101, 99, 116, 111, 114, 121, 32, 111, 110, 108, 121, 46, 32, 85, 115, 101, 32, 45, 114, 32, 49, 32, 116, 111, 32, 114, 101, 99, 117, 114, 115, 101, 46, 32, 78, 111, 32, 114, 101, 112, 97, 114, 115, 101, 32, 116, 114, 97, 118, 101, 114, 115, 97, 108, 46, 10
  .balign 8
.Lapl_pool_442:
  .quad 3
  .quad 62
  .byte 70, 105, 108, 101, 32, 111, 112, 101, 114, 97, 116, 105, 111, 110, 115, 32, 97, 114, 101, 32, 110, 111, 116, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 101, 100, 32, 105, 110, 32, 116, 104, 105, 115, 32, 115, 101, 97, 114, 99, 104, 45, 111, 110, 108, 121, 32, 68, 69, 86, 49, 46, 10
  .balign 8
.Lapl_pool_443:
  .quad 0
  .quad 9
  .byte 115, 116, 100, 58, 58, 109, 97, 105, 110
  .balign 8
.Lapl_pool_444:
  .quad 0
  .quad 4
  .byte 109, 97, 115, 107
  .balign 8
.Lapl_pool_445:
  .quad 3
  .quad 4
  .byte 109, 97, 115, 107
  .balign 8
.Lapl_pool_446:
  .quad 0
  .quad 4
  .byte 97, 114, 101, 97
  .balign 8
.Lapl_pool_447:
  .quad 3
  .quad 4
  .byte 97, 114, 101, 97
  .balign 8
.Lapl_pool_448:
  .quad 3
  .quad 4
  .byte 115, 105, 122, 101
  .balign 8
.Lapl_pool_449:
  .quad 0
  .quad 4
  .byte 116, 105, 109, 101
  .balign 8
.Lapl_pool_450:
  .quad 3
  .quad 4
  .byte 116, 105, 109, 101
  .balign 8
.Lapl_pool_451:
  .quad 0
  .quad 7
  .byte 99, 114, 101, 97, 116, 101, 100
  .balign 8
.Lapl_pool_452:
  .quad 0
  .quad 2
  .byte 99, 114
  .balign 8
.Lapl_pool_453:
  .quad 3
  .quad 7
  .byte 99, 114, 101, 97, 116, 101, 100
  .balign 8
.Lapl_pool_454:
  .quad 0
  .quad 8
  .byte 109, 111, 100, 105, 102, 105, 101, 100
  .balign 8
.Lapl_pool_455:
  .quad 0
  .quad 3
  .byte 109, 111, 100
  .balign 8
.Lapl_pool_456:
  .quad 3
  .quad 8
  .byte 109, 111, 100, 105, 102, 105, 101, 100
  .balign 8
.Lapl_pool_457:
  .quad 0
  .quad 8
  .byte 97, 99, 99, 101, 115, 115, 101, 100
  .balign 8
.Lapl_pool_458:
  .quad 0
  .quad 3
  .byte 97, 99, 99
  .balign 8
.Lapl_pool_459:
  .quad 3
  .quad 8
  .byte 97, 99, 99, 101, 115, 115, 101, 100
  .balign 8
.Lapl_pool_460:
  .quad 0
  .quad 3
  .byte 99, 109, 100
  .balign 8
.Lapl_pool_461:
  .quad 3
  .quad 3
  .byte 99, 109, 100
  .balign 8
.Lapl_pool_462:
  .quad 3
  .quad 4
  .byte 112, 97, 116, 104
  .balign 8
.Lapl_pool_463:
  .quad 3
  .quad 5
  .byte 102, 108, 97, 103, 115
  .balign 8
.Lapl_pool_464:
  .quad 0
  .quad 4
  .byte 104, 101, 108, 112
  .balign 8
.Lapl_pool_465:
  .quad 3
  .quad 4
  .byte 104, 101, 108, 112
  .balign 8
.Lapl_pool_466:
  .quad 0
  .quad 9
  .byte 114, 101, 99, 117, 114, 115, 105, 118, 101
  .balign 8
.Lapl_pool_467:
  .quad 3
  .quad 9
  .byte 114, 101, 99, 117, 114, 115, 105, 118, 101
  .balign 8
.Lapl_pool_468:
  .quad 0
  .quad 13
  .byte 114, 101, 99, 117, 114, 115, 105, 118, 101, 95, 97, 114, 103
  .balign 8
.Lapl_pool_469:
  .quad 3
  .quad 8
  .byte 115, 101, 108, 102, 116, 101, 115, 116
  .balign 8
.Lapl_pool_470:
  .quad 3
  .quad 45
  .byte 70, 105, 108, 101, 32, 111, 112, 101, 114, 97, 116, 105, 111, 110, 115, 32, 97, 114, 101, 32, 110, 111, 116, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 101, 100, 32, 105, 110, 32, 68, 69, 86, 49, 58, 32
  .balign 8
.Lapl_pool_471:
  .quad 3
  .quad 44
  .byte 45, 112, 97, 116, 104, 32, 97, 110, 100, 32, 45, 102, 108, 97, 103, 115, 32, 97, 114, 101, 32, 110, 111, 116, 32, 105, 109, 112, 108, 101, 109, 101, 110, 116, 101, 100, 32, 105, 110, 32, 68, 69, 86, 49
  .balign 8
.Lapl_pool_472:
  .quad 3
  .quad 1
  .byte 49
  .balign 8
.Lapl_pool_473:
  .quad 3
  .quad 1
  .byte 48
  .balign 8
.Lapl_pool_474:
  .quad 3
  .quad 28
  .byte 45, 114, 101, 99, 117, 114, 115, 105, 118, 101, 47, 45, 114, 32, 101, 120, 112, 101, 99, 116, 115, 32, 48, 32, 111, 114, 32, 49
  .balign 8
.Lapl_pool_475:
  .quad 0
  .quad 9
  .byte 109, 111, 100, 95, 114, 117, 108, 101, 115
  .balign 8
.Lapl_params_0:
  .quad 0
  .balign 8
.Lapl_targets_fn0_1:
  .quad 0
  .balign 8
.Lapl_targets_fn0_7:
  .quad .Lapl_pool_2
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn0_11:
  .quad .Lapl_pool_5
  .quad 0
  .balign 8
.Lapl_targets_fn0_14:
  .quad .Lapl_pool_2
  .balign 8
.Lapl_params_1:
  .quad 0
  .balign 8
.Lapl_targets_fn1_1:
  .quad 0
  .balign 8
.Lapl_targets_fn1_7:
  .quad .Lapl_pool_8
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn1_11:
  .quad .Lapl_pool_11
  .quad 0
  .balign 8
.Lapl_targets_fn1_14:
  .quad .Lapl_pool_8
  .balign 8
.Lapl_params_2:
  .quad .Lapl_pool_14
  .quad .Lapl_pool_15
  .quad .Lapl_pool_16
  .quad .Lapl_pool_17
  .balign 8
.Lapl_targets_fn2_1:
  .quad 0
  .balign 8
.Lapl_targets_fn2_11:
  .quad .Lapl_pool_18
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn2_19:
  .quad .Lapl_pool_21
  .quad 0
  .balign 8
.Lapl_targets_fn2_22:
  .quad .Lapl_pool_18
  .balign 8
.Lapl_params_3:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn3_1:
  .quad 0
  .balign 8
.Lapl_targets_fn3_8:
  .quad .Lapl_pool_24
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn3_13:
  .quad .Lapl_pool_26
  .quad 0
  .balign 8
.Lapl_targets_fn3_16:
  .quad .Lapl_pool_24
  .balign 8
.Lapl_params_4:
  .quad 0
  .balign 8
.Lapl_targets_fn4_1:
  .quad 0
  .balign 8
.Lapl_targets_fn4_7:
  .quad .Lapl_pool_29
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn4_11:
  .quad .Lapl_pool_31
  .quad 0
  .balign 8
.Lapl_targets_fn4_14:
  .quad .Lapl_pool_29
  .balign 8
.Lapl_params_5:
  .quad .Lapl_pool_34
  .balign 8
.Lapl_targets_fn5_1:
  .quad 0
  .balign 8
.Lapl_targets_fn5_8:
  .quad .Lapl_pool_35
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn5_13:
  .quad .Lapl_pool_37
  .quad 0
  .balign 8
.Lapl_targets_fn5_16:
  .quad .Lapl_pool_35
  .balign 8
.Lapl_params_6:
  .quad .Lapl_pool_14
  .quad .Lapl_pool_40
  .quad .Lapl_pool_41
  .quad .Lapl_pool_42
  .quad .Lapl_pool_43
  .quad .Lapl_pool_44
  .balign 8
.Lapl_targets_fn6_1:
  .quad 0
  .balign 8
.Lapl_targets_fn6_13:
  .quad .Lapl_pool_45
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn6_23:
  .quad .Lapl_pool_48
  .quad 0
  .balign 8
.Lapl_targets_fn6_26:
  .quad .Lapl_pool_45
  .balign 8
.Lapl_params_7:
  .quad .Lapl_pool_51
  .quad .Lapl_pool_41
  .balign 8
.Lapl_targets_fn7_1:
  .quad 0
  .balign 8
.Lapl_targets_fn7_9:
  .quad .Lapl_pool_52
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn7_15:
  .quad .Lapl_pool_54
  .quad 0
  .balign 8
.Lapl_targets_fn7_18:
  .quad .Lapl_pool_52
  .balign 8
.Lapl_params_8:
  .quad .Lapl_pool_51
  .balign 8
.Lapl_targets_fn8_1:
  .quad 0
  .balign 8
.Lapl_targets_fn8_8:
  .quad .Lapl_pool_57
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn8_13:
  .quad .Lapl_pool_59
  .quad 0
  .balign 8
.Lapl_targets_fn8_16:
  .quad .Lapl_pool_57
  .balign 8
.Lapl_params_9:
  .quad .Lapl_pool_41
  .balign 8
.Lapl_targets_fn9_1:
  .quad 0
  .balign 8
.Lapl_targets_fn9_8:
  .quad .Lapl_pool_62
  .quad 0
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn9_13:
  .quad .Lapl_pool_65
  .quad 0
  .balign 8
.Lapl_targets_fn9_16:
  .quad .Lapl_pool_62
  .balign 8
.Lapl_params_10:
  .quad .Lapl_pool_69
  .quad .Lapl_pool_70
  .quad .Lapl_pool_71
  .balign 8
.Lapl_targets_fn10_13:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_11:
  .quad .Lapl_pool_76
  .balign 8
.Lapl_targets_fn11_3:
  .quad .Lapl_pool_76
  .balign 8
.Lapl_targets_fn11_16:
  .quad .Lapl_pool_76
  .quad 0
  .balign 8
.Lapl_targets_fn11_21:
  .quad .Lapl_pool_76
  .quad 0
  .balign 8
.Lapl_params_12:
  .quad .Lapl_pool_76
  .balign 8
.Lapl_targets_fn12_1:
  .quad .Lapl_pool_76
  .balign 8
.Lapl_targets_fn12_21:
  .quad .Lapl_pool_86
  .balign 8
.Lapl_params_13:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn13_1:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn13_15:
  .quad 0
  .balign 8
.Lapl_targets_fn13_43:
  .quad 0
  .balign 8
.Lapl_targets_fn13_71:
  .quad 0
  .balign 8
.Lapl_targets_fn13_91:
  .quad 0
  .balign 8
.Lapl_targets_fn13_105:
  .quad 0
  .balign 8
.Lapl_params_14:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn14_1:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn14_15:
  .quad 0
  .balign 8
.Lapl_targets_fn14_43:
  .quad 0
  .balign 8
.Lapl_targets_fn14_71:
  .quad 0
  .balign 8
.Lapl_targets_fn14_91:
  .quad 0
  .balign 8
.Lapl_targets_fn14_105:
  .quad 0
  .balign 8
.Lapl_params_15:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn15_8:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn15_17:
  .quad .Lapl_pool_93
  .quad 0
  .balign 8
.Lapl_targets_fn15_19:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_targets_fn15_27:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn15_46:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_params_16:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn16_8:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn16_17:
  .quad .Lapl_pool_93
  .quad 0
  .balign 8
.Lapl_targets_fn16_19:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_targets_fn16_27:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn16_46:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_params_17:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn17_13:
  .quad .Lapl_pool_129
  .quad 0
  .balign 8
.Lapl_targets_fn17_21:
  .quad .Lapl_pool_129
  .quad .Lapl_pool_130
  .balign 8
.Lapl_targets_fn17_31:
  .quad .Lapl_pool_129
  .quad 0
  .balign 8
.Lapl_params_18:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn18_1:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn18_20:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn18_40:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_80:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn18_104:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_122:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_168:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn18_224:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn18_231:
  .quad .Lapl_pool_155
  .balign 8
.Lapl_targets_fn18_249:
  .quad .Lapl_pool_155
  .balign 8
.Lapl_targets_fn18_370:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_391:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn18_419:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn18_433:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn18_435:
  .quad 0
  .balign 8
.Lapl_targets_fn18_469:
  .quad 0
  .balign 8
.Lapl_targets_fn18_503:
  .quad .Lapl_pool_164
  .quad 0
  .balign 8
.Lapl_targets_fn18_531:
  .quad .Lapl_pool_164
  .balign 8
.Lapl_targets_fn18_551:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_564:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_607:
  .quad .Lapl_pool_136
  .quad 0
  .balign 8
.Lapl_targets_fn18_643:
  .quad .Lapl_pool_168
  .balign 8
.Lapl_targets_fn18_698:
  .quad .Lapl_pool_168
  .quad .Lapl_pool_169
  .balign 8
.Lapl_targets_fn18_717:
  .quad .Lapl_pool_168
  .balign 8
.Lapl_targets_fn18_824:
  .quad .Lapl_pool_168
  .quad 0
  .balign 8
.Lapl_targets_fn18_845:
  .quad .Lapl_pool_168
  .quad 0
  .balign 8
.Lapl_targets_fn18_848:
  .quad .Lapl_pool_175
  .quad 0
  .balign 8
.Lapl_targets_fn18_874:
  .quad .Lapl_pool_175
  .quad 0
  .balign 8
.Lapl_params_19:
  .quad .Lapl_pool_183
  .quad .Lapl_pool_86
  .balign 8
.Lapl_targets_fn19_1:
  .quad .Lapl_pool_86
  .balign 8
.Lapl_params_20:
  .quad .Lapl_pool_187
  .quad .Lapl_pool_71
  .balign 8
.Lapl_targets_fn20_19:
  .quad .Lapl_pool_76
  .balign 8
.Lapl_targets_fn20_54:
  .quad .Lapl_pool_178
  .balign 8
.Lapl_targets_fn20_73:
  .quad .Lapl_pool_178
  .balign 8
.Lapl_targets_fn20_88:
  .quad .Lapl_pool_178
  .balign 8
.Lapl_targets_fn20_109:
  .quad .Lapl_pool_76
  .quad .Lapl_pool_178
  .balign 8
.Lapl_targets_fn20_139:
  .quad .Lapl_pool_188
  .quad 0
  .balign 8
.Lapl_targets_fn20_261:
  .quad .Lapl_pool_189
  .quad .Lapl_pool_191
  .balign 8
.Lapl_targets_fn20_291:
  .quad .Lapl_pool_189
  .quad 0
  .balign 8
.Lapl_targets_fn20_308:
  .quad .Lapl_pool_188
  .quad 0
  .balign 8
.Lapl_targets_fn20_322:
  .quad .Lapl_pool_76
  .quad 0
  .balign 8
.Lapl_targets_fn20_344:
  .quad .Lapl_pool_76
  .quad 0
  .balign 8
.Lapl_targets_fn20_366:
  .quad .Lapl_pool_189
  .quad .Lapl_pool_191
  .balign 8
.Lapl_targets_fn20_400:
  .quad .Lapl_pool_188
  .quad 0
  .balign 8
.Lapl_params_21:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn21_4:
  .quad .Lapl_pool_134
  .quad 0
  .balign 8
.Lapl_targets_fn21_11:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_params_22:
  .quad .Lapl_pool_196
  .quad .Lapl_pool_71
  .balign 8
.Lapl_params_23:
  .quad .Lapl_pool_198
  .quad .Lapl_pool_199
  .balign 8
.Lapl_params_24:
  .quad .Lapl_pool_231
  .quad .Lapl_pool_199
  .balign 8
.Lapl_targets_fn24_79:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn24_101:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn24_109:
  .quad .Lapl_pool_93
  .quad 0
  .balign 8
.Lapl_targets_fn24_112:
  .quad .Lapl_pool_86
  .balign 8
.Lapl_targets_fn24_140:
  .quad .Lapl_pool_93
  .balign 8
.Lapl_targets_fn24_163:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn24_178:
  .quad .Lapl_pool_155
  .balign 8
.Lapl_targets_fn24_188:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn24_198:
  .quad .Lapl_pool_155
  .balign 8
.Lapl_targets_fn24_214:
  .quad 0
  .balign 8
.Lapl_targets_fn24_224:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn24_239:
  .quad 0
  .balign 8
.Lapl_targets_fn24_266:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn24_294:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_25:
  .quad .Lapl_pool_231
  .quad .Lapl_pool_199
  .balign 8
.Lapl_targets_fn25_9:
  .quad .Lapl_pool_231
  .quad 0
  .balign 8
.Lapl_targets_fn25_17:
  .quad .Lapl_pool_124
  .quad 0
  .balign 8
.Lapl_params_26:
  .quad .Lapl_pool_255
  .quad .Lapl_pool_93
  .balign 8
.Lapl_params_27:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn27_1:
  .quad .Lapl_pool_134
  .balign 8
.Lapl_targets_fn27_4:
  .quad .Lapl_pool_41
  .balign 8
.Lapl_targets_fn27_5:
  .quad 0
  .balign 8
.Lapl_targets_fn27_24:
  .quad .Lapl_pool_261
  .quad 0
  .quad .Lapl_pool_41
  .balign 8
.Lapl_params_28:
  .quad .Lapl_pool_41
  .quad .Lapl_pool_265
  .quad .Lapl_pool_266
  .balign 8
.Lapl_targets_fn28_20:
  .quad 0
  .balign 8
.Lapl_params_29:
  .quad .Lapl_pool_41
  .quad .Lapl_pool_271
  .quad .Lapl_pool_272
  .balign 8
.Lapl_targets_fn29_125:
  .quad .Lapl_pool_86
  .balign 8
.Lapl_targets_fn29_126:
  .quad .Lapl_pool_129
  .quad 0
  .balign 8
.Lapl_targets_fn29_152:
  .quad .Lapl_pool_129
  .quad 0
  .balign 8
.Lapl_params_30:
  .quad .Lapl_pool_280
  .quad .Lapl_pool_281
  .balign 8
.Lapl_targets_fn30_12:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn30_25:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_31:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn31_34:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn31_46:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_32:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn32_24:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn32_37:
  .quad 0
  .balign 8
.Lapl_targets_fn32_58:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn32_72:
  .quad .Lapl_pool_291
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn32_80:
  .quad .Lapl_pool_124
  .balign 8
.Lapl_targets_fn32_105:
  .quad .Lapl_pool_124
  .balign 8
.Lapl_targets_fn32_114:
  .quad .Lapl_pool_124
  .balign 8
.Lapl_params_33:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn33_3:
  .quad 0
  .balign 8
.Lapl_targets_fn33_8:
  .quad 0
  .balign 8
.Lapl_params_34:
  .quad .Lapl_pool_299
  .quad .Lapl_pool_34
  .balign 8
.Lapl_targets_fn34_31:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn34_42:
  .quad .Lapl_pool_185
  .balign 8
.Lapl_params_35:
  .quad .Lapl_pool_14
  .quad .Lapl_pool_301
  .balign 8
.Lapl_params_36:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_params_37:
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn37_3:
  .quad 0
  .balign 8
.Lapl_targets_fn37_8:
  .quad 0
  .balign 8
.Lapl_params_38:
  .quad .Lapl_pool_93
  .quad .Lapl_pool_306
  .balign 8
.Lapl_params_39:
  .quad 0
  .balign 8
.Lapl_targets_fn39_25:
  .quad 0
  .balign 8
.Lapl_targets_fn39_29:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn39_54:
  .quad .Lapl_pool_124
  .quad .Lapl_pool_34
  .balign 8
.Lapl_params_40:
  .quad 0
  .balign 8
.Lapl_targets_fn40_3:
  .quad 0
  .balign 8
.Lapl_targets_fn40_7:
  .quad 0
  .balign 8
.Lapl_params_41:
  .quad .Lapl_pool_231
  .quad .Lapl_pool_315
  .balign 8
.Lapl_targets_fn41_19:
  .quad .Lapl_pool_231
  .quad 0
  .balign 8
.Lapl_targets_fn41_71:
  .quad .Lapl_pool_316
  .quad 0
  .balign 8
.Lapl_targets_fn41_89:
  .quad .Lapl_pool_301
  .quad .Lapl_pool_321
  .balign 8
.Lapl_targets_fn41_102:
  .quad .Lapl_pool_301
  .quad 0
  .balign 8
.Lapl_targets_fn41_113:
  .quad .Lapl_pool_301
  .balign 8
.Lapl_targets_fn41_135:
  .quad .Lapl_pool_301
  .balign 8
.Lapl_targets_fn41_143:
  .quad .Lapl_pool_301
  .quad 0
  .balign 8
.Lapl_targets_fn41_155:
  .quad .Lapl_pool_301
  .balign 8
.Lapl_targets_fn41_169:
  .quad .Lapl_pool_301
  .quad 0
  .balign 8
.Lapl_targets_fn41_177:
  .quad .Lapl_pool_301
  .quad 0
  .balign 8
.Lapl_targets_fn41_230:
  .quad .Lapl_pool_301
  .balign 8
.Lapl_targets_fn41_253:
  .quad .Lapl_pool_323
  .quad .Lapl_pool_34
  .balign 8
.Lapl_targets_fn41_267:
  .quad .Lapl_pool_301
  .balign 8
.Lapl_params_42:
  .quad 0
  .balign 8
.Lapl_targets_fn42_1:
  .quad 0
  .balign 8
.Lapl_targets_fn42_9:
  .quad .Lapl_pool_261
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_43:
  .quad 0
  .balign 8
.Lapl_targets_fn43_3:
  .quad 0
  .balign 8
.Lapl_targets_fn43_7:
  .quad 0
  .balign 8
.Lapl_params_44:
  .quad .Lapl_pool_329
  .quad .Lapl_pool_71
  .quad .Lapl_pool_330
  .quad .Lapl_pool_331
  .balign 8
.Lapl_targets_fn44_19:
  .quad 0
  .balign 8
.Lapl_targets_fn44_76:
  .quad 0
  .balign 8
.Lapl_targets_fn44_111:
  .quad 0
  .balign 8
.Lapl_targets_fn44_146:
  .quad 0
  .balign 8
.Lapl_params_45:
  .quad .Lapl_pool_340
  .quad .Lapl_pool_316
  .quad .Lapl_pool_330
  .quad .Lapl_pool_331
  .quad .Lapl_pool_315
  .balign 8
.Lapl_targets_fn45_13:
  .quad 0
  .balign 8
.Lapl_targets_fn45_51:
  .quad .Lapl_pool_346
  .balign 8
.Lapl_targets_fn45_102:
  .quad .Lapl_pool_346
  .balign 8
.Lapl_targets_fn45_113:
  .quad .Lapl_pool_348
  .balign 8
.Lapl_targets_fn45_117:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn45_151:
  .quad .Lapl_pool_348
  .balign 8
.Lapl_targets_fn45_155:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn45_188:
  .quad .Lapl_pool_16
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn45_234:
  .quad .Lapl_pool_341
  .quad .Lapl_pool_14
  .balign 8
.Lapl_targets_fn45_269:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn45_311:
  .quad .Lapl_pool_348
  .balign 8
.Lapl_targets_fn45_315:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn45_354:
  .quad .Lapl_pool_346
  .balign 8
.Lapl_params_46:
  .quad .Lapl_pool_340
  .quad .Lapl_pool_316
  .quad .Lapl_pool_330
  .quad .Lapl_pool_331
  .quad .Lapl_pool_315
  .balign 8
.Lapl_targets_fn46_3:
  .quad 0
  .balign 8
.Lapl_targets_fn46_12:
  .quad 0
  .balign 8
.Lapl_params_47:
  .quad .Lapl_pool_301
  .quad .Lapl_pool_330
  .quad .Lapl_pool_315
  .balign 8
.Lapl_targets_fn47_34:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn47_52:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn47_62:
  .quad .Lapl_pool_365
  .quad .Lapl_pool_34
  .balign 8
.Lapl_targets_fn47_75:
  .quad .Lapl_pool_365
  .balign 8
.Lapl_targets_fn47_83:
  .quad .Lapl_pool_365
  .balign 8
.Lapl_targets_fn47_110:
  .quad .Lapl_pool_365
  .quad .Lapl_pool_281
  .balign 8
.Lapl_targets_fn47_119:
  .quad .Lapl_pool_365
  .balign 8
.Lapl_targets_fn47_139:
  .quad .Lapl_pool_342
  .balign 8
.Lapl_targets_fn47_142:
  .quad .Lapl_pool_343
  .balign 8
.Lapl_targets_fn47_147:
  .quad 0
  .balign 8
.Lapl_targets_fn47_151:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_48:
  .quad 0
  .balign 8
.Lapl_targets_fn48_105:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn48_182:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn48_252:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn48_268:
  .quad .Lapl_pool_401
  .balign 8
.Lapl_targets_fn48_271:
  .quad .Lapl_pool_400
  .balign 8
.Lapl_targets_fn48_275:
  .quad 0
  .quad 0
  .balign 8
.Lapl_params_49:
  .quad 0
  .balign 8
.Lapl_params_50:
  .quad 0
  .balign 8
.Lapl_targets_fn50_95:
  .quad 0
  .quad 0
  .balign 8
.Lapl_targets_fn50_235:
  .quad .Lapl_pool_475
  .quad .Lapl_pool_256
  .balign 8
