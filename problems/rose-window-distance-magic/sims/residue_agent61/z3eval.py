import ctypes as C,sys
lib=C.CDLL('libz3.so.4')
lib.Z3_mk_config.restype=C.c_void_p
lib.Z3_set_param_value.argtypes=[C.c_void_p,C.c_char_p,C.c_char_p]
lib.Z3_mk_context.argtypes=[C.c_void_p];lib.Z3_mk_context.restype=C.c_void_p
lib.Z3_del_config.argtypes=[C.c_void_p]
lib.Z3_del_context.argtypes=[C.c_void_p]
lib.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p];lib.Z3_eval_smtlib2_string.restype=C.c_char_p
ERR=C.CFUNCTYPE(None,C.c_void_p,C.c_int)
@ERR
def handler(ctx,code):pass
lib.Z3_set_error_handler.argtypes=[C.c_void_p,ERR]
def eval_smt(s):
 cfg=lib.Z3_mk_config();ctx=lib.Z3_mk_context(cfg);lib.Z3_del_config(cfg);lib.Z3_set_error_handler(ctx,handler)
 try:
  ans=lib.Z3_eval_smtlib2_string(ctx,s.encode());return ans.decode() if ans else ''
 finally:lib.Z3_del_context(ctx)
if __name__=='__main__':print(eval_smt(sys.stdin.read()))
