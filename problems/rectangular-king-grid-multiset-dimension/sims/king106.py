#!/usr/bin/env python3
"""Independent exact King-grid certificate with corrected adjacent geometry.
All domain variables are unrestricted integers. Raw octagon projection, no
stored simplification. Branch lists are from frozen A6 proof blobs. """
import ctypes as C, ctypes.util, itertools as it, re, time, sys
from collections import defaultdict
from functools import lru_cache

lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
for n,args,ret in [('Z3_mk_config',[],C.c_void_p),('Z3_del_config',[C.c_void_p],None),('Z3_mk_context',[C.c_void_p],C.c_void_p),('Z3_del_context',[C.c_void_p],None),('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p)]:
 f=getattr(lib,n); f.argtypes=args;f.restype=ret
class Solver:
 def __init__(self):
  c=lib.Z3_mk_config();self.ctx=lib.Z3_mk_context(c);lib.Z3_del_config(c)
 def run(self,s):return lib.Z3_eval_smtlib2_string(self.ctx,s.encode()).decode().strip()
 def close(self):lib.Z3_del_context(self.ctx)

def op(o,*xs):return '('+o+' '+' '.join(str(x) for x in xs)+')'
def AND(xs):xs=list(xs);return op('and',*xs) if xs else 'true'
def OR(xs):xs=list(xs);return op('or',*xs) if xs else 'false'
def NOT(x):return op('not',x)
def LE(x,y):return op('<=',x,y)
def EQ(x,y):return op('=',x,y)
def ADD(x,y):return op('+',x,y)
def SUB(x,y):return op('-',x,y)
def MUL(k,x):return op('*',k,x)
def declare(names):return '\n'.join(op('declare-const',n,'Int') for n in names)
def assertall(cs):return '\n'.join(op('assert',c) for c in cs)
def absS(x):return op('ite',LE(0,x),x,op('-',x))
def maxS(x,y):return op('ite',LE(x,y),y,x)
def distS(x,y,a,b):return maxS(absS(SUB(x,a)),absS(SUB(y,b)))

COVER4='0001000101231 0003002001321 0003002101321 0003020002311 0011001101231 0021002132100 0023002301321 0031003113020 0031003123010 0031003132100 0031203112031 0031223112031 0032003201321 0111011101231 0111013110320 0111023112300 0111023221300 0111023223100 0121032131020 0131023131020 0131023131200 0131023231200 0131211121301 0131223202311 0133013310230 0211001321030 0211021123010 0211021132100 0211021321030 0211022131200 0211023112300 0213021321030 0221022131200 0221030312030 0231023102131 0311002131200 0311031120310 0311031123010 0311031132100 0311031321030 0311031323010 0311032112300 0311032123100 0311032203121 0311211110231 0313002120131 0313031321030 0313031323010 0321032102131 0331003132010 0331003132100 0331033131200 0331220212300 2021002103210 2021002123010 2021202103210 2031203112031 2111002212300 2121032131020 2122202201230 2131023223100 2131211121031 2211000212300 2221002113200 2221020301320 2221022131200 2221033302130 2231023221300 2232023201230 2311231110231 2331203121031 3111021110231 3313002102131'.split()
COVER3='0110110121 3112110121 0110312100 0310020211 0310312100 2110021200 0110021200 0110121020 0010010121 0030020121 0210012100 0210211200 0210212100 0210032010 0210031020 2210222010 2210031200 0030011200 0030031200 2210030210 2110331200 2112111200 0112111200 2110331020'.split()

def names(m):return ['L','B']+[f'{s}{i}' for i in range(m) for s in 'ab']
# Affine form vector: coefficients in parameter and witness variables then constant.
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(k*x for x in a)
def sub(a,b):return add(a,scale(b,-1))
def affine(m,w):
 ns=names(m)+list(w)+['#'];return {n:tuple(int(i==j) for i in range(len(ns))) for j,n in enumerate(ns)}

def branch(m,word):
 p,q,perm,order=word[:m],word[m:2*m],word[2*m:3*m],int(word[-1]);assert sorted(map(int,perm))==list(range(m))
 V=affine(m,['x','y','X','Y']); L,B,x,y,X,Y,one=[V[s] for s in ['L','B','x','y','X','Y','#']]
 # inequalities v>=0, equalities v=0
 eq=[];ineq=[x,sub(B,x),y,sub(L,y),X,sub(B,X),Y,sub(L,Y)]
 if order==0:ineq.append(sub(sub(X,x),one))
 else:eq.append(sub(X,x));ineq.append(sub(sub(Y,y),one))
 def terms(x,y,ds):
  out=[]
  for i,s in enumerate(ds):
   a,b=V[f'a{i}'],V[f'b{i}'];d=[sub(x,a),sub(a,x),sub(y,b),sub(b,y)];v=d[int(s)];out.append(v);ineq.extend(sub(v,u) for j,u in enumerate(d) if j!=int(s))
  return out
 a,b=terms(x,y,p),terms(X,Y,q);eq.extend(sub(a[i],b[int(j)]) for i,j in enumerate(perm));return eq,ineq

# RHS = (affine parameter coefficients, sum of floor(t/2) nodes).
def rsum(a,b):return (add(a[0],b[0]),tuple(sorted(a[1]+b[1])))
def rhalf(a):
 # floor(sum/2); pull integral affine even part outside
 quo=tuple(x//2 for x in a[0]); rem=tuple(x%2 for x in a[0])
 return (quo,((rem,a[1]),)) if any(rem) or a[1] else (quo,())
def num(x):return str(x) if x>=0 else op('-',-x)
def lin(a,ns):
 s=[(n if c==1 else op('-',n) if c==-1 else MUL(num(c),n)) for c,n in zip(a[:-1],ns) if c]
 if a[-1]:s.append(num(a[-1]))
 return '0' if not s else s[0] if len(s)==1 else op('+',*s)
def fmt(a,ns):
 s=[]
 if any(a[0]):s.append(lin(a[0],ns))
 s.extend(op('div',fmt(t,ns),2) for t in a[1]);return '0' if not s else s[0] if len(s)==1 else op('+',*s)

def project(m,w,eq,ineq):
 ns=names(m);N=len(ns);k=len(w);active=set(range(k))
 # Independently solve the unit-coefficient equalities as affine substitutions.
 eq=list(eq);ineq=list(ineq)
 while True:
  hit=next(((j,i) for j in sorted(active) for i,e in enumerate(eq) if abs(e[N+j])==1),None)
  if hit is None:break
  j,i=hit;v=eq.pop(i);coef=v[N+j]
  def subst(t):return sub(t,scale(v,coef*t[N+j]))
  eq=[subst(t) for t in eq];ineq=[subst(t) for t in ineq];active.remove(j)
 ineq += eq+[scale(t,-1) for t in eq]
 D=defaultdict(set)
 def ins(out,c,r):
  nz=[v for v in c if v];assert len(nz)<=2 and (all(abs(v)==1 for v in nz) or len(nz)==1 and abs(nz[0])==2),(c,r)
  if len(nz)==1 and abs(nz[0])==2:c=tuple(v//2 for v in c);r=rhalf(r)
  # constant tautologies can be deleted; false constants must stay
  if not any(c) and not r[1] and not any(r[0][:-1]) and r[0][-1]>=0:return
  out[c].add(r)
 for t in ineq:ins(D,tuple(-v for v in t[N:N+k]),(t[:N]+t[-1:],()))
 while active:
  def cost(i):return sum(len(v) for c,v in D.items() if c[i]==1)*sum(len(v) for c,v in D.items() if c[i]==-1)
  j=min(active,key=lambda i:(cost(i),i));active.remove(j)
  E=defaultdict(set);lo=[];hi=[]
  for c,rs in D.items():
   if c[j]<0:lo.append((c,rs))
   elif c[j]>0:hi.append((c,rs))
   else:E[c].update(rs)
  for (c,rs),(d,ss) in it.product(lo,hi):
   for r,s in it.product(rs,ss):ins(E,add(c,d),rsum(r,s))
  D=E
 assert all(not any(c) for c in D)
 return AND(LE(0,fmt(r,ns)) for r in sorted(D.get((0,)*k,set())))

def domain(m):
 L,B='L','B';cs=[LE(4,L),LE(L,B),LE(B,ADD(MUL(2,L),1))]
 if m==3:cs.append(LE(ADD(L,1),SUB('a2','a0')))
 else:cs.append(LE(MUL(3,L),MUL(2,B)))
 for i in range(m):
  a,b=f'a{i}',f'b{i}';cs.extend([LE(0,a),LE(a,B),LE(0,b),LE(b,L)])
  if i:
   p,q=f'a{i-1}',f'b{i-1}';cs.extend([OR([op('<',p,a),AND([EQ(p,a),op('<',q,b)])]),LE(SUB(a,p),L)])
 last=f'a{m-1}';cs.extend([LE(MUL(2,'b0'),L),LE('a0',SUB(B,last)),LE(MUL(2,'a0'),L),LE(MUL(2,SUB(B,last)),L),OR([EQ('a0',0),op('<','a1',L)]),OR([EQ(last,B),op('<',SUB(B,f'a{m-2}'),L)])])
 u=[ADD(f'a{i}',f'b{i}') for i in range(m)];v=[SUB(f'a{i}',f'b{i}') for i in range(m)];cs.extend([OR(LE(ADD(a,b),0) for a,b in it.product(u,v)),OR(LE(MUL(2,B),ADD(a,b)) for a,b in it.product(u,v)),OR(LE(a,b) for a,b in it.product(u,v)),OR(LE(MUL(2,L),SUB(a,b)) for a,b in it.product(u,v))]);return cs

def geometry4():
 cs=[]
 for i,j in it.combinations(range(4),2):
  a,b=f'a{i}',f'a{j}';sumab=ADD(a,b); cs.append(NOT(AND([EQ(op('mod',sumab,2),0)]+[LE(MUL(2,'L'),absS(SUB(MUL(2,f'a{k}'),sumab))) for k in range(4) if k not in (i,j)])))
 # Lexicographically smaller horizontal reflection; ties included.
 cs.append(OR([AND([EQ(f'a{k}',SUB('B',f'a{3-k}')) for k in range(i)]+[op('<',f'a{i}',SUB('B',f'a{3-i}'))]) for i in range(4)]+[AND(EQ(f'a{k}',SUB('B',f'a{3-k}')) for k in range(4))]))
 # Literal distances at the marks; compare both possible matchings of the other two.
 for i,j in it.combinations(range(4),2):
  k,l=[q for q in range(4) if q not in (i,j)];d=lambda p,q:distS(f'a{p}',f'b{p}',f'a{q}',f'b{q}')
  cs.append(NOT(OR([AND([EQ(d(i,k),d(j,k)),EQ(d(i,l),d(j,l))]),AND([EQ(d(i,k),d(j,l)),EQ(d(i,l),d(j,k))])])))
 return cs

def matchings(ids):
 if not ids:yield ();return
 i,*rs=ids
 yield from matchings(rs)
 for j in rs:
  for m in matchings([k for k in rs if k!=j]):yield ((i,j),)+m

def adj_project(vertical):
 m=4;V=affine(m,['x','y']);x,y,one=V['x'],V['y'],V['#']; W,H=(V['B'],V['L']) if vertical else (V['L'],V['B']);A=[V[f'{"a" if vertical else "b"}{i}'] for i in range(m)];B=[V[f'{"b" if vertical else "a"}{i}'] for i in range(m)]
 for pairing in matchings(list(range(m))):
  rest=[i for i in range(m) if not any(i in t for t in pairing)]
  for orient in it.product([0,1],repeat=len(pairing)):
   pairs=[p if not d else p[::-1] for p,d in zip(pairing,orient)]
   for sides in it.product([-1,1],repeat=len(rest)):
    eq=[];ineq=[x,sub(W,x),y,sub(sub(H,y),one)]
    for i,j in pairs:
     # b_i <= y < y+1 <= b_j and y-b_i = b_j-(y+1).
     r=sub(y,B[i]);eq.append(sub(add(B[i],B[j]),add(scale(y,2),one)));ineq.extend([r,sub(sub(B[j],y),one)])
     for k in (i,j):
      h=sub(x,A[k]);ineq.extend([sub(r,h),add(r,h)])
    for k,s in zip(rest,sides):
     h=scale(sub(x,A[k]),s)
     # The corrected condition is simply both vertical absolute values <= h.
     for Y in (y,add(y,one)):
      v=sub(Y,B[k]);ineq.extend([sub(h,v),add(h,v)])
    yield project(m,['x','y'],eq,ineq)

def check(s,cs,expect='unsat'):
 out=s.run('(push)\n'+assertall(cs)+'\n(check-sat)')
 model=s.run('(get-value (L B '+ ' '.join(n for n in names(4)[2:])+'))') if out=='sat' else None
 s.run('(pop)')
 return out,model

def run4():
 t=time.time();proj=[project(4,['x','y','X','Y'],*branch(4,w)) for w in COVER4];adj=list(adj_project(False))+list(adj_project(True));assert len(adj)==152
 print('branches',len(proj),len(adj),'size',sum(map(len,proj+adj)),'seconds',round(time.time()-t,3),flush=True)
 s=Solver();s.run(declare(names(4))+assertall(domain(4)+geometry4()+list(map(NOT,proj+adj))))
 for p in (0,1):
  for order in it.permutations(range(4)):
   cs=[EQ(op('mod','L',2),p)]+[LE(f'b{i}',f'b{j}') for i,j in zip(order,order[1:])]
   if not p:cs.append(LE('B',SUB(MUL(2,'L'),1)))
   ts=time.time();status,model=check(s,cs);print('four',p,''.join(map(str,order)),status,'sec',round(time.time()-ts,3),model or '',flush=True)
 s.close()

def run3():
 t=time.time();p=[project(3,['x','y','X','Y'],*branch(3,w)) for w in COVER3];s=Solver();o=s.run(declare(names(3))+assertall(domain(3)+list(map(NOT,p)))+'\n(check-sat)');print('three',o,'size',sum(map(len,p)),'sec',round(time.time()-t,3));s.close();assert o=='unsat'

# Direct encoding of the eight construction domains, using max/abs ite,
# distances equality by permutations, and lex ordering for witness vertices.
def runupper():
 L='L';B='B';F=[
 ('4-even', [EQ(op('mod',L,2),0),op('<',MUL(2,B),MUL(3,L))],[(0,0),(SUB(L,1),0),(L,0),(L,L)]),
 ('4-odd',[EQ(op('mod',L,2),1),op('<',L,B),op('<',MUL(2,B),MUL(3,L))],[(0,0),(L,L),(ADD(L,1),1),(ADD(L,1),2)]),
 ('5-even',[EQ(op('mod',L,2),0),LE(MUL(3,L),MUL(2,B)),op('<',B,MUL(2,L))],[(0,0),(1,0),(L,L),(B,0),(B,1)]),
 ('5-odd-near',[EQ(op('mod',L,2),1),LE(ADD(MUL(3,L),1),MUL(2,B)),LE(MUL(2,B),ADD(MUL(3,L),3))],[(0,0),(L,L),(ADD(L,1),1),(ADD(L,1),2),(ADD(L,3),0)]),
 ('5-odd-middle',[EQ(op('mod',L,2),1),LE(ADD(MUL(3,L),5),MUL(2,B)),op('<',B,MUL(2,L))],[(0,0),(2,1),(L,L),(SUB(B,1),1),(B,0)]),
 ('5-odd-double',[EQ(op('mod',L,2),1),LE(7,L),EQ(B,MUL(2,L))],[(0,0),(L,L),(SUB(B,2),1),(SUB(B,2),2),(SUB(B,1),SUB(L,2))]),
 ('5-small',[EQ(L,5),EQ(B,10)],[(0,0),(5,5),(8,1),(8,2),(9,5)]),
 ('5-odd-plus-one',[EQ(op('mod',L,2),1),EQ(B,ADD(MUL(2,L),1))],[(0,0),(L,L),(SUB(B,1),0),(B,0),(B,L)])]
 for name,conds,marks in F:
  s=Solver();m=len(marks);d=[f'd{i}' for i in range(m)];e=[f'e{i}' for i in range(m)];cs=[LE(4,L),LE(L,B)]+conds+[LE(0,'x'),LE('x',B),LE(0,'X'),LE('X',B),LE(0,'y'),LE('y',L),LE(0,'Y'),LE('Y',L),OR([op('<','x','X'),AND([EQ('x','X'),op('<','y','Y')])])]
  for i,(a,b) in enumerate(marks):cs.extend([EQ(d[i],distS('x','y',a,b)),EQ(e[i],distS('X','Y',a,b))])
  cs.append(OR(AND(EQ(d[i],e[j]) for i,j in enumerate(p)) for p in it.permutations(range(m))))
  ts=time.time();o=s.run(declare(['L','B','x','y','X','Y']+d+e)+assertall(cs)+'\n(check-sat)');print('upper',name,o,'sec',round(time.time()-ts,3),flush=True);s.close();assert o=='unsat'
if __name__=='__main__':
 if '3' in sys.argv:run3()
 if 'upper' in sys.argv:runupper()
 if '4' in sys.argv:run4()
