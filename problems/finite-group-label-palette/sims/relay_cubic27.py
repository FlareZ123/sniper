"""Constructive cubic relay theorem: literal witness replay, no extra packages.
Requires relay_hub27.py in the same directory (previous marked-hub checkpoint).
Every reduced edge has nonempty relay interior. All offsets are arbitrary.
"""
from collections import Counter
from itertools import product,combinations
from random import Random
from relay_hub27 import pair,palette,word_kind,components,parity_complete,verify


def opposite(r,l):
    return next(s for s in range(4) if pair(s)!=pair(r) and (r^s)&1==(l^1))


def cubic_witness(n,edges,a,c):
    """Return (literal reduced edge bits, construction branch)."""
    vs=set(range(n));adj={v:[] for v in vs}
    for i,(u,v,word) in enumerate(edges):
        assert word
        adj[u].append((v,i));adj[v].append((u,i))
    assert all(len(adj[v])==3 for v in vs)
    kinds=[word_kind(w) for u,v,w in edges]
    def complete(fixed,marks,theta,S,branch):
        R=vs-set(marks)
        q={u:(c[u]^theta^(u in S)^a[u])&1 for u in R}
        ans=parity_complete(R,edges,dict(fixed),q)
        if ans is None:return None
        # Verify ALL prescribed parities, including the marked vertices.
        sums=list(a)
        for i,(u,v,_) in enumerate(edges):sums[u]+=ans[i];sums[v]+=ans[i]
        assert all((sums[u]&1)==(c[u]^theta^(u in S)) for u in vs)
        return ans,branch
    for theta in (0,1):
        if sum((c[u]^theta^a[u])&1 for u in vs)%2==0:
            return complete({},set(),theta,set(),'parity')
    # Any zero-unsafe or one-neighbour star is repaired by 3-connectivity.
    for v in vs:
        for bits in product((0,1),repeat=3):
            r=(a[v]+sum(bits))%4
            unsafe=[j for j,((w,i),b) in enumerate(zip(adj[v],bits)) if kinds[i]!='F' and r in palette(kinds[i],b)]
            if len(unsafe)>1:continue
            fixed={i:b for (w,i),b in zip(adj[v],bits)};marks={v}
            if unsafe:
                j=unsafe[0];w,i=adj[v][j];b=bits[j]
                s=opposite(r,c[v]^c[w]);need=(s-a[w]-b)%4
                if need>2:continue
                for k,(_,e) in enumerate((p for p in adj[w] if p[0]!=v)):fixed[e]=int(k<need)
                marks.add(w)
            theta=(r&1)^c[v]^1
            ans=complete(fixed,marks,theta,{v},'one-mark' if unsafe else 'zero-unsafe')
            assert ans is not None
            return ans
    # Every remaining local profile has a majority D_a (a=1 or 3).
    for v in vs:
        assert a[v] in (1,3)
        major=[(w,i) for w,i in adj[v] if kinds[i]==a[v]]
        assert len(major)>=2
        if len(major)==2:
            assert all(c[w]!=c[v] and a[w]==a[v] for w,i in major)
            fixed={i:0 for w,i in adj[v]};marks={v}|{w for w,i in major}
            for w,i in major:
                for z,e in adj[w]:
                    if z!=v:fixed[e]=1
            ans=complete(fixed,marks,c[v],{v},'mixed-majority-two-mark')
            assert ans is not None
            return ans
    # Uniform type/offset, by connectivity. Translation by 2 interchanges D1/D3.
    t=a[0];assert all(x==t for x in a) and all(k==t for k in kinds)
    for v in vs:
        same=[(w,i) for w,i in adj[v] if c[w]==c[v]]
        if len(same)>=2:
            selected=same[:2];marks={v}|{w for w,i in selected}
            zero={i for w,i in selected};fixed={i:int(i not in zero) for w,i in adj[v]}
            for w,i in selected:
                for z,e in adj[w]:
                    if z!=v:fixed[e]=1
            # r_v=a+1 (even), so theta is the complement of c[v].
            ans=complete(fixed,marks,c[v]^1,{v},'uniform-two-same-colour')
            assert ans is not None
            return ans
    # Same-colour edges form a matching. Odd colour classes force all-cross hubs.
    v=next(u for u in vs if all(c[w]!=c[u] for w,i in adj[u]))
    W={w for w,i in adj[v]}
    def allcross_star(v,branch):
        fixed={i:0 for w,i in adj[v]};W={w for w,i in adj[v]}
        for w in W:
            for z,e in adj[w]:
                if z!=v:fixed[e]=1
        return complete(fixed,W|{v},c[v],{v},branch)
    ans=allcross_star(v,'uniform-allcross-star')
    if ans is not None:return ans
    comps,_=components(vs-W-{v},edges)
    assert len(comps)==2
    assert all(len(C)%2==1 and sum(c[x]==c[v] for x in C)%2==0 for C in comps)
    C1,C2=map(set,comps)
    for C,D in ((C1,C2),(C2,C1)):
        for w in W:
            x,i=next((x,i) for x,i in adj[w] if x in C)
            if c[x]!=c[w]:continue
            # Flip the parity orientation on all of odd C, not at v.
            fixed={i:1 for w2,i in adj[v]}
            for w2 in W:
                u,e=next((u,e) for u,e in adj[w2] if u in C)
                z,f=next((z,f) for z,f in adj[w2] if z in D)
                fixed[e]=int(w2==w);fixed[f]=int(w2!=w)
            for z,e in adj[x]:
                if z in C:fixed[e]=0
            ans=complete(fixed,W|{v,x},c[v],C,'uniform-odd-cut-switch')
            assert ans is not None
            return ans
    # No same-colour cut edge, so every neighbour is all-cross. Its star
    # complement is connected: each nontrivial old component minus its one
    # deleted terminal joins the two surviving neighbours of v.
    w=next(iter(W))
    assert all(c[z]!=c[w] for z,i in adj[w])
    ans=allcross_star(w,'uniform-neighbour-star')
    assert ans is not None
    return ans


