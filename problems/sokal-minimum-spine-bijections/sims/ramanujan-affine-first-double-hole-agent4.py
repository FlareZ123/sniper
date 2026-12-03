"""Exact diagnostics for the two-hole family with first omitted index 1."""
from pathlib import Path
import runpy
_b=runpy.run_path(str(Path(__file__).with_name('ramanujan-affine-all-holes-agent4.py')))
globals().update({k:v for k,v in _b.items() if not k.startswith('__')})

@lru_cache(None)
def G2(r,i,s):
 return sum((a*b*C(s+j+k) for j,a in enumerate(lag(r,s)) for k,b in enumerate(lag(i,s+2))),Z)*Q((-1)**(r-i+1),f(r)*f(i))
@lru_cache(None)
def Lcross2(r,i,s):
 return sum((a*b*L1(s+j+k) for j,a in enumerate(lag(r,s)) for k,b in enumerate(lag(i,s+2))),Z)
@lru_cache(None)
def mixG(r,L,s):
 a=Q(L,(r+1)*(L-1));p=[Q(comb(i,L-2),comb(r,L-1)) if i>=L-2 else Q(0) for i in range(r)]
 d=[a*sum(p[j:]) for j in range(r)]
 assert sum(p)==sum(d)==1 and all(t>=0 for t in d)
 return a,r*a,p,d,sum((w*G(r,j,s) for j,w in enumerate(d)),Z),sum((w*G(r,i,s+1) for i,w in enumerate(p)),Z)
def check(r,L,s):
 n=r-1;N=s+r;Wn=R(N+1)*Q(1,f(N));lam=Q(f(r),f(N));a,b,p,d,g0,g1=mixG(r,L,s)
 B=lam*(P(x+N)*g0+b*g1)
 C0=(L-1)*comb(r+1,L)
 direct=sum((Q((-1)**(r+i)*comb(i,L-2),f(i)*C0)*((r+1)*P(x+N)*Lcross2(r,i,s)+r*Lcross2(r+1,i,s)) for i in range(L-2,r)),Z)
 proper=sum(((s+l+1)*Wn.exquo(P(x+s+l)) for l in range(L)),Z)
 assert direct*Q(1,f(N))==B-proper,(r,L,s,'ratio')
 for l in range(1,L):
  Wi=R(s+l+1)*Q(1,f(s+l));assert ge(Sdiag(l-1,s+1),(s+l+1)*Wi.exquo(P(x+s+l)))
 if s==0:
  assert ge(B,P(1))
  assert ge(Sdiag(n,s+1)+B,Wn.exquo(P(x)))
 else:
  neg0=sum((w*neg(r,j,s) for j,w in enumerate(d)),Z)
  neg1=sum((w*neg(r,i,s+1) for i,w in enumerate(p)),Z)
  bad=lam*(P(x+N)*neg0+b*neg1)
  assert ge(B+bad)
  assert ge(Sdiag(n,s+1),(s+1)*Wn.exquo(P(x+s)))
  if r>=9:
   avail=Sdiag(n,s+1)-(s+1)*Wn.exquo(P(x+s))
   if L<r and s<=11:
    Wi=R(N)*Q(1,f(N-1));avail+=Sdiag(n-1,s+1)*Wn.exquo(Wi)
   assert ge(avail,bad),(r,L,s,'budget')
 T=B-proper
 for i in range(r):
  Wi=R(s+i+2)*Q(1,f(s+i+1));T+=Sdiag(i,s+1)*Wn.exquo(Wi)
 assert ge(T),(r,L,s,'tangent')

def check_scalar():
 H=lambda m:sum((Q(1,k) for k in range(1,m+1)),Q(0))
 for s in range(1,12):
  beta=Q(81,80);alpha=Q(9,80)
  c=H(s+1)+min(H(s-1),alpha*(s-1))+beta*H(s)+min(Q(s-1,9),Q(1))+Q(1,80)
  assert c<=s+3,(s,c)
  B=H(s-1)+2*H(s)-1+min(Q(s-1,9),Q(1))+2*min(Q(s,9),Q(1))
  assert B<=2*min(Q(7),s+3-H(s+1)),(s,B)
 assert H(13)+H(11)+2*H(12)+2<=15
 assert Q(1,14)+Q(1,12)+Q(2,13)<1
 assert Q(3,5)+Q(1,4)<1

if __name__=='__main__':
 check_scalar();print('PASS scalar budget bases',flush=True)
 cases=0;cross=0
 for r in range(2,11):
  for s in range(0,13):
   for i in range(r):
    g=G2(r,i,s)
    assert g==sum((G(r,j,s) for j in range(i+1)),Z)
    assert (r+1)*G2(r+1,i,s)==P(x+s+r)*g-G(r,i,s+1)
    cross+=1
   for L in range(2,r+1):check(r,L,s);cases+=1
  print('PASS r=',r,flush=True)
 print('PASS',cross,'cross cases;',cases,'double-hole cases')
