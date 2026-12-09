"""Literal checker for the active-overlap-pairs sharp paving theorem. Stdlib only."""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random
from strict_paving_star60 import route as one_buffer


def valid(B,H,r):
    return len(B)==r and not any(B<=h for h in H)


def marked(B,a,H):
    return not any(B-{a}<=h for h in H)


def tight(B,H,r):
    hits=[j for j,h in enumerate(H) if len(B&h)==r-1]
    assert len(hits)<=1
    return hits[0] if hits else None


def components(H,active):
    adj=[set() for h in H]
    for i,j in combinations(range(len(H)),2):
        if H[i]&H[j]&active:
            adj[i].add(j);adj[j].add(i)
    comp={}
    for i in range(len(H)):
        if i not in comp:
            todo=[i];comp[i]=i
            while todo:
                for j in adj[todo.pop()]:
                    if j not in comp:comp[j]=i;todo.append(j)
    return comp


def endpoint(B,C,H,r):
    rows=[i for i,a in C];a=[a for i,a in C]
    assert len(C)>=2 and len(set(rows))==len(C) and len(set(a))==len(C)
    out=[set(x) for x in B]
    for j,(i,x) in enumerate(C):
        z=a[j-1]
        assert x in B[i] and z not in B[i]
        out[i]=B[i]-{x}|{z};assert valid(out[i],H,r)
    return out


def exchange(B,i,j,x,y,H,r,swaps):
    assert i!=j and x in B[i]-B[j] and y in B[j]-B[i]
    B[i]=B[i]-{x}|{y};B[j]=B[j]-{y}|{x}
    assert valid(B[i],H,r) and valid(B[j],H,r)
    swaps.append((i,j,x,y))


def chords(B,C,H,r):
    s=len(C)
    for p in range(s):
        D=C[p:]+C[:p];i,a=D[0];z=D[-1][1]
        for j in range(1,s-1):
            q=D[j][1];present=q in B[i]
            if not valid(B[i]-({q} if present else {a})|({z} if present else {q}),H,r):continue
            head=D[:j+1];tail=[(i,q)]+D[j+1:]
            yield (tail,head,present,i,q) if present else (head,tail,present,i,q)


def has_mark(B,C,H):return any(marked(B[i],a,H) for i,a in C)


def child_mode(B,C,H,r):
    if len(C)<=2:return 'B'
    if has_mark(B,C,H):return 'M'
    if len(C)==3 and next(chords(B,C,H,r),None):return 'B'
    return None


def cheap(B,C,H,r,swaps,mode,hm=None,hist=None):
    hist=hist if hist is not None else Counter()
    goal=endpoint(B,C,H,r);start=len(swaps);s=len(C)
    if s==2:
        (i,a),(j,z)=C;exchange(B,i,j,a,z,H,r,swaps)
    else:
        chosen=None
        for F,G,present,i,q in chords(B,C,H,r):
            if mode=='M' and s>3 and not marked(B[i],next(a for j,a in C if j==i),H):continue
            middle=endpoint(B,F,H,r)
            if mode=='D':m1=m2='D'
            elif mode=='R':
                assert hm is not None
                if present:m1=m2='M'
                elif q not in H[hm[i]]:m1=m2='R'
                else:continue
            elif s==3:m1=m2='B'
            else:
                m1=child_mode(B,F,H,r);m2=child_mode(middle,G,H,r)
                if m1 is None or m2 is None:continue
            chosen=(F,G,m1,m2,present);break
        assert chosen is not None,(mode,B,C,H)
        F,G,m1,m2,present=chosen;hist[mode+('-present' if present else '-absent')]+=1
        cheap(B,F,H,r,swaps,m1,hm,hist);cheap(B,G,H,r,swaps,m2,hm,hist)
    assert B==goal and len(swaps)-start==s-1


