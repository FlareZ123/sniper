"""Cubic direct/relay suppression theorem; exact local tables and witnesses.
Stdlib only. The optional upper-offset changes are legal independent +/-2
boundary deviations in the actual odd-ambient reservoir reduction.
"""
from collections import Counter
from itertools import product,combinations,combinations_with_replacement
from random import Random
from relay_hub27 import pair,palette,word_kind,components,parity_complete,verify
from relay_cubic27 import opposite,check_three_connected,star_cut_caps,cubic_witness
D=2;F=0
PAIRS=list(combinations(range(3),2))
STARS=list(product((0,1),repeat=3))


def kind(word):
    k=word_kind(word)
    return D if k=='D' else F if k=='F' else k


def local_options(a,types,lens,offsets,adj=(),maxmarks=3,robust=True):
    """Literal local port table; adjacency only among the three neighbours."""
    for bits in STARS:
        r=(a+sum(bits))%4
        W=[i for i,(t,b) in enumerate(zip(types,bits)) if t==D or t and r in palette(t,b)]
        if len(W)>maxmarks:continue
        req={i:(opposite(r,lens[i])-offsets[i]-bits[i])%4 for i in W}
        E=[(i,j) for i,j in adj if i in W and j in W]
        deg={i:sum(i in e for e in E) for i in W}
        for z in product((0,1),repeat=len(E)):
            vals=dict(req)
            for b,(i,j) in zip(z,E):vals[i]=(vals[i]-b)%4;vals[j]=(vals[j]-b)%4
            if any(vals[i]>2-deg[i] for i in W):continue
            # A disconnected remainder with 3 marks has independent W,
            # exactly 2 comps and one edge per mark to each. An odd count
            # at any mark permits swapping its two cut bits.
            if robust and len(W)==3 and not E and 1 not in vals.values():continue
            yield bits,tuple(W),r,dict(zip(E,z)),vals


def local_checks():
    generic=0;even=0;diff=0;direct=0
    for ts in combinations_with_replacement(range(4),3):
        if ts==(D,)*3:continue
        for a in range(4):
            if a in (1,3) and all(t in (a,D) for t in ts):continue
            for ls in product((0,1),repeat=3):
                if any(t==D and not l for t,l in zip(ts,ls)):continue
                for o in product(range(4),repeat=3):
                    # For <=2 marks, assuming their possible connecting
                    # edge is present is the stronger port requirement.
                    assert next(local_options(a,ts,ls,o,PAIRS,maxmarks=2),None) is not None,(a,ts,ls,o)
                    generic+=1
    for o in product(range(4),repeat=3):
        for a in range(4):
            assert next(local_options(a,(D,)*3,(1,)*3,o,robust=False),None) is not None
            direct+=1
        for eb in STARS:
            E=[e for e,b in zip(PAIRS,eb) if b]
            if len(E)==3 or any(o[i]!=o[j] or o[i] not in (1,3) for i,j in E):continue
            assert any(next(local_options(a,(D,)*3,(1,)*3,o,E),None) is not None for a in (0,2))
            even+=1
    # Homogeneous odd offsets, a=1; translation by two gives a=3.
    for ts in [(1,1,1),(1,1,D),(1,D,D),(D,D,D)]:
        for ls in product((0,1),repeat=3):
            if any(t==D and not l for t,l in zip(ts,ls)):continue
            for o in product((1,3),repeat=3):
                if any(t==1 and x!=1 for t,x in zip(ts,o)):continue
                d=sum(x==3 for x in o)
                if not d or (d<=1 and all(ls)):continue
                for eb in STARS:
                    E=[e for e,b in zip(PAIRS,eb) if b]
                    if len(E)==3 or any(ls[i]==ls[j] and o[i]!=o[j] for i,j in E):continue
                    assert next(local_options(1,ts,ls,o,E),None) is not None,(ts,ls,o,E)
                    diff+=1
    print('local generic',generic,'all-direct',direct,'even-toggle',even,'different-offset',diff,'PASS')


def compatible(t,l,b,r,s):
    if t==D:return r!=s
    if t==F:return True
    return ((r^s)&1)==l or r not in palette(t,b) or s not in palette(t,b)


def finite_masks(n,es):
    assignments=list(product((0,1),repeat=len(es)));counts=[]
    for bs in assignments:
        q=[0]*n
        for b,(u,v) in zip(bs,es):q[u]+=b;q[v]+=b
        counts.append(q)
    masks={}
    for i,(u,v) in enumerate(es):
        for l in (0,1):
            for t in (1,3,D) if l else (1,3):
                for a,b in product(range(4),repeat=2):
                    masks[i,l,t,a,b]=sum(1<<j for j,(bs,q) in enumerate(zip(assignments,counts)) if compatible(t,l,bs[i],(q[u]+a)%4,(q[v]+b)%4))
    return assignments,masks


