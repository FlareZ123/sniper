"""Exact homogeneous Bernstein certificates for the uniform Schur-branching bound."""
from pathlib import Path
from runpy import run_path
_core = run_path(str(Path(__file__).with_name("affine-fourth-branch-core-agent11.py")))
globals().update({k: v for k,v in _core.items() if not k.startswith("__")})
import sys
from itertools import product
import argparse

G,u,w,h,v=ring('u,w,h,v',QQ)

def uniform_coeffs(s,k,c):
 # Evaluate directly in parameter ring extended by p.
 T,p1,U,W,H,V=ring('p,u,w,h,v',QQ)
 def em(x):return T.from_dict({(0,)+e:co for e,co in x.items()})
 ss,kk,cc=map(em,(s,k,c)); zz=1-p1;uu=2-p1;vv=4*zz;q=2*ss-1
 pp=[[T.one]+[x**i for i in range(1,13)] for x in (p1,ss,cc)]
 def evaluate(f):return sum((co*pp[0][i]*pp[1][j]*pp[2][l] for (i,j,l),co in f.items()),T.zero)
 R1,R2,R3,A,B=map(evaluate,(F1[()],F2[()],F3[()],L1,L20))
 C=lambda x,j:falling(x,j)/factorial(j)
 P0=R3+kk*zz*R2+C(kk+1,2)*zz*zz*R1+C(kk+2,3)*zz**3
 Q0=-q*(R2+kk*zz*R1+C(kk+1,2)*zz*zz)+2*ss*B+2*ss*kk*zz*A+uu*R1+vv+kk*zz*uu
 C2=C(q,2)*(R1+kk*zz)-2*ss*(q-1)*A-ss*(ss-2)-(q-1)*uu+1
 C11=C(q+1,2)*(R1+kk*zz)-2*ss*(q+1)*A+ss*(ss+2)-(q+1)*uu-1
 def homo(f,d):
  out=[defaultdict(lambda:QQ.zero) for l in range(d+1)]
  for (i,*e),co in f.items():
   assert i<=d
   e=tuple(e)
   for l in range(i,d+1):out[l][e]+=co*comb(d-i,l-i)
  return tuple(G.from_dict({e:co for e,co in a.items() if co}) for a in out)
 return homo(P0,12),homo(Q0,11),homo(C2,10),homo(C11,10),C(2*s-1,3),C(2*s+1,3)

# Barycentric homogeneous polynomial operations, linear factors of degree 1.
E=[(1,0,0),(0,1,0),(0,0,1)];EEE=tuple(sorted(set(tuple(sum(z) for z in zip(a,b,c)) for a,b,c in product(E,repeat=3))))
def linprod(A,B,C):
 out={e:G.zero for e in EEE}
 for i,j in product(range(3),repeat=2):
  v=A[i]*B[j]
  if v:
   for k in range(3):
    if C[k]:out[tuple(x+y+z for x,y,z in zip(E[i],E[j],E[k]))]+=v*C[k]
 return out

def pscale(A,x):return tuple(v*x for v in A)
def padd(*As):return tuple(sum((A[i] for A in As),G.zero) for i in range(3))
def const(x):return (x,x,x)
def neg(A):return pscale(A,-1)
def at(A,j):return A[j] if 0<=j<len(A) else G.zero


