"""Exact interval bounds for the odd-field primitive-cubic theorem.
No floating-point calculations. Large q>=2^256: see the accompanying proof.
"""
from math import isqrt
from bisect import bisect_right
S=1<<40
P=[];PP=[1];HP=[0];L=[];LP=[1];HL=[0]
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
for p in range(2,100000):
 if not prime(p):continue
 if p!=3:P.append(p);PP.append(PP[-1]*p);HP.append(HP[-1]+(S+p-1)//p)
 if p%6==1:L.append(p);LP.append(LP[-1]*p);HL.append(HL[-1]+(S+p-1)//p)
 if LP[-1]>1<<515 and PP[-1]>1<<257:break
assert PP[-1]>1<<256 and LP[-1]>1<<513

def covered(b,split,weighted=True,even_exp=False):
 q0=1<<b;q1=(q0<<1)-1
 r0=bisect_right(PP,(q1-1)//(12 if even_exp else 6 if split else 2))-1
 r1=bisect_right(LP,(q1*q1+q1+1)//(3 if split else 1))-1
 Hg=([0]+[(S+2)//3+x for x in HL]) if split else HL
 r1+=split
 # For even_exp use only odd proper powers of even exponent, hence split.
 for k in range(r0+1):
  for j in range(r1+1):
   hb=HP[r0]-HP[k];hg=Hg[r1]-Hg[j];D=S-hb-hg;rb=r0-k;rg=r1-j
   if D<=0:continue
   W=1<<(k+j);G=1<<j
   if weighted:
    U=(6*W-2*G-4)*D+(rb*S-hb)*6*W+(rg*S-hg)*(6*W-2*G)
    V=2*split*((G-1)*D+(rg*S-hg)*G)
   else:U=6*((W-1)*D+((rb+rg)*S-hb-hg)*W);V=0
   X=(q0+1-2*split)*D-V
   if X>0 and X*X>q0*U*U:return (k,j,r0,r1)
 return None
for split,even in [(0,0),(1,0),(1,1)]:
 for w in [0,1]:
  fails=[b for b in range(2,256) if not covered(b,split,w,even)]
  print('split',split,'evenexp',even,'weighted',w,'lastfail',max(fails),'firstpass',covered(max(fails)+1,split,w,even))
assert all(covered(b,0) for b in range(21,256))
assert all(covered(b,1) for b in range(23,256))
assert 13**4<64**3
assert 2**256>(8*(12*256+13))**4
assert 2*(12*256+13)**4>(12*256+25)**4
