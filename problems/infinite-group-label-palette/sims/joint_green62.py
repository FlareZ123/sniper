"""Independent checks of the joint green-cover reduction (NetworkX 3.x)."""
from collections import Counter, defaultdict
from itertools import product, combinations
from math import gcd
from random import Random
import networkx as nx


def edge(u,v):
    return frozenset((u,v))


def data(H, lengths, base):
    A,B,C = (sorted(v for v in H if v[0]==k) for k in 'ABC')
    X = [v for v in A if any(w in B for w in H[v])]
    Y = sorted(set(A)-set(X))
    t0 = {v:sum(edge(v,w) in base for w in H[v]) for v in X}
    q = {}
    for v in X:
        bv = sum(w in B for w in H[v]); cv = sum(w in C for w in H[v])
        feasible = [any(t+s>0 and (lengths[v]>1 or gcd(t+s,H.degree(v))==1)
                        for s in range(bv+1)) for t in range(cv+1)]
        assert feasible[t0[v]]
        q[v] = min((abs(t-t0[v])-1 for t in range(cv+1) if not feasible[t]),default=cv)
    parity={v:sum(edge(v,w) in base for w in H[v])%2 for v in C}
    even={v:lengths[v]==1 and H.degree(v)%2==0 for v in C}
    hasx={v:any(w in X for w in H[v]) for v in C}
    mandatory={v for v in B if lengths[v]==1 and H.degree(v)>1}
    return X,Y,B,C,q,parity,even,hasx,mandatory


def joint(H,lengths,base):
    X,Y,B,C,q,a,even,hasx,mandatory=data(H,lengths,base)
    M=nx.Graph(); req=set(Y)|mandatory; M.add_nodes_from(B+Y)
    kind={}; witness={}
    for c in C:
        s1,s2,p,z = ((c,k) for k in ('s1','s2','p','q'))
        bs=[v for v in B if v in H[c]]; ys=[v for v in Y if v in H[c]]
        cs=[(v,i) for v in X if v in H[c] for i in range(q[v])]
        if even[c] and hasx[c]:
            kind[c]='even' if a[c] else 'odd'
            req.update((s1,s2,p)); M.add_nodes_from((s1,s2,p))
            M.add_edges_from((u,s) for u in bs+ys for s in (s1,s2))
            M.add_edges_from((u,p) for u in ys+cs)
            if a[c]:
                req.add(z); M.add_node(z); M.add_edges_from([(p,z),(s2,z)])
                M.add_edges_from((u,z) for u in ys)
            else: M.add_edge(s2,p)
        elif even[c]:
            kind[c]='conditional'; req.update((s1,p)); M.add_nodes_from((s1,s2,p))
            M.add_edges_from((u,s1) for u in bs+ys)
            M.add_edges_from((u,s2) for u in bs)
            M.add_edges_from((u,p) for u in ys); M.add_edge(s2,p)
        elif a[c]:
            kind[c]='loose'; req.update((s1,s2)); M.add_nodes_from((s1,s2))
            M.add_edges_from((u,s) for u in bs+ys for s in (s1,s2))
            M.add_edges_from((u,s2) for u in cs)
            M.add_edges_from((u,(c,'out',u)) for u in ys)
        else:
            kind[c]='good'; req.add(s1); M.add_nodes_from((s1,s2))
            M.add_edges_from((u,s1) for u in bs+ys)
            M.add_edges_from((u,s2) for u in bs)
            M.add_edges_from((u,(c,'out',u)) for u in ys)
        if kind[c] in ('odd','even','conditional'):
            for u,v in combinations(ys,2):
                M.add_edge(u,v); witness.setdefault(edge(u,v),c)
    for u,v in M.edges:
        M[u][v]['weight']=(u in req)+(v in req)
    mt=nx.max_weight_matching(M)
    covered={u for e in mt for u in e}
    if not req<=covered: return None,kind
    assignedB=defaultdict(list); assignedY=defaultdict(list); repair={}
    for u,v in mt:
        if u in Y and v in Y:
            assignedY[witness[edge(u,v)]].extend((u,v)); continue
        for token,slot in ((u,v),(v,u)):
            if not isinstance(slot[0],str):
                c=slot[0]
                if token in B: assignedB[c].append(token)
                elif token in Y: assignedY[c].append(token)
                elif isinstance(token[0],tuple) and token[0] in X:
                    assert c not in repair; repair[c]=token[0]
    F=set(); redY={}; repairs=set()
    for c in C:
        bb=assignedB[c]; yy=assignedY[c]; b=len(bb); y=len(yy); t=int(c in repair)
        assert b<=2 and b+y>=1
        typ=kind[c]
        if typ=='odd': assert (b+y+t)%2==1
        if typ=='even': assert (b+y+t)%2==0
        if typ=='conditional': assert not t and (b!=2 or y%2==1)
        if typ=='loose': assert b+y+t>=2 and b+t<=2
        if typ=='good': assert not t
        g=2 if typ=='loose' and b+y>=2 else max(1,b)
        r=g-b
        F.update(edge(u,c) for u in bb+yy[:r])
        redY.update((u,c) for u in yy[r:])
        if t and not (typ=='loose' and b+y>=2): repairs.add(edge(repair[c],c))
    return (F,redY,repairs),kind


