"""Exact necessary-condition enumeration for mutually covered J=2, two-Z.
No bound on prime-power exponents is imposed: see the accompanying proof.
Only Python standard library, no floating point.
"""
from functools import lru_cache
from itertools import product
from math import isqrt


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def val(x, p):
    assert x
    x = abs(x)
    i = 0
    while x % p == 0:
        i += 1
        x //= p
    return i


def digits(values, p):
    """Trace deviations p*values, radial spatial digits at orders p^1,..."""
    a = [0]*(len(values)+1)
    prev = [0]+list(values)
    for i in range(len(values), 0, -1):
        num, den = prev[i]-prev[i-1], p**(i-1)
        if num % den:
            return None
        a[i-1] = a[i] + num//den
    return a[:-1]


def present_coatom(X,T,p):
    opts = [(a,c) for a in range(3) for c in range(3-a)]
    def residue(a,c):
        return tuple(sorted([0]*(2-a-c)+[X%p]*a+[T%p]*c))
    for a0,c0 in opts:
        if a0+c0 == 0:
            continue
        allowed = [(a,c) for a,c in opts if residue(a,c)==residue(a0,c0)]
        vals = {a*X+c*T for a,c in allowed}
        S = 1+max([val(a-b,p) for a in vals for b in vals if a!=b]+[0])
        for tail in product(allowed,repeat=S-1):
            seq = ((a0,c0),)+tail
            if not any(a for a,c in seq):
                continue
            d = digits([a*X+c*T for a,c in seq],p)
            if d is not None:
                yield seq,d


def parameters():
    for r in (5,7):
        for z in (3,r):
            p = 3*r//z
            M,N = 32//z,32//p
            Tmax = 2*N
            Xmax = max(2*M+Tmax, Tmax+3*M if p==3 else 0)
            for X in range(1,Xmax+1):
                mu = 2 if r==5 and X%2==0 else 1
                power = X//mu
                q = next((d for d in range(2,power+1) if power%d==0),0)
                if q in (0,2,3,r) or not prime(q) or power!=q**val(power,q):
                    continue
                h = val(power,q)
                for T in range(-Tmax,Tmax+1):
                    if T==0 or X==T or T%q==0:
                        continue
                    G,D = X-T,3*r*(X-T)
                    if p**val(D,p)>16:
                        continue
                    for k in range(5,abs(G)+1):
                        if k in (3,r,q) or not prime(k) or G%k:
                            continue
                        seqs = [(s,d) for s,d in present_coatom(X,T,p)
                                if max(map(abs,d))<=M]
                        if seqs:
                            yield (r,z,p,q,h,mu,X,T,k,val(G,k)),seqs


def missing_grid(X,T,z,p,k):
    G,D = X-T,z*p*(X-T)
    R = val(D,k)
    vals = {a*X+c*T for a in range(3) for c in range(3-a)}
    S = 1+max([val(a-b,z) for a in vals for b in vals if a!=b]+[0])
    for n in product(range(3),repeat=S):
        if n[0]==0 or (T%z and len(set(n))!=1):
            continue
        sn = digits([T*x for x in n],z)
        if sn is None or any(abs(p*x)>32 for x in sn):
            continue
        cols=[]
        for a in product(*(range(x+1) for x in n)):
            residues={tuple(sorted([0]*(2-x)+[X%z]*y+[T%z]*(x-y)))
                      for x,y in zip(n,a)}
            if len(residues)==1:
                cols.append(a)
        for grid in product(cols,repeat=R):
            if not any(any(a) for a in grid):
                continue
            # k-inverse digits as functions of z lower frequency rank.
            b=[[0]*S for j in range(R+1)]
            ok=True
            for i in range(S):
                seq=[a[i] for a in grid]
                for j in range(R,0,-1):
                    num=D*(seq[j-1]-(seq[j-2] if j>1 else 0))
                    if num%k**j:
                        ok=False
                        break
                    b[j-1][i]=b[j][i]+num//k**j
                if not ok:
                    break
            if not ok:
                continue
            # k spatial 0 digit = k unit value + order-k digit.
            spatial=[[z*p*T*n[i]+b[0][i] for i in range(S)]]+b[:R]
            ds=[]
            for s in spatial:
                if any(x%z for x in s):
                    ok=False
                    break
                d=digits([x//z for x in s],z)
                if d is None or any(abs(x)>16 for x in d):
                    ok=False
                    break
                ds.append(d)
            if ok:
                yield n,grid,sn,ds


@lru_cache(None)
def cube(a,b,c):
    for x,y,z,t in product(range(-8,9),repeat=4):
        if all(-8<=j<=8 for j in
               (a+x+y-t,b+x+z-t,c+y+z-t)):
            return True
    return False


def main():
    rows=list(parameters())
    print("parameter tuples after present-Z coatom:",len(rows))
    out=[]
    for row,seqs in rows:
        r,z,p,q,h,mu,X,T,k,R=row
        grids=list(missing_grid(X,T,z,p,k))
        if grids:
            out.append((row,seqs,grids))
            print("joint-grid candidate",row,"grid count",len(grids))
    print("after missing-Z two-free digit gate:",len(out))
    survivors=[]
    raw=[]
    for row,seqs,grids in out:
        r,z,p,q,h,mu,X,T,k,R=row
        # The Y q-coatom has a single jump at h; first spatial digit
        # is the q-free gap times the A-count, also when h>1.
        for seq,d in seqs:
            for n,a,s,ds in grids:
                for qcount in (1,2):
                    if qcount*3*r*mu>32:
                        continue
                    if not cube(p*s[0],z*d[0],qcount*3*r*mu):
                        continue
                    rec=(row,seq,d,n,a,s,ds,qcount)
                    raw.append(rec)
                    # AA and AC have a diagonal A at the top step.
                    if seq[0][0] and seq[0]!=(1,0) and X*z>32:
                        continue
                    survivors.append(rec)
    print("before diagonal top-step gate:",len(raw),raw)
    print("final survivors:",len(survivors),survivors)
    assert len(rows)==106 and len(out)==12
    assert len(raw)==1 and not survivors
    assert raw[0][0]==(5,5,3,7,1,1,7,-4,11,1)
    assert raw[0][1][0]==(1,1)
    print("PASS: mutually covered two-Z J=2 exclusion")


if __name__=="__main__":
    main()
