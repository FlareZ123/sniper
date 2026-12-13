import ctypes as C
from ctypes.util import find_library
lib=C.CDLL(find_library('z3') or 'libz3.so.4')
P=C.c_void_p
S=C.c_char_p
I=C.c_int

def bind(name,ret,*args):
 f=getattr(lib,'Z3_'+name); f.restype=ret;f.argtypes=list(args);return f
mk_config=bind('mk_config',P)
set_param=bind('set_param_value',None,P,S,S)
mk_context=bind('mk_context',P,P)
del_config=bind('del_config',None,P)
del_context=bind('del_context',None,P)
eval_smt=bind('eval_smtlib2_string',S,P,S)
mk_solver=bind('mk_solver',P,P)
solver_inc_ref=bind('solver_inc_ref',None,P,P)
solver_dec_ref=bind('solver_dec_ref',None,P,P)
solver_from_string=bind('solver_from_string',None,P,P,S)
solver_check=bind('solver_check',I,P,P)
solver_get_model=bind('solver_get_model',P,P,P)
model_to_string=bind('model_to_string',S,P,P)
solver_push=bind('solver_push',None,P,P)
solver_pop=bind('solver_pop',None,P,P,C.c_uint)
solver_to_string=bind('solver_to_string',S,P,P)
class Solver:
 def __init__(self):
  config=mk_config();set_param(config,b'model',b'true');self.ctx=mk_context(config);del_config(config)
  self.s=mk_solver(self.ctx);solver_inc_ref(self.ctx,self.s)
 def add(self,txt):solver_from_string(self.ctx,self.s,txt.encode())
 def check(self):return solver_check(self.ctx,self.s)
 def model(self):return model_to_string(self.ctx,solver_get_model(self.ctx,self.s)).decode()
 def push(self):solver_push(self.ctx,self.s)
 def pop(self):solver_pop(self.ctx,self.s,1)
 def __del__(self):solver_dec_ref(self.ctx,self.s);del_context(self.ctx)
if __name__=='__main__':
 s=Solver();s.add('(declare-const x Int) (assert (> x 2))');print(s.check(),s.model());s.add('(assert (< x 3))');print(s.check())
