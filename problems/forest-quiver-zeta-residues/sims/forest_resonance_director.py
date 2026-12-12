"""Independent connected-level-ideal DP diagnostic for the resonant pole.
Stdlib only; no reliance on a symbolic rational-function package.
"""
from functools import lru_cache
from random import Random
from math import isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def factors(n):
    return [d for d in range(2, n + 1) if n % d == 0 and prime(d)]


def field_root(k):
    c = 1
    while not prime(c*k+1):
        c += 1
    p = c*k+1
    for a in range(2, p):
        x = pow(a, c, p)
        if all(pow(x, k//d, p) != 1 for d in factors(k)):
            return p, x
    raise AssertionError('no primitive root')


def check(weights, edges, b):
    N = len(weights); full = (1 << N)-1
    M = sum(weights); w = weights[-1]; K = M+w
    p, x = field_root(K)
    adj = [0]*N; preds = [0]*N; E = weights[:]
    for i in range(N):
        E[i] += M
    for u,v in edges:
        adj[u] |= 1<<v; adj[v] |= 1<<u; preds[v] |= 1<<u
        E[u] -= M
    @lru_cache(None)
    def exp(I):
        if not I: return 0
        a = I & -I
        return E[a.bit_length()-1] + exp(I^a)
    @lru_cache(None)
    def components(I):
        rest = I; out = []
        while rest:
            S = rest & -rest; front = S
            while front:
                a = front & -front; front ^= a
                new = adj[a.bit_length()-1] & rest & ~S
                S |= new; front |= new
            out.append(S); rest ^= S
        return tuple(out)
    ideals = {I for I in range(1<<N)
              if all(not (I>>v&1) or not (preds[v]&~I) for v in range(N))}
    singular = {I for I in ideals-{0,full} if len(components(I)) == 1 and exp(I)%K==0}
    light = sum(1<<v for v in range(N-b-3, N-b))
    maxes = sum(1<<v for v in range(N-b,N))
    expected = set()
    J = maxes
    while True:
        expected.add(full ^ light ^ J)
        if J == 0: break
        J = (J-1)&maxes
    assert singular == expected
    @lru_cache(None)
    def leading(I):
        # Formal order and coefficient, including possible coefficient zero.
        order, coeff = 0,1
        J=(I-1)&I
        while J:
            if J in ideals:
                d,c=0,1
                for C in components(J):
                    D,A=leading(C); d+=D; c=c*A%p
                    if C in singular:
                        j=-exp(C)//K
                        assert j>0 and j<p
                        d+=1; c=c*pow(j,-1,p)%p
                    else:
                        z=pow(x,-exp(C),p)
                        assert z!=1
                        c=c*z*pow(1-z,-1,p)%p
                if d>order: order,coeff=d,c
                elif d==order: coeff=(coeff+c)%p
            J=(J-1)&I
        return order,coeff
    order,coeff = leading(full)
    assert order==b+1
    result=(1-pow(x,-2*M,p))*pow(b+1,-1,p)%p
    Jall=full^light^maxes
    for u,v in edges:
        if not (Jall>>u&1 and Jall>>v&1): continue
        S=1<<u; front=S
        while front:
            a=front&-front; front^=a
            new=adj[a.bit_length()-1]&Jall&~S&~(1<<v)
            S|=new; front|=new
        result=result*pow(1-pow(x,-exp(S),p),-1,p)%p
    for v in range(N-b-3,N-b):
        result=result*pow(1-pow(x,-E[v],p),-1,p)%p
    assert coeff==result and coeff!=0, (weights,edges,b,p,coeff,result)
    return len(singular)


def main():
    rng=Random(20261212); count=0; sing=0
    for b in range(1,6):
        for trial in range(24):
            k=rng.randrange(1,5); w=rng.randrange(3,14)
            a=rng.randrange(1,w-1); c=rng.randrange(1,w-a)
            weights=[rng.randrange(1,12) for _ in range(k)]+[a,c,w-a-c]+[w]*b
            edges=[(i,i+1) if rng.randrange(2) else (i+1,i) for i in range(k-1)]
            parents=[0,k-1]+[rng.randrange(k) for _ in range(b+1)]
            rng.shuffle(parents)
            edges += [(u,k+i) for i,u in enumerate(parents)]
            sing+=check(weights,edges,b); count+=1
    print(f'PASS {count} weighted oriented trees, {sing} exact singular-ideal classifications; leading coefficients matched, multiplicities 2..6')

if __name__=='__main__': main()
