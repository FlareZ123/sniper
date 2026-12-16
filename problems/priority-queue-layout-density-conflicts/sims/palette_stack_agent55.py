#!/usr/bin/env python3
"""Exact weighted palette-stack counting; stdlib reference, Agent55."""
from collections import defaultdict
from functools import lru_cache
import random, itertools, sys
sys.setrecursionlimit(100000)

def stack_local(events, free, heights, ends, lists, weights, tracks, alpha, stats=None):
    """events: ('v',i) or ('p',coordinate,child_function).
    Integer anchors; inclusive endpoint indices. Geometry indexed by (i,c).
    tracks maps eligible nonfree (i,c) to a compact slot; child_function takes beta.
    """
    k = len(alpha)
    own = [a[1] for a in events if a[0]=='v']
    pad = max(1, sum(free in lists[i] for i in own))
    slots = max(tracks.values(), default=-1)+1
    invcol = [None]*slots
    for (_,c),s in tracks.items():
        assert invcol[s] in (None,c)
        invcol[s]=c
    steps = []
    for ev in events:
        p = ev[1]
        q = len(steps)+pad
        steps.extend([('expire',p,q)]*pad)
        if ev[0]=='p':
            steps.append(('probe',p,ev[2]))
        else:
            assert ev[0]=='v'
            nxt = q+pad+2
            steps.append(('choose',p,nxt))
            push = q+pad+1
            steps.extend([('dom',p,push)]*pad)
            steps.append(('push',p))
    L = len(steps)+pad
    steps.extend([('flush',L)]*pad)
    def beta(p, st, top):
        b=list(alpha)
        if top!=-1:
            assert ends[top,free]>=p
            b[free]=min(b[free], heights[top,free])
        for i,c in zip(st,invcol):
            if i!=-1 and ends[i,c]>=p:
                b[c]=min(b[c],heights[i,c])
        return tuple(b)
    def transitions(t,st,g):
        ev=steps[t]
        ty=ev[0]
        if ty=='expire':
            _,p,jump=ev
            if g!=-1 and ends[g,free]<p:
                yield 'pop',t+1,st,-1,1
            else:
                yield 'stay',jump,st,-1,1
        elif ty=='choose':
            _,i,nxt=ev
            b=beta(i,st,g)
            for c in lists[i]:
                w=weights[i,c]
                if not w or heights[i,c]>=b[c]:
                    continue
                if c==free:
                    yield 'stay',t+1,st,-1,w
                else:
                    z=list(st); z[tracks[i,c]]=i
                    yield 'stay',nxt,tuple(z),-1,w
        elif ty=='dom':
            _,i,jump=ev
            if g!=-1 and ends[g,free]<=ends[i,free]:
                yield 'pop',t+1,st,-1,1
            else:
                yield 'stay',jump,st,-1,1
        elif ty=='push':
            yield 'push',t+1,st,ev[1],1
        elif ty=='probe':
            _,p,func=ev
            w=func(beta(p,st,g))
            if w: yield 'stay',t+1,st,-1,w
        else:
            assert ty=='flush'
            if g==-1:
                yield 'stay',ev[1],st,-1,1
            else:
                yield 'pop',t+1,st,-1,1
    @lru_cache(None)
    def ret(t,st,g):
        if t==L:
            return {(L,st):1} if g==-1 else {}
        out=defaultdict(int)
        for ty,u,a,v,w in transitions(t,st,g):
            assert u>t
            if ty=='pop':
                assert g!=-1
                out[u,a]+=w
            elif ty=='stay':
                for z,b in ret(u,a,g).items():
                    out[z]+=w*b
            else:
                assert ty=='push' and v!=-1
                for (j,h),b in ret(u,a,v).items():
                    for z,c in ret(j,h,g).items():
                        out[z]+=w*b*c
        return dict(out)
    result=sum(ret(0,(-1,)*slots,-1).values())
    if stats is not None:
        stats.append((len(events),free,slots,ret.cache_info().currsize,L))
    return result

def make_tracks(C,free,k,lists,heights,ends):
    tracks={}; offset=0
    q=[]
    for c in range(k):
        rank={}
        for i in C:
            if c in lists[i]:
                rank[i]=1+max((r for j,r in rank.items()
                  if heights[j,c]>heights[i,c] and ends[j,c]>ends[i,c]),default=0)
        q.append(max(rank.values(),default=0))
        if c!=free:
            for i,r in rank.items(): tracks[i,c]=offset+r-1
            offset+=q[-1]
    return tracks,q

