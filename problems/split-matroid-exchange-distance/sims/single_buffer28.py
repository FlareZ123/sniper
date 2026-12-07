"""One-buffer quotient of the six-row obstruction. Proof of reduction is in manuscript.
Moving labels 0..5 plus unique buffer label 6, from home row 0, colour 1.
Every other private filler is fixed. Each nonhome row forbids its own tight colour;
home allows at most one colour-1 active label. Active row sizes 4 at home, 3 elsewhere.
"""
from itertools import combinations

def col(a): return a%3 if a<6 else 1

def valid_row(i,b):
    return b.bit_count()==(4 if i==0 else 3) and sum((b>>a)&1 for a in range(7) if col(a)==(i+1)%3)<=(1 if i==0 else 0)

def endpoints(target=False):
    out=[]
    for i in range(6):
        b=(1<<i)|(1<<((i+2)%6))|(1<<((i+3)%6))
        if target: b=(b^(1<<i))|(1<<((i-1)%6))
        if i==0:b|=64
        assert valid_row(i,b);out.append(b)
    return tuple(out)

def neigh(x):
    for i,j in combinations(range(6),2):
        for a in range(7):
            if not (x[i]>>a&1) or x[j]>>a&1:continue
            for b in range(7):
                if not (x[j]>>b&1) or x[i]>>b&1:continue
                f=(1<<a)|(1<<b);p=x[i]^f;q=x[j]^f
                if valid_row(i,p) and valid_row(j,q):
                    y=list(x);y[i]=p;y[j]=q;yield tuple(y)

def ball(x):
    s={x};f={x};sizes=[1]
    for i in range(3):
        f={y for z in f for y in neigh(z)}-s;s.update(f);sizes.append(len(s))
    return s,sizes
if __name__=='__main__':
    A,ac=ball(endpoints());B,bc=ball(endpoints(True));print(ac,bc,len(A&B));assert not A&B
