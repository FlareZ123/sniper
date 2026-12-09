#!/usr/bin/env python3
"""Independent exact integer/rational reproduction of Agent17's exterior audit.
No imports from the author checkers. The executed connector replay used BigInt;
this standard-library transcription uses the same identities.
"""
import gzip
import json
from pathlib import Path
from fractions import Fraction as Q
from functools import lru_cache
from collections import Counter, defaultdict
from itertools import product, permutations, combinations
from math import lcm, factorial

ROOT=Path(__file__).resolve().parents[1]
@lru_cache(None)
def canon(w):
    return min(u[k:]+u[:k] for u in (w,w[::-1]) for k in range(6))
w3=list(product(range(3),repeat=3))
w6=list(product(range(3),repeat=6))
sizes=Counter(map(canon,w6))
classes=sorted(sizes)
assert len(classes)==92 and sum(sizes.values())==729
ci={w:i for i,w in enumerate(classes)}
cm=[[ci[canon(u[::-1]+v)] for v in w3] for u in w3]
counts=[tuple(w.count(i) for i in range(3)) for w in classes]
pairs=list(combinations(range(3),2))

def gram(upper,n):
    assert len(upper)==n*(n+1)//2
    H=[[0]*n for _ in range(n)]
    it=iter(upper)
    for i in range(n):
        for j in range(i,n):
            H[i][j]=H[j][i]=next(it)
    return H

def pd(H):
    n=len(H)
    H=[r[:] for r in H]
    prev=1
    for k in range(n):
        pivot=H[k][k]
        assert pivot>0
        for i in range(k+1,n):
            for j in range(i,n):
                z,rem=divmod(pivot*H[i][j]-H[i][k]*H[k][j],prev)
                assert rem==0
                H[i][j]=H[j][i]=z
        prev=pivot
    return n

def multinomial_factor(indices,n=5):
    out={}
    for e in product(range(n+1),repeat=len(indices)):
        if sum(e)!=n:continue
        a=[0]*3
        v=factorial(n)
        for i,j in enumerate(indices):
            a[j]=e[i]
            v//=factorial(e[i])
        out[tuple(a)]=v
    return out

def prod_polys(factors):
    out={(0,0,0):1}
    for p in factors:
        nxt=defaultdict(int)
        for a,x in out.items():
            for b,y in p.items():
                nxt[tuple(i+j for i,j in zip(a,b))]+=x*y
        out=nxt
    return out

def weighted():
    d=json.loads((ROOT/'im-results/weighted-sextic-popoviciu-agent45-certificate.json').read_text())
    assert d['lambda']=='49/50' and d['weight_degree']==21 and d['word_length']==3
    assert d['alphabet']==[0,1,2] and d['word_order']=='lexicographic'
    assert d['basis']=='e_word - e_last on words over active_letters'
    pp=[multinomial_factor(p) for p in pairs]
    W=multinomial_factor(range(3))
    R=prod_polys(pp)
    WR=prod_polys([W]+pp)
    neg=[prod_polys([W]+[p for j,p in enumerate(pp) if j!=i]) for i in range(3)]
    def at(P,a,b):
        return P.get(tuple(x-y for x,y in zip(a,b)),0)
    @lru_cache(None)
    def target(a):
        res=[]
        for w,nu in zip(classes,counts):
            v=49*at(R,a,nu)
            if 6 in nu:
                v+=51*at(WR,a,tuple(int(i==nu.index(6)) for i in range(3)))
            for p,N in zip(pairs,neg):
                if all(nu[i]==0 or i in p for i in range(3)):
                    v-=50*at(N,a,nu)
            res.append(v*sizes[w])
        return tuple(res)
    all_a=[a for a in product(range(22),repeat=3) if sum(a)==21]
    reps=[a for a in all_a if a[0]>=a[1]>=a[2]]
    assert len(all_a)==253 and len(reps)==48
    nz={a for a in reps if any(target(a))}
    assert len(nz)==36
    covered=set()
    nc=0
    for a in reps:
        for p in permutations(range(3)):
            b=[0]*3
            for i,j in enumerate(p):b[j]=a[i]
            b=tuple(b);covered.add(b)
            for i,w in enumerate(classes):
                j=ci[canon(tuple(p[k] for k in w))]
                assert target(a)[i]==target(b)[j]
                nc+=1
    assert covered==set(all_a)
    recs={}
    for r in d['records']:
        a=tuple(r['weight_exponent'])
        assert a not in recs
        recs[a]=r
    assert set(recs)==nz
    npos=0
    for a,r in recs.items():
        m=r['active_letters']; assert m in (2,3)
        idx=[i for i,w in enumerate(w3) if max(w)<m]
        ref=idx.pop()
        H=gram(list(map(int,r['gram_upper'])),len(idx))
        den=int(r['denominator']);assert den>0
        npos+=pd(H)
        vals=[0]*92
        for i,u in enumerate(idx):
            for j,v in enumerate(idx):
                h=H[i][j]
                vals[cm[u][v]]+=h
                vals[cm[u][ref]]-=h
                vals[cm[ref][v]]-=h
                vals[cm[ref][ref]]+=h
        assert vals==[den*x for x in target(a)]
    assert npos==841 and nc==26496
    print('PASS weighted: 253 monomials, 48 orbits, 36 Grams, 3312 identities,',npos,'pivots,',nc,'covariance comparisons')

