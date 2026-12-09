"""Exact rank-six coefficient certificate, standard library only."""
from collections import defaultdict
from fractions import Fraction

N, X = 6, 17

def mul(f,g):
    out=defaultdict(int)
    for (i,j),v in f.items():
        for (k,l),w in g.items():
            if i+k<=X:
                out[i+k,j+l]+=v*w
    return {k:v for k,v in out.items() if v}

def add(out,f,sign=1):
    for k,v in f.items():
        out[k]=out.get(k,0)+sign*v

F=[{(0,0):1}]
for n in range(1,2*N-1):
    out={}
    for (j,h),v in F[-1].items():
        p={(0,h):v}
        for d in range(j+1):
            if d:
                p=mul(p,{(0,0):j-d+1,(0,1):1})
            add(out,{(j-d+1,k):w for (_,k),w in p.items()})
    F.append(out)

# Expand rows by subset DP, inserting a column with the sign determined
# by the number of earlier columns greater than it.
D={0:{(0,0):1}}
for i in range(N):
    new={}
    for mask,f in D.items():
        for j in range(N):
            if mask>>j&1: continue
            sign=(-1)**((mask>>(j+1)).bit_count())
            add(new.setdefault(mask|(1<<j),{}),mul(f,F[i+j]),sign)
    D=new
co={k:v for (i,k),v in D[(1<<N)-1].items() if i==X and v}
# P(c) in -2c P(c), ascending powers.
P=[-300960,-388728,-471648,-295914,-85244,-11825,-503,151,43,4]
assert co=={j+1:-2*v for j,v in enumerate(P)}
def val(p,t):
    s=0
    for v in reversed(p):s=s*t+v
    return s
assert val(P,Fraction(7188,1000))<0<val(P,Fraction(7189,1000))
assert val(P,1)<0
print('PASS: rank-six x^17 coefficient = -2c P(c), unique positive root in (7.188, 7.189)')
