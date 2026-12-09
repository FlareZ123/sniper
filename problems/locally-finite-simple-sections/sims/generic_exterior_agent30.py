"""Exact prime-field diagnostic for generic marked generation, not a proof.
Run: python3 generic_exterior_agent30.py
"""
from itertools import product
from random import Random


def check(n, q, s, inputs):
    m = 1 << n
    def C(j, u):
        bit = 1 << j
        out = [0]*m
        for mask in range(m):
            if mask & bit:
                out[mask ^ bit] = ((-1)**((mask & (bit-1)).bit_count()) * u[mask]) % q
        return out
    def D(j, u):
        return [(s*a-u[0]*b)%q for a,b in zip(C(j,u), inputs[j])]
    basis = {}
    queue = []
    def insert(u):
        u = [a%q for a in u]
        for k in sorted(basis):
            if u[k]:
                c = u[k]
                u = [(a-c*b)%q for a,b in zip(u,basis[k])]
        if any(u):
            k = next(i for i,a in enumerate(u) if a)
            inv = pow(u[k],-1,q)
            u = [(inv*a)%q for a in u]
            basis[k]=u
            queue.append(u)
    for i in range(n):
        for j in range(n):
            ui,uj=inputs[i],inputs[j]
            insert([a+s*b-uj[0]*c-s*ui[0]*d for a,b,c,d in zip(C(j,ui),C(i,uj),ui,uj)])
    for u in queue:
        for j in range(n):
            insert(D(j,u))
    kdim=len(basis)
    if kdim==0:
        a=[u[0] for u in inputs]; b=[u[-1] for u in inputs]
        assert all((a[j]*b[i]+s*a[i]*b[j])%q==0 for i in range(n) for j in range(n))
        return 0
    k0=next(u for u in queue if u[0])
    ratios=[k0[1<<i]*pow(k0[0],-1,q)%q for i in range(n)]
    good=[i for i in range(n) if any((u[1<<i]-ratios[i]*u[0])%q for u in queue)]
    if not good:
        assert kdim==1
    elif len(good)==n and any(u[-1] for u in inputs):
        assert kdim==m
    for j in good:
        for mask in range(m):
            if any(mask & (1<<i) for i in range(n) if i not in good):
                continue
            u=inputs[j]
            for i in good:
                if mask & (1<<i): u=C(i,u)
            for i in range(n):
                if i not in good:
                    assert (u[1<<i]-ratios[i]*u[0])%q==0
    return kdim


def main():
    rng=Random(3004071)
    for n,q,trials in [(2,2,None),(2,3,None),(3,2,2000),(3,3,2000),(4,2,1000),(5,2,300)]:
        for s in (1,-1):
            m=1<<n
            seq=product(range(q),repeat=n*m) if trials is None else (tuple(rng.randrange(q) for _ in range(n*m)) for _ in range(trials))
            full=total=0
            for flat in seq:
                inputs=[flat[i*m:(i+1)*m] for i in range(n)]
                full+=check(n,q,s,inputs)==m
                total+=1
            print(f'n={n} q={q} sign={s:+d}: full {full}/{total}',flush=True)
    print('PASS: all exact generation and exceptional-stratum assertions')


if __name__=='__main__': main()
