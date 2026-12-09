"""Exact whole-bit-interval coverage for the cubic primitive-polynomial theorem."""
from math import isqrt
from bisect import bisect_right
S=1<<40
P=[]; PP=[1]; HP=[0]; L=[]; LP=[1]; HL=[0]
def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
for p in range(2,100000):
    if prime(p):
        P.append(p); PP.append(PP[-1]*p); HP.append(HP[-1]+(S+p-1)//p)
        if p%6==1:
            L.append(p); LP.append(LP[-1]*p); HL.append(HL[-1]+(S+p-1)//p)
        if LP[-1]>1<<515: break
assert PP[-1]>1<<256 and LP[-1]>1<<513

def covered(b):
    r0=bisect_right(PP,1<<(b+1))-1
    r1=bisect_right(LP,1<<(2*b+3))-1
    for k in range(r0+1):
        for j in range(r1+1):
            D=S-HP[r0]+HP[k]-HL[r1]+HL[j]; r=r0+r1-k-j
            if D<=0: continue
            W=1<<(k+j); num=8*(W*(2*D+max(r-1,0)*S)-D)
            if (1<<b)*D*D>num*num: return True
    return False

assert 13**4<64**3
assert 2**256>(8*(12*256+13))**4
assert 2*(12*256+13)**4>(12*256+25)**4
for b in range(25,256): assert covered(b), b
print('PASS: 231 whole bit intervals and large-bit analytic constants')
