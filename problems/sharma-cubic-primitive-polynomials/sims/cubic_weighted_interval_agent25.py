from math import isqrt
from bisect import bisect_right
S=1<<40
P=[]; PP=[1]; HP=[0]; L=[]; LP=[1]; HL=[0]
def prime(p): return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
for p in range(2,100000):
    if prime(p):
        P.append(p); PP.append(PP[-1]*p); HP.append(HP[-1]+(S+p-1)//p)
        if p%6==1:
            L.append(p); LP.append(LP[-1]*p); HL.append(HL[-1]+(S+p-1)//p)
        if LP[-1]>1<<515: break
assert PP[-1]>1<<256 and LP[-1]>1<<513
# Use q>=2^b, N>=q-1, A1=6 sqrt q, A0<=4 sqrt q+2.
# q-1 > F sqrt q+G if (2^b-1-G)>0 and squared at q=2^b.
def covered(b,weighted):
    m=bisect_right(PP,1<<(b+1))-1
    n=bisect_right(LP,1<<(2*b+3))-1
    for k in range(m+1):
        for j in range(n+1):
            D=S-HP[m]+HP[k]-HL[n]+HL[j]
            if D<=0: continue
            rb,rq=m-k,n-j; Wb,Wq=1<<k,1<<j; W=Wb*Wq
            if weighted:
                # Use common Delta identity, and lower-bound Q tail theta sum by 6*rq/7.
                E=6*(Wb-1)*Wq+4*(Wq-1)
                G0=2*(Wq-1)
                if rb+rq>=2:
                    F=7*D*(E+6*W)+S*(42*(rb+rq-1)*W-12*rq*Wq)
                    G=7*D*G0+12*S*rq*Wq
                    D*=7
                elif rb+rq==1:
                    F=D*(E+6*W-(2*Wq if rq else 0))
                    G=D*(G0+(2*Wq if rq else 0))
                else:
                    F=D*E; G=D*G0
            else:
                F=D*6*(W-1)+6*W*(max(rb+rq-1,0)*S+D)
                G=0
            T=((1<<b)-1)*D-G
            if T>0 and T*T>(1<<b)*F*F: return k,j
    return None
for weighted in (False,True):
    fails=[b for b in range(1,256) if covered(b,weighted) is None]
    print(weighted,'last failure',max(fails),'first continuous',max(fails)+1,'passing cores',[(b,covered(b,weighted)) for b in range(18,26)])
assert 13**4<64**3
assert 2**256>(8*(12*256+13))**4
assert 2*(12*256+13)**4>(12*256+25)**4
assert all(covered(b,True) is not None for b in range(24,256))
assert covered(23,True) is None
print('PASS: 232 refined intervals and unbounded-tail constants')
