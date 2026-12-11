"""Independent exact marked-cycle joint-law checker; Python stdlib only.

Checks the shifted two-endpoint kernel at integer and nonintegral parameters,
then the complete joint PGF against direct products of carrier cycles.
"""
from fractions import Fraction as F
from math import factorial, comb, prod
from itertools import permutations, combinations, product
from functools import lru_cache


def rising(x, n):
    return prod((x+j for j in range(n)), start=F(1))


def falling(x, n):
    return prod((x-j for j in range(n)), start=F(1))


@lru_cache(None)
def kernel_direct(m, p, q, v):
    if p+q > m:
        return F(0)
    M = m-p-q
    return (-1)**q * sum(
        falling(p+j, p) * falling(q+M-j, q) *
        rising(v+p, j) * falling(v-q, M-j)
        for j in range(M+1)) / factorial(m+1)


@lru_cache(None)
def kernel_short(m, p, q, v):
    assert m >= 1
    if p+q > m:
        return F(0)
    M = m-p-q
    alpha, beta = v+p, v-q
    cs = [F(1)]
    factors = [(1,p-r) for r in range(p)] + [(-1,q+M-r) for r in range(q)]
    for u,c in factors:
        ds = [F(0)]*(len(cs)+1)
        for i,z in enumerate(cs):
            ds[i] += z*(c-u*(alpha+i))
            ds[i+1] += u*z
        cs = ds
    def Q(j):
        return sum(z*rising(alpha+j,i)/(m+i) for i,z in enumerate(cs))
    return (-1)**q*(Q(M+1)*rising(alpha,M+1)-Q(0)*falling(beta,M+1))/factorial(m+1)


def addprod(out, a, b, weight):
    for (p,q),x in a.items():
        for (r,s),y in b.items():
            key = p+r,q+s
            out[key] = out.get(key,F(0))+weight*x*y


def build_H(blocks):
    s = len(blocks)
    H = {}
    for mask in range(1,1<<s):
        i,a,c = (sum(blocks[j][t] for j in range(s) if (mask>>j)&1) for t in range(3))
        K = i+a+c
        values = [falling(l,i)*rising(l,a)*rising(l,c)/l for l in range(1,K+1)]
        poly = {}
        for h in range(K):
            d = values[0]
            poly[h+1,0] = d
            poly[0,h+1] = -d
            values = [b-a for a,b in zip(values,values[1:])]
        H[mask] = poly
    return H


@lru_cache(None)
def joint(m, blocks, strong, v):
    H = build_H(blocks)
    s = len(blocks)
    B = {0:{(0,0):F(1)}}
    for mask in range(1,1<<s):
        low = mask & -mask
        out = {}
        if strong:
            addprod(out,H[low],B[mask^low],v)
        else:
            E = mask
            while E:
                if E & low:
                    addprod(out,H[E],B[mask^E],v)
                E = (E-1)&mask
        B[mask] = out
    i,a,c = map(sum,zip(*blocks)) if blocks else (0,0,0)
    D = falling(m,i)*rising(m,a)*rising(m,c)
    return m*sum(coef*kernel_short(m,p,q,v) for (p,q),coef in B[(1<<s)-1].items() if coef)/D


def cycles(carrier, N):
    for rest in permutations(carrier[1:]):
        word = (carrier[0],)+rest
        perm = list(range(N))
        for x,y in zip(word,word[1:]+word[:1]):
            perm[x]=y
        yield perm


def orbit_labels(p):
    lab=[-1]*len(p); k=0
    for x in range(len(p)):
        if lab[x]>=0: continue
        y=x
        while lab[y]<0:
            lab[y]=k; y=p[y]
        k+=1
    return tuple(lab),k


def partitions(seq):
    if not seq:
        yield ()
        return
    x,*rest=seq
    for P in partitions(rest):
        yield ((x,),)+P
        for k in range(len(P)):
            yield P[:k]+((x,)+P[k],)+P[k+1:]


def brute_cases():
    count=0
    for m in range(1,5):
        for a in range(4):
            for c in range(4):
                N=m+a+c
                if m+a>5 or m+c>5 or N>7:
                    continue
                I=tuple(range(m)); A=tuple(range(m,m+a)); C=tuple(range(m+a,N))
                outcomes={}
                for sigma in cycles(I+A,N):
                    for tau in cycles(I+C,N):
                        l,k=orbit_labels([sigma[tau[x]] for x in range(N)])
                        outcomes[l,k]=outcomes.get((l,k),0)+1
                norm=factorial(m+a-1)*factorial(m+c-1)
                seen=set()
                for i0 in range(m+1):
                    for a0 in range(a+1):
                        for c0 in range(c+1):
                            marks=I[:i0]+A[:a0]+C[:c0]
                            for P in partitions(marks):
                                blocks=tuple(sorted((sum(x in I for x in B),sum(x in A for x in B),sum(x in C for x in B)) for B in P))
                                if blocks in seen: continue
                                seen.add(blocks)
                                for strong in [False,True]:
                                    weights=[0]*(N+1)
                                    for (l,k),mult in outcomes.items():
                                        if any(len({l[x] for x in B})!=1 for B in P): continue
                                        if strong and len({l[B[0]] for B in P})!=len(P): continue
                                        weights[k]+=mult
                                    # Enough distinct rational evaluation points to prove equality of the
                                    # two degree<=m polynomials on each finite carrier case.
                                    for v in [F(-2),F(-1),F(0),F(1),F(2),F(1,2),F(3,2)][:m+1]:
                                        direct=sum(w*v**j for j,w in enumerate(weights))/norm
                                        assert joint(m,blocks,strong,v)==direct,(m,a,c,blocks,strong,v,joint(m,blocks,strong,v),direct)
                                        count+=1
    return count


if __name__=='__main__':
    n=0
    for m in range(1,21):
        for p in range(min(m,6)+1):
            for q in range(min(m-p,6)+1):
                for v in [F(-3),F(-1),F(0),F(1),F(2),F(1,2),F(3,2),F(-2,3)]:
                    assert kernel_direct(m,p,q,v)==kernel_short(m,p,q,v),(m,p,q,v)
                    n+=1
    print('shifted kernel exact evaluations:',n,flush=True)
    print('complete joint PGF evaluations against direct products:',brute_cases(),flush=True)