def shortest(B,Y,H,r,needmark):
    adj=defaultdict(list);edges=[]
    for i in range(len(B)):
        for a in sorted(B[i]-Y[i]):
            for z in sorted(Y[i]-B[i]):
                if valid(B[i]-{a}|{z},H,r):
                    e=(a,z,i);edges.append(e);adj[a].append(e)
    best=None
    for e in edges:
        a,z,i=e
        if needmark and not marked(B[i],a,H):continue
        prev={z:None};Q=deque([z])
        while Q and a not in prev:
            u=Q.popleft()
            for f in adj[u]:
                v=f[1]
                if v not in prev:prev[v]=f;Q.append(v)
        if a not in prev:continue
        path=[];v=a
        while v!=z:f=prev[v];path.append(f);v=f[0]
        cyc=[e]+path[::-1]
        if best is None or len(cyc)<len(best):best=cyc
    if best is None:return None
    C=[(i,a) for a,z,i in best[::-1]]
    endpoint(B,C,H,r)
    assert not needmark or has_mark(B,C,H)
    return C


def solve(X,Y,H,hist):
    r=len(X[0]);k=len(X);B=[set(x) for x in X];states=[B];phase=[]
    assert Counter(e for b in X for e in b)==Counter(e for b in Y for e in b)
    assert all(valid(b,H,r) for b in X+Y)
    assert all(len(h)>=r for h in H) and all(len(h&j)<=r-3 for h,j in combinations(H,2))
    active=set().union(*(x-y for x,y in zip(X,Y)))
    comp=components(H,active);assert max(Counter(comp.values()).values(),default=0)<=2
    W=sum(len(x-y) for x,y in zip(X,Y));T=k*r-W
    while True:
        C=shortest(B,Y,H,r,True)
        if C is None:break
        phase.append(C);B=endpoint(B,C,H,r);states.append(B)
    g=len(phase);res=[];F=B
    while F!=Y:
        C=shortest(F,Y,H,r,False);assert C
        res.append(C);F=endpoint(F,C,H,r)
    plan=[];hm={}
    if len(H)<=2:
        plan=[(C,'D') for C in phase+res];hist['two-hyperedge']+=1
    elif T+g>=r:
        plan=[(C,'M') for C in phase]+[(C,'A') for C in res];hist['enough']+=1
    else:
        for i in range(k):
            assert len(B[i]-Y[i])==1
            h=tight(B[i],H,r);assert h is not None;hm[i]=h
            assert B[i]-Y[i] <= B[i]-H[h] and Y[i]-B[i] <= Y[i]-H[h]
        if len({comp[h] for h in hm.values()})==1:
            plan=[(C,'M') for C in phase]+[(C,'R') for C in res];hist['one-component']+=1
        else:
            tau=[max((t+1 for t in range(g) if len(states[t][i]&H[hm[i]])<r-1),default=0) for i in range(k)]
            assert max(tau)>0,(X,Y,H,phase,res)
            at=defaultdict(list)
            for C in res:at[max(tau[i] for i,a in C)].append(C)
            for t,C in enumerate(phase,1):
                plan.extend((R,'M') for R in at[t]);plan.append((C,'M'))
            plan.extend((R,'A') for R in at[0]);hist['dynamic']+=1
    B=[set(x) for x in X];swaps=[]
    for C,m in plan:
        target=endpoint(B,C,H,r)
        if m=='M':assert has_mark(B,C,H)
        if m=='A':
            ids=[i for i,a in C];a=[a for i,a in C]
            local,_=one_buffer([B[i] for i in ids],a,H)
            for i,j,x,y in local:exchange(B,ids[i],ids[j],x,y,H,r,swaps)
        else:cheap(B,C,H,r,swaps,m,hm,hist)
        assert B==target
    assert B==Y and len(swaps)<=min(W,r*(k-1)),(X,Y,H,len(swaps),W)
    return swaps


def hyperplanes(r,rng):
    H=[];n=0
    for _ in range(rng.randrange(1,5)):
        h=set(range(n,n+r+rng.randrange(0,3)));n=max(h)+1;H.append(h)
        if rng.random()<.8:
            t=rng.randrange(0,r-2);j=set(rng.sample(sorted(h),t))|set(range(n,n+r+rng.randrange(0,3)-t));n=max(j)+1;H.append(j)
    return H,set(range(n+2*r))