def check_three_connected(n,es):
    vs=set(range(n));edges=[(u,v,()) for u,v in es]
    return all(len(components(vs-set(W),edges)[0])==1 for W in combinations(range(n),2))


def build_edges(es,c,types,rng):
    out=[]
    for (u,v),t in zip(es,types):
        l=rng.choice((2,4,6) if c[u]!=c[v] else (1,3,5))
        if t in (1,3):word=(t,)*l
        elif l>=2 and rng.randrange(2):word=(1,3)+(1,)*(l-2)
        else:word=(0,)*l
        out.append((u,v,word))
    return out


def star_cut_caps(left,right):
    """Replace two vertices of K3,3 with cubic 3-poles.
    Each input is (order, cubic edges), with vertex 0 deleted.
    The three remaining terminals attach to W=1,2,3.
    """
    es=[(0,w) for w in (1,2,3)];n=4
    for m,ee in (left,right):
        terminals=sorted(v if u==0 else u for u,v in ee if 0 in (u,v))
        assert len(terminals)==3
        remap={v:n+v-1 for v in range(1,m)}
        es += [(remap[u],remap[v]) for u,v in ee if u and v]
        es += [(w,remap[v]) for w,v in zip((1,2,3),terminals)]
        n+=m-1
    return n,sorted(tuple(sorted(e)) for e in es)


def run():
    rng=Random(2712272);branches=Counter();cases=0;physical=0
    def test(n,es,c,a,types):
        nonlocal cases,physical
        edges=build_edges(es,c,types,rng)
        ans,branch=cubic_witness(n,edges,a,c)
        physical+=verify(n,edges,a,c,ans);branches[branch]+=1;cases+=1
    k4=(4,list(combinations(range(4),2)))
    k33=(6,[(u,v) for u in range(3) for v in range(3,6)])
    cube=(8,[(u,u^b) for u in range(8) for b in (1,2,4) if u<(u^b)])
    petersen=(10,sorted({tuple(sorted((i,(i+1)%5))) for i in range(5)}|{(i,i+5) for i in range(5)}|{tuple(sorted((i+5,(i+2)%5+5))) for i in range(5)}))
    examples=[k4,k33,cube,petersen,star_cut_caps(k4,k4),star_cut_caps(k4,k33),star_cut_caps(k4,cube),star_cut_caps(k33,k33)]
    for n,es in examples:
        assert check_three_connected(n,es),(n,es)
        for c in product((0,1),repeat=n):
            # Uniform hardest type/offset and every physical colour profile.
            test(n,es,c,[1]*n,[1]*len(es))
            if sum(c)%2:test(n,es,c,[3]*n,[3]*len(es))
        for _ in range(50):
            c=[rng.randrange(2) for v in range(n)]
            test(n,es,c,[rng.randrange(4) for v in range(n)],[rng.choice((0,1,3)) for e in es])
    # Force the mixed-majority two-mark branch on Petersen: only 0--1 is
    # minority, all other incident edges at 0 and 1 cross physical colours.
    n,es=petersen; e0=es.index((0,1));c=[0]*n
    forced={w if u in (0,1) else u for u,w in es if (u in (0,1))!=(w in (0,1))}
    for w in forced:c[w]=1
    if sum(c)%2==0:c[next(w for w in range(2,n) if w not in forced)]=1
    for minority in (0,3):
        ty=[1]*len(es);ty[e0]=minority
        for t in (1,3):
            test(n,es,c,[t]*n,[((x+2)%4 if x else 0) if t==3 else x for x in ty])
    # Force neighbour-star repair: two cube-minus-vertex caps, all paths
    # physically odd. Their four centre-colour vertices are both even.
    n,es=star_cut_caps(cube,cube);assert check_three_connected(n,es)
    c=[0,1,1,1]+[int(bin(v).count('1')%2==0) for _ in range(2) for v in range(1,8)]
    assert sum(c)%2 and all(c[u]!=c[v] for u,v in es)
    for t in (1,3):test(n,es,c,[t]*n,[t]*len(es))
    # Prism graphs: independent arbitrary local offsets and deliberate hard
    # profiles, each side has matching or monochrome type patterns.
    for k in range(3,21):
        n=2*k;es=sorted({tuple(sorted((i,(i+1)%k))) for i in range(k)}|{tuple(sorted((i+k,(i+1)%k+k))) for i in range(k)}|{(i,i+k) for i in range(k)})
        assert check_three_connected(n,es)
        for _ in range(80):
            c=[rng.randrange(2) for v in range(n)]
            test(n,es,c,[rng.randrange(4) for v in range(n)],[rng.choice((0,1,3)) for e in es])
            test(n,es,c,[1]*n,[1]*len(es))
            # Uniform majority except selected minority edges, which form a matching.
            types=[rng.choice((0,3)) if u<k<=v else 1 for u,v in es]
            test(n,es,c,[1]*n,types)
    print('cubic cases',cases,'physical edge checks',physical,'branches',dict(branches),'PASS')
if __name__=='__main__':run()
