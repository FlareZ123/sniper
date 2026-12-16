import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('op',Path(__file__).with_name('odd-path21.py'));op=importlib.util.module_from_spec(spec);spec.loader.exec_module(op)
from fractions import Fraction as Q
from itertools import product
N,W,delta,e,p=op.N,op.W,op.delta,op.e,op.p
q=[delta[g+2] if g+2<len(delta) else 0 for g in range(len(delta))];q[0]=0;q[4]=Q(4,3)
r=[delta[g+3] if g+3<len(delta) else 0 for g in range(len(delta))];r[0]=0;r[3]=Q(4,3)
# exact support test: >=3 leaves support size1 needs baseline 3; size2 baseline 2,1 each orientation.
def check_poly(g,T,base,H):
 c={s:0 for s in op.submasks(T)};w=c.copy();full=(1<<g)-1
 for M in range(1<<max(g-1,0)):
  if M&(M<<1):continue
  covered=M|(M<<1)
  for U in op.submasks(T&~covered):
   cov=covered|U;unc=full^cov
   if T&~cov or unc&(unc<<1):continue
   for S in op.submasks(U):
    z=1
    for i in range(g):
     if (U^S)>>i&1:z*=base[i]
    c[S]+=z;w[S]+=z*(M.bit_count()+U.bit_count())
 return min((g+sum(base)-H)*c[S]-2*w[S]+sum(c[S^(1<<i)] for i in range(g) if S>>i&1) for S in op.submasks(T))
def smallcheck(g,H,k,internal=False):
 worst=Q(100000);arg=None;cnt=0
 for T in range(1,1<<g):
  if internal and (T&1 or T>>(g-1)&1):continue
  B=[int(T>>i&1) for i in range(g)];s=sum(B)
  Bs=[B]
  if s==1 and k>s:Bs=[[k*x for x in B]]
  elif k==3 and s==2:Bs=[[x+int(i==j) for i,x in enumerate(B)] for j in range(g) if B[j]]
  for base in Bs:
   m=check_poly(g,T,base,H);cnt+=1
   if m<worst:worst=m;arg=T,base
 print('small',g,H,k,internal,'cases',cnt,'min',worst,'at',arg);return worst
I=op.I;mini=op.mini;c,h,t,eps=op.c,op.h,op.t,op.eps

def check_pair(A,B):
 # >=3 leaves on g spine, no endpoints. H=1+delta[g-2].
 large=B is None;both=A is None
 if not large:
  g=A+B+1;T=1+delta[g-2]
  def diff(u,v,k):return I(delta[A+u]+{'e':e,'p':p,'q':q}[k][B+v]-T)
 else:
  s=-2;const=1
  def diff(u,v,k):
   v+={'e':0,'p':1,'q':2}[k]
   if both:return c*(u+v-1-s)+h-const+I(-6*eps,6*eps)
   if v==A+1+s:return I(delta[A+u]-const)
   return delta[A+u]+c*(v-A-1-s)-const+I(-4*eps,4*eps)
 ta=t if both else I(Q(N[A-1],N[A]))
 vals=[2+diff(0,0,'e'),3+diff(-1,0,'e'),3+diff(0,-1,'e')]
 # k0=2, right has >=1 leaf
 C0=2+diff(0,-1,'p');C1=2+diff(0,-1,'e')
 vals.append(2*(1+diff(0,0,'p'))+ta*(2+diff(-1,0,'p'))+mini(C0,C0/2,C1+1,(C1+1)/2,1))
 # k0=1, right has >=2 leaves
 C0=1+diff(0,-1,'q');C1=2+diff(0,-1,'p');C2=1+diff(0,-1,'e')
 vals.append(diff(0,0,'q')+ta*(1+diff(-1,0,'q'))+mini(C0,C0/2,C1,C1/2,C2+2,(C2+2)/3,1))
 return min(x.l for x in vals),[float(x.l) for x in vals]