def uniform_case(k,t,s,c,detail=False):
 P0,Q0,C2,C11,d3,d111=uniform_coeffs(s,k,c)
 M=2*k+t-2;nmin=k*(k-1)+t;nmax=k*(k+t-1)
 nn=[(nmin,nmin,nmax),(nmin,nmax,nmax)];ii=[(G.zero,nmin,nmax),(G.zero,G.zero,nmax)]
 S=const(G.one);bad=[];nchecked=0;worst=0
 # Both triangles cover quadrilateral 0<=i<=n, nmin<=n<=nmax.
 for tri,(n,i) in enumerate(zip(nn,ii)):
  # Affine factors in n and i are expressed as homogeneous degree 1 in barycentric x,y,z.
  D0=padd(n,const(k));D1lo=padd(n,i,const(3*k-1));D1hi=padd(n,i,const(k+M+1));
  for d1,D1 in enumerate((D1lo,D1hi)):
   for l in range(13):
    base=linprod(S,S,const(P0[l]));b0=linprod(D0,S,const(at(Q0,l)));b1=linprod(D1,S,const(at(Q0,l-1)))
    base={e:base[e]+b0[e]+b1[e] for e in EEE}
    groups=[]
    for shift,D in enumerate((D0,D1)):
     for adv in (0,1):
      jshift=shift+adv;off=l-jshift
      if not 0<=off<=10:continue
      L=padd(n,const(k+1)) if adv==0 else padd(n,i,const(3*k+shift))
      U=L if adv==0 else padd(n,i,const(k+M+3+shift))
      common=pscale(padd(n,const(k+2)),comb(10,off))
      ap=comb(9,off-1) if off else 0
      C2prime=padd(const(C2[off]),pscale(padd(common,pscale(padd(i,const(M+3+jshift)),ap)),-d3))
      C11prime=padd(const(C11[off]),pscale(padd(common,pscale(padd(i,const(M+2+jshift)),ap)),-d111))
      choices=[linprod(D,L,C2prime),linprod(D,L,C11prime)]
      if adv:choices.extend((linprod(D,U,C2prime),linprod(D,U,C11prime)))
      groups.append(choices)
    for e in EEE:
     keys=set(base[e]);
     for choices in groups:
      for A in choices:keys.update(A[e])
     for mon in keys:
      val=base[e].get(mon,0)+sum(min(A[e].get(mon,0) for A in choices) for choices in groups)
      nchecked+=1
      if val<0:
       if len(bad)<10:bad.append((tri,d1,l,e,mon,val))
       worst=min(worst,val)
 return nchecked,bad,worst


EE=tuple(sorted(set(tuple(x+y for x,y in zip(a,b)) for a,b in product(E,repeat=2))))

def quadprod(A,B):
 out={e:G.zero for e in EE}
 for i,j in product(range(3),repeat=2):
  out[tuple(x+y for x,y in zip(E[i],E[j]))]+=A[i]*B[j]
 return out

def mul21(A,B):
 out={e:G.zero for e in EEE}
 for (e,v),j in product(A.items(),range(3)):
  if v and B[j]:out[tuple(x+y for x,y in zip(e,E[j]))]+=v*B[j]
 return out

def quadadd(*As):return {e:sum((A[e] for A in As),G.zero) for e in EE}

def variance_coeffs(s,k,c):
 T,p1,U,W,H,V=ring('p,u,w,h,v',QQ)
 def em(x):return T.from_dict({(0,)+e:co for e,co in x.items()})
 ss,kk,cc=map(em,(s,k,c));zz=1-p1;uu=2-p1;q=2*ss-1
 pp=[[T.one]+[x**i for i in range(1,13)] for x in (p1,ss,cc)]
 @lru_cache(None)
 def evaluate(frozen):return sum((co*pp[0][i]*pp[1][j]*pp[2][l] for (i,j,l),co in frozen),T.zero)
 def ev(f):return evaluate(tuple(f.items()))
 alpha=(ss+1)/2;A=ev(F3[(2,)]);B=-ev(F3[(3,)]);C=ev(F3[(2,2)]);D=-ev(F3[(4,)]);K=ev(F3[(5,)]);J=ss*ss*(ss+1)/180;C2=ev(F2[(2,)]);C3=-ev(F2[(3,)]);C4=-ev(F2[(4,)])
 P2=A+kk*zz*C2+kk*(kk+1)/2*zz*zz*alpha
 Q2=-q*C2+(uu-q*kk*zz)*alpha+2*ev(L22s)
 S2=q*(q-1)/2*alpha
 def homo(f,d):
  out=[defaultdict(lambda:QQ.zero) for l in range(d+1)]
  for (i,*e),co in f.items():
   assert i<=d
   e=tuple(e)
   for l in range(i,d+1):out[l][e]+=co*comb(d-i,l-i)
  return tuple(G.from_dict({e:co for e,co in a.items() if co}) for a in out)
 return tuple(homo(f,d) for f,d in [(P2,12),(Q2,11),(S2,10),(B+kk*zz*C3,12),(q*C3,11),(C,12),(D,12),(kk*zz*C4,12),(q*C4,11),(K,12),(J,12)])

