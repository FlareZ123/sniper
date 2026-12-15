"""All-order high-cut joint packing/resistance certificate (stdlib only).
Run with the sibling laminar109.py from the order-22 certificate.
"""
from fractions import Fraction as F
from itertools import product
A=F(1674427,8769900);B=F(4172173,26309700);tau=F(2,9);delta=F(1,360);P=F(559,630)**7

def lam(U):return (F(3,10)-F(1,60)*(U-tau))/13

def bound(n,k,tail=False):
 N=n-1;m=4*N+F(k,2);eta=int(k==6);tmax=F(3*N,2)+eta
 U=F(1) if tail else (m-1)/(m+48)
 V=F(1) if tail else (m-1)/(m-1+(k-1)**2)
 wgt=lam(U)*(N-7)
 base=F(N,5)+F(N,20)*P+wgt+F(int(k==2),20)
 def reserve(mu):return delta*((m-k)*U-N+mu-tmax*(U-tau))
 if k==2:
  lo=F(5,9);hi=F(1) if tail else (m+47)/(m+96)
  return base+max((tau+U)*(N-2*w)-tau*U*(m-2)+2*w*w-reserve(2*w)+F(8,5)*(1-w) for w in (lo,hi))
 ell=F(k+6,8*k-1);lo=k*ell;hi=min(k*V,N-tau*(m-k))
 assert lo<=hi
 return base+max((tau+U)*(N-mu)-tau*U*(m-k)+(ell+V)*mu-ell*V*k-reserve(mu)+(F(2,k)-F(1,5))*((k-mu)/(k-1))**(k-1) for mu in (lo,hi))

def target(n,k):return 3*((n-1)*A-F(k,2)*B)

