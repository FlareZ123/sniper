"""Two new C6-characters on the unramified quadratic extension of Q2.
Ring (Z/4)[a]/(a^2+a+1), with binary digits interleaved by coefficient.
No dependencies beyond construct_small.py and Python standard library.
"""
from construct_small import canon
from itertools import product

def coeff(x):return (x%2+2*(x//4%2), x//2%2+2*(x//8%2))
def enc(a,b):
    a%=4;b%=4
    return a%2+2*(b%2)+4*(a//2)+8*(b//2)
def add(x,y):
    a,b=coeff(x);c,d=coeff(y);return enc(a+c,b+d)
def mul(x,y):
    a,b=coeff(x);c,d=coeff(y);return enc(a*c-b*d,a*d+b*c-b*d)
def witness(a,gens):
    U={i for i in range(16) if i%4};D={1:0};stack=[1]
    while stack:
        x=stack.pop()
        for g,c in gens:
            y=mul(x,g);b=(D[x]+c)%6
            if y in D:assert D[y]==b
            else:D[y]=b;stack.append(y)
    assert set(D)==U
    assert all(D[mul(x,y)]==(D[x]+D[y])%6 for x,y in product(U,repeat=2))
    e=D[enc(-1,0)];G={(a*v+b)%6 for v in range(6) for b in D.values()}
    R={(b,0) for b in G}|{(e,c) for c in G}
    for x,b in D.items():
        R.add(((a+b)%6,D[add(1,4*(x%4))]))
        y=add(x,1)
        if not y:continue
        if y%4:R.add((b,D[y]))
        else:
            for z in range(4):R.add((b,(a+D[y//4+4*z])%6))
    R|={((-b)%6,(c-b)%6) for b,c in R}
    return canon((e,R))
SPECS=[(1,[(2,0),(3,3),(6,0)]),(0,[(2,2),(3,1),(6,2)])]
TARGETS={(3,(27,11,37,127,25,37)),(3,(27,47,55,127,61,55))}
if __name__=='__main__':
    V={witness(a,g) for a,g in SPECS};assert V==TARGETS
    print('Two new explicit types:',sorted(V))