def exterior():
    with gzip.open(ROOT/'sims/sharp-sextic-exterior-witness-agent45.json.gz','rt') as f:
        d=json.load(f)
    K=Q(2304883,1000000)
    assert Q(d['K'])==K and d['box'] is True and len(d['certs'])==227
    g=lambda s:2-(1-s)/K
    rows=[]
    npos=0
    for r in d['certs']:
        a,b,q,h=(list(map(Q,r[k])) for k in ('alpha','beta','t','gram_upper'))
        assert len(a)==4 and len(b)==len(q)==3 and min(a+b+q)>0
        assert all(6*x*y**5>=1 for x,y in zip(b,q))
        den=lcm(*(x.denominator for x in a+b+h))
        H=gram([int(x*den) for x in h],27)
        vals=[0]*92
        for i in range(27):
            for j in range(i,27):
                vals[cm[i][j]]+=(1 if i==j else 2)*H[i][j]
        want=[]
        for w in classes:
            supp=set(w)
            v=a[3]
            if len(supp)==1:v+=a[next(iter(supp))]
            v-=sum(x for x,p in zip(b,pairs) if supp<=set(p))
            want.append(int(v*den*sizes[w]))
        assert vals==want
        npos+=pd(H)
        rr=[6*sum(q)**5*x for x in a]
        den=lcm(*(x.denominator for x in rr))
        rows.append((tuple(int(x*den) for x in rr),den))
    assert npos==6129
    print('PASS exterior Grams:',npos,'pivots,',len(rows)*92,'identities')
    lo,hi=Q(444,1000),Q(449,1000)
    S=Q(53,100);E=Q(3,1000)
    for s in (S,Q(1)):
        assert Q(816,25)+Q(784,25)*s**6<=g(s)**6
    sf=lambda t:(2-t)**6/(243*(2+t**6))
    assert sf(Q(739,1000))<lo**6<hi**6<sf(Q(725,1000))
    t=Q(732,1000)
    p6=(64+2*(1-t)**6)/(729*(2+t**6))
    pl,pu=Q(58664319754689,10**14),Q(58664319754690,10**14)
    sl,su=Q(44666576614488,10**14),Q(44666576614489,10**14)
    assert pl**6<=p6<=pu**6 and sl**6<=sf(t)<=su**6
    assert 2-3*pu>0 and 1-su>K*(2-3*pl)
    @lru_cache(None)
    def profile(p):
        e,t,s=p
        return (Q(1,3)+e*(1+t)/3,Q(1,3)+e*(1-2*t)/3,Q(1,3)+e*(t-2)/3,s)
    @lru_cache(None)
    def mask(p):
        l=profile(p)
        d=lcm(*(x.denominator for x in l),g(l[-1]).denominator)
        l6=tuple(int(x*d)**6 for x in l)
        g6=int(g(l[-1])*d)**6
        m=0
        for i,(r,rd) in enumerate(rows):
            if sum(x*y for x,y in zip(r,l6))<=rd*g6:
                m|=1<<i
        return m
    unit=(Q(0),Q(1));low=(Q(0),E)
    boxes=[((E,Q(59,100)),unit,(Q(1,3),S)),
           (low,unit,(Q(1,3),lo)),(low,unit,(hi,S))]
    stack=[(b,0) for b in boxes]
    nodes=leaves=depth=tri=discard=0
    used=set()
    while stack:
        b,d=stack.pop();nodes+=1;depth=max(depth,d)
        v=list(product(*b));ls=list(map(profile,v))
        if all(a>s for a,_,_,s in ls) or all(c<0 for _,_,c,_ in ls):
            leaves+=1;discard+=1;continue
        if all(1+s+2*c<=g(s) for _,_,c,s in ls):
            leaves+=1;tri+=1;continue
        m=(1<<len(rows))-1
        for p in v:
            m &= mask(p)
            if not m:break
        if m:
            leaves+=1;used.add((m&-m).bit_length()-1);continue
        assert d<60
        def length(i):
            return max(sum((x-y)**2 for x,y in zip(profile(p),profile(p[:i]+(b[i][1],)+p[i+1:])))
                       for p in v if p[i]==b[i][0])
        i=max(range(3),key=length)
        mid=sum(b[i])/2
        a,c=list(b),list(b);a[i]=(b[i][0],mid);c[i]=(mid,b[i][1])
        stack.extend(((tuple(a),d+1),(tuple(c),d+1)))
    assert (nodes,leaves,depth,tri,discard)==(1073,538,18,4,21)
    assert nodes==2*leaves-len(boxes)
    print('PASS exterior coverage:',nodes,leaves,depth,tri,discard,'used',len(used),'corners',mask.cache_info().currsize)

if __name__=='__main__':
    weighted()
    exterior()
