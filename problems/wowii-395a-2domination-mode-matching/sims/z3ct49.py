"""Minimal Z3 SMT-LIB runner. Uses the system shared library or the z3 Python package."""
import ctypes as C
import ctypes.util
try:
 import z3
except ImportError:
 z3=None
if z3 is not None:
 class Solver:
  def __init__(self,timeout=0):
   self.sol=z3.Solver()
   if timeout:self.sol.set(timeout=timeout)
  def add(self,text):self.sol.from_string(text)
  def check(self):
   r=self.sol.check()
   return str(r),str(self.sol.model()) if r==z3.sat else str(self.sol.statistics()) if r==z3.unsat else self.sol.reason_unknown()
else:
 lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
 def bind(n,rt,*at):
  f=getattr(lib,n);f.restype=rt;f.argtypes=at;return f
 p=C.c_void_p;s=C.c_char_p;i=C.c_int
 mkconf=bind('Z3_mk_config',p);delconf=bind('Z3_del_config',None,p);setparam=bind('Z3_set_param_value',None,p,s,s);mkctx=bind('Z3_mk_context',p,p);delctx=bind('Z3_del_context',None,p)
 mksolv=bind('Z3_mk_solver',p,p);inc=bind('Z3_solver_inc_ref',None,p,p);dec=bind('Z3_solver_dec_ref',None,p,p)
 fromstr=bind('Z3_solver_from_string',None,p,p,s);check=bind('Z3_solver_check',i,p,p);getmodel=bind('Z3_solver_get_model',p,p,p);modelstr=bind('Z3_model_to_string',s,p,p)
 reason=bind('Z3_solver_get_reason_unknown',s,p,p);stats=bind('Z3_solver_get_statistics',p,p,p);statstr=bind('Z3_stats_to_string',s,p,p)
 class Solver:
  def __init__(self,timeout=0):
   c=mkconf();setparam(c,b'model',b'true')
   if timeout:setparam(c,b'timeout',str(timeout).encode())
   self.ctx=mkctx(c);delconf(c);self.sol=mksolv(self.ctx);inc(self.ctx,self.sol)
  def add(self,text):fromstr(self.ctx,self.sol,text.encode())
  def check(self):
   r=check(self.ctx,self.sol)
   if r==1:return 'sat',modelstr(self.ctx,getmodel(self.ctx,self.sol)).decode()
   if r==-1:return 'unsat',statstr(self.ctx,stats(self.ctx,self.sol)).decode()
   return 'unknown',reason(self.ctx,self.sol).decode()
  def __del__(self):dec(self.ctx,self.sol);delctx(self.ctx)