if __name__=='__main__':
 for g in range(1,10):
  assert smallcheck(g,q[g],2)>=0
  assert smallcheck(g,r[g],3)>=0
  if g>=6:assert smallcheck(g,1+delta[g-2],3,True)>=0
 worst=(Q(100),None);bad=[];n=0
 for A in list(range(1,50))+[None]:
  for B in (list(range(A,50))+[None]) if A is not None else [None]:
   if B is not None and A+B+1<=9:continue
   v,vals=check_pair(A,B);n+=1
   if v<worst[0]:worst=v,(A,B)
   if v<0:bad.append((A,B,float(v),vals))
 print('triple leaf',n,'min',worst[0],worst[1],'bad',len(bad),bad[:10]);assert not bad

# Extra finite and interval obligations for the full same-parity reduction.
# q and r potentials are e_{g+t}=delta_{g+t} away from the listed small exceptions.

def check_scalar():
 assert all(1+delta[j]>=delta[j+5] for j in range(3,49))
 assert (1-5*c-I(-4*eps,4*eps)).l>0
 assert all(1+delta[L-2]-delta[L]<Q(9,10) for L in range(6,51))
 assert (1-2*c+I(-4*eps,4*eps)).h<Q(9,10)
 # Multi-arm triple inequality: for total>=7 the analytic deviations suffice;
 # for total <=6 explicitly check the one exceptional all-2 triple.
 beta=[(j-e[j])/2 for j in range(len(e))]
 for a0,b0,c0 in product(range(2,7),range(7),range(2,7)):
  if a0+b0+c0<=6 and (a0,b0,c0)!=(2,2,2):
   assert beta[a0]+beta[b0]+beta[c0]<=(a0+b0+c0-delta[a0+b0+c0])/2+Q(1,2)
 assert beta[2]*3-(6-delta[6])/2-Q(1,2)==Q(1,4)
 # Exact splitting inequalities for all distributions of three singleton leaves.
 pot=[e,p,q,r];small=0;tails=0;worst=Q(100)
 for t0 in range(4):
  for s0 in range(4-t0):
   u0=3-t0-s0
   for a0 in range(2,50):
    for b0 in range(2,50):
     assert pot[t0][a0]+pot[s0][b0]+u0>=delta[a0+b0-1];small+=1
    for v in (I(pot[t0][a0])+c*(s0-a0+1)+u0+I(-4*eps,4*eps),I(pot[s0][a0])+c*(t0-a0+1)+u0+I(-4*eps,4*eps)):
     assert v.l>=0;tails+=1;worst=min(worst,v.l)
   v=c*(t0+s0+1)+h+u0+I(-6*eps,6*eps);assert v.l>=0;tails+=1;worst=min(worst,v.l)
 print('split exact',small,'tails',tails,'min tail',float(worst))

# Credit determinant for the missing arms of a non-singleton odd component.
# Orient its attachment j so j>=L-1-j, i0=2. a=j-3>=0, b=L-1-j>=2,
# hence L=a+b+4 and b<=a+3. Small exceptions L=8,j=4 and L=9,j=4
# are handled analytically in the manuscript (alternate arm site / excluded).

def interval_power(l,u,k):
 if k>=0:return I(l**k,u**k)
 return I(1/u**(-k),1/l**(-k))
rl,ru=op.l,op.u
rho=I(rl,ru)
cr=rho*rho*(rho+1)/(2*rho+3)
qerr=4*Q(2,3)**49
normtail=cr*I(1-qerr,1+qerr)
def norm(j):
 if j is None or j>=49:return normtail
 return N[j]*interval_power(rl,ru,-j)
