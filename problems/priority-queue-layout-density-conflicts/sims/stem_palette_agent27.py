#!/usr/bin/env python3
"""Exact reference diagnostics for two-sided stem-contact List-3 refinement.
Only standard library. Run: python3 stem_palette_agent27.py
Closed vertical-stem / horizontal-tooth contacts; horizontal-horizontal contacts
are NOT part of the combinatorial model. Generic geometric combs have no such
contacts between distinct objects. No diagnostic is a premise of the theorem.
"""
from itertools import combinations, product
from random import Random
from collections import Counter

COLORS = (0, 1, 2)
ALL = 7

class Model:
    def __init__(self, stems, teeth):
        # vertex numbers are distinct anchor ranks; (left,right,height) teeth
        self.n = n = len(stems)
        self.h = stems
        self.adj = [set() for _ in stems]
        self.edge = {}
        for b in range(n):
            for d in range(b+1,n):
                right = [y for l,r,y in teeth[b] if l <= d <= r and y <= stems[d]]
                left = [y for l,r,y in teeth[d] if l <= b <= r and y <= stems[b]]
                if right or left:
                    self.adj[b].add(d); self.adj[d].add(b)
                    self.edge[b,d] = ('R', min(right)) if right else ('L', min(left))

    def cross(self, B, D):
        return [(b,d,*self.edge[b,d]) for b in B for d in D if (b,d) in self.edge]


def data(m,F):
    R = sorted({b for b,d,s,y in F if s=='R'}, key=lambda b:(m.h[b],b))
    B = sorted({b for b,d,s,y in F if s=='L'}, key=lambda b:(m.h[b],b))
    lam = {}
    for b,d,s,y in F:
        if s=='L': lam[d] = min(lam.get(d,y),y)
    D = sorted(lam,key=lambda d:(lam[d],d))
    return R,B,D,lam


def runs(R,f):
    return 0 if not R else 1+sum(f[u]!=f[v] for u,v in zip(R,R[1:]))


def palettes(m,F,f):
    """Return true-colored cover or true-colored universal bad witness."""
    R,B,D,lam = data(m,F)
    for i,j,k in combinations(R,3):
        if f[i]!=f[j] and f[j]!=f[k]: return 'bad', {i:f[i],j:f[j],k:f[k]}
    # beta: largest min stem height of differently colored tall B vertices.
    # delta: smallest max contact height of differently colored short D vertices.
    bp = max(((min(m.h[u],m.h[v]),u,v) for u,v in combinations(B,2) if f[u]!=f[v]),default=None)
    dp = min(((max(lam[u],lam[v]),u,v) for u,v in combinations(D,2) if f[u]!=f[v]),default=None)
    if bp and dp and dp[0]<=bp[0]:
        return 'bad', {v:f[v] for v in bp[1:]+dp[1:]}
    if not bp: z = min([m.h[v] for v in B]+list(lam.values())+[0])-1
    elif not dp: z = max([m.h[v] for v in B]+list(lam.values())+[0])+1
    else: z = (bp[0]+dp[0])/2  # exact for our small integers (half-integer)
    high = [b for b in B if m.h[b]>=z]
    low = [d for d in D if lam[d]<=z]
    assert runs(R,f)<=2 and len({f[v] for v in high})<=1 and len({f[v] for v in low})<=1
    cover = {v:f[v] for v in R+high+low}
    assert all(b in cover or d in cover for b,d,s,y in F)
    return 'good', cover


def assignments(vs):
    if not vs:
        yield {}
    else:
        for c in COLORS: yield dict.fromkeys(vs,c)


def merge(*maps):
    out = {}
    for a in maps:
        for v,c in a.items():
            if v in out and out[v]!=c:return None
            out[v]=c
    return out