def components(lists,ends):
    n=len(lists)
    parent=list(range(n))
    def find(i):
        while parent[i]!=i:
            parent[i]=parent[parent[i]]; i=parent[i]
        return i
    for i in range(n):
        for j in range(i+1,n):
            if any(j<=ends[i,c]<ends[j,d] for c in lists[i] for d in lists[j]):
                a,b=find(i),find(j)
                if a!=b: parent[a]=b
    groups=defaultdict(list)
    for i in range(n): groups[find(i)].append(i)
    C=sorted(groups.values(),key=lambda g:g[0])
    E=[max(ends[i,c] for i in g for c in lists[i]) for g in C]
    children=[[] for _ in C]; roots=[]
    for j,g in enumerate(C):
        a=g[0]
        candidates=[i for i in range(j) if C[i][0]<a<=E[i]]
        if candidates:
            assert all(E[i]>=E[j] for i in candidates)
            i=max(candidates,key=lambda i:C[i][0])
            assert all(not (a<=v<=E[j]) for v in C[i])
            children[i].append(j)
        else: roots.append(j)
    return C,E,children,roots

def forest_count(k,lists,heights,ends,weights,stats=None):
    n=len(lists)
    if n==0: return 1
    C,E,children,roots=components(lists,ends)
    infos=[]
    for g in C:
        _,q=make_tracks(g,-1,k,lists,heights,ends)
        free=max(range(k),key=lambda c:q[c])
        tr,q=make_tracks(g,free,k,lists,heights,ends)
        infos.append((free,tr,q))
    sentinel=1+max(heights.values(),default=0)
    @lru_cache(None)
    def count(j,alpha):
        free,tr,_=infos[j]
        ev=[('v',i) for i in C[j]]
        for x in children[j]:
            ev.append(('p',C[x][0],lambda beta,x=x:count(x,beta)))
        ev.sort(key=lambda t:t[1])
        return stack_local(ev,free,heights,ends,lists,weights,tr,alpha,stats)
    out=1
    for j in roots: out*=count(j,(sentinel,)*k)
    return out

def literal_count(k,lists,heights,ends,weights,probes=(),alpha=None):
    n=len(lists)
    if alpha is None: alpha=(1+max(heights.values(),default=0),)*k
    out=0
    for word in itertools.product(*lists):
        if any(heights[i,c]>=alpha[c] for i,c in enumerate(word)): continue
        if any(c==word[j] and j<=ends[i,c] and heights[i,c]<heights[j,c]
              for i,c in enumerate(word) for j in range(i+1,n)): continue
        w=1
        for i,c in enumerate(word): w*=weights[i,c]
        for p,f in probes:
            b=list(alpha)
            for i,c in enumerate(word):
                if i<p<=ends[i,c]: b[c]=min(b[c],heights[i,c])
            w*=f(tuple(b))
        out+=w
    return out

def family(m,s,rotations=1,hubs=0):
    """Modified A55 separation family, with all vertices eligible for hard color."""
    lists=[]; heights={}; ends={}; weights={}; roles=[]
    def add_block(name,j,colors,base):
        indices=[]
        for t in range(s):
            i=len(lists); indices.append(i); lists.append(tuple(colors)); roles.append((name,j,t))
            for c in colors: heights[i,c]=base+s-t; ends[i,c]=i; weights[i,c]=1
        return indices
    # Hub height bands below all block heights, independent.
    for t in range(hubs):
        i=len(lists); lists.append(tuple(range(3))); roles.append(('H',-1,t))
        for c in range(3): heights[i,c]=hubs-t; ends[i,c]=i; weights[i,c]=1
    for z in range(rotations):
        perm=lambda c:(c+z)%3
        base=hubs+1+z*(4*m+5)*s
        A=add_block('A',z,range(3),base)
        U={}
        for i in range(m,0,-1):
            U[i]=add_block('U',i,[perm(0),perm(1)],base+3*i*s)
        B=add_block('B',z,[perm(0),perm(2)],base+(3*m+3)*s)
        V={};T={}
        for i in range(1,m+1):
            V[i]=add_block('V',i,[perm(0),perm(2)],base+(3*i+1)*s)
            T[i]=add_block('T',i,range(3),base+(3*i+2)*s)
        for a in A:
            for c in lists[a]: ends[a,c]=U[1][-1]
        for i in range(1,m+1):
            for a in U[i]:
                for c in lists[a]: ends[a,c]=V[i][-1]
            for a in V[i]:
                for c in lists[a]: ends[a,c]=T[i][-1]
        # All copies use the same literal full-graph diagram. At irrelevant
        # palette colors, extra reach creates no extra edge because height tests.
    for i in range(hubs):
        for c in lists[i]: ends[i,c]=len(lists)-1
    # Shrink every copy to its last actual same-palette neighbor.
    # This preserves all eligible conflicts and avoids artificial defects.
    old=ends.copy()
    for (i,c),e in old.items():
        ends[i,c]=max([i]+[j for j in range(i+1,e+1)
                         if c in lists[j] and heights[i,c]<heights[j,c]])
    return lists,heights,ends,weights,roles

