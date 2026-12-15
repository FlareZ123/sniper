#!/usr/bin/env python3
"""A66 q88 necessary projection: distinct zeros, pathless orbits, light source.
Uses A90 level 2 unchanged. No hidden vertex closure or host size bound.
See im-results/q88-pathless-charge-agent66.md for actual-host bridge.
"""
from itertools import combinations, permutations
import four6_projection90 as base

BASE_BUILD = base.build

def cases():
    return [(b,n) for b in range(7) for n in range(5,11) if n+2*b<=19]

def build(profile, B, n, level=2, *, fixed_mask=None):
    if profile != 'q88' or level < 2 or (B,n) not in cases():
        raise ValueError('only q88, level >=2, necessary support cover')
    q = BASE_BUILD(profile,B,n,level,fixed_mask=fixed_mask)
    T=q.true; Z=-T; I=tuple(range(4)); S=tuple(range(4,4+n)); W=I+S
    arcs=tuple((a,b) for a in I for b in I if a!=b)
    def R(a,b):
        if a not in I or a==b:return Z
        if fixed_mask is not None and b in I:return T if fixed_mask>>arcs.index((a,b))&1 else Z
        return q.v(('R',a,b))
    def F(a,b,c):return Z if len({a,b,c})<3 else q.v(('F',*sorted((a,b)),c))
    def G(a,b,c):return Z if len({a,b,c})<3 else q.v(('G',a,*sorted((b,c))))
    def E(a,b):return Z if a==b else q.v(('E',*sorted((a,b))))
    def Q(a,b):return q.conj(E(a,b),-R(a,b))
    def Tag(i,a,v):return q.conj(R(i,a),-R(a,i),F(i,a,v)) if len({i,a,v})==3 else Z
    def Pa(v,a,b):return q.conj(F(a,b,v),Q(a,v),Q(b,v),Q(a,b),Q(b,a),E(v,a),E(v,b)) if len({v,a,b})==3 else Z
    ts={v:[(i,a,Tag(i,a,v)) for i in I for a in W if len({i,a,v})==3] for v in W}
    odd={v:q.v(('odd',v)) for v in W}
    maxu=max(6,48-4*B-2*(n+1))
    deg={v:q.thresholds([t for i,a,t in ts[v]],maxu+1) for v in W}
    zero={(i,v):q.conj(R(i,v),-q.disj(*[t for j,a,t in ts[v] if j==i])) for v in W for i in I if i!=v}
    zs={v:[zero[i,v] for i in I if i!=v] for v in W}
    recv={v:q.disj(*zs[v]) for v in W}
    lights={v:q.conj(odd[v],-deg[v][3]) for v in S}
    q.max(list(lights.values()),1)
    # Full-slot and deficit-slot charges, exactly the distinct-recipient proof.
    q.max(list(recv.values()),2*B)
    full=q.thresholds(list(recv.values()),2*B)[2*B]
    q.max(list(zero.values()),2*B,full)
    pterms=[deg[v][2*j] for v in (2,3) for j in range(1,maxu//2+1)]
    bare=[odd[v] for v in S for _ in range(2)]+[odd[0],odd[1]]+pterms
    charge=bare+[recv[2],recv[3]]
    q.max(charge,24-n-2)
    q.max(charge+[-recv[v] for v in W]+[-lights[v] for v in S],24-n-2-2*B+len(W)+len(S))
    q.max(bare+zs[2]+zs[3],24-n-2,full)
    # Mixed-zero Hall caps, including independent pairs involving bad zeros.
    mus={i:{j:q.conj(R(i,j),R(j,i)) for j in I if j!=i} for i in I}
    mt={i:q.thresholds(list(mus[i].values()),4) for i in I}
    for i in I:
        V=tuple(v for v in W if v!=i)
        for m,cap in enumerate((0,1,2,4) if i<2 else (0,1,3,4)):
            q.max([zero[i,v] for v in V],cap,q.conj(mt[i][m],-mt[i][m+1]))
        for v,w in combinations(V,2):
            ind=q.conj(zero[i,v],zero[i,w],-F(i,v,w),-F(i,w,v))
            witnesses=[q.conj(mus[i][j],q.disj(F(i,j,v),F(i,j,w))) for j in I if j!=i]
            q.min(witnesses,2,ind)
    # A90 singleton light normal form, specialized to four sites.
    for v in S:
        selectors=[]
        for x in S:
            if x==v:continue
            sel=q.v(('A66lightSource',v,x));selectors.append(sel);q.add(-sel,lights[v])
            q.add(-sel,E(v,x))
            for i in I:
                q.add(-sel,G(v,i,x));q.add(-sel,G(x,i,v))
                q.eq(F(v,x,i),zero[i,v],sel)
                q.eq(F(i,v,x),-zero[i,v],sel)
                q.eq(Tag(i,x,v),-zero[i,v],sel)
            for i,a,t in ts[v]:
                if a!=x:q.add(-sel,-t)
        q.add(-lights[v],*selectors);q.max(selectors,1)
    # A66 pathless classification: only (m=2,even,pure6) or
    # (m=3,odd,mixed10), both with no asymmetric incoming incidences.
    # The third local possibility (short6 plus full10) is excluded by charge.
    transports={v:[] for v in W}
    for i in (2,3):
        pathless=-deg[i][2]; pure=q.conj(pathless,-odd[i]); mixed=q.conj(pathless,odd[i])
        q.add(-pathless,mt[i][2]);q.eq(odd[i],mt[i][3],pathless)
        if B<3:q.add(-pure)
        if B<5:q.add(-mixed)
        for j in I:
            if j!=i:q.add(-pathless,-R(j,i),R(i,j))
        V=tuple(a for a in W if a!=i)
        good={a:q.conj(R(i,a),-R(a,i)) for a in V}
        tr={}
        for a,b in permutations(V,2):
            t=tr[a,b]=q.v(('A66pathlessTransport',i,a,b));transports[b].append(t)
            q.add(-t,pathless);q.add(-t,good[a]);q.add(-t,good[b])
            q.add(-t,F(i,a,b));q.add(-t,-F(i,b,a));q.add(-t,-G(b,i,a))
            for c in V:
                if c not in (a,b):q.add(-t,-F(i,a,c),F(a,b,c))
            common=[q.conj(Pa(i,a,c),Pa(i,c,b)) for c in V if c not in (a,b)]
            q.add(-pure,-t,*common)
            q.add(-pure,-good[a],-good[b],-F(i,a,b),*common)
            q.add(-mixed,-good[a],-good[b],-Pa(i,a,b))
        for a in V:
            gate=q.conj(pathless,good[a]); q.exact([tr[a,b] for b in V if b!=a],1,gate)
            q.exact([tr[b,a] for b in V if b!=a],1,gate)
            q.exact([q.conj(good[b],Pa(i,a,b)) for b in V if b!=a],2,q.conj(pure,good[a]))
        # Mixed10 residual successor orbit has length five, not shorter cycles.
        for k in (3,4):
            for subset in combinations(V,k):
                for tail in permutations(subset[1:]):
                    cyc=(subset[0],)+tail
                    q.add(-mixed,*[-tr[cyc[j],cyc[(j+1)%k]] for j in range(k)])
    for v in W:
        tt=q.thresholds(transports[v],2)
        for k in (1,2):q.add(-tt[k],deg[v][2*k])
    return q

if __name__=='__main__':
    base.build=build
    base.main()
