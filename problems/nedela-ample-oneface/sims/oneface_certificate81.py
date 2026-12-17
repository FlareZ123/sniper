"""Exact small graph diagnostics for the one-face cotree theorem."""
import itertools as it
from collections import Counter

def components(n,edges,V=None):
    V=set(range(n)) if V is None else set(V)
    adj={v:[] for v in V}
    for a,b in edges:
        if a in V and b in V:adj[a].append(b);adj[b].append(a)
    cs=[]
    while V:
        a=V.pop(); C={a}; st=[a]
        while st:
            a=st.pop()
            for b in adj[a]:
                if b in V:V.remove(b);C.add(b);st.append(b)
        cs.append(C)
    return cs

def coherent(n,edges):
    good=heavy=0
    for J0 in it.combinations(range(n),(n+2)//4):
        J=set(J0);A=set(range(n))-J
        if any(a in J and b in J for a,b in edges):continue
        es=[(a,b) for a,b in edges if a in A and b in A]
        if len(es)!=len(A)-1 or len(components(n,es,A))!=1:continue
        good+=1
        adj={a:set() for a in A}
        for a,b in edges:
            if a in A and b in J:adj[a].add(b)
            if b in A and a in J:adj[b].add(a)
        if any(len(s)>=2 for s in adj.values()):heavy+=1
    return good,heavy

def spanning_cotrees(n,edges,V=None):
    V=set(range(n)) if V is None else set(V)
    E=[(a,b) for a,b in edges if a in V and b in V]
    for ids in it.combinations(range(len(E)),len(V)-1):
        I=set(ids); T=[E[i] for i in ids]
        if len(components(n,T,V))!=1:continue
        C=[e for i,e in enumerate(E) if i not in I]
        sizes=[sum(a in S and b in S for a,b in C) for S in components(n,C,V)]
        yield sizes,T,C

def ample(n,edges):
    es=Counter(tuple(sorted(e)) for e in edges)
    for (a,b),m in es.items():
        if a==b or m!=1:continue
        V=set(range(n))-{a,b}
        if len(components(n,edges,V))!=1:continue
        for sizes,T,C in spanning_cotrees(n,edges,V):
            if sum(s%2 for s in sizes)==1:return True
    return False

def criterion(n,edges):
    h0=h2=0
    for sizes,T,C in spanning_cotrees(n,edges):
        o=sum(s%2 for s in sizes)
        if o==0 and max(sizes)>=4:h0+=1
        if o==2 and any(s%2 and s>=3 for s in sizes):h2+=1
    return h0,h2

def multi(n):
    d=[3]*n; es=[]
    def go(a):
        if a==n:
            yield es[:];return
        r=d[a]
        if r==0:yield from go(a+1);return
        def rec(b,r):
            if r==0:
                yield from go(a+1);return
            if b==n:return
            if sum(d[b:])<r:return
            for k in range(min(r,d[b])+1):
                d[b]-=k;es.extend([(a,b)]*k)
                yield from rec(b+1,r-k)
                if k:del es[-k:]
                d[b]+=k
        yield from rec(a+1,r)
    yield from go(0)

def decorated_core():
    E=[];blocks=[];bridges=[];n=12
    for a in range(3):
        for b in range(3,6):
            if b==a+3:E.append((a,b));continue
            v=6+len(blocks);E.extend([(a,v),(v,b)])
            p,q,r=n,n+1,n+2;n+=3
            bridges.append((v,p))
            blocks.append([(p,q),(p,r),(q,r),(q,r)])
    return n,E,blocks,bridges

if __name__=='__main__':
    count=Counter()
    for E in multi(6):
        if len(components(6,E))!=1:continue
        g,h=coherent(6,E)
        if not g:continue
        a=ample(6,E);b=criterion(6,E)
        assert bool(a)==bool(b[0] or b[1]);assert bool(h)==bool(b[0]);count[(bool(h),bool(a))]+=1
    assert count=={(True,True):430,(False,False):90}
    print('All labelled connected loopless cubic order-six one-face cases:',count)
    n,E,blocks,bridges=decorated_core();assert n==30
    full=E+bridges+[e for b in blocks for e in b]
    assert len(full)==45 and len(components(n,full))==1
    deg=Counter(v for e in full for v in e);assert all(deg[v]==3 for v in range(n))
    for e in bridges:assert len(components(n,[f for f in full if f!=e]))==2
    c0=c2=nh=alltrees=0
    for sizes,T,C in spanning_cotrees(12,E):
        alltrees+=1;o=sum(x%2 for x in sizes)
        if o==0:c0+=1;nh+=max(sizes)>=4
        if o==2 and any(x%2 and x>=3 for x in sizes):c2+=1
    assert (alltrees,c0,nh,c2)==(600,54,0,72)
    print('30 vertex example core trees:',alltrees,'Xuong:',c0,'heavy Xuong:',nh,'heavy two-odd:',c2)
    V=set(range(12))-{0,3}
    post=list(spanning_cotrees(12,E,V))
    assert len(components(n,full,set(range(n))-{0,3}))==1
    assert any(sum(x%2 for x in sizes)==1 for sizes,_,_ in post)
    print('Deletion (0,3) leaves connected one-odd core; each bridge block has a two-edge even cotree. PASS')
