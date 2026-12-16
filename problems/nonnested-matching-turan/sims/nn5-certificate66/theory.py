from nn5_certificate import *
from z3lite import Solver
import re, itertools, os

def fmtint(k):return str(k) if k>=0 else f'(- {-k})'
def fmtvar(x):return x if x!='0' else '0'
def fmtatom(a):
 _,u,v,k=a
 return f'(<= (- {fmtvar(u)} {fmtvar(v)}) {fmtint(k)})'
def fmtlit(C,l):
 a=C.back[abs(l)];z=fmtatom(a) if type(a)==tuple and a[0]=='a' else f'b{abs(l)}'
 return z if l>0 else f'(not {z})'
def fmtcl(C,c):return '(or '+' '.join(fmtlit(C,l) for l in c)+')'

def sexp(s):
 tok=re.findall(r'\(|\)|[^\s()]+',s);i=0
 def go():
  nonlocal i
  t=tok[i];i+=1
  if t!='(':return t
  out=[]
  while tok[i]!=')':out.append(go())
  i+=1;return out
 x=go();assert i==len(tok);return x

def lin(x):
 if type(x)==str:
  try:return {},int(x)
  except ValueError:return {x:1},0
 op,*a=x
 if op=='+':
  m={};k=0
  for y in a:
   n,b=lin(y);k+=b
   for u,v in n.items():m[u]=m.get(u,0)+v
  return {u:v for u,v in m.items() if v},k
 if op=='-':
  if len(a)==1:
   m,k=lin(a[0]);return {u:-v for u,v in m.items()},-k
  return lin(['+',a[0],['-',a[1]]])
 if op=='*':
  m,k=lin(a[0]);n,l=lin(a[1]);assert not m or not n
  if m:return {u:v*l for u,v in m.items()},k*l
  return {u:v*k for u,v in n.items()},k*l
 raise ValueError(x)
def lcanon(a,b,offset=0):
 m,k=lin(['-',a,b]);return canon(m,-k-offset)
def normexpr(x):
 if x=='true':return True
 if x=='false':return False
 assert type(x)==list,x
 op,*a=x
 if op=='or':return OR([normexpr(y) for y in a])
 if op=='and':return AND([normexpr(y) for y in a])
 if op=='not':return NOT(normexpr(a[0]))
 if op=='<=':return lcanon(*a)
 if op=='<':return lcanon(*a,1)
 if op=='>=':return lcanon(a[1],a[0])
 if op=='>':return lcanon(a[1],a[0],1)
 if op=='=':return AND([lcanon(*a),lcanon(a[1],a[0])])
 raise ValueError(x)
def clause_form(f,neg=False):
 # CNF of a formula of arithmetic atoms.
 if type(f)==bool:return [] if f!=neg else [[]]
 if f[0]=='not':return clause_form(f[1],not neg)
 if f[0]=='a':return [[NOT(f) if neg else f]]
 op=f[0];ands=(op=='and')!=neg
 pieces=[clause_form(x,neg) for x in f[1:]]
 if ands:return sum(pieces,[])
 out=[[]]
 for p in pieces:out=[a+b for a in out for b in p]
 return out

def main(path):
 cert=json.load(open(path));C,nbase,V=build(cert,False);orig=len(C.back)-1
 decl='\n'.join([f'(declare-const {v} Int)' for v in V]+[f'(declare-const b{i} Bool)' for i,a in enumerate(C.back) if i and not(type(a)==tuple and a[0]=='a')])
 sol=Solver(timeout=90000,proof=True,core=False);sol.add(decl+'\n'+'\n'.join(f'(assert {fmtcl(C,c)})' for c in C.clauses));rc=sol.check();print('CNF arithmetic solve',rc,'base',orig,nbase,flush=True)
 if rc!=-1:raise RuntimeError('No arithmetic refutation: '+sol.unknown())
 lemmas,types=sol.theory_lemmas();print('theory',len(lemmas),'proof kinds',sorted(types.items(),key=lambda x:-x[1])[:12],flush=True)
 cycles=[];bad=[];seen=set()
 for l in lemmas:
  try:
   f=normexpr(sexp(l));cs=clause_form(f)
   for c in cs:
    cl=sorted(set(C.lit(x) for x in c),key=lambda l:(abs(l),l))
    if any(-l in cl for l in cl):continue
    if tuple(cl) in seen:continue
    if falsification_cycle(cl,C.back):cycles.append(cl);seen.add(tuple(cl))
    else:bad.append(l)
  except Exception as e:bad.append((l,str(e)))
 print('cycles',len(cycles),'bad',len(bad),'extra atoms',len(C.back)-1-orig,flush=True)
 for x in bad[:5]:print('bad',str(x)[:500])
 cert['extra_atoms']=[a[1:] for a in C.back[orig+1:]];cert['cycles']=cycles
 C.clauses.extend(cycles)
 root=pathlib.Path(path).stem.replace('core-','NN5Theory66-');out=pathlib.Path(root+'.b64')
 raw=json.dumps(cert,separators=(',',':'),sort_keys=True).encode();out.write_bytes(base64.b64encode(gzip.compress(raw,mtime=0))+b'\n')
 print('saved',out,'bytes',out.stat().st_size,flush=True)
 print('replay',replay(cert,os.environ.get('CADICAL','cadical')),flush=True)
if __name__=='__main__':main(sys.argv[1])
