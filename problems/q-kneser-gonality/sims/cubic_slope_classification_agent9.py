from pathlib import Path
import importlib.util
P=Path(__file__).with_name("cubic-norm-core-agent9.py")
if not P.exists(): P=Path(__file__).with_name("cubic_norm_core_agent9.py")
# Reuse exact base-field operations, without rerunning the base finite tests.
exec(P.read_text().split("for t in range(1,q):")[0])
import itertools as it,numpy as np,time
from collections import Counter
B=[1,3,9];mon={n:[(i,j,n-i-j) for i in range(n+1) for j in range(n-i+1)] for n in range(8)};ix={n:{e:i for i,e in enumerate(v)} for n,v in mon.items()}
def fmul(f,g,field):
 _,A,M,pow=field;r={}
 for e,a in f.items():
  for d,b in g.items():
   v=tuple(i+j for i,j in zip(e,d));r[v]=A[r.get(v,0)][M[a][b]]
 return {e:c for e,c in r.items() if c}
def norm(v,deg,field,n):
 _,A,M,pow=field;f={e:int(c) for e,c in zip(mon[deg],v) if c};r={(0,0,0):1}
 for i in range(n):r=fmul(r,{e:pow(c,3**i) for e,c in f.items()},field)
 assert all(c<3 for c in r.values());v=tuple(r.get(e,0) for e in mon[deg*n]);c=next(c for c in v if c);return tuple(c*a%3 for a in v)