def good_covers(m,F):
    R,B,D,lam = data(m,F)
    # Enumerate good maps on R and threshold monochromatic cover of L edges.
    zvals=sorted(set([m.h[v] for v in B]+list(lam.values())))
    zs=([zvals[0]-1,zvals[-1]+1]+zvals+[(a+b)/2 for a,b in zip(zvals,zvals[1:])]) if zvals else [0]
    rmap=list(assignments(R))
    for t in range(1,len(R)):
        for p,q in product(COLORS,repeat=2):
            if p!=q:rmap.append(dict(zip(R,[p]*t+[q]*(len(R)-t))))
    seen=set()
    for z in zs:
        high=[b for b in B if m.h[b]>=z]; low=[d for d in D if lam[d]<=z]
        for a,b,c in product(rmap,assignments(high),assignments(low)):
            out=merge(a,b,c)
            if out is not None:
                key=tuple(sorted(out.items()))
                if key not in seen:
                    seen.add(key); yield out


def bad_guesses(m,F):
    R,B,D,lam=data(m,F)
    for i,j,k in combinations(R,3):
        for p,q,r in product(COLORS,repeat=3):
            if p!=q and q!=r: yield {i:p,j:q,k:r}
    for i,j in combinations(B,2):
        for k,l in combinations(D,2):
            if min(m.h[i],m.h[j])<max(lam[k],lam[l]):continue
            for p,q,r,s in product(COLORS,repeat=4):
                if p!=q and r!=s:yield {i:p,j:q,k:r,l:s}


def propagate(m,lists,guess):
    L=dict(lists); fixed={}
    for v,c in guess.items():
        if v not in L or not L[v]&(1<<c):return None
        L[v]=1<<c
    while True:
        if any(s==0 for s in L.values()):return None
        v=next((v for v,s in L.items() if s.bit_count()==1),None)
        if v is None:return L,fixed
        s=L.pop(v);fixed[v]=s.bit_length()-1
        for w in m.adj[v]&L.keys():L[w]&=~s


def chain_ok(m,blocks):
    k=len(blocks); idx={v:i for i,B in enumerate(blocks) for v in B}
    return all((idx[u]-idx[v])%k in (0,1,k-1) for u in idx for v in m.adj[u]&idx.keys())


def family(m,blocks,i,t):
    Q=blocks[i]; P,R=Q[:t],Q[t:]; U,W=blocks[i-1],blocks[(i+1)%len(blocks)]
    if i==0:return m.cross(R,U)
    if i==len(blocks)-1:return m.cross(U,R)
    return m.cross(P,W)


def refine_truth(m,blocks,i,f,lists):
    Q=blocks[i]; n=len(Q); interior=0<i<len(blocks)-1
    fam=[family(m,blocks,i,t) for t in range(n+1)]
    cert=[palettes(m,F,f) for F in fam]
    if interior:
        assert all(not (a[0]=='bad' and b[0]=='good') for a,b in zip(cert,cert[1:]))
        if cert[-1][0]=='good':t=n;guess=cert[-1][1]
        else:
            t=next(t for t,x in enumerate(cert) if x[0]=='bad')
            guess=merge(cert[t-1][1],cert[t][1],{Q[t-1]:f[Q[t-1]]})
    else:
        assert all(not (a[0]=='good' and b[0]=='bad') for a,b in zip(cert,cert[1:]))
        if cert[0][0]=='good':t=0;guess=cert[0][1]
        else:
            t=next(t for t,x in enumerate(cert) if x[0]=='good')
            guess=merge(cert[t][1],cert[t-1][1],{Q[t-1]:f[Q[t-1]]})
    assert guess is not None
    res=propagate(m,lists,guess);assert res is not None
    L,fixed=res; assert all(f[v]==c for v,c in fixed.items())
    b=blocks[:i]+[Q[:t],Q[t:]]+blocks[i+1:]
    b=[[v for v in B if v in L] for B in b]
    assert chain_ok(m,b)
    return b,L,cert[t][0]


def refine_all(m,blocks,i,lists):
    Q=blocks[i]; n=len(Q); interior=0<i<len(blocks)-1
    fam=[family(m,blocks,i,t) for t in range(n+1)]
    seen=set()
    for t in range(n+1):
        extreme=(interior and t==n) or (not interior and t==0)
        # Either good all selected crossing edges, or threshold pivot.
        opts=[]
        if extreme:opts.append((fam[t],None,None))
        if t>0:opts.append((fam[t-1] if interior else fam[t],fam[t] if interior else fam[t-1],Q[t-1]))
        for gf,bf,pivot in opts:
            for cover in good_covers(m,gf):
                for wit in ([{}] if bf is None else bad_guesses(m,bf)):
                    for p in ([{}] if pivot is None else assignments([pivot])):
                        guess=merge(cover,wit,p)
                        if guess is None:continue
                        res=propagate(m,lists,guess)
                        if res is None:continue
                        L,fixed=res
                        b=blocks[:i]+[Q[:t],Q[t:]]+blocks[i+1:]
                        b=[[v for v in B if v in L] for B in b]
                        if not chain_ok(m,b):continue
                        key=(tuple(map(tuple,b)),tuple(sorted(L.items())))
                        if key not in seen:
                            seen.add(key);yield b,L


