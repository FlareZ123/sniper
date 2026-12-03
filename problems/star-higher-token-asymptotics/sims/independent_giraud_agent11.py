from itertools import combinations
from collections import Counter

def dot(x,y): return (x&y).bit_count()%2

def J(x,h):
    return sum(((x>>i)&1)<<(i^1) for i in range(h))

def check(h):
    m=1<<h
    assert h%2==0
    A=range(m); B=range(m,2*m)
    H0=set(); pure=set(); mixed=set()
    for X,Y in [(A,B),(B,A)]:
        H0.update(tuple(sorted(t+(y,))) for t in combinations(X,3) for y in Y)
        pure.update(t for t in combinations(X,4) if (t[0]^t[1]^t[2]^t[3])==0)
    odd=set()
    for a,b in combinations(A,2):
        for x,y in combinations(range(m),2):
            if dot(a^b,x^y): odd.add((a,b,m+x,m+y))
    H0|=odd
    for v in range(1,m):
        u=J(v,h)
        assert dot(u,v)==0
        for a in range(m):
            if a>(a^u): continue
            for x in range(m):
                if x>(x^v): continue
                if dot(a,v)^dot(x,u): mixed.add((a,a^u,m+x,m+(x^v)))
    S=pure|mixed
    assert not (H0&S)
    assert len({f for s in S for f in combinations(s,3)})==4*len(S)
    cliques=[]; covered=Counter(); links={e:[] for e in odd}; pcount=Counter()
    for t in combinations(range(2*m),5):
        faces=list(combinations(t,4))
        if all(f in H0 or f in S for f in faces):
            spines=[f for f in faces if f in S]; assert len(spines)==1
            s=spines[0]; cliques.append((t,s)); pcount[s]+=1
            for e in faces:
                if e in H0: covered[e]+=1
                if e in odd: links[e].append(s)
    assert all(pcount[s]==m for s in S)
    assert all(len(set(ss))==len(ss)==2 for ss in links.values())
    assert all(covered[e]>=1 for e in H0)
    assert len(odd)==len(mixed)*m==(m-1)*m**3//8
    adj={s:Counter() for s in mixed}
    for s,t in links.values(): adj[s][t]+=1; adj[t][s]+=1
    assert all(sum(a.values())==2*m for a in adj.values())
    selected=set(pure); assigned={}
    for s in sorted(mixed):
        weights=[0,0]
        for t,w in adj[s].items():
            if t in assigned: weights[assigned[t]]+=w
        assigned[s]=int(weights[0]>weights[1])
        if assigned[s]: selected.add(s)
    cut=sum(assigned[s]!=assigned[t] for s,t in links.values())
    assert 2*cut>=len(odd)
    T={t for t,s in cliques if s in selected}
    H={f for t in T for f in combinations(t,4)}
    assert {t for t in combinations(range(2*m),5) if all(f in H for f in combinations(t,4))}==T
    saving=len(H-selected)-len(T)
    assert saving*4>=3*(len(H0)-len(odd))+len(odd)
    print(h,m,len(pure),len(mixed),len(odd),cut,len(T),len(H),saving,1-saving*24/(2*m)**4,flush=True)

for h in (2,4): check(h)