def variance_case(k,t,s,c):
 M=2*k+t-2;nmin=k*(k-1)+t;nmax=k*(k+t-1)
 nn=[(nmin,nmin,nmax),(nmin,nmax,nmax)];ii=[(G.zero,nmin,nmax),(G.zero,G.zero,nmax)]
 P2,Q2,S2,B0,B1,C,D,W0,W1,K,J=variance_coeffs(s,k,c);S1=const(G.one)
 nchecked=0;bad=[];worst=0
 def check(F,info):
  nonlocal nchecked,worst
  for e,f in F.items():
   nchecked+=len(f)
   for mon,val in f.items():
    if val<0:
     if len(bad)<5:bad.append((*info,e,mon,val))
     worst=min(worst,val)
 for tri,(n,i) in enumerate(zip(nn,ii)):
  L0=padd(n,const(k));L1=padd(n,i,const(3*k-1));U1=padd(n,i,const(k+M+1));
  def qstar(l,shift):
   return padd(const(at(Q2,l)),pscale(padd(n,const(k+1)),at(S2,l)),pscale(padd(n,i,const(3*k+shift)),at(S2,l-1)))
  for l in range(13):
   Abase=quadadd(quadprod(S1,const(P2[l])),quadprod(L0,qstar(l,0)))
   A0=[quadadd(Abase,quadprod(X,qstar(l-1,1))) for X in (L1,U1)]
   B=[padd(const(B0[l]),pscale(L0,-at(B1,l)),pscale(X,-at(B1,l-1))) for X in (L1,U1)]
   W=padd(const(W0[l]),pscale(L0,-at(W1,l)),pscale(U1,-at(W1,l-1)))
   E0=[padd(const(C[l]),pscale(W,3)),padd(const(C[l]-D[l]),pscale(W,2))]
   check({0:K[l],1:J[l]},(tri,l,'KJ'))
   for j,A in enumerate(A0):check(A,(tri,l,'A',j))
   for e,E1 in enumerate(E0):
    check(dict(enumerate(E1)),(tri,l,'E',e))
    check(dict(enumerate(padd(pscale(E1,2*J[l]),const(-QQ(9,8)**2*K[l]*K[l])))),(tri,l,'EJ',e))
    for a,A in enumerate(A0):
     AE=mul21(A,E1)
     for b,Blin in enumerate(B):
      BB=linprod(Blin,Blin,S1);F={d:2*AE[d]-BB[d] for d in EEE}
      check(F,(tri,l,'AB',e,a,b))
 return nchecked,bad,worst