def family_formula(m,s,rotations,hubs):
    def blocks(size,palette,forbid=0):
        palette &= ~forbid
        if not size: return [(0,1)]
        out=[]
        for mask in range(1,8):
            if mask & ~palette: continue
            t=mask.bit_count()
            # Number of onto maps to the specified t colors.
            val=sum((-1)**j*__import__('math').comb(t,j)*(t-j)**size
                    for j in range(t+1))
            if val: out.append((mask,val))
        return out
    total=0
    for H,hweight in blocks(hubs,7):
        z=hweight
        for r in range(rotations):
            Ucol=(1<<r%3)|(1<<(r+1)%3)
            BVcol=(1<<r%3)|(1<<(r+2)%3)
            val=0
            for A,aw in blocks(s,7,H):
                for B,bw in blocks(s,BVcol,H):
                    uv=0
                    for U,uw in blocks(s,Ucol,H|A|B):
                        for V,vw in blocks(s,BVcol,H|U):
                            for T,tw in blocks(s,7,H|V):
                                uv+=uw*vw*tw
                    val+=aw*bw*uv**m
            z*=val
        total+=z
    return total

def family_tests():
    checked=0
    for m,s,r,hubs in [(2,1,1,0),(3,1,1,2),(4,1,1,1),
                        (3,2,1,2),(5,1,3,3),(7,1,3,2),
                        (3,3,3,2)]:
        ll,hh,ee,ww,roles=family(m,s,r,hubs)
        C,_,_,_=components(ll,ee)
        qs=[make_tracks(g,-1,3,ll,hh,ee)[1] for g in C]
        assert max(sum(q)-max(q) for q in qs)<=2
        for c in range(r):
            assert max(q[c] for q in qs)>=m
        stats=[]
        a=forest_count(3,ll,hh,ee,ww,stats)
        b=family_formula(m,s,r,hubs)
        assert a==b and a>0,(m,s,r,hubs,a,b)
        checked+=1
        print('family',m,s,r,hubs,'n',len(ll),'states',sum(t[3] for t in stats),'count bits',a.bit_length(),'PASS')
    print('separation families',checked,'PASS')

def tests(seed=55,cases=1000):
    rng=random.Random(seed)
    num=0; probe_num=0
    for rep in range(cases):
        n=rng.randrange(1,9); k=rng.randrange(2,5)
        lists=[tuple(c for c in range(k) if rng.random()<.66) or (rng.randrange(k),) for i in range(n)]
        H={}; E={}; W={}
        for c in range(k):
            elig=[i for i in range(n) if c in lists[i]]
            h=list(range(1,len(elig)+1));rng.shuffle(h)
            for i,x in zip(elig,h):
                H[i,c]=x;E[i,c]=rng.randrange(i,n);W[i,c]=rng.randrange(4)
        actual=forest_count(k,lists,H,E,W)
        want=literal_count(k,lists,H,E,W)
        assert actual==want,(rep,n,k,actual,want,lists,H,E,W)
        num+=1
        # Independent arbitrary child/probe weights and inherited heights
        if rep%2==0:
            free=rng.randrange(k)
            alpha=tuple(rng.randrange(1,n+2) for _ in range(k))
            # Use coordinates twice anchors, so probes lie strictly between
            # consecutive anchors. Convert dictionaries and event labels.
            ll={2*i:lists[i] for i in range(n)}
            hh={(2*i,c):h for (i,c),h in H.items()}
            ee={(2*i,c):2*e+1 for (i,c),e in E.items()}
            ww={(2*i,c):w for (i,c),w in W.items()}
            f=lambda b: (sum((j+1)*x for j,x in enumerate(b))%5)
            probes=[(2*i+1,f) for i in range(n) if rng.random()<.4]
            ev=sorted([('v',2*i) for i in range(n)]+[('p',p,func) for p,func in probes],key=lambda t:t[1])
            tr,_=make_tracks(list(range(0,2*n,2)),free,k,ll,hh,ee)
            actual=stack_local(ev,free,hh,ee,ll,ww,tr,alpha)
            # Directly compute the probe factor from the literal selected
            # earlier intervals at each odd coordinate.
            want=0
            for word in itertools.product(*lists):
                if any(H[i,c]>=alpha[c] for i,c in enumerate(word)):continue
                if any(c==word[j] and j<=E[i,c] and H[i,c]<H[j,c]
                       for i,c in enumerate(word) for j in range(i+1,n)):continue
                z=1
                for i,c in enumerate(word): z*=W[i,c]
                for p,func in probes:
                    b=list(alpha)
                    for i,c in enumerate(word):
                        if 2*i<p<=2*E[i,c]+1: b[c]=min(b[c],H[i,c])
                    z*=func(tuple(b))
                want+=z
            assert actual==want,(rep,'probe',actual,want)
            probe_num+=1
    print('random exact forest',num,'probe',probe_num,'PASS')
if __name__=='__main__':
    tests()
    family_tests()
