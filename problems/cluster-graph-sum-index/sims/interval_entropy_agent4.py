#!/usr/bin/env python3
"""Exact marginal/decoder checks; entropy numerics are supplementary only."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import log
from random import Random

EDGES = ((0,1),(0,2),(1,2))

def entropy(weights):
    p = [float(v) for v in weights if v]
    return -sum(v*log(v) for v in p)

def push(rows, key):
    out = defaultdict(F)
    for r,p in rows:
        out[key(r)] += p
    return out

def intervals(vals):
    for v in set(vals):
        pos = [i for i,x in enumerate(vals) if x==v]
        assert len(pos)==pos[-1]-pos[0]+1

def log_form(weights):
    """W times H of normalized integer masses, as formal log coefficients."""
    W=sum(weights); out=Counter({W:W})
    for x in weights:
        if x: out[x]-=x
    return out

def check_coverage(z, weights):
    m=len(weights); W=sum(weights)
    # W*g(P)=P_int*log(P_int)-P_int*log(W); the latter cancels in differences.
    def g(a,b):
        mass=sum(weights[a:b+1]); return Counter({mass:mass}) if mass else Counter()
    coeff={}
    for a,b in combinations(range(m),2):
        v=g(a,b); v.subtract(g(a+1,b)); v.subtract(g(a,b-1)); v.update(g(a+1,b-1))
        coeff[a,b]=v
        assert sum(c*log(k) for k,c in v.items())>=-1e-8
    for mask in range(1,8):
        cols=[i for i in range(3) if mask>>i&1]
        sums=defaultdict(int)
        for b,w in enumerate(weights): sums[tuple(z[i][b] for i in cols)]+=w
        expected=log_form(list(sums.values())); actual=Counter()
        for (a,b),v in coeff.items():
            if any(z[i][a]!=z[i][b] for i in cols): actual.update(v)
        expected.subtract(actual)
        assert not any(expected.values()), (z,weights,mask,expected)
    return sum(sum(c*log(k) for k,c in v.items())/W for (a,b),v in coeff.items()
               if all(z[i][a]!=z[i][b] for i in range(3)))

def check_model(data, stats):
    # data maps T to (three Z sequences, positive integer row weights)
    allrows=[]; total=sum(sum(w) for z,w in data.values()); labels=[set() for _ in range(5)]
    for t,(z,w) in data.items():
        assert len(z)==3 and len(w)==len(z[0]) and all(x>0 for x in w)
        for col in z:
            intervals(col); intervals([x-b for b,x in enumerate(col)])
        for b,wt in enumerate(w):
            x=(2*t+b,-2*t+b,*(2*c[b]-b for c in z))
            for i,v in enumerate(x):
                assert v not in labels[i]; labels[i].add(v)
            allrows.append(((t,b,tuple(c[b] for c in z)),F(wt,total)))
    orig={}
    orig[1,2]=push(allrows,lambda r:r[1])
    for i in range(3):
        orig[1,i+3]=push(allrows,lambda r,i=i:r[0]+r[2][i])
        orig[2,i+3]=push(allrows,lambda r,i=i:-r[0]+r[2][i])
    for i,j in EDGES:
        orig[i+3,j+3]=push(allrows,lambda r,i=i,j=j:r[2][i]+r[2][j]-r[1])
    H_U=entropy([p for r,p in allrows]); H_B=entropy(orig[1,2].values())
    H_T=entropy([F(sum(w),total) for z,w in data.values()]); h=H_U-H_T
    co_info=0.; wedges=[[] for _ in range(3)]; tri=[]
    for t,(z,w) in data.items():
        W=sum(w); pt=F(W,total); n=len(w)
        co_info+=float(pt)*check_coverage(z,w)
        for i in range(3):
            groups=defaultdict(list)
            for b in range(n): groups[z[i][b]-b].append(b)
            for v,bs in groups.items():
                q=sum(w[b] for b in bs)
                for b,c in product(bs,repeat=2):
                    # unconditional probability of the two conditional copies
                    p=pt*F(w[b]*w[c],W*q)
                    wedges[i].append(((t,t+v+b,-t+v+c),p))
        groups=defaultdict(int)
        for b,wt in enumerate(w): groups[tuple(c[b] for c in z)]+=wt
        for Q,wt in groups.items():
            supports=[[b for b in range(n) if z[i][b]==Q[i] and z[j][b]==Q[j]] for i,j in EDGES]
            den=[sum(w[b] for b in s) for s in supports]
            for copies in product(*supports):
                p=pt*F(wt,W)
                for e,b in enumerate(copies): p*=F(w[b],den[e])
                K=tuple(Q[i]+Q[j]-b for (i,j),b in zip(EDGES,copies))
                tri.append(((t,Q,K,copies),p))
    for i,rs in enumerate(wedges):
        d=defaultdict(set)
        for (t,a,c),p in rs: d[a,c].add(t)
        assert all(len(s)==1 for s in d.values())
        assert push(rs,lambda r:r[1])==orig[1,i+3]
        assert push(rs,lambda r:r[2])==orig[2,i+3]
        stats['wedge_outcomes']+=len(rs)
    d=defaultdict(set); candidates=defaultdict(list)
    for (t,Q,K,bs),p in tri:
        d[K].add(t); candidates[t,K].append((Q,bs))
    assert all(len(s)==1 for s in d.values())
    for (t,K),cs in candidates.items():
        Qs={Q for Q,bs in cs}
        if len(Qs)>1:
            varying=[i for i in range(3) if len({Q[i] for Q in Qs})>1]
            assert len(varying)==1
            i=varying[0]; j=(i+1)%3; e=EDGES.index(tuple(sorted((i,j))))
            vals={Q[i]-bs[e] for Q,bs in cs}
            assert len(vals)==1
            assert len({bs[e] for Q,bs in cs})==len(Qs)
            stats['ambiguous_triangle_outputs']+=1
    for e,(i,j) in enumerate(EDGES):
        assert push(tri,lambda r,e=e:r[2][e])==orig[i+3,j+3]
    stats['triangle_outcomes']+=len(tri)
    lhs=sum(entropy(d.values()) for d in orig.values())
    assert lhs+1e-8>=4*H_U+H_B-h+co_info,(lhs,H_U,H_B,h,co_info)
    stats['models']+=1; stats['rows']+=len(allrows)

def rand_col(rng,m):
    # Within each segment Z increases by 0 or 1; large jumps separate segments.
    # Doubled X increments by -1 or +1 within a segment, so injectivity is exact.
    n=m+1; z=[]; start=0
    while len(z)<n:
        k=rng.randint(1,n-len(z)); slope=rng.randrange(2)
        z.extend(start+slope*i for i in range(k)); start=z[-1]+m+rng.randint(2,7)
    return z

def rand_model(rng):
    m=rng.randint(1,7); nt=rng.randint(1,5); step=m//2+1
    out={}; used=[set() for _ in range(3)]
    for a in range(nt):
        t=a*step; cols=[]
        for i in range(3):
            base=rand_col(rng,m)
            # Relatively small random translations, but preserve global injectivity.
            for trial in range(1000):
                s=rng.randint(-8*(m+1)*nt,8*(m+1)*nt)
                col=[v+s for v in base]; xs={2*v-b for b,v in enumerate(col)}
                if not used[i]&xs: break
            else: raise AssertionError('no translation')
            used[i].update(xs); cols.append(col)
        out[t]=(cols,[rng.randint(1,11) for _ in range(m+1)])
    return out

def main():
    stats=Counter(); rng=Random(20261205)
    # Mixed Z/W intervals; actual triangle ambiguity through the W3 plateau.
    z=[[0,0,10,11,12],[0,1,20,20,20],[0,0,30,30,30]]
    check_model({0:(z,[1,3,2,7,5]),3:([[v+100 for v in c] for c in z],[5,4,3,2,1])},stats)
    for _ in range(500): check_model(rand_model(rng),stats)
    assert stats['ambiguous_triangle_outputs']>0
    print('PASS',dict(stats))

if __name__=='__main__': main()
