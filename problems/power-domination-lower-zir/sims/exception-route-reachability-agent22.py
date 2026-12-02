"""Literal route-charge diagnostics for maximal ZIr sets; Python 3."""
import argparse, itertools, random
from collections import Counter

def vertices(b):
    while b:
        x=b&-b; b-=x; yield x.bit_length()-1

def mask(xs):
    b=0
    for x in xs:b|=1<<x
    return b

def close(g,b,eligible=None,chronology=False):
    if eligible is None:eligible=(1<<len(g))-1
    forces=[]
    while True:
        old=b
        for i in vertices(b&eligible):
            x=g[i]&~b
            if x and x&(x-1)==0:
                b|=x
                if chronology:forces.append((i,x.bit_length()-1))
        if b==old:return (b,forces) if chronology else b

def pd_initial(g,seeds):
    return seeds|mask(v for s in vertices(seeds) for v in vertices(g[s]))

def maximal(g,s):
    def zir(b):return all(not(close(g,b^(1<<v))>>v&1) for v in vertices(b))
    return zir(s) and all(not zir(s|(1<<v)) for v in range(len(g)) if not s>>v&1)

def greedy(g,rng):
    seq=list(range(len(g)));rng.shuffle(seq);b=0
    for v in seq:
        t=b|1<<v
        if all(not(close(g,t^(1<<u))>>u&1) for u in vertices(t)):b=t
    return b

def components(g,b):
    out=[]
    while b:
        todo=b&-b;comp=0
        while todo:
            v=next(vertices(todo));todo^=1<<v
            if comp>>v&1:continue
            comp|=1<<v;todo|=g[v]&b&~comp
        out.append(comp);b&=~comp
    return out

def graph(n,edges):
    g=[0]*n
    for x,y in edges:g[x]|=1<<y;g[y]|=1<<x
    assert max(map(int.bit_count,g),default=0)<=3
    return g

def explicit(pair_count):
    edges=[]; S=[]; Q=[]; n=0
    for i in range(2*pair_count):
        p,s,t,q=range(n,n+4);n+=4
        edges += [(p,s),(s,t),(t,q)];S += [s,t];Q.append(q)
        x,l1,l2,w,v,ell=range(n,n+6);n+=6
        edges += [(p,x),(x,l1),(x,l2),(p,w),(w,v),(v,ell),(v,q)]
    for i in range(pair_count):
        z=n;n+=1;edges += [(Q[2*i],z),(Q[2*i+1],z)]
    return graph(n,edges),mask(S)

def subdivided_routes(pair_count,length):
    # Each replacement route has length zero-matched exceptional edges.
    edges=[];S=[];n=0;arms=[]
    for arm in range(2*pair_count):
        p,s,t,q=range(n,n+4);n+=4
        edges.extend([(p,s),(s,t),(t,q)]);S.extend([s,t])
        x,l1,l2,w,v,ell=range(n,n+6);n+=6
        edges.extend([(p,x),(x,l1),(x,l2),(p,w),(w,v),(v,ell),(v,q)])
        arms.append(q)
    # Pair additional unmatched terminals within each arm (even length).
    # Thus deletion to recover the other arm's final terminal leaves every
    # core on the incoming arm unchanged.
    assert length%2==0
    for step in range(0,length,2):
        for arm in range(2*pair_count):
            a,s,t,b=range(n,n+4);n+=4;S.extend([s,t]);edges.extend([(a,s),(s,t),(t,b)])
            for qq in (a,b):
                z,v,leaf=range(n,n+3);n+=3
                edges.extend([(arms[arm],z),(z,v),(v,leaf),(v,qq)]);arms[arm]=qq
    for i in range(pair_count):
        z=n;n+=1;edges.extend([(arms[2*i],z),(arms[2*i+1],z)])
    return graph(n,edges),mask(S)