def brute(m,L):
    p=propagate(m,L,{})
    if p is None:return None
    L,fixed=p
    if not L:return fixed
    v=min(L,key=lambda v:(L[v].bit_count(),-len(m.adj[v]&L.keys())))
    for c in COLORS:
        if L[v]&(1<<c):
            L2=dict(L); L2[v]=1<<c
            f=brute(m,L2)
            if f is not None:return fixed|f
    return None


def random_model(rng,n,kind):
    H=[rng.randrange(1,11) for _ in range(n)]
    teeth=[]
    for v in range(n):
        row=[]
        for _ in range(1 if kind=='mixed' else rng.randrange(1,5)):
            y=H[v] if kind in ('mixed','T') else rng.randrange(1,H[v]+1)
            l=rng.randrange(max(0,v-5),v+1);r=rng.randrange(v,min(n,v+6))
            if kind=='mixed':
                if rng.randrange(2):l=v
                else:r=v
            row.append((l,r,y))
        teeth.append(row)
    return Model(H,teeth)


def main():
    rng=Random(270406); stats=Counter()
    # Direct universal witness check for arbitrary color maps, not just proper.
    for _ in range(18000):
        n=rng.randrange(4,27); m=random_model(rng,n,rng.choice(('mixed','T','comb')))
        i,j,k=sorted(rng.sample(range(1,n),3)); A=list(range(i)); B=list(range(i,j)); C=list(range(j,k)); D=list(range(k,n))
        F=m.cross(B,D); f={v:rng.randrange(3) for v in range(n)}
        typ,cert=palettes(m,F,f);stats['cross_'+typ]+=1
        if typ=='bad':
            for a,c,_,_ in m.cross(A,C):
                assert len({f[v] for v in cert if v in m.adj[a]})>=2 or len({f[v] for v in cert if v in m.adj[c]})>=2
                stats['witness_edges']+=1
        else:
            assert all(b in cert or d in cert for b,d,_,_ in F)
        # Heredity under arbitrary subfamily (not just anchor prefixes).
        sub=[e for e in F if rng.randrange(2)]
        if typ=='good':assert palettes(m,sub,f)[0]=='good'
        stats['heredity']+=1
    # True-coloring refinements, arbitrary lists, several cyclic positions.
    for _ in range(4200):
        n=rng.randrange(3,23);m=random_model(rng,n,rng.choice(('mixed','T','comb')))
        L={v:rng.randrange(1,8) for v in range(n)}; f=brute(m,L)
        if f is None:continue
        i,j=sorted(rng.sample(range(1,n),2));blocks=[list(range(i)),list(range(i,j)),list(range(j,n))]
        for q in range(3):
            b,LL,_=refine_truth(m,blocks,q,f,L);stats['truth_refine']+=1
            for r in range(4):
                if b[r]:refine_truth(m,b,r,f,LL);stats['truth_refine_deeper']+=1
    # Full enumerator, compare existential refinement to exact brute decision.
    for _ in range(450):
        n=rng.randrange(3,10);m=random_model(rng,n,rng.choice(('mixed','T','comb')))
        L={v:rng.randrange(1,8) for v in range(n)}; f=brute(m,L)
        i,j=sorted(rng.sample(range(1,n),2));blocks=[list(range(i)),list(range(i,j)),list(range(j,n))]
        q=rng.randrange(3)
        yes=any(brute(m,LL) is not None for b,LL in refine_all(m,blocks,q,L))
        assert yes==(f is not None);stats['enumerator_decisions']+=1
    print(dict(sorted(stats.items())))

if __name__=='__main__':main()