def lower_coeffs(s,k,base,delta,depth):
 # Evaluate c=base-delta/s exactly, with a common factor s^(2*depth).
 T,p1,U,W,H,V=ring('p,u,w,h,v',QQ)
 def em(x):return T.from_dict({(0,)+e:co for e,co in x.items()})
 ss,kk,bb=map(em,(s,k,base));zz=1-p1;uu=2-p1;q=2*ss-1;sc=ss**(2*depth);cn=ss*bb-delta
 pp=[[T.one]+[x**i for i in range(1,13)] for x in (p1,ss,cn)]
 def ev(f):return sum((co*pp[0][i]*pp[1][j+2*depth-l]*pp[2][l] for (i,j,l),co in f.items()),T.zero)
 R1=ev(F1[()]);alpha=ev(F1[(2,)])
 if depth==2:
  R2=ev(F2[()]);SL1=ss*ev(L1);C2=ev(F2[(2,)]);C3=-ev(F2[(3,)]);C4=-ev(F2[(4,)])
  P0=R2+kk*zz*R1+kk*(kk+1)/2*zz*zz*sc
  Q0=-q*(R1+kk*zz*sc)+2*SL1+uu*sc
  S2=q*(q-1)/2*sc
  VA=C2+kk*zz*alpha;VB=q*alpha
  fs=[(P0,8),(Q0,7),(S2,6),(VA,8),(VB,7),(C3,8),(C4,8)]
 else:
  P0=R1+kk*zz*sc;Q0=-q*sc
  fs=[(P0,4),(Q0,3),(alpha,4)]
 def homo(f,d):
  out=[defaultdict(lambda:QQ.zero) for l in range(d+1)]
  for (i,*e),co in f.items():
   assert i<=d
   e=tuple(e)
   for l in range(i,d+1):out[l][e]+=co*comb(d-i,l-i)
  return tuple(G.from_dict({e:co for e,co in a.items() if co}) for a in out)
 return tuple(homo(f,d) for f,d in fs)

def lower_case(k,t,s,base,delta,depth):
 M=2*k+t-2+delta;nmin=k*(k-1)+t+delta;nmax=k*(k+t-1)+delta
 nn=[(nmin,nmin,nmax),(nmin,nmax,nmax)];ii=[(G.zero,nmin,nmax),(G.zero,G.zero,nmax)]
 C=lower_coeffs(s,k,base,delta,depth);S1=const(G.one)
 nchecked=0;bad=[];worst=0
 def check(F,info):
  nonlocal nchecked,worst
  for e,f in F.items():
   nchecked+=len(f)
   for mon,val in f.items():
    if val<0:
     if len(bad)<5:bad.append((*info,e,mon,val))
     worst=min(worst,val)
 for tri,(n,i) in enumerate(zip(nn,ii)):
  L0=padd(n,const(k));L1=padd(n,i,const(3*k-1));U1=padd(n,i,const(k+M+1));
  if depth==1:
   P0,Q0,alpha=C
   for l in range(5):
    f=padd(const(P0[l]),pscale(L0,at(Q0,l)),pscale(U1,at(Q0,l-1)))
    check(dict(enumerate(f)),(tri,l,'P'))
    check({0:alpha[l]},(tri,l,'V'))
  else:
   P0,Q0,S2,VA,VB,C3,C4=C
   def qstar(l,shift):
    return padd(const(at(Q0,l)),pscale(padd(n,const(k+1)),at(S2,l)),pscale(padd(n,i,const(3*k+shift)),at(S2,l-1)))
   for l in range(9):
    Abase=quadadd(quadprod(S1,const(P0[l])),quadprod(L0,qstar(l,0)))
    for X in (L1,U1):check(quadadd(Abase,quadprod(X,qstar(l-1,1))),(tri,l,'P'))
    A=padd(const(VA[l]),pscale(L0,-at(VB,l)),pscale(U1,-at(VB,l-1)))
    check(dict(enumerate(A)),(tri,l,'V'))
    check({0:C3[l],1:C4[l]},(tri,l,'C3C4'))
    check(dict(enumerate(padd(pscale(A,8*C4[l]),const(-C3[l]*C3[l])))),(tri,l,'disc'))
 return nchecked,bad,worst


# Coverage runner. Every listed case is an exact polynomial identity in free
# nonnegative u,w,h,v and homogeneous barycentric coordinates. No sampling.
def broad(d, min_s):
 return [(G(1),G(max(0,min_s-2-d))+w),(G(2),G(max(0,min_s-4-d))+w),(3+u,w)]

def check_result(label, fn, *args):
 start=time.time();count,bad,worst=fn(*args)
 assert not bad and worst==0,(label,args,bad,worst)
 print(label,'PASS',count,'seconds',round(time.time()-start,2),flush=True)
 return count

