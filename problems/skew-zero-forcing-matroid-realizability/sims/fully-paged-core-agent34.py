"""Exact diagnostics for fully paged cores; standard library only."""
from itertools import combinations, product
from collections import Counter, deque

def components(n, edges):
    p=list(range(n))
    def root(x):
        while p[x]!=x:x=p[x]
        return x
    for u,v in edges:p[root(u)]=root(v)
    return [root(x) for x in range(n)]

def induced_cycles(n, E):
    out=[]
    for k in range(3,n+1):
        for V in combinations(range(n),k):
            V=set(V); C=frozenset(i for i,(u,v) in enumerate(E) if u in V and v in V)
            if len(C)!=k:continue
            D=Counter(x for i in C for x in E[i])
            if len(D)!=k or set(D.values())!={2}:continue
            cc=components(n,[E[i] for i in C])
            if len({cc[v] for v in V})==1:out.append(C)
    return out

def path_without(n,E,i,omit=-1):
    u,v=E[i];A=[[] for _ in range(n)]
    for j,(a,b) in enumerate(E):
        if j==i or omit in (a,b):continue
        A[a].append((b,j));A[b].append((a,j))
    par={u:(-1,-1)};q=deque([u])
    while q and v not in par:
        a=q.popleft()
        for b,j in A[a]:
            if b not in par:par[b]=(a,j);q.append(b)
    if v not in par:return None
    V=[v];F=[]
    while V[-1]!=u:
        a,j=par[V[-1]];V.append(a);F.append(j)
    return V,F

def private_cycle(n,E,i):
    path=path_without(n,E,i)
    if path is None:return None
    V,F=path
    if any(path_without(n,E,i,v) is not None for v in V[1:-1]):return None
    return frozenset([i]+F)

def marker_cycles(n,E):
    return [private_cycle(n,E,i) for i in range(len(E))]

def pages(ts):
    owner=list(range(len(ts)));L=[]
    for i,t in enumerate(ts):
        L.append(list(range(len(owner),len(owner)+t)));owner.extend([i]*t)
    return L,owner

def construct(n,E,ts,markers):
    piv={}
    for i,C in enumerate(markers):
        if C is not None and ts[i]==1:piv.setdefault(C,i)
    mu=len(E)-n+len(set(components(n,E)))
    if len(piv)!=mu:return None
    L,owner=pages(ts);R=[set() for _ in owner];chosen=set(piv.values())
    for C,i in piv.items():
        x=L[i][0];R[i]={i,x};R[x]=set(C)
        for j in C-{i}:R[j].update((C-{i})|{x})
    for i,t in enumerate(ts):
        if i in chosen:continue
        if not R[i]:
            R[i]={i,*L[i]} if t==1 else set(L[i])
        else:R[i].update(L[i])
        for x in L[i]:R[x]={i,x}
    return R

def check_rows(n,E,ts,F,markers):
    degree=Counter(i for C in F for i in C)
    pred=all(any(ts[i]==degree[i]==1 for i in C) for C in F)
    R=construct(n,E,ts,markers)
    assert (R is not None)==pred
    L,owner=pages(ts)
    if not pred:
        C=next(C for C in F if not any(ts[i]==degree[i]==1 for i in C))
        assert all(ts[i]+degree[i]>=3 for i in C)
        assert set().union(*({i,x} for i,A in enumerate(L) for x in A))==set(range(len(owner)))
        return None
    assert all((j in A)==(i in R[j]) for i,A in enumerate(R) for j in range(len(R)))
    assert all(set(C) in R for C in F)
    assert all({i,x} in R for i,A in enumerate(L) for x in A)
    for A in R:
        for j in A:
            u,v=E[owner[j]]
            cc=components(n,[E[owner[k]] for k in A if k!=j])
            assert cc[u]==cc[v],(n,E,ts,R,j)
    return R

def literal(n,E,ts,R,lengths=None):
    L,owner=pages(ts);m=len(E);E0=E[:];exp=[[i] for i in range(m)];v=n
    for j,i in enumerate(owner[m:]):
        length=2 if lengths is None else lengths[j]
        u,w=E0[i];P=[u]+list(range(v,v+length-1))+[w];v+=length-1
        exp.append(list(range(len(E),len(E)+length)));E+=list(zip(P,P[1:]))
    masks=[sum(1<<j for i in A for j in exp[i]) for A in R]
    for S in range(1<<len(E)):
        T=S
        while True:
            old=T
            for A in masks:
                W=A&~T
                if W and not W&(W-1):T|=W
            if old==T:break
        cc=components(v,[e for j,e in enumerate(E) if S>>j&1])
        expected=sum(1<<j for j,(a,b) in enumerate(E) if cc[a]==cc[b])
        assert T==expected,(n,E0,ts,S,T,expected)
    return 1<<len(E)

def main():
    cores=profiles=pos=neg=literal_cases=closures=0
    for n in range(1,6):
        pairs=list(combinations(range(n),2))
        for S in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if S>>i&1]
            F=induced_cycles(n,E);markers=marker_cycles(n,E);cores+=1
            for i,C in enumerate(markers):
                cc=[C0 for C0 in F if i in C0]
                assert C==(cc[0] if len(cc)==1 else None)
            for ts in product((1,2),repeat=len(E)):
                R=check_rows(n,E,ts,F,markers);profiles+=1
                if R is None:neg+=1;continue
                pos+=1
                if n<=4 and len(E)+2*sum(ts)<=12:
                    closures+=literal(n,E[:],ts,R);literal_cases+=1
        print('n',n,'cores',cores,'profiles',profiles,'pos',pos,'neg',neg,'literal',literal_cases,'closures',closures,flush=True)
    for n,E,ts,lengths in [
        (4,[(0,1),(1,2),(2,0),(2,3)],(1,2,1,1),(3,2,2,2,4)),
        (4,[(0,1),(1,2),(2,3)],(1,3,1),(4,2,3,2,2)),
        (4,[(0,1),(1,2),(2,0),(0,3),(1,3)],(2,1,1,1,1),(2,2,2,2,2,2)),
    ]:
        R=check_rows(n,E,ts,induced_cycles(n,E),marker_cycles(n,E));assert R is not None
        closures+=literal(n,E[:],ts,R,lengths);literal_cases+=1
    print('PASS cores',cores,'profiles',profiles,'realizable',pos,'excluded',neg,'literal graphs',literal_cases,'closures',closures)

if __name__=='__main__':main()
