"""Exact local residue checks and graph witnesses for A27 relay-hub theorem.
No external packages. Each reduced edge is a physical path; word 1/3 denotes
D_1/D_3 relay, 0 denotes an independently available 3-residue free relay.
The empty word is a direct edge.  All arithmetic is literal modulo four.
"""
from collections import defaultdict, deque
from itertools import product, combinations
from random import Random

def pair(r):
    return (r % 4) in (1,2)

def palette(t,b):
    return {(t+2*b)%4,(t+1+2*b)%4}

def word_kind(word):
    if not word: return 'D'
    if 0 in word or len(set(word))>1: return 'F'
    return word[0]

def fill(word,b,r,s):
    """Literal path-list feasibility with backtracking, no parity shortcuts."""
    states={r:()}
    for t in word:
        allowed=palette(t,b) if t else {0,1,2}  # any three residues suffice
        states={u:path+(u,) for v,path in states.items() for u in allowed if u!=v}
    for v,path in states.items():
        if v!=s: return path
    return None

def components(vertices,edges):
    adj={v:[] for v in vertices}
    for i,(u,v,*_) in enumerate(edges):
        if u in adj and v in adj: adj[u].append((v,i));adj[v].append((u,i))
    todo=set(vertices); out=[]
    while todo:
        root=min(todo); todo.remove(root); stack=[root]; comp=[root]
        while stack:
            u=stack.pop()
            for v,_ in adj[u]:
                if v in todo: todo.remove(v);stack.append(v);comp.append(v)
        out.append(comp)
    return out,adj

def parity_complete(vertices,edges,bits,q):
    """All cut bits already assigned; complete each component on a tree."""
    comps,adj=components(vertices,edges)
    q=dict(q)
    for i,(u,v,*_) in enumerate(edges):
        if i in bits:
            if u in q: q[u]^=bits[i]
            if v in q: q[v]^=bits[i]
    for comp in comps:
        root=comp[0]; parent={root:None}; order=[root]
        for u in order:
            for v,i in adj[u]:
                if i not in bits and v not in parent:
                    parent[v]=(u,i);order.append(v)
        assert len(order)==len(comp)
        if sum(q[v] for v in comp)%2: return None
        for v in reversed(order[1:]):
            u,i=parent[v];bits[i]=q[v];q[u]^=q[v]
        assert q[root]==0
    for i,(u,v,*_) in enumerate(edges):
        if i not in bits: assert u in q and v in q;bits[i]=0
    return bits

def port_dp(n,edges,offset,c,v,r,W,theta):
    """Exact strong one-hub certificate with fixed W; supports parallel paths.
    v has the flipped parity; W must take the opposite residue-pair to r.
    Remaining vertices have only parity constraints.  Return full bit witness.
    """
    M=[v]+sorted(W); pos={w:i for i,w in enumerate(M)}
    R=set(range(n))-set(M)
    target={v:r}
    for w in W:
        target[w]=next(s for s in range(4) if s%2==(c[w]^theta) and pair(s)!=pair(r))
    q={w:(c[w]^theta^offset[w])&1 for w in R}
    demand=tuple((target[w]-offset[w])%4 for w in M)
    comps,_=components(R,edges); group={w:j for j,C in enumerate(comps) for w in C}
    cuts=[[] for C in comps]; inner=[]
    for i,(u,w,word) in enumerate(edges):
        um,wm=u in pos,w in pos
        if not (um or wm): continue
        allowed=(0,1)
        if v in (u,w):
            other=w if u==v else u
            k=word_kind(word)
            if other not in W:
                if k=='D': return None
                if k!='F': allowed=tuple(b for b in (0,1) if r not in palette(k,b))
        if um and wm: inner.append((i,u,w,allowed))
        else:
            t,z=(u,w) if um else (w,u)
            cuts[group[z]].append((i,t,z,allowed))
    # Path tuples record choices; a production implementation stores backpointers.
    zero=(0,)*len(M); dp={zero:()}
    def plus(state,u,b):
        j=pos[u];return state[:j]+((state[j]+b)%4,)+state[j+1:]
    for i,u,w,allowed in inner:
        dp={plus(plus(s,u,b),w,b):hist+((i,b),) for s,hist in dp.items() for b in allowed}
    for C,cut in zip(comps,cuts):
        tmp={(s,0):hist for s,hist in dp.items()}
        for i,u,w,allowed in cut:
            tmp={(plus(s,u,b),p^b):hist+((i,b),) for (s,p),hist in tmp.items() for b in allowed}
        need=sum(q[w] for w in C)%2
        dp={s:hist for (s,p),hist in tmp.items() if p==need}
    if demand not in dp: return None
    bits=parity_complete(R,edges,dict(dp[demand]),q)
    assert bits is not None
    return bits

def witness(n,edges,offset,c,v,limit=2):
    for theta in (0,1):
        q={w:(c[w]^theta^offset[w])&1 for w in range(n)}
        if sum(q.values())%2==0:
            return parity_complete(set(range(n)),edges,{},q)
    direct=set(); others=set()
    for u,w,word in edges:
        if v not in (u,w): continue
        other=w if u==v else u
        (direct if not word else others).add(other)
    others-=direct
    for size in range(len(direct),limit+1):
        for more in combinations(sorted(others),size-len(direct)):
            W=direct|set(more)
            for r in range(4):
                theta=(r&1)^c[v]^1
                bits=port_dp(n,edges,offset,c,v,r,W,theta)
                if bits is not None: return bits
    return None

