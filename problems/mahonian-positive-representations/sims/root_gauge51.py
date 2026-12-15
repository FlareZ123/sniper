"""Exact two-root MAK gauge and targeted A62 failure replay (Agent 51).
All coefficients, rank comparisons, distances and graph tests are integral.
The 140 old passes transfer by the analytic nonnegative correction; only the
46 failures from run 49440354285 are retested with the *new* kernel.
"""
from collections import Counter
from itertools import permutations
import argparse
import mak_clip62 as base

OLD_FAILURES = (
    'gap:12', 'gap:15', 'gap:17', 'gap:19', 'gap:20', 'gap:21', 'gap:22', 'gap:23',
    'new55:0rev', 'new55:1rev', 'one:10', 'one:13', 'one:14', 'one:15', 'one:2',
    'one:5', 'one:6', 'one:7', 'rot:shell10 R 192', 'rot:shell18 L 264',
    'rot:shell19 L 264', 'rot:shell26 R 552', 'rot:shell27 R 552',
    'rot:shell28 R 504', 'rot:shell31 R 264', 'rot:shell32 L 264',
    'rot:shell38 L 360', 'rot:shell39 L 264', 'rot:shell45 R 480',
    'rot:shell48 L 480', 'rot:shell9 R 192', 'shell10', 'shell18', 'shell19',
    'shell26', 'shell27', 'shell28', 'shell31', 'shell32', 'shell38', 'shell39',
    'shell44', 'shell45', 'shell48', 'shell50', 'shell9'
)
GAP_FAILURES = {f'gap:{i}' for i in (12,15,17,19,20,21,22,23)}

def K(a,b,u,v):
    return int(a>b and a>v) + int(u>v and a<v)

def g(s,x,u,v):
    return 0 if x == s else K(s,x,u,v)

def left(a,b,u,v,s):
    return K(a,b,u,v) + g(s,a,u,v) - g(s,b,u,v)

def distance(a,b,x,s,t):
    if a == s or x == t:
        return 0
    assert b != s and t not in (a,b,s) and x not in (a,b,s)
    if a<s<b:
        return int(t<s) + int(x>t and a<t)
    if b<s<a:
        return int(s<t<a)
    if a>b:
        return int(t<a) + int(a<t<x)
    return 0

def root(a,b,u,v,s,t):
    return left(a,b,u,v,s) + distance(a,b,v,s,t) - distance(a,b,u,s,t)

def distance_diagnostic():
    """Finite exact shortest paths on rank alphabets with fresh low values."""
    fixed=list(permutations((0,3,6,9)))
    fixed += [(s,t,s,b) for s,t,b in permutations((0,3,6))]
    rows=edges=0
    for s,t,a,b in fixed:
        vs=tuple(x for x in range(-3,13) if x not in (s,a,b))
        assert t in vs
        w={(u,v):left(a,b,u,v,s) for u in vs for v in vs if u!=v}
        assert min(w.values())>=0
        # Exact Floyd/Bellman relaxation for distance to a fixed target.
        d={u:(0 if u==t else 10000) for u in vs}
        for _ in vs:
            for (u,v),c in w.items():
                d[u]=min(d[u],c+d[v])
        assert all(d[u]==distance(a,b,u,s,t) for u in vs),(s,t,a,b,d)
        for (u,v),c in w.items():
            assert d[u]<=c+d[v]
            assert root(a,b,u,v,s,t)==c+d[v]-d[u]>=0
            edges+=1
        rows+=len(vs)
    # Verify the bounded-kernel dummy-cycle condition for K=2, with
    # arbitrary context order s,t. Both dummy roots lie below all real values.
    types=0
    for s,t,a,b,u,v in permutations(range(6)):
        ze=((( -2,a),1),((a,b),1),((-2,b),-1))
        zf=((( -1,u),1),((u,v),1),((-1,v),-1))
        z=sum(c*d*(root(x,y,z,w,s,t)-K(x,y,z,w))
              for (x,y),c in ze for (z,w),d in zf)
        assert z==0
        beta=sum(K(x,y,z,w) for x,y in ((a,b),(b,a)) for z,w in ((u,v),(v,u)))
        assert 0<=root(a,b,u,v,s,t)<=beta<=3
        types+=1
    print('exact root distances',rows,'vertices',edges,'edges; dummy gauge types',types,flush=True)

def root_long(w,L,k):
    lo=k;hi=len(w)-k-1;s,t=w[lo],w[hi]
    ans=0
    for i in range(lo,hi+1):
        for j in range(i+L,hi+1):
            c=root(w[i],w[i+1],w[j-1],w[j],s,t)
            assert c>=0
            ans+=c
    return ans

def local_correction(w,L,k):
    lo=k;hi=len(w)-k-1;s,t=w[lo],w[hi]
    a=sum(g(s,w[j-L+1],w[j-1],w[j]) for j in range(lo+L,hi+1))
    b=sum(distance(w[i],w[i+1],w[i+L-1],s,t) for i in range(lo,hi-L+1))
    assert a>=0 and b>=0
    return a+b

_original_cost=base.Context.cost