def test():
    rng=random.Random(6004121);hist=Counter();repeats=overlap=high=0
    for _ in range(3500):
        r=rng.randrange(3,10);H,E=hyperplanes(r,rng);k=rng.randrange(2,12);X=[]
        for i in range(k):
            while True:
                if rng.random()<.8:
                    h=rng.choice(H);b=set(rng.sample(sorted(h),r-1))|{rng.choice(sorted(E-h))}
                else:b=set(rng.sample(sorted(E),r))
                if valid(b,H,r):break
            X.append(b)
        Y=[set(b) for b in X];rng.shuffle(Y)
        for _ in range(rng.randrange(0,3*r*k)):
            i,j=rng.sample(range(k),2)
            if not Y[i]-Y[j]:continue
            a=rng.choice(sorted(Y[i]-Y[j]));z=rng.choice(sorted(Y[j]-Y[i]))
            if valid(Y[i]-{a}|{z},H,r) and valid(Y[j]-{z}|{a},H,r):
                Y[i]=Y[i]-{a}|{z};Y[j]=Y[j]-{z}|{a}
        solve(X,Y,H,hist)
        repeats+=sum(map(len,X))>len(set.union(*X));overlap+=any(h&j for h,j in combinations(H,2))
        high+=sum(len(x-y) for x,y in zip(X,Y))>r*(k-1)
    # Forced high-discrepancy dynamic schedule: Hamiltonian transfers of distinct labels.
    for r in range(4,10):
        for k in range(3,9):
            core=[set(range(i*(r-1),(i+1)*(r-1))) for i in range(k)]
            H=[c|{1000+i} for i,c in enumerate(core)];H[1].add(0)
            Y=[c|{100+i} for i,c in enumerate(core)];X=Y[1:]+Y[:1]
            solve(X,Y,H,hist)
    # All final cores lie in one genuine active-overlap pair; unused third H.
    for r in range(4,10):
        c=[set(range(i*(r-1),(i+1)*(r-1))) for i in range(3)]
        H=[c[0]|c[2]|{1000},c[1]|{0,1001},set(range(2000,2000+r))]
        Y=[q|{100+i} for i,q in enumerate(c)];X=Y[1:]+Y[:1]
        solve(X,Y,H,hist)
        # Residual present-chord and absent-chord cases, not necessarily global branch.
        P={1}|set(range(10,10+r-2));Q=set(range(30,30+r-1));R=set(range(50,50+r-1))
        H=[P|{1000},Q|R|{1001}];B=[P|{0},Q|{1},R|{2}];C=[(0,0),(1,1),(2,2)]
        goal=endpoint(B,C,H,r);swaps=[];cheap(B,C,H,r,swaps,'R',{0:0,1:1,2:1},hist);assert B==goal
        P=set(range(10,10+r-1));H=[P|{1000},Q|R|{1001}]
        B=[P|{0},Q|{1},R|{2}];goal=endpoint(B,C,H,r);swaps=[]
        cheap(B,C,H,r,swaps,'R',{0:0,1:1,2:1},hist);assert B==goal
        # All three hyperplanes overlap in a fixed correct label, not a moving label.
        c=[{999}|set(range(i*(r-2),(i+1)*(r-2))) for i in range(3)]
        H=[q|{1000+i} for i,q in enumerate(c)];Y=[q|{100+i} for i,q in enumerate(c)]
        solve(Y[1:]+Y[:1],Y,H,hist)
    # Forced hard marked triangle with active-overlap path of length two.
    for r in range(4,10):
        P=set(range(10,10+r-2));Q=set(range(30,30+r-1));R=set(range(50,50+r-1))
        H=[P|{0,2},Q|{2},R|{0}];X=[P|{0,1},Q|{1},R|{2}];C=[(0,0),(1,1),(2,2)]
        Y=endpoint(X,C,H,r);assert has_mark(X,C,H) and not list(chords(X,C,H,r))
        swaps,_=one_buffer(X,[0,1,2],H);assert len(swaps)==3
        # Any two-swap path must use only these three rows; exhaustive literal check.
        def neighbors(B):
            for i,j in combinations(range(3),2):
                for a in B[i]-B[j]:
                    for z in B[j]-B[i]:
                        p=B[i]-{a}|{z};q=B[j]-{z}|{a}
                        if valid(p,H,r) and valid(q,H,r):
                            A=[set(x) for x in B];A[i]=p;A[j]=q;yield A
        assert all(A!=Y and all(B!=Y for B in neighbors(A)) for A in neighbors(X))
    print(dict(hist),'random repeats',repeats,'overlap',overlap,'high discrepancy',high,'hard triples',6)
    assert all(hist[q] for q in ['dynamic','one-component','M-present','M-absent','R-present','R-absent'])

if __name__=='__main__':test()
