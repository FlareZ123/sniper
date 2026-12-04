"""Exact QF_LIA necessary test for multivariate residue candidates."""
import sys,ast,subprocess,shutil,re
from collections import Counter,defaultdict
from residue_complete import frames,labels
q=int(sys.argv[1]);V=frames((1,3,4,5));D=[max(map(abs,f))for f in V];ct=Counter()
def smt(n):return str(n)if n>=0 else f'(- {-n})'
def add(*v):return '(+ '+' '.join(v)+')' if len(v)>1 else v[0] if v else '0'
def neg(x):return f'(- {x})'
def eq(a,b):return f'(= {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def le(a,b):return f'(<= {a} {b})'
def nt(a):return f'(not {a})'
def And(v):v=list(v);return '(and '+' '.join(v)+')' if len(v)>1 else v[0] if v else 'true'
def Or(v):v=list(v);return '(or '+' '.join(v)+')' if len(v)>1 else v[0] if v else 'false'
def mul(n,x):return x if n==1 else neg(x) if n==-1 else f'(* {smt(n)} {x})'
def lin(i,sign,k):return add(mul(sign,f'r{i}'),smt(k))
def build(ix):
 h=len(ix);M=[[0]*h for _ in range(q)];B=[0]*q;P=defaultdict(list);S=defaultdict(list)
 for i,k in enumerate(ix):
  t,c=divmod(k,q);d=D[t]
  for j,x in enumerate(V[t]):
   sg=1 if j<2 else -1
   for e in(-1,1):
    s=(d+e*x)//2
    for z,sign,slope in [(c+s,sg,1),(-c-d-1+s,-sg,-1)]:
     r,a=divmod(z,q);M[a][i]+=sign*slope;B[a]-=sign*r
    a0=c+s if j<2 else -c-d-1+s; slope=1 if j<2 else -1
    r,a=divmod(a0,q);S[a].append(lin(i,slope,r));a2=q-1-a
    if a<a2:P[a].append((lin(i,slope,r),0))
    elif a>a2:P[a2].append((lin(i,-slope,-r-1),1))
 out=['(set-logic QF_LIA)','(set-option :timeout 60000)']+[f'(declare-const r{i} Int)'for i in range(h)]
 A=[]
 for m,b in zip(M,B):A.append(eq(add(*(mul(x,f'r{i}')for i,x in enumerate(m)if x)),smt(b)))
 for a,R in S.items():
  if len(R)>1:A.append('(distinct '+' '.join(R)+')')
 for a,R in P.items():
  un=[f'u{a}_{i}'for i in range(len(R))]
  for i,(r,k)in enumerate(R):out.append(f'(define-fun {un[i]} () Bool '+And(nt(eq(r,s))for s,l in R if k!=l)+')')
  for i,(r,k)in enumerate(R):
   earlier=Or(And([un[j],lt(s,r)])for j,(s,l)in enumerate(R)if j!=i)
   later=Or(And([un[j],lt(r,s)])for j,(s,l)in enumerate(R)if j!=i)
   close_after=Or(And([lt(r,s),le(s,add(r,'4'))])for j,(s,l)in enumerate(R)if j!=i)
   close_before=Or(And([lt(s,r),le(r,add(s,'4'))])for j,(s,l)in enumerate(R)if j!=i)
   A.extend([Or([nt(un[i]),earlier,close_after]),Or([nt(un[i]),later,close_before])])
 out.extend('(assert '+a+')'for a in A);out+=['(check-sat)'];return '\n'.join(out)+'\n'
def solve(s):
 if shutil.which('z3'):return subprocess.run(['z3','-in'],input=s,text=True,capture_output=True,check=True).stdout
 from z3eval import eval_smt
 return eval_smt(s)
if __name__=='__main__':
 for line in sys.stdin:
  if not line.startswith('SYMBOLIC '):continue
  ix=ast.literal_eval(line.split('] [')[0][len('SYMBOLIC '):]+']');s=build(ix);r=solve(s).splitlines()[0].strip();ct[r]+=1
  if r!='unsat':print(ix,r,flush=True)
 print('DONE',ct,file=sys.stderr)
