import sys, ctypes, ctypes.util

def emit(N,K,timeout=0,rank=True):
 P=[(x,y) for x in range(N+1) for y in range(N+1)]
 s=(0,0); t=(N,N); W=max(1,(K+1).bit_length())
 A=lambda p:'a_%d_%d'%p
 B=lambda p:'b_%d_%d'%p
 R=lambda p:'r_%d_%d'%p
 D=lambda p:'d_%d_%d'%p
 F=lambda p,c:f'f{c}_{p[0]}_{p[1]}'
 E=lambda e:'e_%d_%d_%d_%d'%(*e[0],*e[1])
 OR=lambda args:'(or '+' '.join(args)+')' if args else 'false'
 AND=lambda args:'(and '+' '.join(args)+')' if args else 'true'
 NOT=lambda a:'(not '+a+')'
 eq=lambda a,b:'(= '+a+' '+b+')'
 bv=lambda x:'(_ bv%d %d)'%(x,W)
 q=[]
 def add(x):q.append(x)
 def ass(x):add('(assert '+x+')')
 if timeout:add(f'(set-option :timeout {int(timeout*1000)})')
 add('(set-option :produce-models true)')
 for p in P:
  x,y=p
  for f in [A,B,R]:add(f'(declare-const {f(p)} Bool)')
  if rank:add(f'(declare-const {D(p)} (_ BitVec {W}))')
  ass(eq(R(p),OR([A(p),B(p)])))
  ass(NOT(AND([A(p),B(p)])))
  if x==N or y==0:ass(NOT(A(p)))
  if x==0 or y==N:ass(NOT(B(p)))
 for p in P:
  x,y=p
  nei=[(a,b) for a in range(max(0,x-1),min(N,x+1)+1) for b in range(max(0,y-1),min(N,y+1)+1) if (a,b)!=p]
  for w in nei:
   if w>p:
    ass(NOT(AND([A(p),B(w)])))
    ass(NOT(AND([B(p),A(w)])))
  if rank:
   for col,root in [(A,x==0 or y==N),(B,x==N or y==0)]:
    if root:ass('(=> '+col(p)+' '+eq(D(p),bv(0))+')')
    else:ass('(=> '+col(p)+' '+OR([AND([col(w),'(bvult '+D(w)+' '+D(p)+')']) for w in nei])+')')
 ass('((_ at-most %d) %s)'%(K,' '.join(R(p) for p in P)))
 for x in range(N):
  for y in range(N):
   p=x,y; C=[(x,y),(x+1,y),(x,y+1),(x+1,y+1)]
   for z,col in [('a',A),('b',B)]:
    add(f'(declare-const {F(p,z)} Bool)');ass(eq(F(p,z),OR([col(w) for w in C])))
 def face(x,y):
  if x<0 or y==N:return ('true','false')
  if y<0 or x==N:return ('false','true')
  return F((x,y),'a'),F((x,y),'b')
 adj={p:[] for p in P}; xcuts=[[] for _ in range(N)];ycuts=[[] for _ in range(N)]
 for x,y in P:
  p=x,y
  for v,cuts,f1,f2,i in [((x+1,y),xcuts,face(x,y-1) if x<N else None,face(x,y) if x<N else None,x),((x,y+1),ycuts,face(x-1,y) if y<N else None,face(x,y) if y<N else None,y)]:
   if v not in adj:continue
   name=E((p,v));adj[p].append(name);adj[v].append(name);cuts[i].append(name)
   add(f'(declare-const {name} Bool)')
   ass('(=> '+name+' '+AND([NOT(R(p)),NOT(R(v)),OR([AND([f1[0],f2[1]]),AND([f1[1],f2[0]])])])+')')
 for p in P:
  a=adj[p]
  ass(eq('(xor '+' '.join(a)+')','true' if p in [s,t] else 'false'))
  if len(a)>2:ass('((_ at-most %d) %s)'%(1 if p in [s,t] else 2,' '.join(a)))
 for cut in xcuts+ycuts:ass(OR(cut))
 ass(E((s,(1,0))))
 add('(check-sat)')
 return '\n'.join(q)+'\n'

def solve(N,K,timeout=0,rank=True):
 lib=ctypes.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
 lib.Z3_mk_config.restype=ctypes.c_void_p
 lib.Z3_mk_context.argtypes=[ctypes.c_void_p];lib.Z3_mk_context.restype=ctypes.c_void_p
 lib.Z3_del_config.argtypes=[ctypes.c_void_p]
 lib.Z3_eval_smtlib2_string.argtypes=[ctypes.c_void_p,ctypes.c_char_p];lib.Z3_eval_smtlib2_string.restype=ctypes.c_char_p
 cfg=lib.Z3_mk_config();ctx=lib.Z3_mk_context(cfg);lib.Z3_del_config(cfg)
 v=emit(N,K,timeout,rank)
 print(f'N={N}, K={K}, rooted={rank}',flush=True)
 print(lib.Z3_eval_smtlib2_string(ctx,v.encode()).decode(),flush=True)
if __name__=='__main__':
 n,k=map(int,sys.argv[1:3]);t=int(sys.argv[3]) if len(sys.argv)>3 else 0
 if '--emit' in sys.argv:print(emit(n,k,t),end='')
 else:solve(n,k,t,'--relax' not in sys.argv)