def route_test(g,S,stats,original=None):
    n=len(g);full=(1<<n)-1;k=S.bit_count();C,F=close(g,S,chronology=True)
    T=C&~mask(a for a,b in F);assert T.bit_count()==k
    B=full^C;W=pd_initial(g,C)&B;U=B^W
    D=mask(x for x in vertices(W) if (g[x]&U).bit_count()>=2)
    d=D.bit_count();stats['maximal' if original is None else 'inherited']+=1
    if not d:return 0,k
    stats['d>0']+=1
    origC,origD=(C,D) if original is None else original
    assert C&origC==origC and D==origD&~C
    m=max((close(g,origC|(1<<x))&origD).bit_count() for x in vertices(origD))
    if m==1:stats['m=1']+=1
    P=mask(next(vertices(g[x]&C)) for x in vertices(D));assert P.bit_count()==d
    Q=T&~P;q=Q.bit_count();R=W&~D
    support={next(vertices(g[x]&C)):x for x in vertices(D)}
    target={p:next(vertices(g[p]&R)) for p in vertices(P)}
    cs=components(g,R);ci={v:i for i,c in enumerate(cs) for v in vertices(c)}
    pps=[[p for p in target if ci[target[p]]==i] for i in range(len(cs))]
    c1=sum(len(ps)==1 for ps in pps);c2=sum(len(ps)>=2 for ps in pps)
    assert all(len(ps)<=m for ps in pps)
    seeds=D|Q;covered=set();routes=[];e=0;ext=0;exception_supports=[]
    # Determine exceptional edges using the literal structure.
    for i,ps in enumerate(pps):
        if len(ps)>=2:
            covered.add(i);seeds|=cs[i]&-cs[i]
        if len(ps)!=1:continue
        p=ps[0];w=target[p]
        if g[w]&Q:continue
        v=next(vertices(g[w]&R));
        if not g[v]&U:continue
        assert cs[i].bit_count()==2
        qq=next(vertices(g[v]&Q));assert (g[qq]&B).bit_count()==2
        z=next(vertices((g[qq]&B)&~(1<<v)));assert ci[z]!=i
        assert seeds>>qq&1
        seeds^=1<<qq;seeds|=1<<v;covered.add(i)
        routes.append([support[p],qq,z]);e+=1;exception_supports.append(support[p])
    stats['exceptional tokens']+=e
    if e:stats['exceptional instances']+=1
    if e and m==1:stats['m=1 exception instances']+=1
    assert e<=min(d,q,c1)
    if m==1:assert d+2*e<=3*q
    # Each route has a unique current outgoing incidence. Recompute the
    # ordinary R-only observation after every replacement.
    def incoming():
        dct={i:[] for i in range(len(cs))}
        for j,(x,qq,z) in enumerate(routes):
            if ci[z] not in covered:dct[ci[z]].append(j)
        return dct
    def observed():
        b=pd_initial(g,seeds)
        assert T&~b==0
        return close(g,b,R)
    while True:
        ins=incoming();b=observed();changed=False
        for i,js in ins.items():
            if i in covered or pps[i] or len(js)!=1 or cs[i]&~b==0:continue
            j=js[0];x,qq,z=routes[j]
            assert cs[i].bit_count()==2
            v=next(vertices(cs[i]&~(1<<z)));assert g[v]&U
            q2=next(vertices(g[v]&Q));assert seeds>>q2&1
            z2=next(vertices((g[q2]&B)&~(1<<v)))
            seeds^=1<<q2;seeds|=1<<v;covered.add(i);routes[j]=[x,q2,z2]
            ext+=1;changed=True;break
        if not changed:break
    stats['route extensions']+=ext
    ins=incoming();b=observed();cost=0;two=0
    for i,js in ins.items():
        if i in covered:continue
        for j in js:
            x,qq,z=routes[j]
            assert (close(g,origC|1<<x)>>z)&1
            if pps[i]:
                assert x not in [support[p] for p in pps[i]]
                assert all(close(g,origC|1<<x)>>support[p]&1 for p in pps[i]),(g,S,cs[i],x)
                assert m>=len(pps[i])+1
        if cs[i]&~b==0:continue
        assert len(pps[i])<=1
        assert len(js)>=2-len(pps[i])
        if not pps[i]:two+=1
        seeds|=cs[i]&-cs[i];cost+=1
    stats['extra route seeds']+=cost
    stats['two-route collision seeds']+=two
    assert cost<=min(e,c1//2)
    assert close(g,pd_initial(g,seeds))==full,(g,S,seeds)
    assert seeds.bit_count()<=k+c2+min(e,c1//2)
    if m==1:
        assert not c2 and cost==two and cost<=e//2
        assert seeds.bit_count()<=k+k//4
        if cost:stats['m=1 nonzero route seeds']+=cost
        if e and original is None:
            x=exception_supports[0];K=close(g,C|1<<x)
            A=next((S^(1<<s))|1<<x for s in vertices(S) if close(g,(S^(1<<s))|1<<x)==K)
            e2,cost2=route_test(g,A,stats,(C,D))
            assert e2<=e-1 and cost2<=k+(e-1)//2
            stats['successful exception exchanges']+=1
    return e,seeds.bit_count()

def random_graph(rng,n):
    g=[0]*n
    def add(a,b):
        if a==b or g[a]>>b&1 or g[a].bit_count()==3 or g[b].bit_count()==3:return False
        g[a]|=1<<b;g[b]|=1<<a;return True
    # Vary number of two-leaf supports and density of the remaining core.
    ns=rng.randrange(1,max(2,n//6));core=n-3*ns
    if core<2:return g
    for v in range(1,core):
        if rng.random()<.88:
            avail=[i for i in range(v) if g[i].bit_count()<3]
            if avail:add(v,rng.choice(avail))
    for i in range(ns):
        s=core+3*i;add(s,s+1);add(s,s+2)
        avail=[v for v in range(core) if g[v].bit_count()<3]
        if avail:add(s,rng.choice(avail))
    for _ in range(rng.randrange(core//2,core*3)):
        a,b=rng.sample(range(core),2);add(a,b)
    return g

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--proposals',type=int,default=20000);ap.add_argument('--seed',type=int,default=220047);args=ap.parse_args()
    rng=random.Random(args.seed);stats=Counter()
    for n in range(1,6):
        g,S=explicit(n);assert maximal(g,S);route_test(g,S,stats)
    print('explicit',dict(stats),flush=True)
    for l in range(2,9,2):
        g,S=subdivided_routes(1,l)
        if maximal(g,S):route_test(g,S,stats)
        else:stats['nonmaximal route fixtures']+=1
    print('extended fixtures',dict(stats),flush=True)
    for i in range(args.proposals):
        g=random_graph(rng,rng.randrange(10,45));S=greedy(g,rng);route_test(g,S,stats)
        if (i+1)%5000==0:print(i+1,dict(stats),flush=True)
    print('PASS',dict(stats),flush=True)

if __name__=='__main__':main()