def dig(x):return [(x//3**i)%3 for i in range(3)]
def rref(U):
 U=np.array(U,dtype=int)%3;n,m=U.shape;r=0;piv=[]
 for j in range(m):
  cand=np.flatnonzero(U[r:,j]);
  if not len(cand):continue
  k=r+cand[0];U[[r,k]]=U[[k,r]];U[r]=U[r]*U[r,j]%3
  for k in range(n):
   if k!=r and U[k,j]:U[k]=(U[k]-U[k,j]*U[r])%3
  piv.append(j);r+=1
 return r,piv,U
def null(U):
 r,piv,R=rref(U);m=R.shape[1];free=[i for i in range(m) if i not in piv];out=np.zeros((len(free),m),dtype=int)
 for i,j in enumerate(free):out[i,j]=1;out[i,piv]=-R[:r,j]%3
 assert not (np.array(U)@out.T%3).any();return out
# Independent image columns for J(t)^T A_i J(t) times t_i^3, symmetric A_i (18 dimensions).
J=km(kf(t,1),kf(t,2));Jc=[{e:dig(c)[i] for e,c in J.items() if dig(c)[i]} for i in range(3)]
cols=[]
F3=(3,[[ (i+j)%3 for j in range(3)] for i in range(3)], [[i*j%3 for j in range(3)] for i in range(3)],lambda x,e: int(x)**e%3)
for i,j,k in it.product(range(3),range(3),range(3)):
 if j>k:continue
 f=fmul(Jc[j],Jc[k],F3);out={tuple(e[l]+3*int(l==i) for l in range(3)):c for e,c in f.items()};cols.append([out.get(e,0) for e in mon[7]])
I=np.array(cols,dtype=int).T;assert rref(I)[0]==18
ann=null(I.T);assert ann.shape==(18,36)
# all normalized norms of injective linear forms in F27, exactly 144.
# mon[1] order z,y,x, choose first nonzero coef=1.
G={}
for v in it.product(range(27),repeat=3):
 if not any(v) or next(c for c in v if c)!=1:continue
 if rref([dig(c) for c in v])[0]!=3:continue
 G[norm(v,1,K,3)]=v
assert len(G)==144
# all normalized H norms of injective linear forms F81.
H4={}
for v in it.product(range(81),repeat=3):
 if not any(v) or next(c for c in v if c)!=1:continue
 if len({L[1][L[2][v[0]][i]][L[1][L[2][v[1]][j]][L[2][v[2]][k]]] for i,j,k in it.product(range(3),repeat=3)})!=27:continue
 H4[norm(v,1,L,4)]=v
assert len(H4)==1404,len(H4)
# norm2 of quadratics with no common base-field projective zero.
E=field([1,0]);_,A9,M9,p9=E
proj=[v for v in it.product(range(3),repeat=3) if any(v) and next(c for c in v if c)==1]
# precompute evaluation matrix modulo3.
val=np.array([[np.prod([a**b for a,b in zip(v,e)])%3 for e in mon[2]] for v in proj],dtype=int)
H2={}
# enumerate projective coefficients by position of first nonzero; vectorize eval to reject all rational zeros.
for j in range(6):
 arr=np.array([([0]*j+[1]+list(v)) for v in it.product(range(9),repeat=5-j)],dtype=np.int16)
 e0=arr%3@val.T%3;e1=(arr//3)@val.T%3
 for v in arr[((e0!=0)|(e1!=0)).all(axis=1)]:
  v=tuple(map(int,v));H2[norm(v,2,E,2)]=v
print('G',len(G),'H4',len(H4),'H2',len(H2),'overlap',len(H4.keys()&H2.keys()),flush=True)
# Multiplication by G and solve H membership in 18-dimensional slope image.
counts=Counter();matches=[]
for g in G:
 Q=np.zeros((36,15),dtype=int)
 for c,e in zip(g,mon[3]):
  if c:
   for j,d in enumerate(mon[4]):Q[ix[7][tuple(a+b for a,b in zip(e,d))],j]=c
 V=null(ann@Q%3);k=len(V);counts[k]+=1
 arr=np.array(list(it.product(range(3),repeat=k)),dtype=np.int16)@V%3
 # anisotropy via polynomial norm catalogue
 for v in arr:
  if not v.any() or next(c for c in v if c)!=1:continue
  v=tuple(map(int,v));kind=4 if v in H4 else 2 if v in H2 else 0
  if kind:matches.append((g,v,kind))
 print('',end='')
print('H space dimensions',counts,'matches',Counter(k for _,_,k in matches),'G matches',len({g for g,v,k in matches}),flush=True)
# identify N(t) coefficient vector
n=tuple(Nt.get(e,0) for e in mon[3]);a=next(c for c in n if c);n=tuple(a*c%3 for c in n)
assert len(matches)==117 and all(g==n for g,v,k in matches)
assert Counter(k for g,v,k in matches)=={4:78,2:39}
print('N matches',Counter(k for g,v,k in matches if g==n),'nonN',Counter(k for g,v,k in matches if g!=n),flush=True)
# Scaling and Frobenius identify exactly three orbits.
quart=mon[4]
def normalize(h):
 s=next(c for c in h if c);return tuple(s*c%3 for c in h)
def hval(co):
 h={}
 for c,b in zip(co,basis):
  for e,v in kt({e:M[v][c] for e,v in b.items()},3).items():h[e]=(h.get(e,0)+v)%3
 return normalize(tuple(h.get(e,0) for e in quart))
def orbit(co):
 O=set()
 for i in range(3):
  cc=[pow(c,3**i) for c in co]
  for s in range(1,27):
   O.add(hval([M[cc[0]][M[pow(s,13)][s]],M[cc[1]][pow(s,4)],M[cc[2]][M[pow(s,3)][pow(s,3)]],M[cc[3]][M[pow(s,3)][pow(s,9)]]]))
 return O
reps=([1,6,14,10],[1,9,17,6],[10,20,15,9])
O=[orbit(co) for co in reps];assert all(len(o)==39 for o in O) and len(set.union(*O))==117
assert set.union(*O)=={v for g,v,k in matches}
assert [set(k for g,v,k in matches if v in o) for o in O]==[{4},{4},{2}]
print("117 admissible slopes, three disjoint 39-element orbits PASS")
