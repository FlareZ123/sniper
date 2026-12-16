#!/usr/bin/env python3
"""Exact all-length/all-horizon minimax certificate; see minimax-optimal-reply-agent36.md."""
from fractions import Fraction as F
from itertools import permutations
from math import factorial as fac,comb
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha1
import subprocess
from penney_minimax_k3_agent36 import check_k3

GRID=10**14
PIN_SHORT='e897cbc2d9321cde773587ef89dd94a4a9cdac35'
PIN_POSET='44d871641e3461888900236b03e5812bca84a980'
HOME=Path(__file__).resolve().parent

def gitblob(path):
 b=path.read_bytes();return sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()
def lam(k):return F(8,7) if k==4 else F(fac(k),fac(k)-4)
def L(k,d):return F(fac(k),fac(k+d))
def f(k,d):return comb(2*d,d)*L(k,d)
def H(k):return F(8*(k-1),fac(k)-2*(k-1))
def tail(k,R,r,l):
 p=F(2,fac(k));q=(k-1)*p;B=2*k-2
 assert q*l**B<1
 return fac(k)*r*p*l**R*sum(l**i for i in range(B))/(1-q*l**B)
def Hw(k):return tail(k,k,F(2,fac(k)),lam(k))
def ratio(p,q):return (p-q)/(2-p-q)
def box(pl,ph,ql,qh):
 assert pl<=ph and ql<=qh
 if ph>=1 or qh>=1:return F(-1),F(1)
 return max(F(-1),ratio(pl,qh)),min(F(1),ratio(ph,ql))
def weighted(k,P,Q,E):
 l=lam(k)
 return box(sum(min(p,p*l**d) for d,p in enumerate(P,1))-E,
            sum(max(p,p*l**d) for d,p in enumerate(P,1))+E,
            sum(min(q,q*l**d) for d,q in enumerate(Q,1))-E,
            sum(max(q,q*l**d) for d,q in enumerate(Q,1))+E)
def unweighted(k,P,Q,E):return box(sum(P)-E,sum(P)+E,sum(Q)-E,sum(Q)+E)
def exact(k,P,Q,N):
 assert len(P)==len(Q) and N<=len(P)
 s=[F(1)]*(N+1)
 for m in range(k,N+1):
  s[m]=s[m-1]-F(2,fac(k))*s[m-k]+sum((P[d-1]+Q[d-1])*s[m-k-d]/fac(k) for d in range(1,m-k+1));assert s[m]>0
 p=sum(P[d-1]*s[N-d] for d in range(1,N+1));q=sum(Q[d-1]*s[N-d] for d in range(1,N+1));assert 2*s[N]-p-q>0
 return (p-q)/(2*s[N]-p-q)

def scalars():
 k=9;a=L(k,1);b=L(k,2);E=F(3,2)*(f(k,k-2)+f(k,k-1))+H(k);C=F(45*(k-1),fac(k))+(k+1)*H(k)/50
 G=F(3,k+2)+F(20,(k+2)*(k+3))/(1-F(4,k+4))+F(1,2)*(k+1)*f(k,k-1)+(k+1)*H(k)+F(4,k+2)/(1-F(9,4*(k+3)))+(k+1)*E+C
 J=F(105,(k+3)*(k+4))/(1-F(4,k+5))+(E+H(k))/b+(k+2)*C
 assert G<F(945,1000) and J<F(1005,1000) and E/b<F(4,100)
 print('Analytic bases k=9:',float(G),float(J),float(E/b),flush=True)