def credit(A,B):
 # A,B None mean >=50. a-1 or b-1 remain >=49 in tails.
 LA=None if A is None or B is None else A+B+4
 out=[]
 terms=[(0,0),(0,-1)]+([(-1,0)] if A is None or A>0 else [])
 for threshold in (0,1): # 0: delta_L-1/10; 1: 1+delta_(L-2)
  s=4-2*threshold
  if LA is not None:left=I(Q(11,10) if not threshold else delta[LA]-delta[LA-2])
  else:left=I(Q(11,10)) if not threshold else 2*c+I(-4*eps,4*eps)
  right=I(0)
  for u,v in terms:
   # Q term count ratio N_(a+u) N_(b+v)/N_L
   if LA is not None:
    coeff=I(Q(N[A+u]*N[B+v],N[LA]))
    D=delta[A+u]+delta[B+v]-delta[A+B+s]
    DD=I(D)
   else:
    coeff=norm(None if A is None else A+u)*norm(None if B is None else B+v)/normtail*interval_power(rl,ru,u+v-4)
    if A is None and B is None:DD=c*(u+v-s)+h+I(-6*eps,6*eps)
    elif A is None:DD=delta[B+v]+c*(u-B-s)+I(-4*eps,4*eps)
    else:DD=delta[A+u]+c*(v-A-s)+I(-4*eps,4*eps)
   Ddiff=DD+(Q(11,10) if not threshold else 0)-u-v
   right+=coeff*Ddiff
  out.append((left-right).l)
 assert out[0]>0,(A,B,out)
 return min(out)

if __name__=='__main__':
 check_scalar()
 worst=(Q(100),None);bad=[];n=0
 for A in list(range(50))+[None]:
  for B in list(range(2,50))+[None]:
   if A is not None and B is not None:
    if B>A+3 or A+B+4<6 or (A+B+4,A+3) in [(8,4),(9,4)]:continue
   if A is not None and B is None and A<47:continue
   v=credit(A,B);n+=1
   if v<worst[0]:worst=v,(A,B)
   if v<0:bad.append((A,B,float(v)))
 print('credit boxes',n,'min',worst[0],worst[1],'bad',len(bad),bad[:20]);assert not bad

# Small exact geometric exceptions and equality cases, computed from the
# same path-polynomial recurrences, with no arbitrary-tree census dependency.
def prod(A,B):return A[0]*B[0],A[1]*B[0]+A[0]*B[1]
def plus(A,B):return A[0]+B[0],A[1]+B[1]
def z(A):return A[0],A[1]+A[0]
def f(g):return N[g],W[g]
def oneleaf(g,j):
 a0,b0=j,g-1-j
 A=prod(f(a0),f(b0))
 if a0:A=plus(A,prod(f(a0-1),f(b0)))
 if b0:A=plus(A,prod(f(a0),f(b0-1)))
 return z(A)
def onepair(L,i,j):
 if i==j:return prod(f(i),f(L-i-1))
 if i<j:return prod(f(i),oneleaf(L-i-1,j-i-1))
 return prod(oneleaf(i,j),f(L-i-1))
def defect(L,A):return L+1-2*Q(A[1],A[0])

if __name__=='__main__':
 for L,j in [(6,1),(6,4),(8,1),(8,6),(9,4)]:
  H=1+delta[L-2]
  assert defect(L,oneleaf(L,j))>H
  assert all(defect(L,onepair(L,i,j))>=H for i in range(2,L-2))
 L=8;H=1+delta[6]
 for i,j in [(2,3),(5,4)]:
  A=onepair(L,i,j);D=defect(L,A)
  assert A[0]==4 and oneleaf(L,j)[0]==10 and D==H
  assert all(N[L]*(1+delta[L]-R)>A[0]*(D-R) for R in [delta[L]-Q(1,10),H])
 L=7;H=1+delta[5];assert H==2
 assert all(defect(L,oneleaf(L,j))>=H for j in range(1,L-1))
 assert {j for j in range(1,L-1) if defect(L,oneleaf(L,j))==H}=={2,3,4}
 assert all(defect(L,onepair(L,i,j))>=H for i in range(2,L-2) for j in range(1,L-1))
 assert {(i,j) for i in range(2,L-2) for j in range(1,L-1) if defect(L,onepair(L,i,j))==H}=={(2,3),(4,3)}
 assert smallcheck(7,H,3,True)>0
 print('all small geometric exceptions and diameter-six equality tests PASS')