def finite_checks():
    es=list(combinations(range(4),2));bs,masks=finite_masks(4,es);full=(1<<len(bs))-1
    cases=0;minimum=len(bs)
    for c in [(0,0,0,0),(0,0,0,1),(0,0,1,1)]:
        ls=[c[u]^c[v] for u,v in es]
        for a in product(range(4),repeat=4):
            for ts in product(*[(1,3,D) if l else (1,3) for l in ls]):
                x=full
                for i,((u,v),l,t) in enumerate(zip(es,ls,ts)):x&=masks[i,l,t,a[u],a[v]]
                assert x;minimum=min(minimum,x.bit_count());cases+=1
    # Free paths are relaxations of any constant path, and the 3 colour
    # profiles represent all binary colourings up to symmetry/complement.
    k33=[(u,v) for u in range(3) for v in range(3,6)];bs,masks=finite_masks(6,k33);full=(1<<len(bs))-1
    kcases=0;kmin=len(bs)
    for a in product(range(4),repeat=6):
        x=full
        for i,(u,v) in enumerate(k33):x&=masks[i,1,D,a[u],a[v]]
        assert x;kmin=min(kmin,x.bit_count());kcases+=1
    print('K4',cases,'minimum witnesses',minimum,'K3,3',kcases,'minimum witnesses',kmin,'PASS')


def solve(n,edges,a0,c,flex=()):
    """Return (edge bits, actual offsets, proof branch); None outside scope."""
    vs=set(range(n));a=list(a0);adj={v:[] for v in vs};idx={}
    for i,(u,v,w) in enumerate(edges):
        adj[u].append((v,i));adj[v].append((u,i));idx[frozenset((u,v))]=i
    assert all(len(adj[v])==3 for v in vs)
    ts=[kind(w) for u,v,w in edges]
    def complete(fixed,marks,theta,S,branch):
        R=vs-set(marks);q={u:(c[u]^theta^(u in S)^a[u])&1 for u in R}
        bits=parity_complete(R,edges,dict(fixed),q)
        if bits is None:return None
        sums=list(a)
        for i,(u,v,_) in enumerate(edges):sums[u]+=bits[i];sums[v]+=bits[i]
        assert all((sums[u]&1)==(c[u]^theta^(u in S)) for u in vs)
        return bits,list(a),branch
    for theta in (0,1):
        if sum((c[u]^theta^a[u])&1 for u in vs)%2==0:return complete({},set(),theta,set(),'parity')
    def brute(branch,force_direct=False):
        for bs in product((0,1),repeat=len(edges)):
            r=list(a)
            for b,(u,v,_) in zip(bs,edges):r[u]=(r[u]+b)%4;r[v]=(r[v]+b)%4
            if all(compatible(D if force_direct else ts[i],c[u]^c[v],bs[i],r[u],r[v]) for i,(u,v,_) in enumerate(edges)):
                return dict(enumerate(bs)),list(a),branch
        raise AssertionError('finite base failure')
    if n==4:return brute('K4')
    def profile(v):
        W=[w for w,i in adj[v]]
        return W,[ts[i] for w,i in adj[v]],[c[v]^c[w] for w in W],[a[w] for w in W],[(i,j) for i,j in PAIRS if frozenset((W[i],W[j])) in idx]
    def local(v,branch,robust=True,maxmarks=3):
        W,T,L,A,E=profile(v)
        for star,marks,r,z,vals in local_options(a[v],T,L,A,E,maxmarks=maxmarks,robust=robust):
            M={v}|{W[j] for j in marks};fixed={i:b for (w,i),b in zip(adj[v],star)}
            fixed.update({idx[frozenset((W[i],W[j]))]:b for (i,j),b in z.items()})
            for j in marks:
                w=W[j];ports=[i for u,i in adj[w] if u not in M]
                for k,i in enumerate(ports):fixed[i]=int(k<vals[j])
            theta=(r&1)^c[v]^1
            ans=complete(fixed,M,theta,{v},branch)
            if ans is not None:return ans
            # If the robust 3-mark star has two components, an odd count
            # at one mark means two cut edges (one per component), swap.
            assert len(marks)==3 and not z
            for j in marks:
                if vals[j]==1:
                    ports=[i for u,i in adj[W[j]] if u not in M];assert len(ports)==2
                    for i in ports:fixed[i]^=1
                    ans=complete(fixed,M,theta,{v},branch+'-cut-toggle')
                    if ans is not None:return ans
                    for i in ports:fixed[i]^=1
        return None
    def connected_star(v):
        W={w for w,i in adj[v]};return len(components(vs-W-{v},edges)[0])<=1
    def adjacent_star(v,w):
        if connected_star(v):return v
        if connected_star(w):return w
        assert n==6 # exactly K3,3 by the separator lemma
        return None
    if all(t==D for t in ts):
        v=0;w=adj[v][0][0];u=adjacent_star(v,w)
        return brute('K3,3-direct',True) if u is None else local(u,'all-direct',robust=False)
    for v in vs:
        W,T,L,A,E=profile(v)
        if D not in T or any(t!=D for t in T):
            if a[v] not in (1,3) or any(t not in (D,a[v]) for t in T):
                ans=local(v,'generic',maxmarks=2);assert ans is not None;return ans
    # Every non-direct edge is constant and both endpoint offsets equal its type.
    for i,(u,v,_) in enumerate(edges):assert ts[i]==D or a[u]==a[v]==ts[i] in (1,3)
    for v in vs:
        if a[v]%2==0 and v in flex:
            for b in (a[v],(a[v]+2)%4):
                a[v]=b;ans=local(v,'even-toggle')
                if ans is not None:return ans
            raise AssertionError('adjustable even-offset lemma failed')
    if any(x%2==0 for x in a):return None
    diff_edges=[(u,v) for i,(u,v,_) in enumerate(edges) if a[u]!=a[v]]
    if diff_edges:
        v,w=diff_edges[0]
        for u in (v,w):
            W,T,L,A,E=profile(u)
            if not all(L) or sum(b!=a[u] for b in A)>=2:
                ans=local(u,'different-offset');assert ans is not None;return ans
        # Both endpoints all-cross, one has connected closed star unless K3,3.
        u=adjacent_star(v,w)
        if u is None:
            assert all(c[x]!=c[y] for x,y,_ in edges)
            return brute('K3,3-homogeneous',True)
        ans=local(u,'allcross-different-offset',robust=False);assert ans is not None;return ans
    if all(t!=D for t in ts):
        bits,b=cubic_witness(n,edges,a,c);return bits,a,'relay-'+b
    # Uniform odd offsets and direct edges are not needed in actual odd-weight
    # reservoirs: all cubic bare weights equal and their number is even.
    return None


