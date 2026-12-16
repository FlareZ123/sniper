#!/usr/bin/env python3
"""Independent literal regression for fixed-size SCC envelopes and hybrid templates."""
from itertools import combinations, product
from random import Random
from check_gateway_reachability import Carousel, literal, compositions
from check_feedback_one import Hub, mask, tup, le

def greedy_ranges(lo,hi,P,Q,k):
    vals=[]
    for r in range(k+1):
        for t in range(k-r+1):
            last=-10**9
            ok=True
            for j in range(k):
                a,b=lo[j],hi[j]
                if j<t:b=min(b,P-1)
                elif j<t+r:a=max(a,P);b=min(b,Q)
                else:a=max(a,Q+1)
                last=max(last+1,a)
                if last>b:ok=False;break
            if ok:vals.append(r);break
    return vals

def envelopes(g,z,k):
    gs=g.gateways(k)
    todo=[z];seen={z};env=[]
    for w in todo:
        for s,a in g.run(w,k):
            q=s//g.m
            env.append((s%g.m,tuple(v-q*g.n for v in a)))
            for t in range(s-g.p,s):
                if a[-2]<=g.r(t):
                    v=gs[t%g.m]
                    if v not in seen:seen.add(v);todo.append(v)
    return env

def carousel_ranges(g,z,k):
    # Reverse all expanded vertex positions: old vertex i <-> new N-1-i.
    if all(g.o(t)>=k for t in range(g.m)):
        active=[s for s in range(g.m) if g.r(s)-g.l(s)+1>=k]
        return tuple((min(max(0,k-(g.r(s)-g.l(s)+1-g.w[i])) if (i-s)%g.m<=g.p else 0 for s in active),
                      max(min(k,g.w[i]) if (i-s)%g.m<=g.p else 0 for s in active)) for i in range(g.m))
    rev=Carousel(tuple(reversed(g.w)))
    rz=mask(g.n-1-i for i in tup(z))
    A=envelopes(g,z,k); B=envelopes(rev,rz,k)
    values=[set() for _ in range(g.m)]
    for s,a in A:
        for j,b in B:
            last=g.m-1-j
            d=(last-s)%g.m
            if d>g.p:continue
            last=s+d
            C=g.n-1+(last//g.m)*g.n
            lo=list(a);hi=[C-v for v in reversed(b)]
            for q in range(k):
                lo[q]=max(lo[q],g.l(s));hi[q]=min(hi[q],g.r(s))
            hi[0]=min(hi[0],g.l(s+1)-1)
            lo[-1]=max(lo[-1],g.l(last));hi[-1]=min(hi[-1],g.l(last+1)-1)
            # Check nonempty first; occupancy zero on outside blocks only then.
            cur=-10**9
            for q in range(k):
                cur=max(cur+1,lo[q])
                if cur>hi[q]:break
            else:
                for i in range(g.m):
                    t=s+(i-s)%g.m
                    if t>last:values[i].add(0)
                    else:values[i].update(greedy_ranges(lo,hi,g.l(t),g.l(t+1)-1,k))
    assert all(values),("empty envelope intersection",g.w,z,k)
    return tuple((min(v),max(v)) for v in values)

def comps_of(adj,L,U):
    # Independent literal adjacency: exhaustive subsets and direct arcs.
    from check_gateway_reachability import acyclic
    ss=[s for s in range(1<<len(adj)) if L<=s.bit_count()<=U and acyclic(adj,s)]
    st=set(ss);edges={}
    for s in ss:
        e=[]
        for i in range(len(adj)):
            if s^(1<<i) in st:e.append(s^(1<<i))
            if s>>i&1:
                for j in range(len(adj)):
                    if adj[i]>>j&1 and not s>>j&1 and s^(1<<i)^(1<<j) in st:
                        e.append(s^(1<<i)^(1<<j))
        edges[s]=e
    out={}
    for s in ss:
        seen={s};todo=[s]
        for a in todo:
            for b in edges[a]:
                if b not in seen:seen.add(b);todo.append(b)
        out[s]=seen
    return out

def macro_hybrid(adj,templates,L,U):
    cs=[c for c in templates if c.bit_count()>=L]
    edges=[]
    for a in cs:
        e=[]
        for j,b in enumerate(cs):
            inter=a&b
            if inter.bit_count()>=L or (L and any(adj[u]>>v&1 and
                (inter&~((1<<u)|(1<<v))).bit_count()>=L-1 for u in tup(a) for v in tup(b))):
                e.append(j)
        edges.append(e)
    reach=[]
    for i in range(len(cs)):
        seen={i};todo=[i]
        for a in todo:
            for b in edges[a]:
                if b not in seen:seen.add(b);todo.append(b)
        reach.append(seen)
    return cs,reach

def check_hybrid(adj,templates):
    comparisons=0
    for L in range(len(adj)+1):
        for U in range(L+1,len(adj)+1):
            r=comps_of(adj,L,U)
            cs,reach=macro_hybrid(adj,templates,L,U)
            containing={s:[i for i,c in enumerate(cs) if s&~c==0] for s in r}
            for a in r:
                assert containing[a]
                rr=set().union(*(reach[i] for i in containing[a]))
                got={b for b in r if any(j in rr for j in containing[b])}
                assert got==r[a],("hybrid",adj,L,U,a)
                comparisons+=len(r)
    return comparisons

def hub_ranges(h,z,k,blocks):
    cs,es,ds,adj=h.preprocess(k)
    if z&h.x:
        start=[j for j,c in enumerate(cs) if (z^h.x)&~c==0]
        end=start
    else:
        a=tup(z)
        start=[j for j,d in enumerate(ds) if any(le(a,b) for b in d)]
        end=[j for j,e in enumerate(es) if any(le(b,a) for b in e)]
    def walk(start,edges):
        seen=set(start);todo=list(start)
        for i in todo:
            for j in edges[i]:
                if j not in seen:seen.add(j);todo.append(j)
        return seen
    f=walk(start,adj);r=walk(end,[[i for i,e in enumerate(adj) if j in e] for j in range(len(cs))])
    values=[set() for _ in blocks]
    for j in f&r:
        c=cs[j]|h.x
        for i,B in enumerate(blocks):
            if B==h.x:values[i].add(1)
            else:
                a=(cs[j]&B).bit_count();b=(cs[j]&~B).bit_count()
                values[i].update(range(max(0,k-1-b),min(k-1,a)+1))
    low=[e for j in f for e in es[j]];high=[d for j in r for d in ds[j]]
    if not z&h.x:low.append(tup(z));high.append(tup(z))
    for a in low:
        for b in high:
            if not le(a,b):continue
            for i,B in enumerate(blocks):
                if B==h.x:values[i].add(0)
                else:
                    l=tup(B);values[i].update(greedy_ranges(a,b,l[0],l[-1],k))
    assert all(values),("hub empty SCC",h.word,z,k)
    return tuple((min(v),max(v)) for v in values)

def expected_ranges(r,z,blocks):
    C=[s for s in r[z] if z in r[s]]
    return tuple((min((s&B).bit_count() for s in C),max((s&B).bit_count() for s in C)) for B in blocks)

def main():
    cc=hc=hy=0
    for m in (3,5,7):
        for n in range(m,min(8,m+3)):
            for w in compositions(n,m):
                g=Carousel(w)
                blocks=[mask(range(g.l(i),g.l(i+1))) for i in range(m)]
                for k in range(2,n+1):
                    r=literal(g.adj,k)
                    for z in r:
                        got=carousel_ranges(g,z,k)
                        assert got==expected_ranges(r,z,blocks),("carousel",w,k,z,got,expected_ranges(r,z,blocks))
                        cc+=1
                if n<=6:hy+=check_hybrid(g.adj,[mask(j%g.n for j in range(g.l(i),g.r(i)+1)) for i in range(m)])
    for n in range(2,7):
        for middle in product((0,1),repeat=n-2):
            h=Hub((1,)+middle+(0,))
            # All maximal constant-orientation runs are chain blocks.
            blocks=[];a=0
            for i in range(1,n+1):
                if i==n or h.word[i]!=h.word[a]:
                    blocks.append(mask(range(a,i)));a=i
            blocks.append(h.x)
            for k in range(2,n+1):
                r=literal(h.adj,k)
                for z in r:
                    got=hub_ranges(h,z,k,blocks)
                    assert got==expected_ranges(r,z,blocks),("hub",h.word,k,z,got,expected_ranges(r,z,blocks))
                    hc+=1
            if n<=5:
                templates=[(1<<n)-1]+[h.x|mask(i for i in range(n) if (i<t and not h.word[i]) or (i>=t and h.word[i])) for t in range(n+1)]
                hy+=check_hybrid(h.adj,templates)
    print("PASS carousel SCC range queries",cc,"feedback-one range queries",hc,"hybrid ordered-pair comparisons",hy)

if __name__=="__main__":main()