def verify(n,edges,offset,c,bits):
    residues=list(offset)
    for i,(u,v,word) in enumerate(edges):
        b=bits[i];residues[u]=(residues[u]+b)%4;residues[v]=(residues[v]+b)%4
        assert (len(word)+1)%2==c[u]^c[v]
    physical=0
    for i,(u,v,word) in enumerate(edges):
        mids=fill(word,bits[i],residues[u],residues[v]);assert mids is not None
        seq=(residues[u],)+mids+(residues[v],)
        assert all(x!=y for x,y in zip(seq,seq[1:]))
        for t,r in zip(word,mids):
            assert r in (palette(t,bits[i]) if t else {0,1,2})
        physical+=len(seq)-1
    return physical

def local_checks():
    ncases=0
    for n1,n3,m in product(range(8),repeat=3):
        d=n1+n3+m
        if d<2:continue
        for a in range(4):
            def hit(budget):
                for g,N in [(True,n1),(False,n3)]:
                    for t in range(max(0,N-budget),min(d,N+m+budget)+1):
                        if pair(a+t)==g:return True
                return False
            assert hit(2)
            if m or n1*n3:assert hit(1)
            if m>=2:assert hit(0)
            if m==0 and n3==0:assert (not hit(1))==(a==1 and d%4==3)
            if m==0 and n1==0:assert (not hit(1))==(a==3 and d%4==3)
            if m==1:assert (not hit(0))==((a+n1)%4==3 and (a+n3)%4==1)
            ncases+=1
    two=0;bad=0
    for a,n1,n3,a1,a2 in product(range(4),repeat=5):
        ok=False
        for g,x,y,z in product((0,1),repeat=4):
            r=(a+(n1 if g else n3)+x+y)%4
            if pair(r)!=bool(g):continue
            if (r+2-a1-x-z)%4<=2 and (r+2-a2-y-z)%4<=2:ok=True
        u,v=(a+n1)%4,(a+n3)%4
        fail=(u,v)==(2,1) and {a1,a2}=={0,1} or (u,v)==(3,0) and {a1,a2}=={2,3}
        assert ok!=fail
        bad+=fail;two+=1
    paths=0
    for l in range(6):
        for w in product((0,1,3),repeat=l):
            k=word_kind(w)
            for b,r,s in product(range(2),range(4),range(4)):
                actual=fill(w,b,r,s) is not None
                if (r^s)&1==(l+1)%2:assert actual
                if k=='F':assert actual
                if k in (1,3) and (r not in palette(k,b) or s not in palette(k,b)):assert actual
                paths+=1
    print('local',ncases,'two-direct',two,'bad',bad,'literal path checks',paths)

def run():
    local_checks();rng=Random(271227);cases=0;physical=0
    for n in range(5,25):
        for trial in range(40):
            # Cycle square is 4-vertex-connected: deleting <=3 vertices cannot
            # create two separate gaps each containing >=2 consecutive deletions.
            es={tuple(sorted((v,(v+d)%n))) for v in range(n) for d in (1,2)}
            if trial%4==0:es|={tuple(sorted((u,v))) for u in range(n) for v in range(u+1,n) if rng.random()<.2}
            c=[rng.randrange(2) for _ in range(n)];offset=[rng.randrange(4) for _ in range(n)]
            edges=[];direct=0
            for u,v in sorted(es):
                odd=(c[u]^c[v])==0 # interior length odd iff endpoints same color
                if not odd and rng.random()<.3 and (u!=0 or direct==0):
                    word=();direct+=u==0
                else:
                    l=rng.choice((1,3,5) if odd else (2,4,6));typ=rng.randrange(3)
                    if typ==0:word=(1,)*l
                    elif typ==1:word=(3,)*l
                    else:word=tuple(rng.choice((0,1,3)) for _ in range(l))
                edges.append((u,v,word))
            bits=witness(n,edges,offset,c,0)
            assert bits is not None,(n,trial,edges,offset,c)
            physical+=verify(n,edges,offset,c,bits);cases+=1
    # Exact port DP: compare against literal brute force in a sparse parallel network.
    brutechecks=0
    for _ in range(200):
        n=5;c=[rng.randrange(2) for _ in range(n)];offset=[rng.randrange(4) for _ in range(n)]
        pairs=[(0,1),(0,1),(0,2),(1,3),(2,3),(3,4),(1,4)]
        edges=[(u,v,(rng.choice((1,3)),)*(1 if c[u]==c[v] else 2)) for u,v in pairs]
        W={rng.choice((1,2))};r=rng.randrange(4);theta=(r&1)^c[0]^1
        def test(bits):
            sums=list(offset)
            for b,(u,v,w) in zip(bits,edges):
                sums[u]+=b;sums[v]+=b
                if u==0 and v not in W and r in palette(w[0],b):return False
            return sums[0]%4==r and all(sums[v]%2==c[v]^theta for v in range(1,n)) and all(pair(sums[w])!=pair(r) for w in W)
        expected=any(test(bits) for bits in product((0,1),repeat=len(edges)))
        got=port_dp(n,edges,offset,c,0,r,W,theta)
        assert (got is not None)==expected
        if got is not None:assert test([got[i] for i in range(len(edges))]);verify(n,edges,offset,c,got)
        brutechecks+=1
    print('4-connected witness cases',cases,'physical edge checks',physical,'parallel/cut DP brute comparisons',brutechecks,'PASS')
if __name__=='__main__':run()