def check_resource(H,lengths,base,sol):
    X,Y,B,C,q,a,even,hasx,mandatory=data(H,lengths,base)
    F,redY,repairs=sol
    degF=Counter(u for e in F for u in e)
    assert all(degF[b]<=1 and (b not in mandatory or degF[b]==1) for b in B)
    assert all(degF[y]+(y in redY)==1 for y in Y)
    assert all(1<=degF[c]<=2 for c in C)
    assert all(v in H[y] for y,v in redY.items())
    assert all(e in {edge(u,v) for u,v in H.edges} for e in F|repairs)
    rc=Counter(redY.values()); rt=Counter(v for e in repairs for v in e)
    assert all(rt[x]<=q[x] for x in X)
    for c in C:
        g=degF[c]
        d0=g==1 and hasx[c] and (even[c] or a[c])
        d1=g==2 and even[c]
        assert rt[c]==int((d0 or d1) and (a[c]+rc[c])%2!=int(d1))


def brute(H,lengths,base):
    X,Y,B,C,q,a,even,hasx,mandatory=data(H,lengths,base)
    opts=[]
    # Each choice is an original F mark, or an original free Y red assignment.
    for b in B:
        opts.append([(b,c,1) for c in H[b] if c in C]+([(b,None,0)] if b not in mandatory else []))
    for y in Y:
        opts.append([(y,c,k) for c in H[y] for k in (0,1)])
    for choices in product(*opts):
        green=Counter(c for u,c,k in choices if c is not None and k==1)
        if any(not 1<=green[c]<=2 for c in C): continue
        red=Counter(c for u,c,k in choices if c is not None and k==0)
        need=[]
        for c in C:
            d0=green[c]==1 and hasx[c] and (even[c] or a[c])
            d1=green[c]==2 and even[c]
            if (d0 or d1) and (a[c]+red[c])%2!=int(d1): need.append(c)
        def rec(i,left):
            if i==len(need): return True
            for x in X:
                if x in H[need[i]] and left[x]>0:
                    ll=left.copy(); ll[x]-=1
                    if rec(i+1,ll): return True
            return False
        if rec(0,q): return True
    return False


