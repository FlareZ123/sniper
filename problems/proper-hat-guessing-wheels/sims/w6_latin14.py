"""Exact finite diagnostics for Agent 14's W6 rectangle inequality.
No solver dependency; the unrestricted bound is analytic in the manuscript.
"""
from itertools import permutations, product
from random import Random

Q = tuple(range(8))

def table(rng, S, latin):
    if latin:
        # arbitrary row/column Latin family with independent diagonal rules
        perm = list(S)
        rng.shuffle(perm)
        ix = {a: i for i, a in enumerate(perm)}
        k = rng.randrange(2, 7)
        return {(a,b): (perm[(k*ix[a] + (1-k)*ix[b]) % 7] if a != b
                         else rng.choice([c for c in S if c != a]))
                for a,b in product(S, repeat=2)}
    return {(a,b): rng.choice([c for c in S if c not in (a,b)])
            for a,b in product(S, repeat=2)}

def defects(S, g):
    row = sum(max(0, sum(g[a,x] == b for x in S if x != a)-1)
              for a,b in permutations(S, 2))
    col = sum(max(0, sum(g[x,a] == b for x in S if x != a)-1)
              for a,b in permutations(S, 2))
    # Each row/column defect equals the number of missing targets.
    assert row == sum(not any(g[a,x] == b for x in S if x != a)
                      for a,b in permutations(S,2))
    assert col == sum(not any(g[x,a] == b for x in S if x != a)
                      for a,b in permutations(S,2))
    return row, col

def half(S, G, i, a, b):
    # centre i variable x, its two neighbours b, exterior neighbours a
    p, c, q = G[(i-1)%6], G[i], G[(i+1)%6]
    P = {x for x in S if x != b and p[a,x] == b}
    R = {x for x in S if x != b and q[x,a] == b}
    C = {c[b,b]}
    d = int(a in P or a in R)
    u = max(0,len(P-{a})-1) + max(0,len(R-{a})-1)
    L = set(S)-{b}-P-R-C
    assert len(L) <= 5 and len(L)+d+u >= 3
    return L,d,u

def check(Gs):
    # Gs[h] is a list of six legal tables on Q\{h}.
    D = 0
    totals = [0,0]
    B = 0
    for h,G in Gs.items():
        S = tuple(a for a in Q if a != h)
        D += sum(sum(defects(S,g)) for g in G)
    failures = 0
    for i in range(3):
        A=E=F=0
        rects = {}
        for h,G in Gs.items():
            S = tuple(a for a in Q if a != h)
            dr = [defects(S,g) for g in G]
            e = sum(dr[(j-1)%6][0]+dr[(j+1)%6][1] for j in (i,i+3))
            f = sum(dr[(j-1)%6][1]+dr[(j+1)%6][0] for j in (i,i+3))
            H=U=T=Lsum=Rsum=0
            for a,b in permutations(S,2):
                L,d,u=half(S,G,i,a,b)
                R,d2,v=half(S,G,i+3,b,a)
                l,r=len(L),len(R)
                assert 2*(l+r) <= l*r+3+d+d2+3*(u+v)
                H += l*r
                U += u+v
                T += d+d2
                Lsum += l
                Rsum += r
                for x,y in product(L,R):
                    rects.setdefault((a,b,x,y),[]).append(h)
            assert U == e and T <= 28
            assert Lsum+Rsum+f >= 252
            assert H+2*f+3*e >= 350
            A+=H; E+=e; F+=f
        assert A+2*F+3*E >= 2800
        assert A==sum(map(len,rects.values()))
        fcount=sum(len(hs)*(len(hs)-1)//2 for hs in rects.values())
        assert fcount >= A-2744
        assert fcount+2*F+3*E >=56
        if i==0:
            B=sum(len(hs)*(len(hs)-1)//2
                  for (a,b,x,y),hs in rects.items() if x==a and y==b)
        totals[0]+=E; totals[1]+=F; failures+=fcount
    assert totals==[D,D]
    assert failures+5*D >=168
    assert failures >=3*B
    return D,failures,B

def main():
    # Minimal defects are enough in the scalar bound, so all 144 profiles suffice.
    for l,r,d,e in product(range(6),range(6),range(2),range(2)):
        u,v=max(0,3-l-d),max(0,3-r-e)
        assert 2*(l+r) <= l*r+3+d+e+3*(u+v)
    rng=Random(1406)
    count=0
    for mode in range(3):
        for trial in range(20):
            Gs={}
            for h in Q:
                S=tuple(a for a in Q if a!=h)
                G=[table(rng,S,mode!=2) for _ in range(6)]
                if mode==1:
                    for _ in range(1+trial):
                        i=rng.randrange(6)
                        a,b=rng.sample(S,2)
                        G[i][a,b]=rng.choice([x for x in S if x not in (a,b)])
                Gs[h]=G
            D,F,B=check(Gs)
            if mode==0:
                assert D==0 and F>=168
            count+=1
    print(f"PASS: 144 scalar profiles; {count} legal eight-hub families; all splits and defect identities")

if __name__=="__main__":
    main()
