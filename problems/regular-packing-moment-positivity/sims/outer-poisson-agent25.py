"""Independent exact Poisson-deadline volume / weighted-gap leading checks."""
from collections import defaultdict
from fractions import Fraction as Q
from math import comb, factorial

def gap_leading(a, b, R):
    C = a+b
    dp = {(a,b): 1}
    out = []
    for r in range(1,R+1):
        nxt = defaultdict(int)
        for (u,v), w in dp.items():
            lost = r*C-u-v
            assert lost >= 0
            for i in range(u+1):
                f = w*comb(lost+i,i)
                for j in range(v+1):
                    nxt[a+u-i+j,b+v-j] += f*comb(j+a-1,a-1)
        dp = nxt
        degree = (r+1)*C-min(u+v for u,v in dp)
        assert degree == r*C-b
        out.append(Q(sum(w for (u,v),w in dp.items() if u+v==(r+1)*C-degree),factorial(degree)))
    return out

def bridge_volume(a,b,r):
    A,B = a*r,b*(r-1)
    f = {(0,0):Q(1)}
    for k in range(1,r+1):
        nxt = defaultdict(Q)
        for (u,v),w in f.items():
            g = {(u,v):1}
            for i in range(u,A+1):
                for j in range(v,B+1):
                    h=g.get((i,j),0)
                    if not h: continue
                    if i>=a*k:
                        nxt[i,j]+=w*Q(h,factorial(i+j-u-v))
                    if i<A and j>=b*min((i+1)//a,r-1):
                        g[i+1,j]=g.get((i+1,j),0)+h
                    if j<B:
                        g[i,j+1]=g.get((i,j+1),0)+h
        f=nxt
    return f[A,B]

def unmarked_production(R):
    d={(0,0):Q(1)}
    out=[]
    for r in range(1,R+1):
        e=defaultdict(Q)
        for (p,q),w in d.items():
            for j in range(1,q+2):
                s=p+q+2-j
                for i in range(s+1):
                    e[i,j]+=w/Q(factorial(s-i))
        d=e
        out.append(2*d[0,1])
    return out

if __name__=='__main__':
    cases=0
    for a in range(1,4):
        for b in range(1,4):
            L=gap_leading(a,b,5)
            for r in range(1,6):
                v=comb(a+b,a)*bridge_volume(a,b,r)
                assert v==L[r-1],(a,b,r,v,L[r-1])
                cases+=1
            print(a,b,','.join(str(z) for z in L),flush=True)
    P=unmarked_production(12)
    assert P==gap_leading(1,1,12)
    print(f'{cases} deadline-volume / gap comparisons; 12 chamber-production comparisons: PASS')
