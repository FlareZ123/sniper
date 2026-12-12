import ctypes as C,re
L=C.CDLL('libz3.so.4')
def bind(n,rt,*at):
 f=getattr(L,n);f.restype=rt;f.argtypes=at;return f
P=C.c_void_p;S=C.c_char_p;I=C.c_int;U=C.c_uint
mkconfig=bind('Z3_mk_config',P);setparam=bind('Z3_set_param_value',None,P,S,S);mkcontext=bind('Z3_mk_context',P,P);delconfig=bind('Z3_del_config',None,P);delcontext=bind('Z3_del_context',None,P)
mksolver=bind('Z3_mk_solver',P,P);solverref=bind('Z3_solver_inc_ref',None,P,P);solverdecref=bind('Z3_solver_dec_ref',None,P,P);fromstring=bind('Z3_solver_from_string',None,P,P,S);check=bind('Z3_solver_check',I,P,P);getmodel=bind('Z3_solver_get_model',P,P,P);modelstr=bind('Z3_model_to_string',S,P,P);getcore=bind('Z3_solver_get_unsat_core',P,P,P);vecstr=bind('Z3_ast_vector_to_string',S,P,P);getproof=bind('Z3_solver_get_proof',P,P,P);aststr=bind('Z3_ast_to_string',S,P,P);solverstr=bind('Z3_solver_to_string',S,P,P);reason=bind('Z3_solver_get_reason_unknown',S,P,P);getstats=bind('Z3_solver_get_statistics',P,P,P);statstr=bind('Z3_stats_to_string',S,P,P)
class Solver:
 def __init__(self,timeout=0,proof=False,core=True):
  c=mkconfig();setparam(c,b'model',b'true');setparam(c,b'unsat_core',b'true' if core else b'false');setparam(c,b'proof',b'true' if proof else b'false');
  if timeout:setparam(c,b'timeout',str(timeout).encode())
  self.ctx=mkcontext(c);delconfig(c);self.s=mksolver(self.ctx);solverref(self.ctx,self.s)
 def add(self,s):fromstring(self.ctx,self.s,s.encode())
 def check(self):return check(self.ctx,self.s)
 def model(self):return modelstr(self.ctx,getmodel(self.ctx,self.s)).decode()
 def core(self):return vecstr(self.ctx,getcore(self.ctx,self.s)).decode()
 def proof(self):return aststr(self.ctx,getproof(self.ctx,self.s)).decode()
 def unknown(self):return reason(self.ctx,self.s).decode()
 def stats(self):return statstr(self.ctx,getstats(self.ctx,self.s)).decode()
 def __del__(self):
  if hasattr(self,'ctx'):solverdecref(self.ctx,self.s);delcontext(self.ctx)
if __name__=='__main__':
 s=Solver(proof=True);s.add('(declare-const x Int) (assert (! (> x 2) :named h1))');print(s.check(),s.model());s.add('(assert (! (< x 3) :named h2))');print(s.check(),s.core());print(s.proof())
parse=bind('Z3_parse_smtlib2_string',P,P,S,U,P,P,U,P,P)
vecsize=bind('Z3_ast_vector_size',U,P,P);vecget=bind('Z3_ast_vector_get',P,P,P,U);vecref=bind('Z3_ast_vector_inc_ref',None,P,P);vecdecref=bind('Z3_ast_vector_dec_ref',None,P,P)
mkstrsym=bind('Z3_mk_string_symbol',P,P,S);mkbool=bind('Z3_mk_bool_sort',P,P);mkconst=bind('Z3_mk_const',P,P,P,P);track=bind('Z3_solver_assert_and_track',None,P,P,P,P);assert_ast=bind('Z3_solver_assert',None,P,P,P)
getkind=bind('Z3_get_ast_kind',I,P,P);toapp=bind('Z3_to_app',P,P,P);appdecl=bind('Z3_get_app_decl',P,P,P);declname=bind('Z3_get_decl_name',P,P,P);symstr=bind('Z3_get_symbol_string',S,P,P);numargs=bind('Z3_get_app_num_args',U,P,P);apparg=bind('Z3_get_app_arg',P,P,P,U);astid=bind('Z3_get_ast_id',U,P,P)
def tracked(self,declarations,formulas):
 s=declarations+'\n'+'\n'.join('(assert '+f+')' for f in formulas)
 v=parse(self.ctx,s.encode(),0,None,None,0,None,None);vecref(self.ctx,v);assert vecsize(self.ctx,v)==len(formulas)
 b=mkbool(self.ctx)
 for i in range(len(formulas)):
  a=vecget(self.ctx,v,i);t=mkconst(self.ctx,mkstrsym(self.ctx,f'h{i}'.encode()),b);track(self.ctx,self.s,a,t)
 vecdecref(self.ctx,v)
Solver.tracked=tracked

def coreids(self):return [int(s[1:]) for s in re.findall(r'\bh\d+\b',self.core())]
Solver.coreids=coreids

def theory_lemmas(self):
 p=getproof(self.ctx,self.s);seen=set();todo=[p];out=[];types={}
 while todo:
  a=todo.pop();i=astid(self.ctx,a)
  if i in seen:continue
  seen.add(i)
  if getkind(self.ctx,a)!=1:continue # Z3_APP_AST
  ap=toapp(self.ctx,a);name=symstr(self.ctx,declname(self.ctx,appdecl(self.ctx,ap))).decode();N=numargs(self.ctx,ap);types[name]=types.get(name,0)+1
  if name=='th-lemma':
   conclusion=aststr(self.ctx,apparg(self.ctx,ap,N-1)).decode()
   premises=[]
   for j in range(N-1):
    p=toapp(self.ctx,apparg(self.ctx,ap,j));k=numargs(self.ctx,p)
    premises.append(aststr(self.ctx,apparg(self.ctx,p,k-1)).decode())
   out.append('(or '+' '.join(['(not '+x+')' for x in premises]+[conclusion])+')' if premises else conclusion)
  for j in range(N):todo.append(apparg(self.ctx,ap,j))
 return out,types
Solver.theory_lemmas=theory_lemmas
