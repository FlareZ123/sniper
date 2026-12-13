"""Exact five-prime phase maximum. Numerical routines propose; integers decide.
Run from sims with Python 3, numpy, scipy, g++ (C++17/OpenMP). No -O Python
or -DNDEBUG C++: assertions are part of the proof replay.
    python phase2310_sharp44.py /tmp/phase2310-replay
A118's sliceconfig is reused at scale 410, not the earlier threshold 985.
"""
import phase2310_strong118 as A
import math, os, pickle, subprocess, sys, json, gzip, re
from pathlib import Path
from fractions import Fraction
from concurrent.futures import ProcessPoolExecutor
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import lil_matrix

N=2310; M=1155; S=410; C0=401651; TARGET=Fraction(20576,21)
A.S=S
HERE=Path(__file__).resolve().parent


def local_mats(a):
 J=list(range(a,M,11));idx={j:l for l,j in enumerate(J)}
 rs=[list(range(i,M,M//p)) for p in (3,5,7) for i in range(a,M//p,11)]
 E=lil_matrix((71,107),dtype=np.int64)
 for i,L in enumerate(rs):
  for j in L:E[i,idx[j]]=1
 B=lil_matrix((420,107),dtype=np.int64)
 for j in range(105):
  for k in range(4):B[4*j+k,j]=1 if k%2==0 else -1;B[4*j+k,105]=-1 if k<2 else 1;B[4*j+k,106]=1
 js=[idx[next(j for j in range(i,M,105) if j%11==a)] for i in range(105)]
 return J,E.tocsr(),B.tocsr(),js


def residual_bound(B,E,b,rhs,lam,mu,target,lo,hi):
 # Sparse products use int64, with explicit bound on EVERY intermediate
 # absolute coefficient; all dot products and support sums use Python ints.
 assert all(x>=0 for x in lam)
 assert sum(map(abs,lam))+sum(map(abs,mu))+sum(map(abs,map(int,target)))<2**62
 rr=np.array(target,dtype=np.int64)-B.T@np.array(lam,dtype=np.int64)-E.T@np.array(mu,dtype=np.int64)
 return (sum(x*int(y) for x,y in zip(lam,b))+sum(x*int(y) for x,y in zip(mu,rhs))+
         sum(max(int(r)*int(l),int(r)*int(h)) for r,l,h in zip(rr,lo,hi)))


def proposal(res,Q):
 return ([max(0,round(-float(x)*Q)) for x in res.ineqlin.marginals],
         [round(-float(x)*Q) for x in res.eqlin.marginals])


def local(a):
 raw=A.sliceconfig(a,C0,0,S);J,E,B,js=local_mats(a);out=[];kept=0;Q=10**8
 for t in raw:
  ks,rhs,oldl,oldh,kj,agg=t
  assert all(x%S==0 for x in rhs)
  s=[M+2*j+N*k for j,k in zip(J,ks)];b=np.array([v for x in s for v in (x,x,2*N-x,2*N-x)],dtype=np.int64)
  rr=np.array(rhs,dtype=np.int64)//S
  r=linprog(np.r_[np.zeros(106),-1.],A_ub=B,b_ub=b,A_eq=E,b_eq=rr,bounds=[(-N,N)]*105+[(0,1),(0,N)],method='highs-ds')
  if r.success:
   lam,mu=proposal(r,Q);ub=residual_bound(B,E,b,rr,lam,mu,[0]*106+[Q],[-N]*105+[0,0],[N]*105+[1,N])
   if ub*S<Q*C0:continue
  # In particular a numerical infeasibility status never rejects a branch.
  kept+=1
  # At C>=C0/S the four inequalities for S*z, S*U have RHS S*b-C0.
  B1=B[:,:106];E1=E[:,:106];b1=S*b-C0;rr1=np.array(rhs,dtype=np.int64)
  inv=np.argsort(js);lo=[int(oldl[i]) for i in inv]+[0];hi=[int(oldh[i]) for i in inv]+[S];bounds=list(zip(lo,hi));bad=False;q=10**7
  for i in range(106):
   for sign in (-1,1):
    obj=np.zeros(106);obj[i]=-sign
    r=linprog(obj,A_ub=B1,b_ub=b1,A_eq=E1,b_eq=rr1,bounds=bounds,method='highs-ds')
    if not r.success:continue
    lam,mu=proposal(r,q);target=[0]*106;target[i]=sign*q
    ub=residual_bound(B1,E1,b1,rr1,lam,mu,target,lo,hi);up=-((-ub)//q)
    if sign==1:hi[i]=min(hi[i],up)
    else:lo[i]=max(lo[i],-up)
    if lo[i]>hi[i]:bad=True;break
   if bad:break
  if not bad:out.append((ks,rhs,[lo[j] for j in js],[hi[j] for j in js],kj,agg,lo[-1],hi[-1]))
 print('slice',a,'raw',len(raw),'local bound',kept,'tightened',len(out),flush=True)
 return out


def export(T,path):
 MS=M*S
 with open(path,'w') as f:
  print(MS,file=f)
  for tb in T:
   print(len(tb),file=f)
   for t in tb:
    print(*t[6:8],file=f)
    print(*(l+2*MS*k for l,k in zip(t[2],t[4])),file=f)
    print(*(h+2*MS*k for h,k in zip(t[3],t[4])),file=f)
    assert all(int(x)%MS==0 for ag in t[5] for x in ag)
    print(*(int(ag[i])//MS+2*sum(t[4][i::d]) for p,ag in zip((3,5,7),t[5]) for d in [105//p] for i in range(d)),file=f)


def final_bound(T,row):
 b=list(map(int,row[:11]));q=np.asarray(row[11:],dtype=np.int64)
 v=4*q+np.arange(105)%2*2-1-2*sum(np.array(T[a][b[a]][4],dtype=np.int64) for a in range(11))
 k,rhs,bb=A.data(T,b,v);r=A.propose(k,rhs,bb);assert r.success,r.message
 def bound(lam,mu,D):
  residual,B=A.dual(bb,rhs,lam,mu,D);BS=B*S
  for j,x in enumerate(residual[:M]):
   t=T[j%11][b[j%11]];BS+=x*(t[3][j%105] if x>=0 else t[2][j%105])
  ul=max(T[a][b[a]][6] for a in range(11));uh=min(T[a][b[a]][7] for a in range(11));BS+=residual[M]*(uh if residual[M]>=0 else ul)+max(residual[-1]*C0,residual[-1]*N*S)
  return Fraction(BS,D*S)
 lam,mu=proposal(r,10**8);ub=bound(lam,mu,10**8)
 if ub>TARGET:
  # Rational reconstruction is merely a proposal; exact residual bound above
  # still checks the certificate, including bound multipliers at U=0 or 1.
  for den in (10000,100000,1000000,10000000):
   l=[Fraction(max(0,-float(x))).limit_denominator(den) for x in r.ineqlin.marginals]
   m=[Fraction(-float(x)).limit_denominator(den) for x in r.eqlin.marginals]
   D=math.lcm(*(x.denominator for x in l),*(x.denominator for x in m))
   ub=bound([int(x*D) for x in l],[int(x*D) for x in m],D)
   if ub<=TARGET:break
 assert ub<=TARGET,(row.tolist(),ub)
 return ub


def witness(path=HERE/'phase2310_witness44.json.gz'):
 w=json.loads(gzip.open(path,'rt').read());D=w['D'];Cn=w['Cnum'];Un=w['Unum'];k=w['k'];z=w['znum']
 assert w['N']==N and len(k)==len(z)==M and D>0 and Un==0 and Fraction(Cn,D)==TARGET
 a=[0]*N
 for j in range(M):
  s=D*(M+2*j+N*k[j])+Un;t=(-1)**j*z[j];a[j]=s+t;a[j+M]=s-t
 assert all(Cn<=x<=2*D*N-Cn for x in a)
 n=0
 for p in (2,3,5,7,11):
  for i in range(N//p):
   assert (sum(a[j] for j in range(i,N,N//p))-2*D*(p*i+M*(p-1))-p*Un)%(2*D*N)==0;n+=1
 print('WITNESS',n,'original congruences, all',N,'boxes, C=',TARGET,'U=0',flush=True)
 return a


def main(work):
 witness();work=Path(work).resolve();work.mkdir(parents=True,exist_ok=True)
 with ProcessPoolExecutor(max_workers=4) as ex:T=list(ex.map(local,range(11)))
 print('slice product',math.prod(map(len,T)),flush=True)
 # The stored table is regenerated from exact checked inequalities every run.
 export(T,work/'table.txt')
 for name in ('meet','project'):
  subprocess.run(['g++','-std=c++17','-O3','-fopenmp',str(HERE/f'phase2310_{name}44.cpp'),'-o',str(work/name)],check=True)
 rows=[];L=math.prod(map(len,T[:5]))
 for start in range(0,L,1000):
  prefix=work/f'discrete{start}';out=work/f'survivors{start}'
  e=subprocess.run([str(work/'meet'),str(work/'table.txt'),str(prefix),str(start),str(start+1000)],check=True,capture_output=True,text=True);print(e.stderr,end='',flush=True)
  n=int(re.search(r'exact (\d+)',e.stderr).group(1))
  files=[Path(str(prefix)+f'-{start}-{i}.txt') for i in range(4)]
  e=subprocess.run([str(work/'project'),str(work/'table.txt'),str(out),'500',*map(str,files)],check=True,capture_output=True,text=True);print(e.stderr,end='',flush=True)
  assert int(re.search(r'input (\d+)',e.stderr).group(1))==n
  nout=int(re.search(r'pass (\d+)',e.stderr).group(1));old=len(rows)
  for i in range(4):
   f=Path(str(out)+f'-{i}.txt')
   if f.stat().st_size:rows.extend(np.loadtxt(f,dtype=np.int16,ndmin=2))
  assert len(rows)-old==nout
  for f in files:f.unlink()
 print('final branches',len(rows),flush=True)
 assert rows and all(len(r)==116 for r in rows)
 ub=max(final_bound(T,r) for r in rows)
 print('EXACT GLOBAL UPPER',ub,'<=',TARGET,flush=True)
 assert ub<=TARGET
 print('SHARP C',TARGET,'sharp alpha',Fraction(2*N)/TARGET,flush=True)

if __name__=='__main__':
 if len(sys.argv)>1 and sys.argv[1]=='witness':witness()
 else:main(sys.argv[1] if len(sys.argv)>1 else '/tmp/phase2310-replay')
