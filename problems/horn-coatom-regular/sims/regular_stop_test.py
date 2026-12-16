"""Exact local certificate and constructive regularization; Python 3 standard library."""
from itertools import combinations
from collections import Counter
from random import Random

def stop(S, H):
    return all(len(S & E) != 1 for E in H)

def minimal_stop(S,H):
    if not S or not stop(S,H): return False
    for v in S:
        T=set(S-{v})
        while True:
            bad={next(iter(T&E)) for E in H if len(T&E)==1}
            if not bad: break
            T-=bad
        if T: return False
    return True

def minima(n,H):
    masks=[sum(1<<v for v in E) for E in H]
    out=[]
    for s in range(1,1<<n):
        if all((s&e).bit_count()!=1 for e in masks) and not any(s&t==t for t in out): out.append(s)
    return {frozenset(v for v in range(n) if s>>v&1) for s in out}

def cap(a,b,c,allocate):
    H=[]; D=[]
    pairs=[((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2))]
    for _ in range(2):
        x,y,z=allocate(3); q=[x,y,z]; edges={e:v for e,v in zip(combinations(range(4),2),allocate(6))}
        H.extend(frozenset(v for e,v in edges.items() if i in e) for i in range(4))
        for p,(e,f) in zip(q,pairs): H.append(frozenset((p,edges[e],edges[f])))
        H.extend(frozenset(e) for e in [(a,x,y),(b,y,z),(c,z,x)])
        for pair in pairs: D.append(frozenset(v for e,v in edges.items() if e not in pair))
        for i in range(4): D.append(frozenset(q+[v for e,v in edges.items() if i not in e]))
    return H,D

class Alloc:
    def __init__(self,n=0): self.n=n
    def __call__(self,k): a=list(range(self.n,self.n+k));self.n+=k;return a

def regularize(n,H):
    H=[frozenset(e) for e in H]; assert all(len(e) in (2,3) for e in H)
    assert len(set(H))==len(H) and all(0<=v<n for e in H for v in e)
    a=Alloc(); occurrence={}; blocks=[]; L=[]
    inc=[[] for _ in range(n)]
    for j,e in enumerate(H):
        for v in e:inc[v].append(j)
    for v,J in enumerate(inc):
        d=len(J); q=a(d)
        for j,u in zip(J,q):occurrence[v,j]=u
        if d>=3:
            B=q; E=[(q[i],q[(i+1)%d]) for i in range(d)]
        else:
            w=a(4);B=q+w;E=list(combinations(w,2))
            for i,p in enumerate(q):
                e=E.pop(0);E.extend([(e[0],p),(e[1],p)])
        blocks.append(frozenset(B)); L.extend(frozenset(e) for e in E)
    L.extend(frozenset(occurrence[v,j] for v in e) for j,e in enumerate(H))
    twos=[e for e in L if len(e)==2]; assert len(twos)%3==0
    T=[e for e in L if len(e)==3]; D=[]
    for i in range(0,len(twos),3):
        q=a(3); T.extend(e|{p} for e,p in zip(twos[i:i+3],q)); h,d=cap(*q,a);T+=h;D+=d
    return a.n,T,blocks,D

def check_linear_regular(n,H,port=()):
    assert all(len(e)==3 for e in H)
    degree=Counter(v for e in H for v in e)
    assert all(degree[v]==3-(v in port) for v in range(n))
    pairs=[p for e in H for p in combinations(sorted(e),2)]
    assert len(pairs)==len(set(pairs))

def main():
    al=Alloc(3); H,D=cap(0,1,2,al); assert al.n==21 and len(H)==20 and len(D)==14
    check_linear_regular(21,H,(0,1,2)); assert minima(21,H)==set(D)
    print('cap: all 2097151 nonempty supports; exactly 14 port-free minima')
    rng=Random(242608); tests=0; checked=0
    for n in range(1,9):
        es=[frozenset(e) for k in (2,3) for e in combinations(range(n),k)]
        for _ in range(8):
            H=rng.sample(es,rng.randrange(min(20,len(es))+1)); N,T,B,D=regularize(n,H); check_linear_regular(N,T)
            for s in range(1,1<<n):
                S={i for i in range(n) if s>>i&1}; X=set().union(*(B[i] for i in S))
                assert stop(S,H)==stop(X,T)
                if minimal_stop(S,H): assert minimal_stop(X,T);checked+=1
            for X in D: assert minimal_stop(set(X),T);checked+=1
            tests+=1
    print('random reductions:',tests,'verified minima:',checked)
if __name__=='__main__': main()