def install_gauge(L):
    """Add the two telescoped, local nonnegative terms to A62's residual."""
    def cost(self,win,phase):
        q,f=_original_cost(self,win,phase)
        k=self.strip
        s=self.markers[k];t=self.markers[self.m-k-1]
        if len(win)==L:
            if win[-1] not in self.removed and self.position(win[0])>self.pos[s]:
                q+=g(s,win[0],win[-2],win[-1])
            if win[0] not in self.removed and self.position(win[-1])<self.pos[t]:
                q+=distance(win[0],win[1],win[-1],s,t)
        return q,f
    base.Context.cost=cost

def literal_paths(L,k,maxn):
    checked=0
    for n in range(2*(k+1),maxn+1):
        for w in permutations(range(n)):
            literal=base.clip(w,L,k)
            qlong=base.clip(w,n)-literal
            rr=root_long(w,L,k)
            c=local_correction(w,L,k)
            assert 0<=rr<=qlong and qlong-rr==c,(w,L,k,qlong,rr,c)
            assert base.path_features(w,L,k)==(literal+c,base.raw(w)),(w,L,k)
            checked+=1
    print('literal root paths',checked,'span',L,'strip',k,flush=True)

def long_patterns(L,k):
    """Every long pair gets one padding and one anchor-overlap configuration."""
    h=k+1;cert=Counter()
    for left_touch in (False,True):
        for right_touch in (False,True):
            P=tuple(range(h))
            astart=h-int(left_touch)
            A=tuple(range(astart,astart+L-1))
            B=(A[-1]+1,A[-1]+2)
            vstart=B[-1]+1-int(right_touch)
            V=tuple(range(vstart,vstart+h))
            n=V[-1]+1
            mask=0
            for block in (P,A,B,V):
                for i,j in zip(block,block[1:]):
                    assert j==i+1
                    mask|=1<<i
            for p in permutations(range(n)):
                c=root(p[A[0]],p[A[1]],p[B[0]],p[B[1]],p[P[-1]],p[V[0]])
                assert c>=0
                if c:
                    cert[(p,mask,True,True)]+=c
    return cert

def certificate(W,L,k):
    h=k+1;cert=long_patterns(L,k)
    for order in permutations(range(2*h)):
        C,states,E,t=graph=base.graph(order,L,k,True)
        D,why=base.potential(graph,W)
        assert why=='pass',(order,why)
        for u,v,c,f,pat in E:
            z=c+sum(W[i] for i in f)+D[u]-D[v]
            assert z>=0
            if z:
                cert[pat]+=z
        if D[t]:
            cert[C.pattern(())]+=D[t]
    for n in range(4,2*h):
        for w in permutations(range(n)):
            z=base.score(w,W)
            assert z>=0
            if z:
                cert[w,(1<<(n-1))-1,True,True]+=z
    return cert

def targeted(L,k,maxn,cert_maxn,cert_label=None):
    catalogue=dict(base.catalogue())
    assert len(OLD_FAILURES)==len(set(OLD_FAILURES))==46
    assert set(OLD_FAILURES)<=catalogue.keys()
    W={name:base.expand(catalogue[name]) for name in OLD_FAILURES}
    rows,ls,rs=base.spaces()
    joint={n for n,w in W.items()
           if (lambda z:not base.contains(ls,z) and not base.contains(rs,z))
              ([sum(a*b for a,b in zip(w,row)) for row in rows])}
    assert len(joint)==1,sorted(joint)
    W['MAK-check']=base.expand('c'*34)
    W['A14-check']=base.obstruction14()
    active=set(W);failure={};N=E=0
    for order in permutations(range(2*(k+1))):
        graph=base.graph(order,L,k);N+=len(graph[1]);E+=len(graph[2])
        for name in sorted(active):
            _,why=base.potential(graph,W[name])
            if why!='pass':
                active.remove(name);failure[name]=(why,order)
    assert 'MAK-check' in active and 'A14-check' not in active
    active.remove('MAK-check');failure.pop('A14-check')
    assert GAP_FAILURES<=active,(sorted(active),sorted(GAP_FAILURES-active))
    print('root graph states, edges',N,E,flush=True)
    print('new passes',len(active),'of 46; total at least',140+len(active),'of 186',flush=True)
    print('joint prior failure',sorted(joint),'new joint passes',sorted(active&joint),flush=True)
    print('new pass labels',sorted(active),flush=True)
    print('remaining labels',sorted(failure),flush=True)
    print('remaining witnesses (reason, marker order)',sorted(failure.items()),flush=True)
    if cert_maxn>=4:
        name=cert_label or next(iter(sorted(active&joint)),'gap:12')
        assert name in active,name
        cert=certificate(W[name],L,k)
        n=base.verify_certificate(cert,W[name],cert_maxn)
        print('materialized root certificate',name,'terms',len(cert),'literal checks',n,flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--span',type=int,default=3)
    p.add_argument('--strip',type=int,default=1)
    p.add_argument('--maxn',type=int,default=7)
    p.add_argument('--cert-maxn',type=int,default=7)
    p.add_argument('--cert-label')
    a=p.parse_args()
    assert a.span>=3 and a.strip>=1
    distance_diagnostic()
    install_gauge(a.span)
    literal_paths(a.span,a.strip,a.maxn)
    w=base.valley_chain(5,a.span+a.strip+4)
    assert local_correction(w,a.span,a.strip)==0
    assert base.score(w,base.obstruction14())-root_long(w,a.span,a.strip)<0
    targeted(a.span,a.strip,a.maxn,a.cert_maxn,a.cert_label)

if __name__=='__main__':
    main()