def run():
    local_checks();finite_checks();rng=Random(2712273);branches=Counter();cases=0;physical=0
    k4=(4,list(combinations(range(4),2)))
    k33=(6,[(u,v) for u in range(3) for v in range(3,6)])
    cube=(8,[(u,u^b) for u in range(8) for b in (1,2,4) if u<(u^b)])
    examples=[k4,k33,cube,star_cut_caps(k4,k4),star_cut_caps(cube,cube)]
    for k in range(3,21):
        examples.append((2*k,sorted({tuple(sorted((i,(i+1)%k))) for i in range(k)}|{tuple(sorted((i+k,(i+1)%k+k))) for i in range(k)}|{(i,i+k) for i in range(k)})))
    def test(n,es,c,a,ty,flex=()):
        nonlocal cases,physical
        edges=[]
        for (u,v),t in zip(es,ty):
            l=c[u]^c[v]
            if t==D:assert l;word=()
            else:word=(t,)*rng.choice((2,4) if l else (1,3,5))
            edges.append((u,v,word))
        ans=solve(n,edges,a,c,flex);assert ans is not None,(n,es,c,a,ty,flex)
        bits,aa,branch=ans
        assert all(x==y or i in flex and (x-y)%4==2 for i,(x,y) in enumerate(zip(aa,a)))
        physical+=verify(n,edges,aa,c,bits);branches[branch]+=1;cases+=1
    for n,es in examples:
        assert check_three_connected(n,es)
        # Arbitrary random cases, deliberately always at least one free path.
        for _ in range(150):
            c=[rng.randrange(2) for v in range(n)];a=[rng.randrange(4) for v in range(n)]
            ty=[rng.choice((0,1,3,D) if c[u]!=c[v] else (0,1,3)) for u,v in es];ty[rng.randrange(len(es))]=0
            test(n,es,c,a,ty)
        # Homogeneous residuals: same-physical-colour components must have
        # a single odd offset. Different-offset edges are necessarily direct.
        for _ in range(200):
            c=[rng.randrange(2) for v in range(n)]
            same=[(u,v,()) for u,v in es if c[u]==c[v]]
            Cs,_=components(set(range(n)),same);a=[0]*n
            for C in Cs:
                t=rng.choice((1,3))
                for v in C:a[v]=t
            if len(set(a))==1:continue
            ty=[D if a[u]!=a[v] or c[u]!=c[v] and rng.randrange(2) else a[u] for u,v in es]
            test(n,es,c,a,ty)
        # One independently flexible even direct-only hub.
        for _ in range(100):
            v=rng.randrange(n);c=[rng.randrange(2) for x in range(n)]
            for u,w in es:
                if v==u:c[w]=1-c[v]
                if v==w:c[u]=1-c[v]
            a=[1]*n;a[v]=rng.choice((0,2))
            ty=[D if v in (u,w) else 1 for u,w in es]
            test(n,es,c,a,ty,{v})
    # All-direct bipartite cubic families with arbitrary offsets.
    for n,es in examples:
        c=[None]*n;c[0]=0;todo=[0];ad={u:[] for u in range(n)}
        for u,v in es:ad[u].append(v);ad[v].append(u)
        bip=True
        for u in todo:
            for v in ad[u]:
                if c[v] is None:c[v]=1-c[u];todo.append(v)
                elif c[v]==c[u]:bip=False
        if bip:
            for _ in range(100):test(n,es,c,[rng.randrange(4) for v in range(n)],[D]*len(es))
    print('graph witnesses',cases,'physical edge checks',physical,'branches',dict(branches),'PASS')
if __name__=='__main__':run()
