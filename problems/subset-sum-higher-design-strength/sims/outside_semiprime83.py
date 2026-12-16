"""Exact certificates for the outside-target semiprime exclusion.
All affine pairs (a,b) mean a+b*t for every nonnegative integer t.
No sampling of an unbounded interval is used.
"""
from math import gcd,isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def W(p,q,k,e,c):
 return sum((k-r+1+e*(r%2==0))//2 for r in range(c,k+1,p) if r%q)
def coeff(p,R,lam,e,v,M,c):
 l=c*pow(v,-1,p)%p; I=l<=M
 A=c+p*I
 B=e*(lam==1 and c%2==0)+(R+1-c+e*((c+lam)%2==0) if c<=R else 0)-I*(R+1+e*(l%2==0))
 return A,B

def small_spectator():
 for p in (5,7,11,13):
  n=z=maxD=0
  for R in range(p):
   lam=R%2
   for e in (1,-1):
    for v in range(1,p):
     for M in range(p):
      C=[coeff(p,R,lam,e,v,M,c) for c in range(1,p)]
      a,b=C[0];aa,bb=C[1];A,B=aa-a,bb-b
      D=gcd(*(abs(A*(y-b)-B*(x-a)) for x,y in C[2:]))
      n+=1
      expected=A==1 and ((R==0 and M==0 and B==0) or (R==p-2 and M==0 and B==-1) or (R==1 and e==-1 and v==1 and M==p-1 and B==0) or (R==p-3 and e==1 and v==1 and M==p-1 and B==-1) or (R==p-1 and v==1 and M==p-1 and B==-1))
      assert (D==0)==expected
      if not D:z+=1
      else:
       maxD=max(maxD,D)
       assert not any(prime(q) and q!=p and q%p==v and D%q==0 for q in range(5,D+1))
  assert z==4*p
  print('small spectator',p,n,z,maxD)

def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,n):return (a[0]*n,a[1]*n)
def floor(a,d):
 assert a[1]%d==0
 return a[0]//d,a[1]//d
def ceil(a,d):return mul(floor(mul(a,-1),d),-1)
def minaff(a,b):
 if a[0]<=b[0] and a[1]<=b[1]:return a
 if b[0]<=a[0] and b[1]<=a[1]:return b
 raise AssertionError(('cross',a,b))
def maxaff(a,b):return mul(minaff(mul(a,-1),mul(b,-1)),-1)
def ge0(a):
 if a[0]>=0 and a[1]>=0:return True
 if a[0]<0 and a[1]<=0:return False
 raise AssertionError(('switch',a))

def signed_aff(q,k,T,Y,c):
 r0=1 if c==1 else 5;out=(0,0)
 for z in range(3*Y+1):
  V=add(T,mul(q,z))
  U=minaff(floor(sub(k,(1+r0,0)),6),floor(sub(V,(Y*r0,0)),6*Y))
  L=maxaff((0,0),ceil(sub(sub(V,k),((Y-1)*r0,0)),6*(Y-1)))
  N=maxaff((0,0),add(sub(U,L),(1,0)))
  assert T[1]%2==0
  out=add(out,mul(N,(-1)**((T[0]+z-Y)%2)))
 return out

def top_affine():
 hist={}
 for v in range(5,720,6):
  if gcd(v,720)!=1:continue
  q=(v if v>=101 else v+720,720)
  k=sub(mul(q,3),(7,0));T=floor(sub(q,(7,0)),2)
  for Y in range(2,6):
   vals=[signed_aff(q,k,T,Y,c) for c in (1,2)]
   if any(a and a*b>=0 for a,b in vals):
    hist[Y]=hist.get(Y,0)+1;break
  else:raise AssertionError(v)
 assert hist=={2:48,3:16,4:24,5:8}
 print('top affine',hist,'total',sum(hist.values()))

def p3_affine():
 counts={};half=0
 for v in range(1,48,2):
  if v%3==0:continue
  q=(v+48*((101-v+47)//48),48);qm=v%3
  for R in range(3):
   lam=R%2
   for e in (1,-1):
    for M in range(3):
     a,b=coeff(3,R,lam,e,qm,M,1);aa,bb=coeff(3,R,lam,e,qm,M,2)
     A,B=aa-a,bb-b
     if A<0:A,B=-A,-B
     assert A in (1,2,4) and abs(B)<101
     for t in range(-1,A+2):
      V=add((B,0),mul(q,t))
      if V[0]%A:continue
      L=floor(V,A)
      assert L[1]%2==0
      if L[0]%2!=lam:continue
      k=add(mul(L,3),(R,0))
      if not all(ge0(x) for x in [L,sub(sub(q,(1,0)),L),sub(k,(4,0)),sub(sub(mul(q,3),(3,0)),k),sub(k,mul(q,M)),sub(sub(mul(q,M+1),(1,0)),k)]):continue
      diff=sub(mul(q,3),k)
      if diff[1]==0:
       assert diff[0] in ((3,5) if qm==1 else (3,5,7))
       counts['top']=counts.get('top',0)+1
      else:
       b2=sub(mul(k,2),mul(q,3))
       assert qm==1 and b2[1]==0 and b2[0] in (-5,-3,-1,1)
       counts['half']=counts.get('half',0)+1
       T=floor(k,2);assert T[1]%6==0
       if T[0]%6 not in (0,5):continue
       vals=[signed_aff(q,k,T,2,c) for c in (1,2)]
       assert any(a!=0 and a*b>=0 for a,b in vals),(q,k,T,vals)
       half+=1
 assert counts=={'half':24,'top':40} and half==8
 print('p3 affine W',counts,'centered half classes excluded',half)

def signed(p,q,k,T,c,Y):
 s=0
 for r in range(1,k,2):
  if r%p!=c:continue
  i=(T-r*Y)%q;N=(k-r-i)//q+1
  if N>0 and N%2:s+=(-1)**(i%2)
 return s

def p3_finite():
 n=surv=end=0
 for q in range(5,101,2):
  if not prime(q):continue
  for k in range(4,3*q-1,2):
   for e in (1,-1):
    n+=1
    if W(3,q,k,e,1)%q!=W(3,q,k,e,2)%q:continue
    surv+=1
    for T in range(q):
     R=lambda c,Y:signed(3,q,k,T,c,Y)
     if R(1,0)!=R(2,0) or R(1,1)!=R(2,1) or R(1,0)+R(1,1)!=0:continue
     end+=1
     assert any(R(c,Y) for Y in range(2,q) for c in (1,2)),(q,k,e,T)
 print('p3 finite',n,surv,end)

if __name__=='__main__':
 small_spectator();p3_affine();top_affine();p3_finite()
 # The only p>=5 near-middle profile with q<19 after q=1 mod p.
 assert signed(5,11,52,4,1,2)==2