def floor(x):return F(x.numerator*GRID//x.denominator,GRID)
def ceil(x):return -floor(-x)
def interval(P,Q,E,l,u,N=None):
 R=len(P)+1;N=R if N is None else N
 pl=ph=ql=qh=F(0)
 for d in range(1,min(N,R-1)+1):
  p,q=P[d-1],Q[d-1];pl+=min(p*l[d],p*u[d]);ph+=max(p*l[d],p*u[d]);ql+=min(q*l[d],q*u[d]);qh+=max(q*l[d],q*u[d])
 if N>=R:pl-=E;ph+=E;ql-=E;qh+=E
 return box(pl,ph,ql,qh)
def refine(k,profile,jmax):
 P,Q,r=profile;R=len(P)+1;E=tail(k,R,r,lam(k));er=E*lam(k)**(k-1)/fac(k)
 gam=[-F(2,fac(k))]+[(p+q)/fac(k) for p,q in zip(P,Q)]
 ll=1/lam(k);uu=F(1);M=1
 for j in range(jmax):
  lo=hi=F(1)
  for d,c in enumerate(gam):
   l=uu**(-(k+d-1));u=ll**(-(k+d-1));lo+=min(c*l,c*u);hi+=max(c*l,c*u)
  ll=max(ll,floor(lo-er));uu=min(uu,ceil(hi+er));assert ll<=uu
  M+=k+R-2
 return M+R-2,interval(P,Q,E,[uu**(-d) for d in range(R)],[ll**(-d) for d in range(R)])
def seq(k,profile,Nmax):
 P,Q,r=profile;R=len(P)+1;E=tail(k,R,r,lam(k));er=E*lam(k)**(k-1)/fac(k)
 gam=[-F(2,fac(k))]+[(p+q)/fac(k) for p,q in zip(P,Q)]
 lo=[F(1)]*(Nmax+1);hi=lo.copy()
 for m in range(k,Nmax+1):
  a=b=l=u=F(1)
  for j in range(1,min(m-1,k+R-2)+1):
   l/=hi[m-j];u/=lo[m-j];d=j-k+1
   if d>=0:
    c=gam[d];a+=min(c*l,c*u);b+=max(c*l,c*u)
  if m>=k+R:a-=er;b+=er
  lo[m]=max(1/lam(k),floor(a));hi[m]=min(F(1),ceil(b));assert lo[m]<=hi[m]
 return lo,hi
def at(k,profile,N,s):
 P,Q,r=profile;R=len(P)+1;E=tail(k,R,r,lam(k));lo,hi=s
 l=[F(1)];u=[F(1)]
 for d in range(1,min(N,R-1)+1):
  l.append(l[-1]/hi[N-d+1]);u.append(u[-1]/lo[N-d+1])
 return interval(P,Q,E,l,u,N)

def short_profiles(exe,k,a=None):
 args=[str(exe),str(k)]+([] if a is None else [str(a)])
 p=subprocess.run(args,text=True,capture_output=True,check=True);print(p.stderr.strip(),flush=True)
 ps={};flags={}
 for line in p.stdout.splitlines():
  aa,b,n2,n3,late,*xs=map(int,line.split());ab=(aa,b)
  assert ab not in ps and aa!=b and 0<=aa<fac(k) and 0<=b<fac(k) and len(xs)==2*(k-1) and set((n2,n3,late))<={0,1}
  ps[ab]=[x*L(k,i) for i,x in enumerate(xs[::2],1)],[x*L(k,i) for i,x in enumerate(xs[1::2],1)]
  flags[ab]=n2,n3,late
 if a is not None:assert set(ps)=={(a,b) for b in range(fac(k)) if b!=a}
 return ps,flags

def long_profiles(exe,k,h,mode,ab):
 R=h+2*k-2
 p=subprocess.run([str(exe),str(k),str(h),str(mode)],input=''.join(f'U {a} {b}\n' for a,b in sorted(ab)),text=True,capture_output=True,check=True)
 ps={}
 for line in p.stdout.splitlines():
  a,b,*xs=line.split();a,b=int(a),int(b);r=F(xs[0]);y=list(map(F,xs[1:]));assert (a,b) not in ps and len(y)==2*(R-1) and r>=0
  ps[a,b]=y[::2],y[1::2],r
 assert set(ps)==set(ab);return ps

def retain(bs,target,direction):
 if direction=='min':return {ab for ab,(l,u) in bs.items() if l<=bs[target][1]}
 return {ab for ab,(l,u) in bs.items() if u>=bs[target][0]}
def exact_compare(v,target,direction,strict=True):
 assert target in v
 for ab,x in v.items():
  if ab!=target:
   assert (v[target]<x if strict else v[target]<=x) if direction=='min' else (v[target]>x if strict else v[target]>=x),(target,ab,direction,v[target],x)
def grid_close(k,ps,C,target,start,direction,j):
 z={ab:refine(k,ps[ab],j) for ab in C};M=next(iter(z.values()))[0];assert all(x[0]==M for x in z.values())
 bs={ab:v[1] for ab,v in z.items()};assert retain(bs,target,direction)=={target}
 seqs={ab:seq(k,ps[ab],M-1) for ab in C};mg=None
 for n in range(start,M):
  bs={ab:at(k,ps[ab],n,seqs[ab]) for ab in C};assert retain(bs,target,direction)=={target},(n,retain(bs,target,direction))
  vals=[(v[0]-bs[target][1] if direction=='min' else bs[target][0]-v[1]) for ab,v in bs.items() if ab!=target]
  if vals:mg=min(vals) if mg is None else min(mg,min(vals))
 print('  grid closes',direction,'N',start,'through',M-1,'margin',float(mg) if mg is not None else 'n/a','invariant from',M,flush=True)

def tails_close(k,exe,ps,U,C,target,direction,stages,refine_j=0):
 # Initial short boxes cover N>=k-1. Pruning never removes a possible optimum.
 U=retain({ab:unweighted(k,*ps[ab],H(k)) for ab in U},target,direction)
 C=retain({ab:weighted(k,*ps[ab],Hw(k)) for ab in C},target,direction)
 print('  short surviving U,C',len(U),len(C),flush=True)
 if U==C=={target}:return
 last=k-1
 for h,mode in stages:
  R=h+2*k-2;lp=long_profiles(exe,k,h,mode,U|C)
  for n in range(last+1,R-1):
   v={ab:exact(k,*lp[ab][:2],n) for ab in C};exact_compare(v,target,direction)
  last=R-2
  U=retain({ab:unweighted(k,*lp[ab][:2],tail(k,R,lp[ab][2],F(1))) for ab in U},target,direction)
  C=retain({ab:weighted(k,*lp[ab][:2],tail(k,R,lp[ab][2],lam(k))) for ab in C},target,direction)
  print('  h',h,'surviving U,C',len(U),len(C),'late bound N>=',R-1,flush=True)
  if U==C=={target}:return
 if refine_j:
  assert U=={target};grid_close(k,lp,C,target,last+1,direction,refine_j);return
 raise AssertionError(('unclosed',k,U,C))

# One-based named representatives and specified witness replies.
TARGETS={4:('1432','2143'),5:('14253','12435'),6:('234561','612345'),7:('1526374','5142637'),8:('23456781','81234567')}
EARLY={4:{2:('2341','2134')},5:{2:('14253','41325'),3:('14253','41325')}}
def pair_id(pats,ab):return tuple(pats.index(tuple(int(c)-1 for c in s)) for s in ab)

def finite_min(k,shortexe,longexe):
 pats=list(permutations(range(k)));reps={i for i,a in enumerate(pats) if a<tuple(k-1-x for x in a)};ps,flags=short_profiles(shortexe,k)
 target=pair_id(pats,TARGETS[k]);late={ab for ab,t in flags.items() if t[2]};assert len(late)==len(reps) and {a for a,b in late}==reps
 for n in range(2,k):
  ids={ab for ab,t in flags.items() if t[0 if n==2 else 1 if n==3 else 2]}
  assert len(ids)==len(reps) and {a for a,b in ids}==reps
  bt=pair_id(pats,EARLY.get(k,{}).get(n,TARGETS[k]));v={ab:exact(k,*ps[ab],n) for ab in ids};exact_compare(v,bt,'min');print('  N',n,'min',v[bt],flush=True)
 stages={4:[(20,1)],5:[(h,0) for h in range(1,5)],6:[(1,0),(2,0)],7:[],8:[]}[k]
 tails_close(k,longexe,ps,late,late,target,'min',stages,3 if k==4 else 0)

def check_target(k,shortexe,longexe,ab,Nstart=2,Nend=None,early=None):
 pats=list(permutations(range(k)));target=pair_id(pats,ab);a,b=target;ps,_=short_profiles(shortexe,k,a)
 for n in range(Nstart,min(k-1,Nend if Nend is not None else k-1)+1):
  bt=pair_id(pats,(early or {}).get(n,ab));v={x:exact(k,*p,n) for x,p in ps.items()};exact_compare(v,bt,'max',strict=not(k%2 and k>=5 and n==2));print('  target N',n,'optimal, ties',sum(x==v[bt] for x in v.values()),flush=True)
 if Nend is not None:return
 stages={4:[(20,1)],5:[(h,0) for h in range(1,9)],6:[(1,0),(2,0)],7:[(1,0),(2,0)],8:[]}[k]
 tails_close(k,longexe,ps,set(ps),set(ps),target,'max',stages,3 if k==4 else 0)

def main():
 assert gitblob(HOME/'penney_best_response_short_agent27.cpp')==PIN_SHORT
 assert gitblob(HOME/'penney_best_response_poset_agent27.cpp')==PIN_POSET
 scalars();check_k3()
 with TemporaryDirectory() as tmp:
  exes=[]
  for suffix in ('short','profiles'):
   exe=Path(tmp)/suffix;subprocess.run(['g++','-std=c++17','-O3','-Wno-return-type',str(HOME/f'penney_minimax_{suffix}_agent36.cpp'),'-o',str(exe)],check=True);exes.append(exe)
  for k in range(4,9):
   print('Minimax length',k,flush=True);finite_min(k,*exes)
   print('Full reply set at proposed minimizer',k,flush=True)
   if k==4:check_target(k,*exes,EARLY[4][2],Nstart=2,Nend=2)
   check_target(k,*exes,TARGETS[k],Nstart=3 if k==4 else 2,early=EARLY.get(k))
 print('PASS all finite minimax and minimizer-optimality obligations',flush=True)
if __name__=='__main__':main()
