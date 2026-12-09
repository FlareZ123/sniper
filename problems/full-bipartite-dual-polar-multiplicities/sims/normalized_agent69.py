"""Exact rational checks of all-rank affine-pencil formulas (finite diagnostics).
No numerical eigensolver. The literal F2 symplectic graph constructor is
adapted from Agent11's check.py, with integer scaled random-walk moments.
"""
from collections import defaultdict
from fractions import Fraction as Q
from math import lcm, prod


def gb(q, n, k):
    if k < 0 or k > n:
        return 0
    return prod(q**(n-i)-1 for i in range(k)) // prod(q**(i+1)-1 for i in range(k))


def fs(D, q, E):
    f = [1, E-1]
    for t in range(1, D):
        f.append((E-1)*q**t*f[-1]+E*q**(t-1)*(q**t-1)*f[-2])
    return f


def square(M, q, C, H, a, b):
    return Q(M*(q**b-q**a)**2, q**(a+b)*(C-H*q**a)*(C-H*q**b))


def mul(p, v):
    out = [Q(0)]*(len(p)+len(v)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(v):
            out[i+j] += a*b
    return out


def block_poly(D, q, E, C, H, r, s):
    M = E*q**D
    alpha = E*q**(D-s)
    prev, p = [Q(1)], [Q(0), Q(1)]
    for i in range(r, s):
        h = Q((M-alpha*q**i)*(q**(i+1-r)-1), (C-H*q**i)*(C-H*q**(i+1)))
        new = [Q(0)]+p
        for k, x in enumerate(prev):
            new[k] -= h*x
        prev, p = p, new
    return p


def block_expected(D, q, E, C, H, r, s):
    out = [Q(1)]
    for a in range(r, (r+s+1)//2):
        b = r+s-a
        out = mul(out, [-square(E*q**D,q,C,H,a,b), 0, 1])
    if (s-r)%2 == 0:
        out = [Q(0)]+out
    return out


def pairs(D, q, E):
    f = fs(D,q,E)
    return {(a,b):gb(q,D,a+b-D)*f[a+b-D]*gb(q,2*D-a-b,D-max(a,b))
            for a in range(D+1) for b in range(D+1) if a+b>=D}


def symp_graph(D):
    half=(1<<D)-1
    def spair(a,b):
        return (((a&half)&(b>>D)).bit_count()+((b&half)&(a>>D)).bit_count())&1
    spaces={1}
    for r in range(D):
        nxt=set()
        for S in spaces:
            vs=[v for v in range(1<<2*D) if S>>v&1]
            for w in range(1,1<<2*D):
                if S>>w&1 or any(spair(v,w) for v in vs):continue
                T=S
                for v in vs:T|=1<<(v^w)
                nxt.add(T)
        spaces=nxt
    X=sorted(spaces); base=sum(1<<v for v in range(1<<D))
    layers=[D-((S&base).bit_count().bit_length()-1) for S in X]
    nbr=[[] for _ in X]
    for i in range(len(X)):
        for j in range(i):
            if abs(layers[i]-layers[j])==1 and (X[i]&X[j]).bit_count()==1<<(D-1):
                nbr[i].append(j); nbr[j].append(i)
    return layers,nbr


def literal(D):
    ls,nbr=symp_graph(D); N=len(nbr); M=2**(D+1); C=M-1; H=1
    degrees=[len(row) for row in nbr]
    assert degrees==[C-2**i for i in ls]
    scale=lcm(*degrees); step=[scale//d for d in degrees]
    pred=defaultdict(int)
    for (a,b),m in pairs(D,2,2).items():
        pred[square(M,2,C,H,a,b)*scale**2]+=m
    assert sum(pred.values())==N
    # P = (scale * degree^{-1} A)^k, exact integer arithmetic.
    P=[{i:1} for i in range(N)]
    for k in range(2*len(pred)-1):
        trace=sum(row.get(i,0) for i,row in enumerate(P))
        want=0 if k%2 else sum(m*v**(k//2) for v,m in pred.items())
        assert trace==want,(D,k,trace,want)
        if k+1<2*len(pred)-1:
            nxt=[]
            for row in P:
                R=defaultdict(int)
                for j,v in row.items():
                    for h in nbr[j]:R[h]+=v*step[j]
                nxt.append(R)
            P=nxt
    return N,2*len(pred)-1


def main():
    count=0; group=0; classes=0
    for D in range(1,10):
        for q,E in [(2,1),(2,2),(2,4),(2,8),(3,3),(3,9),(4,2),(4,8),(5,5),(9,3),(9,27),(7,13),(8,5)]:
            M=E*q**D
            for C,H in [(M-1,E-1),(q-1,0),(1,-2),(q**D+7,1)]:
                for r in range(D+1):
                    for s in range(r,D+1):
                        assert block_poly(D,q,E,C,H,r,s)==block_expected(D,q,E,C,H,r,s),(D,q,E,C,H,r,s)
                        count+=1
            F=fs(D,q,E); P=pairs(D,q,E)
            assert sum(P.values())==prod(1+E*q**i for i in range(D))
            for a,b in P:
                t=a+b-D
                want=sum(gb(q,D,t)*F[t]*(gb(q,D-t,D-s)-gb(q,D-t,D-s-1))
                         for s in range(max(a,b),D+1))
                assert want==P[a,b]
            # Original adjacency recovered exactly on grouping paired ranks by gap.
            for l in range(2*D+1):
                k=min(l,2*D-l)
                assert sum(m for (a,b),m in P.items() if b-a==D-l)==sum(
                    gb(q,D,t)*F[t]*gb(q,D-t,(k-t)//2) for t in range(k%2,k+1,2))
            group+=1
            if E>1 and (q,E) not in [(7,13),(8,5)]:
                v={(a,b):square(M,q,M-1,E-1,a,b) for a,b in P if a<b}
                assert len(set(v.values()))==len(v)==(D+1)**2//4
                assert v[0,D]==1
                if D>=2:
                    assert max(w for ab,w in v.items() if ab!=(0,D))==v[1,D]
                    assert v[1,D]==Q(E*(q**D-q)**2,q*(q**D-1)*(E*(q**D-q)+q-1))<Q(1,q)
                classes+=1
    print('Exact affine-weight block characteristic polynomials:',count)
    print('Exact paired-rank multiplicity/recovery tables:',group)
    print('Exact classical noncollision/gap tables:',classes)
    for D in range(1,4):print('Literal binary symplectic',D,*literal(D))
    print('PASS')

if __name__=='__main__':main()
