from single_mark121 import *


def basis(N,E,p):
    a=[[] for _ in range(N)]
    for i,(u,v) in enumerate(E):a[u].append((v,i));a[v].append((u,i))
    par={0:(-1,-1)};q=[0];tree=set()
    for v in q:
        for w,i in a[v]:
            if w not in par:par[w]=(v,i);q.append(w);tree.add(i)
    assert len(q)==N
    def fill(b):
        b=b[:];ans=0
        for v in reversed(q[1:]):
            w,i=par[v]
            if b[v]:ans|=1<<i;b[w]^=1
        assert b[0]==0
        return ans
    base=fill(p);bs=[]
    for i,(u,v) in enumerate(E):
        if i not in tree:
            b=[0]*N;b[u]^=1;b[v]^=1;bs.append(fill(b)|(1<<i))
    return base,bs


def brute(P):
    n,E,p,eta=P['n'],P['E'],P['p'],P['eta'];N=len(p);base,bs=basis(N,E,p)
    assert len(bs)<=14
    inc=[0]*N
    for i,(u,v) in enumerate(E):inc[u]|=1<<i;inc[v]|=1<<i
    d=[x.bit_count() for x in inc];a=base;prev=0
    for j in range(1<<len(bs)):
        g=j^(j>>1)
        if j:a^=bs[(g^prev).bit_length()-1]
        prev=g
        s=[2*(a&inc[v]).bit_count()-d[v] for v in range(N)]
        if any(s[v]!=0 for v in P['P0']):continue
        ok=True
        for vs,es,path in P['paths']:
            t=1 if (s[vs[0]]-2*eta[vs[0]])%8==0 else -1
            if any((s[v]-2*eta[v]*t)%8 for v in vs):ok=False;break
            if path and ((1 if a>>es[0]&1 else -1)!=eta[vs[0]]*t or (1 if a>>es[-1]&1 else -1)!=eta[vs[-1]]*t):ok=False;break
        if ok:return True
    return False


def sample(R):
    n=R.choice([4,6,8]);a=R.randrange(1,n);J=[(u,v) for u in range(a) for v in range(a,n) if R.random()<0.45]
    if len(components(n,J)[1])>1:return None
    E=J[:];d=Counter(v for e in E for v in e);odds=[v for v in range(n) if d[v]%2];R.shuffle(odds);N=n
    for j in range(0,len(odds),2):E.extend([(odds[j],N),(odds[j+1],N)]);N+=1
    for _ in range(R.randrange(0,5)):
        v=R.randrange(n);E.extend([(v,N),(v,N)]);N+=1
    d=Counter(v for e in E for v in e);B=[d[v]//2%2 for v in range(n)]
    if sum(B)%2==0:return None
    c0=[int(v>=a) for v in range(n)];pn=[R.randrange(2) for _ in range(n,N)]
    if (sum(c0)+sum(B)+sum(pn))%2!=1:
        if not pn:return None
        pn[0]^=1
    F={v for v in range(n) if R.randrange(2)}
    if len(F)%2==0:return None
    c=[c0[v]^(v in F) for v in range(n)];p=[c[v]^B[v] for v in range(n)]+pn
    try:P=prepare_general(n,E,p,c)
    except AssertionError:return None
    if not P['paths']:return None
    return P


def diagnostic(seed=12137,trials=30000):
    R=random.Random(seed);stats=Counter()
    for _ in range(trials):
        P=sample(R)
        if P is None:continue
        b=brute(P);a=solve(P) is not None
        assert a==b,('mismatch',P,a,b)
        stats['eligible']+=1;stats['yes' if a else 'no']+=1
        if any(P['B'][P['E'][i][0]]==P['B'][P['E'][i][1]] for i in P['defects']):stats['equal_B']+=1
        if any(not x[2] for x in P['paths']):stats['cycle']+=1
        if P['marks']:stats['interior']+=1
    print(dict(stats),'all exact comparisons PASS')

if __name__=='__main__':diagnostic()


def cycle_case(flexible):
    groups=[];n=6
    for v in range(6):
        g=[v,n];n+=1
        if v in (0,1):g.append(n);n+=1
        groups.append(g)
    E=[(v,(v+1)%6) for v in range(6)];B=[0]*n;c0=[0]*n
    for v,g in enumerate(groups):
        for j,w in enumerate(g):B[w]=v%2;c0[w]=(v+j)%2
        E.extend(zip(g,g[1:]))
    F={w for g in groups for w in g if B[w]==0};c=[c0[v]^(v in F) for v in range(n)];p=[c[v]^B[v] for v in range(n)]
    N=n;d=Counter(v for e in E for v in e)
    def add(u,v):
        nonlocal N
        E.extend([(u,N),(v,N)]);d[u]+=1;d[v]+=1;d[N]=2;p.append(0);N+=1
    for v,g in enumerate(groups):
        start=N;odd=[w for w in g if d[w]%2];assert len(odd)==2;add(*odd)
        if v in flexible:
            for _ in range(4):add(g[0],g[1])
        for w in g:
            if d[w]//2%2!=B[w]:add(w,w)
        p[start]=(sum(p[w] for w in g)%2)^(v in (1,4))
    assert sum(p)%2==0 and sum(B)%2 and len(F)%2
    P=prepare_general(n,E,p,c);assert len(P['paths'])==1 and not P['paths'][0][2]
    return P

if __name__=='__main__':
    P=cycle_case({2,3,5});assert solve(P) is not None
    P=cycle_case({3,5});assert solve(P) is None
    print('cycle long-block positive and rigid-run negative PASS')
