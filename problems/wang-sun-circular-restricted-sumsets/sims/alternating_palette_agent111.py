"""Exact diagnostics for the alternating 2/3-list proof; no external dependencies."""
from itertools import combinations, product
from random import Random

def mul(M, N):
    a,b,c,d=M; e,f,g,h=N
    return a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h

def trace(ds):
    P=(1,0,0,1)
    for d in ds: P=mul(P,(d,-1,d*(d-1),-d))
    return P[0]+P[3]

def check_moments():
    count=0
    for m in range(2,31,4):
        s=(-4)**((m-2)//4); ds=[1,2]*m
        for i,j in product(range(2*m), repeat=2):
            e=ds.copy(); e[i]-=1; e[j]+=1
            actual=trace(e)
            if i%2: expected=0 if j%2 else 4*s
            elif not j%2: expected=0 if i==j else -4*s
            else: expected=(-6 if ((j//2-i//2)%m)%4 in (0,1) else -2)*s
            assert actual==expected,(m,i,j,actual,expected)
            count+=1
        for i in range(m):
            H=lambda k:{(k+r)%m for r in range(m) if r%4 in (0,1)}
            assert H(i)|H(i+2)==set(range(m))
            assert H(i)&H(i+2)=={i,(i+1)%m}
    return count

def check_rows():
    subsets=[set(c) for r in range(1,5) for c in combinations(range(-2,3),r)]
    count=0
    for X,Y in product(subsets,repeat=2):
        for u,v in permutations_nonzero():
            B=X|Y; C=Y|{x+u for x in X}|{x+v for x in X}
            assert len(B)+len(C)>=len(X)+len(Y)+2
            count+=1
    for u,v in permutations_nonzero():
        for w in range(-6,7):
            if w not in (0,v):
                Z={0,u,v,w,w+u-v}
                if len(Z)==3: assert w==u and v==2*u
            if w not in (0,-v):
                Z={0,u-v,-v,w}
                if len(Z)==3: assert w==u-v
    return count

def permutations_nonzero():
    return [(u,v) for u,v in product(range(-4,5),repeat=2) if u and v and u!=v]

def reserved(P,Q):
    A=set(P)|set(Q)
    return [[A-(set(P)-{x})-{y} for y in Q] for x in P]

def smul(A,B):
    return [[{x+y for k in range(2) for x in A[i][k] for y in B[k][j]}
             for j in range(2)] for i in range(2)]

def palette_sums(P):
    M=[[{0},set()],[set(),{0}]]
    for i,p in enumerate(P):
        q=P[(i+1)%len(P)]
        M=smul(M,reserved(p,p)); M=smul(M,reserved(p,q))
    return M[0][0]|M[1][1]

def direct(P):
    lists=[]
    for i,p in enumerate(P): lists.extend([p,tuple(set(p)|set(P[(i+1)%len(P)]))])
    total=set()
    for first in lists[0]:
        D={first:{first}}
        for A in lists[1:]:
            D={a:{a+s for b,S in D.items() if b!=a for s in S} for a in A}
        total|={s for b,S in D.items() if b!=first for s in S}
    return total

def check_palettes():
    count=0; pairs=list(combinations(range(4),2))
    for m in (2,4,6):
        for P in product(pairs,repeat=m):
            if not all(len(set(P[i])&set(P[(i+1)%m]))==1 for i in range(m)): continue
            C=palette_sums(P); assert C==direct(P) and len(C)>=m+1
            count+=1
    rng=Random(111)
    for m in (10,14,18,30):
        for _ in range(100):
            P=[tuple(sorted(rng.sample(range(8),2)))]
            for i in range(1,m):
                a=rng.choice(P[-1]); b=rng.choice([z for z in range(8) if z not in P[-1]])
                P.append(tuple(sorted((a,b))))
            if len(set(P[0])&set(P[-1]))!=1: continue
            C=palette_sums(P); assert C==direct(P) and len(C)>=m+1
            count+=1
    return count

if __name__=='__main__':
    print('moment entries:',check_moments())
    print('row growth checks:',check_rows())
    print('palette cycles:',check_palettes())
    print('PASS: exact diagnostics')