def run_uniform():
 count=0
 # d=-1: the only exceptions are four finite top-excess windows.
 regions=[(G(1),4+w,G.zero),(G(2),4+w,G.zero),(G(3),3+w,G.zero),(G(4),w,G.zero),(5+u,w,G.zero),(G(3),G.zero,G.zero)]
 for K,T,E0 in [(2,2,3),(2,3,2),(3,1,1),(3,2,2)]:regions.append((G(K),G(T),G(QQ(E0,2*K+T-1))))
 for k,t,e in regions:count+=check_result(('uniform',-1,str(k),str(t),str(e)),uniform_case,k,t,2*k+t-1,2*k+t+e+v)
 for d in (0,1,2):
  for k,t in broad(d,5):count+=check_result(('uniform',d,str(k),str(t)),uniform_case,k,t,2*k+t+d,2*k+t+v)
 k,t,s=1+u,w,2*(1+u)+w+3+h
 count+=check_result(('uniform','d>=3'),uniform_case,k,t,s,s-2+v)
 print('UNIFORM TOTAL',count,flush=True)
 return count

def run_variance():
 count=0
 for d in (-1,0,1,2):
  for k,t in broad(d,5):count+=check_result(('variance',d,str(k),str(t)),variance_case,k,t,2*k+t+d,2*k+t+v)
 k,t,s=1+u,w,2*(1+u)+w+3+h
 count+=check_result(('variance','d>=3'),variance_case,k,t,s,s-2+v)
 print('VARIANCE TOTAL',count,flush=True)
 return count

def lower_regions(j,delta,d):
 # Restrict to R=k+s>=7. For k=1 require s>=6; for k=2 require s>=5.
 # A few narrower cases are necessary only at d=-2,-1,0,1.
 a=[(G(1),G(max(0,4-d))+w,G.zero),(G(2),G(max(0,1-d))+w,G.zero),(3+u,w,G.zero)]
 if (j,delta)==(0,1) and d==-1:
  a[1:2]=[(G(2),3+w,G.zero),(G(2),G(2),G(QQ(1,5)))]
 if (j,delta)==(1,1) and d==-2:
  a[2:3]=[(4+u,w,G.zero),(G(3),1+w,G.zero),(G(3),G.zero,G(QQ(1,4)))]
 if (j,delta)==(0,2):
  if d==0:a[1:2]=[(G(2),2+w,G.zero),(G(2),G(1),G(QQ(1,5)))]
  if d==1:a[1:2]=[(G(2),1+w,G.zero),(G(2),G.zero,G(QQ(2,5)))]
  if d==-1:a[2:3]=[(4+u,w,G.zero),(G(3),1+w,G.zero),(G(3),G.zero,G(QQ(2,5)))]
 return a

def run_lower():
 count=0
 for j,delta in [(1,0),(0,1),(2,0),(1,1),(0,2)]:
  dep=3-j-delta;part=0
  for d in range(-1-j,3+j):
   for k,t,e in lower_regions(j,delta,d):
    s=2*k+t+d
    part+=check_result(('lower',j,delta,d,str(k),str(t),str(e)),lower_case,k,t,s,2*k+t+e+v,delta,dep)
  k,t,s=1+u,w,2*(1+u)+w+3+j+h
  part+=check_result(('lower',j,delta,'d>=',3+j),lower_case,k,t,s,s-2-j+v,delta,dep)
  print('LOWER TOTAL',j,delta,part,flush=True);count+=part
 print('ALL LOWER TOTAL',count,flush=True)
 return count

if __name__=='__main__':
 pa=argparse.ArgumentParser();pa.add_argument('part',choices=['uniform','variance','lower','all'],default='all',nargs='?');args=pa.parse_args()
 if args.part in ('uniform','all'):run_uniform()
 if args.part in ('variance','all'):run_variance()
 if args.part in ('lower','all'):run_lower()
