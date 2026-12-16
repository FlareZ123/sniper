from math import gcd,isqrt
from collections import Counter

# X=2h, b=h. Every feasible profile must satisfy m*J=64*P(h),
# where 1<=m<7200 and J=(s-1)e-s, d=d0*n, e=e0*n.
def run(lo=36, hi=3749):
    c=Counter(); roots=[]
    for h in range(lo,hi+1):
        u,q=2*h-3,h+1; g=gcd(u,q); d0,e0=u//g,q//g
        A=2*d0*e0; B=(4-2*h)*e0-2*d0-e0; C=2*h-4
        P=64*(h-2)*(h+1)*(h*h-4*h+5)*(2*h*h-5*h-2)
        for m in range(1,7200):
            if P%m: continue
            c['divisible']+=1
            J=P//m
            disc=B*B-4*A*(C-J)
            if disc<0: continue
            r=isqrt(disc)
            if r*r!=disc: continue
            for numerator in {-B+r,-B-r}:
                if numerator%(2*A): continue
                n=numerator//(2*A)
                if n<=0: continue
                assert A*n*n+B*n+C==J
                c['integer_n']+=1; roots.append((h,m,n))
    print('range',lo,hi,'counters',dict(c),'positive integer roots',roots)
    assert not roots
    return roots
if __name__=='__main__': run()
