"""Exact six-state tree automaton and diagnostics."""
import functools,itertools,math,random,networkx as nx

def op(a,b):return (a[0]&b[0],a[1]|b[1],min(2,a[2]+b[2]))
ID=(1,0,0)
def phi(s):A,B,C=s;return (A|C,B,A)
def fout(g,x):D,B,K=g;return (int(not x)&D,B|int(K==2),int(K>=1))
def reduce(D):
    D=set(D)
    return frozenset(d for d in D if not any(e!=d and all(a<=b for a,b in zip(e,d)) for e in D))
def join(a,b):
    g,D=a;h,E=b
    return (op(g,h),reduce([op(d,h) for d in D]+[op(g,e) for e in E]))
def lift(s):a,D=s;return (phi(a),reduce(phi(d) for d in D))
def root(g,x):
    a,D=g
    return (fout(a,x),reduce([fout(d,x) for d in D]+([fout(a,0)] if x else [])))
def accepted(s):
    (a,b,c),D=s
    return not(a or b) and all(d[0] or d[1] for d in D)
def key(s):return (s[0],tuple(sorted(s[1])))
def classes(sigs):
    d={};return [d.setdefault(x,len(d)) for x in sigs]
L=[0,3,4,7,8,9]
J=[
[0,0,0,0,0,0,0,0,0,0],
[0,1,0,0,1,5,0,1,1,5],
[0,0,0,0,0,0,0,2,2,6],
[0,0,0,0,0,0,0,3,2,6],
[0,1,0,0,1,5,0,4,1,5],
[0,5,0,0,5,0,0,5,5,0],
[0,0,0,0,0,0,0,6,6,0],
[0,1,2,3,4,5,6,7,8,9],
[0,1,2,2,1,5,6,8,8,9],
[0,5,6,6,5,0,0,9,9,0]]
F=[[0,0],[1,0],[1,0],[2,0],[2,0],[3,0],[4,0],[5,2],[0,1],[5,4]]
def verify_tables():
    gs={(ID,frozenset())}
    while True:
        ss={root(g,x) for g in gs for x in [0,1]}
        ng=gs|{join(g,lift(s)) for g in gs for s in ss}
        if ng==gs:break
        gs=ng
    assert (len(ss),len(gs))==(39,65)
    S=sorted(ss,key=key);G=sorted(gs,key=key)
    si={s:i for i,s in enumerate(S)};gi={g:i for i,g in enumerate(G)}
    sp=classes([accepted(s) for s in S]);gp=[0]*len(G)
    while True:
        sn=classes([(sp[i],gp[gi[lift(s)]]) for i,s in enumerate(S)])
        gn=classes([(gp[i],sp[si[root(g,0)]],sp[si[root(g,1)]],tuple(gp[gi[join(g,h)]] for h in G)) for i,g in enumerate(G)])
        if sn==sp and gn==gp:break
        sp,gp=sn,gn
    assert (len(set(sp)),len(set(gp)))==(6,10)
    assert gp[gi[(ID,frozenset())]]==7
    for s,i in zip(S,sp):
        assert accepted(s)==(i in [2,3,4]) and gp[gi[lift(s)]]==L[i]
    for g,i in zip(G,gp):
        for x in [0,1]:assert sp[si[root(g,x)]]==F[i][x]
        for h,j in zip(G,gp):assert gp[gi[join(g,h)]]==J[i][j]
    sigs=[(i in [2,3,4],F[J[3][L[i]]][0] in [2,3,4],F[J[7][L[i]]][0] in [2,3,4]) for i in range(6)]
    assert len(set(sigs))==6
    return S,G,sp,gp
def dp_tree_counts(t,allowed=None,weight=None,rootv=None):
    if allowed is None:allowed=set(t)
    if weight is None:weight={v:1 for v in t}
    if rootv is None:rootv=next(iter(t))
    def mergepol(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):c[i+j]+=x*y
        return c
    def addpol(a,b):
        if len(a)<len(b):a=a+[0]*(len(b)-len(a))
        for i,x in enumerate(b):a[i]+=x
        return a
    def walk(v,p):
        g=[([0],math.inf) for _ in range(10)];g[7]=([1],0)
        for u in t[v]:
            if u==p:continue
            s=walk(u,v);nxt=[([0],math.inf) for _ in range(10)]
            for i,(a,x) in enumerate(g):
                if not any(a):continue
                for j,(b,y) in enumerate(s):
                    if not any(b):continue
                    k=J[i][L[j]]
                    if k==0:continue
                    old,z=nxt[k];nxt[k]=(addpol(old,mergepol(a,b)),min(z,x+y))
            g=nxt
        s=[([0],math.inf) for _ in range(6)]
        for i,(a,x) in enumerate(g):
            if not any(a):continue
            for b in [0,1] if v in allowed else [0]:
                j=F[i][b]
                if j==0:continue
                old,z=s[j];s[j]=(addpol(old,[0]*b+a),min(z,x+b*weight[v]))
        return s
    ans=walk(rootv,None);poly=[0];opt=math.inf
    for i in [2,3,4]:
        a,x=ans[i];poly=addpol(poly,a);opt=min(opt,x)
    while len(poly)>1 and not poly[-1]:poly.pop()
    return tuple(poly),opt
def nbmask(g):
    g=nx.convert_node_labels_to_integers(g,ordering="sorted")
    return [sum(1<<j for j in g[i]) for i in range(len(g))]
def zclosure(a,s):
    while True:
        t=s
        for i,m in enumerate(a):
            if s>>i&1:
                w=m&~s
                if w and w&(w-1)==0:t|=w
        if t==s:return s
        s=t
def direct_counts(t,flags,B,w):
    n=len(t);mask=sum(1<<v for v in B);out=[s for s in range(1<<n) if s&~mask==0 and flags[s] and all(not flags[s^(1<<i)] for i in range(n) if s>>i&1)]
    poly=[0]*(n+1)
    for s in out:poly[s.bit_count()]+=1
    while len(poly)>1 and not poly[-1]:poly.pop()
    return tuple(poly),min((sum(w[v] for v in t if s>>v&1) for s in out),default=math.inf)
if __name__=="__main__":
    verify_tables()
    rng=random.Random(3109);counts=[0]*4
    for n in range(1,13):
        ts=[nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)
        for t in ts:
            t=nx.convert_node_labels_to_integers(t,ordering="sorted")
            a=nbmask(t);full=(1<<n)-1
            flags=[zclosure(a,s)==full for s in range(1<<n)]
            poly,opt=direct_counts(t,flags,set(t),{v:1 for v in t})
            assert dp_tree_counts(t,rootv=rng.choice(list(t)))==(poly,opt)
            counts[0]+=1;counts[1]+=1<<n;counts[2]+=sum(poly)
            for _ in range(3):
                B={v for v in t if rng.random()<0.75};w={v:rng.randint(-3,9) for v in t}
                assert dp_tree_counts(t,B,w,rootv=rng.choice(list(t)))==direct_counts(t,flags,B,w)
                counts[3]+=1
    print(counts)
    assert counts==[987,2878606,31422,2961]
