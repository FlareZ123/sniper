"""Independent finite checks for the KW76 manuscript; Python 3 standard library."""
from itertools import combinations
from math import gcd
from random import Random

def orders(gens, limit):
    a = [-1] * (limit + 1)
    a[0] = 0
    for s in range(1, limit + 1):
        best = max((a[s-g] for g in gens if g <= s), default=-1)
        if best >= 0:
            a[s] = best + 1
    return a

def verify(p,q,x,y):
    h = [p*q-a*p-b*q for a,b in zip(x,y)]
    G = [p,q]+h
    if len(set(G)) != len(G) or min(G) != p:
        return False
    if any(orders([v for v in G if v != g],g)[g] >= 0 for g in G):
        return False
    m = len(h)
    B = [0]+[p-z for z in y]+[p]
    X = [0]+list(x)
    E = [0]+[1]*m
    D = [X[i]+E[i]-B[i] for i in range(m+1)]
    lim = (2*p+2)*max(G)
    O = orders(G,lim)
    ip = pow(q,-1,p)
    for s,actual in enumerate(O):
        r = (s*ip)%p
        c = (s-r*q)//p
        allowed = [D[i] for i in range(m+1) if B[i]<=r and X[i]+c>=0]
        expected = r+c+max(allowed) if allowed else -1
        assert actual == expected, (p,q,x,y,s,actual,expected)
    H = [0]*(p+2)
    tors = 0
    F = []
    for r in range(p):
        k=max(i for i in range(m+1) if B[i]<=r)
        rec=[k]
        for i in range(k-1,-1,-1):
            if D[i]>D[rec[-1]]:rec.append(i)
        for j,i in enumerate(rec):
            start=r-B[i]+E[i]
            if j+1<len(rec):
                length=X[i]-X[rec[j+1]]
                tors+=length
                end=start+length
            else:
                F.append(start)
                end=len(H)
            for n in range(start,min(end,len(H))):H[n]+=1
    counts=[0]*len(H)
    for n in O:
        if 0<=n<len(H):counts[n]+=1
    assert H==counts and H==sorted(H)
    assert H[-1]==p and max(F)==H.index(p)
    T=0
    for s,n in enumerate(O):
        if 0<=n<p:
            assert s+p*p<=lim
            T+=any(O[s+a*p]>n+a for a in range(1,p+1))
    assert T==tors
    # The injection is checked against independent orders, not just H.
    for n in range(p):
        losses=[s for s,v in enumerate(O[:lim-p+1]) if v==n and O[s+p]>n+1]
        targets=set()
        for s in losses:
            r=(s*ip)%p;c=(s-r*q)//p
            j=X.index(-c-1)
            prev=max(D[i] for i in range(j+1,m+1) if B[i]<=r)
            rp=r-(D[j]-prev)
            dest=rp*q-X[j]*p
            assert O[dest]==n+1 and (dest<p or O[dest-p]!=n)
            assert dest not in targets
            targets.add(dest)
    # Artinian monomial specialization independently matches Apéry weights.
    if q%2:
        base,W,A0=p,q,p-y[0]
        As=[a-b for a,b in zip(y,y[1:])]+[y[-1]]
        hg=h
    else:
        base,W,A0,As=q,p,q-x[-1],[x[0]]+[b-a for a,b in zip(x,x[1:])]
        hg=h
    expected=set(range(0,A0*W,W))
    for gi,a in zip(hg,As):expected.update(gi+j*W for j in range(a))
    actual={s for s in range(lim+1) if O[s]>=0 and (s<base or O[s-base]<0)}
    assert actual==expected and len(actual)==base
    return True

if __name__=='__main__':
    n=0
    for p in range(3,10):
        for q in range(p+1,p+8):
            if gcd(p,q)!=1:continue
            for m in range(1,p//2+1):
                for x in combinations(range(1,q//2+1),m):
                    for y in combinations(range(1,p//2+1),m):
                        n+=verify(p,q,x,y[::-1])
    print('exhaustive rectangle instances:',n)
    rng=Random(7612026);count=0
    for _ in range(150):
        p=rng.randrange(3,36);q=rng.randrange(p+1,3*p+8)
        if gcd(p,q)!=1:continue
        m=rng.randrange(1,p//2+1)
        x=sorted(rng.sample(range(1,q//2+1),m))
        y=sorted(rng.sample(range(1,p//2+1),m),reverse=True)
        count+=verify(p,q,x,y)
    print('random rectangle instances:',count)
    assert verify(6,7,[1],[3])
    assert verify(5,8,[4],[1])
    assert verify(7,9,[4],[3])
    print('all independent DP, torsion, loss-injection and Apéry checks passed')