from functools import lru_cache
from laminar109 import weighted
G={k:k*(P-(F(559,630)-(F(k+6,8*k-1)-F(9,40))/7)**7) for k in (2,4,6)}
tp=F(9,40);g1=F(19,82)-tp;gm=F(29,120)-F(19,82);g2=F(12,47)-F(29,120);g3=F(3,10)-F(12,47)
PX=F(13,15)**7;PL=((8-3*tau-4*tp-F(12,47))/7)**7
@lru_cache(None)
def packs(n,k):
 out=[(0,F(0),0,0)]
 for L in range(2,n//8+1):
  for B in range(L-1):
   for rL,rB,E in ((1,0,0),(0,1,0),(0,0,1)):
    if rB>B:continue
    extra=int(rL and k<6)
    for P in range((n-8*L-B-E-extra)//7+1):
     base=8*L+B+7*P+E+extra;sk=L+B+P+E-1
     for S in range(min(n-base,2*sk)+1):
      slack=n-base-S
      for s2 in range(min(S,slack)+1):
       for db in range(min(B-rB,slack-s2)+1):
        for dl in range(min(L-rL,slack-s2-db)+1):
         X=B-rB-db+S-s2;L8=L-rL-dl
         save=F(3,2)*(B-rB-db+S-s2)+2*s2
         out.append((sk+S,save,X,L8))
 return tuple(set(out))

def joint(n,k,U,beta):
 N=n-1;m=4*N+F(k,2);eta=int(k==6);tmax=F(3*N,2)+eta
 ell=F(k+6,8*k-1);mu0=F(10,9) if k==2 else k*ell
 def obj(q,save,X,L8):
  excess=N-(m-k)*tp+(tmax-save)*delta-mu0
  e1=max(F(0),F(6*X+8*L8-k,2));em=max(F(0),F(4*X+8*L8-k,2))
  # A leaf-leaf crossing has W(1,1)=3/10; count distinct leaf edges
  # and minimize over all possible overlap counts.
  def r(d):
   e2=max(F(0),8*L8-k-d)
   return (g1*max(F(0),max(e1,e2)*(U-tp)-excess)
           +gm*max(F(0),max(em,e2)*(U-tp)-excess)
           +g2*max(F(0),e2*(U-tp)-excess)
           +g3*max(F(0),d*(U-tp)-excess))
  reserve=min(r(d) for d in range(4*L8+1 if L8>=2 else 1))
  leafsave=max(F(0),X*(P-PX)+8*L8*(P-PL)-k*max(P-PX,P-PL))
  return F(q,20)-delta*(U-tau)*save-reserve-(F(1,4)-beta)*leafsave
 return max(obj(*x) for x in packs(n,k))

def bound2(n,k,cutoff):
 N=n-1;m=4*N+F(k,2);eta=int(k==6);tmax=F(3*N,2)+eta
 U=(m-1)/(m+48);V=(m-1)/(m-1+(k-1)**2);beta=F(2,cutoff)
 wgt=joint(n,k,U,beta)+F(int(k==2),20)
 if cutoff>10:wgt+=weighted((k,)+(8,)*N,beta=beta,floor=10)
 base=beta*N+(F(1,4)-beta)*(N*P-G[k])+wgt
 def reserve(mu):return delta*((m-k)*U-N+mu-tmax*(U-tau))
 if k==2:
  lo=F(5,9);hi=(m+47)/(m+96)
  return base+max((tau+U)*(N-2*w)-tau*U*(m-2)+2*w*w-reserve(2*w)+(1-beta)*2*(1-w) for w in (lo,hi))
 ell=F(k+6,8*k-1);lo=k*ell;hi=min(k*V,N-tau*(m-k));assert lo<=hi
 return base+max((tau+U)*(N-mu)-tau*U*(m-k)+(ell+V)*mu-ell*V*k-reserve(mu)+(F(2,k)-beta)*((k-mu)/(k-1))**(k-1) for mu in (lo,hi))

def check_local():
 def W(d,e):return F(175-14*(d+e)-(d-e)**2,504-8*(d*d+e*e)+2*d*e)
 for d in range(1,5):
  choices=[es for es in product(range(1,5),repeat=d) if sum(es)<=8]
  assert all(sum(W(d,e) for e in es)>=d*F(29,120) for es in choices)
  assert all(sum(W(d,e)>=F(19,82) for e in es)>=d-int(d==4) for es in choices)
  assert all(sum(W(d,e)>=F(29,120) for e in es)>=(d if d<=2 else d-2) for es in choices)
 assert all(W(1,e)>=F(12,47) for e in range(1,5)) and W(1,1)==F(3,10)
 # Root-containing essential leaf atom sizes: >=8, >=9 when k=2,4.
 for k in (2,4,6):
  for s in range(3,8+int(k<6)):
   assert s*(9-s)-(8-k)+2*max(0,s-1-k)>8
 assert lam(F(1))==F(31,1404)
 # In the packing inequality W-lambda*n, after using S<=2(sk),
 # the coefficients of (L,B,P,E) are (-7,7,-5,7)*lambda/2.
 for U in (tau,F(1)):
  c=(U-tau)/240;l=lam(U);h=F(3,20)-2*c-2*l
  assert F(1,20)-c-l>0 and h==F(9,2)*l
  assert (h-8*l,h-l,h-7*l,h-l)==tuple(F(a,2)*l for a in (-7,7,-5,7))

def main():
 check_local();C={2:F(157,648),4:-F(9,20),6:-F(109,162)}
 a=F(8,15)+P/20-F(11,2160);l=lam(F(1));slope=3*A-a-l
 assert slope==F(244154754473252494908749,299385374664399168600000000)>0
 for k in (2,4,6):
  fine=[]
  for n in range(23,54):
   z,c=max((target(n,k)-bound2(n,k,c),c) for c in (10,12,14))
   assert z>0,(n,k,z,c);fine.append((z,n,c))
  coarse=[(target(n,k)-bound(n,k),n) for n in range(54,737)]
  assert min(coarse)[0]>0,(k,min(coarse))
  N=736;assert min(N-tau*(4*N-F(k,2)),k)==k
  # For N>=736 both root interval endpoints are constants; all terms
  # except the root constants are affine with common slope a+l.
  for n in (737,738):assert bound(n,k,True)==(a+l)*(n-1)+C[k]-7*l
  tail=target(737,k)-bound(737,k,True);assert tail>0
  print('k',k,'fine 23..53 min',min(fine),'coarse 54..736 min',min(coarse),'tail n=737 margin',tail,'slope',slope,flush=True)
 print('PASS: all n>=23, no restriction on number of essential 8-cuts',flush=True)
if __name__=='__main__':main()
