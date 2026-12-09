#!/usr/bin/env python3
"""Exact joint-star census for the ordinary vertex budget at h=2."""
import itertools as I, collections as K, functools as F, math, sys, pickle
import sympy as sp
import census as C, order42_check as O
S=C.S;G=O.G;D=tuple(range(-2,3));Z=tuple(I.permutations(D,2));ZI={z:i for i,z in enumerate(Z)}
ROWS=tuple(sorted({tuple(sorted(zip(q,r))) for q,r in I.product(S.Q,repeat=2) if q!=r}));assert len(ROWS)==10
TYPES=tuple(w if s==0 else tuple(tuple(map(G.mate,z)) for z in w) for s in (0,1) for w in ROWS)
M=sp.Matrix([[sum(t==z for t in w)*(-1)**(j//10) for j,w in enumerate(TYPES)] for z in Z]);assert M.rank()==18
KP=M.nullspace();assert len(KP)==2 and all(all(x in (0,1,2) for x in k) for k in KP)
K1,K2=map(lambda k:tuple(map(int,k)),KP);assert all(not(a and b) and a+b>0 for a,b in zip(K1,K2));assert (sum(K1),sum(K2))==(16,12)
_,cols=M.rref();_,rows=M.T.rref();assert cols==tuple(range(18))
inv=M.extract(rows,cols).inv();den=math.lcm(*(x.q for x in inv));J=tuple(tuple(int(v*den) for v in inv.row(i)) for i in range(18));MT=tuple(tuple(map(int,M.row(i))) for i in range(20));print('ordinary rank, denominator',M.rank(),den,flush=True)
DC=tuple(tuple(sum(t==(z,z) for t in w)*(-1)**(j//10) for j,w in enumerate(TYPES)) for z in D)
Q0=((0,0,0),(1,-1,-1),(2,-2,-2));CT=Q0+tuple(tuple(map(G.mate,w)) for w in Q0)
CM=sp.Matrix([[sum(t==z for t in w)*(-1)**(j//3) for j,w in enumerate(CT)] for z in D]);assert CM.rank()==5
CK=tuple(map(int,3*CM.nullspace()[0]));assert CK==(1,3,3,1,3,3)
CMX=CM.col_join(sp.Matrix([[1,1,1,0,0,0],[0,0,0,1,1,1]]));assert CMX.rank()==6
_,cr=CMX.T.rref();CI=CMX.extract(cr,range(6)).inv();cd=math.lcm(*(x.q for x in CI));CJ=tuple(tuple(int(v*cd) for v in CI.row(i)) for i in range(6));CMT=tuple(tuple(map(int,CMX.row(i))) for i in range(7))

@F.lru_cache(maxsize=200000)
def minimal(d):
 rhs=tuple(-d[i] for i in rows);x=[sum(a*b for a,b in zip(v,rhs)) for v in J]
 if any(a%den for a in x):return None
 x=[a//den for a in x]+[0,0]
 if any(sum(a*b for a,b in zip(v,x))!=-z for v,z in zip(MT,d)):return None
 for k in (K1,K2):
  t=max((-a+b-1)//b for a,b in zip(x,k) if b)
  x=[a+t*b for a,b in zip(x,k)]
 assert min(x)>=0
 return tuple(x)

@F.lru_cache(maxsize=200000)
def const(d,n0,n1):
 if min(n0,n1)<0:return None
 b=tuple(-a for a in d)+(n0,n1);rhs=tuple(b[i] for i in cr);x=[sum(a*b for a,b in zip(v,rhs)) for v in CJ]
 if any(a%cd for a in x):return None
 x=tuple(a//cd for a in x)
 if min(x)<0 or any(sum(a*b for a,b in zip(v,x))!=z for v,z in zip(CMT,b)):return None
 return x

@F.lru_cache(maxsize=200000)
def poss(ds,m0,m1):
 xs=tuple(minimal(d) for d in ds)
 if any(x is None for x in xs):return False
 a0=sum(sum(x[:10]) for x in xs);a1=sum(sum(x[10:]) for x in xs)
 if a0>m0 or a1>m1:return False
 c=tuple(sum(sum(a*b for a,b in zip(v,x)) for x in xs) for v in DC)
 d1=tuple(sum(a*b for a,b in zip(v,K1)) for v in DC);d2=tuple(sum(a*b for a,b in zip(v,K2)) for v in DC)
 for i in range(min(m0-a0,m1-a1)//8+1):
  for j in range((min(m0-a0,m1-a1)-8*i)//6+1):
   z=tuple(a+i*b+j*e for a,b,e in zip(c,d1,d2));m=8*i+6*j
   if const(z,m0-a0-m,m1-a1-m) is not None:return True
 return False

LAB={(t,s):S.AB[t] if s==0 else tuple(map(G.mate,S.AB[t])) for t,s in I.product('ABCDEFUV',range(2))}
def special_counts(cs,bm,extra,row,ua,va):
 st=K.Counter(x for cy in cs for x in cy.stubs)
 for e in bm:st.update(C.BP[e][1])
 for c,s in I.product(range(3),(0,1)):st['F',c,s]+=extra//6
 for c in range(3):st['U',c,0]=ua;st['U',c,1]=row[4]-ua;st['V',c,0]=va;st['V',c,1]=row[5]-va
 ds=[[0]*20 for _ in range(3)]
 for (t,c,s),v in st.items():ds[c][ZI[LAB[t,s]]]+=v*(-1)**s
 return tuple(map(tuple,ds))

def filter_pattern(x):
 cs,bm,extra,row,vals=x
 vs=[v for v in vals if poss(special_counts(cs,bm,extra,row,v[0],v[1]),v[2],v[3])]
 if vs:return cs,bm,extra,row,vs
 return None

def main(N=70):
 sys.modules['__main__'].Cycle=C.Cycle;s=pickle.load(open(f'sur_{N}.pkl','rb'));sur=[];hist=K.Counter();vh=K.Counter()
 for x in s:
  y=filter_pattern(x)
  if y:sur.append(y);hist[y[3][:2]]+=1;vh[y[3][7]]+=1
 print('survivors',N,len(sur),'of',len(s),'hist',hist,'m histogram',vh,flush=True);print('caches',minimal.cache_info(),poss.cache_info(),const.cache_info(),flush=True)
 pickle.dump(sur,open(f'ordinary_sur_{N}.pkl','wb'))
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 70)