def literal(H,lengths,base,sol):
    check_resource(H,lengths,base,sol)
    X,Y,B,C,q,a,even,hasx,mandatory=data(H,lengths,base)
    F,redY,repairs=sol
    R=base^repairs
    colors={edge(u,v):0 for u,v in H.edges}
    colors.update((e,2) for e in F); colors.update((e,1) for e in R)
    colors.update((edge(u,v),1) for u,v in redY.items())
    first={}
    for x in X:
        bs=sorted(v for v in H[x] if v in B); t=sum(colors[edge(x,v)]==1 for v in H[x])
        s=next(s for s in range(len(bs)+1) if t+s>0 and (lengths[x]>1 or gcd(t+s,H.degree(x))==1))
        for b in bs[:s]: colors[edge(x,b)]=1
        first[x]=int((t+s)%2==0)
    for b in B: first[b]=0 if any(colors[edge(b,v)]==2 for v in H[b]) else 2
    for y in Y: first[y]=2 if y in redY else 1
    switches=0
    for c in C:
        g=sum(colors[edge(c,v)]==2 for v in H[c]); r=sum(colors[edge(c,v)]==1 for v in H[c])
        if g==2: first[c]=r%2
        elif not hasx[c] or r%2==0: first[c]=2
        else:
            y=next(y for y,v in redY.items() if v==c)
            colors[edge(y,c)]=2; first[y]=1; first[c]=0; switches+=1
    for u in H:
        counts=Counter(colors[edge(u,v)] for v in H[u]); prev=u; col=first[u]
        for i in range(lengths[u]):
            if i==1:
                col=0 if counts[2]==1 else 2
            elif i>=2: col=next(k for k in range(3) if k!=last2)
            new=(u,'arm',i); colors[edge(prev,new)]=col; prev=new
            if i: last2=last
            last=col
    counts=defaultdict(lambda:[0,0,0])
    for e,k in colors.items():
        for u in e: counts[u][k]+=1
    for e in colors:
        u,v=e
        assert gcd(*(counts[u][i]-counts[v][i] for i in range(3)))==1,(u,v,counts[u],counts[v])
    return len(colors),switches


def random_case(rng,n):
    sizes=[rng.randint(1,n) for _ in range(3)]
    H=nx.Graph(); H.add_nodes_from((k,i) for k,m in zip('ABC',sizes) for i in range(m))
    p=rng.uniform(.15,.95)
    H.add_edges_from((u,v) for u,v in combinations(H.nodes,2) if u[0]!=v[0] and rng.random()<p)
    for u in list(H.nodes):
        if not H.degree(u): H.add_edge(u,rng.choice([v for v in H if u[0]!=v[0]]))
    lengths={u:rng.choices([1,2,3,4,5],[6,2,1,1,1])[0] for u in H}
    base=set()
    for u in [v for v in H if v[0]=='A' and any(w[0]=='B' for w in H[v])]:
        bs=[v for v in H[u] if v[0]=='B']; cs=[v for v in H[u] if v[0]=='C']
        ts=[t for t in range(len(cs)+1) if any(t+s>0 and (lengths[u]>1 or gcd(t+s,H.degree(u))==1) for s in range(len(bs)+1))]
        base.update(edge(u,v) for v in rng.sample(cs,rng.choice(ts)))
    return H,lengths,base


def main():
    rng=Random(62120710); report=Counter(); kinds=Counter()
    for i in range(7500):
        H,L,E=random_case(rng,4 if i<2500 else 10)
        got,typ=joint(H,L,E); kinds.update(typ.values())
        if i<2500:
            assert (got is not None)==brute(H,L,E),(H.edges,L,E,got,typ)
            report['brute comparisons']+=1
        if got:
            ne,sw=literal(H,L,E,got); report.update({'accept':1,'literal edges':ne,'switches':sw,'repairs':len(got[2])})
        else: report['reject']+=1
    # The previously published obstruction: nonempty baseline necessary.
    H=nx.Graph(); x=('A',0); C=[('C',i) for i in range(5)]; B=[('B',i) for i in range(10)]
    for i,c in enumerate(C):
        for b in (B[2*i],B[2*i+1],B[2*((i-1)%5)],B[2*((i-1)%5)+1],B[2*((i+1)%5)]): H.add_edge(c,b)
        H.add_edge(x,c)
    H.add_edge(x,B[0]); L={v:1 for v in H}
    assert joint(H,L,set())[0] is None
    E={edge(x,c) for c in C}; got,_=joint(H,L,E); assert got
    literal(H,L,E,got)
    print('PASS',dict(report), 'center types',dict(kinds),'nonempty-baseline witness PASS')

if __name__=='__main__': main()
