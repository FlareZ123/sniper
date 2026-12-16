"""Exact standard-library certificate for the 45-vertex three-port girth-six cap."""
from itertools import combinations

N = ((0,12),(8,11),(1,2),(3,5),(6,18),(4,17),(1,7),(14,17),
     (10,13),(8,16),(0,2),(9,16),(16,18),(5,17),(5,6),
     (9,11,15),(4,7,13),(0,3,19),(10,18,19),(2,13,15),
     (6,7,8),(12,14,15),(9,10,14),(1,12,19),(3,4,11))
A = 20
PORTS = (32,33,34)
P = [(i,A+j) for j,ns in enumerate(N) for i in ns] + [(A+j,A+j+1) for j in range(0,12,2)]
B = P + [(i,45) for i in PORTS]
MASKS = [sum(1<<i for i in ns) for ns in N]

def matching(choice):
    js = [2*i+((choice>>i)&1) for i in range(6)] + list(range(12,25))
    owner={}
    def augment(j,seen):
        for s in N[j]:
            if s in seen:continue
            seen.add(s)
            if s not in owner or augment(owner[s],seen):
                owner[s]=j
                return True
        return False
    assert all(augment(j,set()) for j in js)
    inv={j:s for s,j in owner.items()}
    return js,[inv[j] for j in js]

def check():
    assert len(set(P))==66 and len(set(B))==69
    assert all(0<=a<b<46 for a,b in B)
    assert [sum(i in e for e in P) for i in range(45)]==[2 if i in PORTS else 3 for i in range(45)]
    # Strict Hall by one saturating matching and its alternating reachability tree.
    for choice in range(64):
        js,ms=matching(choice)
        assert len(ms)==len(set(ms))==19
        assert all(s in N[j] for j,s in zip(js,ms))
        seen=set(range(A))-set(ms)
        for _ in range(A):
            for j,s in zip(js,ms):
                if seen.intersection(N[j]): seen.add(s)
        assert seen==set(range(A)), choice
    # Independent exhaustive strict-Hall check on all nonempty subsets of S.
    for u in range(1,1<<A):
        z=[(u&x)==x for x in MASKS]
        e=sum(z[i] or z[i+1] for i in range(0,12,2))+sum(z[12:])
        assert e<u.bit_count(), u
    # No simple 3-,4-,5-cycle in P.
    adj=[[] for _ in range(45)]
    for a,b in P:adj[a].append(b);adj[b].append(a)
    def dfs(path):
        for v in adj[path[-1]]:
            if v==path[0] and 3<=len(path)<=5:raise AssertionError(path)
            if len(path)<5 and v not in path:dfs(path+[v])
    for i in range(45):dfs([i])
    # Direct 3-edge connectivity test for the completed cap.
    for i,j in combinations(range(len(B)),2):
        adj=[[] for _ in range(46)]
        for k,(a,b) in enumerate(B):
            if k not in (i,j):adj[a].append(b);adj[b].append(a)
        seen={0};stack=[0]
        while stack:
            for v in adj[stack.pop()]:
                if v not in seen:seen.add(v);stack.append(v)
        assert len(seen)==46,(i,j)
    print('PASS: 64 matching-reachability certificates, 1048575 nonempty subset inequalities, girth >=6, 2346 edge-pair deletions, exact degrees.')

def construct(n, edges):
    """Return H's order, edge list, T/F/bonus records, and cap offsets.
    Input is a simple graph on range(n); auxiliary vertex labels n,n+1
    are isolates before joining universal vertices n+2,n+3.
    """
    nq=n+4
    eq=list(edges)+[(i,j) for i in range(n+2) for j in (n+2,n+3)]+[(n+2,n+3)]
    incident=[[] for _ in range(nq)]
    for i,(u,v) in enumerate(eq):
        incident[u].append(i);incident[v].append(i)
    H=[];blocks=[];deficient=[];ports={};offset=0
    for v,es in enumerate(incident):
        d=len(es);assert d>=2
        T=[offset+2*i for i in range(3*d)]
        F=[offset+2*i+1 for i in range(3*d)]
        w=offset+6*d
        H.extend((offset+i,offset+(i+1)%(6*d)) for i in range(6*d))
        special={d-1,2*d-1,3*d-1}
        H.extend((w,F[i]) for i in special)
        deficient.extend(F[i] for i in range(3*d) if i not in special)
        for j,e in enumerate(es):ports[v,e]=[T[j+t*d] for t in range(3)]
        blocks.append((T,F,w));offset+=6*d+1
    for i,(u,v) in enumerate(eq):H.extend(zip(ports[u,i],ports[v,i]))
    assert len(deficient)%3==0
    caps=[]
    for j in range(0,len(deficient),3):
        H.extend((offset+u,offset+v) for u,v in P)
        H.extend((deficient[j+i],offset+PORTS[i]) for i in range(3))
        caps.append(offset);offset+=45
    assert offset==102*len(eq)-44*nq
    return offset,[tuple(sorted(e)) for e in H],blocks,caps


def lift(I,n,blocks,caps):
    J=set(I)|{n,n+1}
    X=set()
    for v,(T,F,w) in enumerate(blocks):X.update(T+[w] if v in J else F)
    for offset in caps:X.update(range(offset,offset+20))
    return X


def small_tests():
    count=0;lifts=0
    for n in range(5):
        all_e=list(combinations(range(n),2))
        for mask in range(1<<len(all_e)):
            E=[e for i,e in enumerate(all_e) if mask>>i&1]
            feasible=[{i for i in range(n) if u>>i&1} for u in range(1<<n) if all(not(u>>a&1 and u>>b&1) for a,b in E)]
            best=max(map(len,feasible));N0,HE,blocks,caps=construct(n,E)
            assert len(set(HE))==len(HE)==3*N0//2 and all(a<b for a,b in HE)
            adj=[set() for _ in range(N0)]
            for a,b in HE:adj[a].add(b);adj[b].add(a)
            assert all(len(s)==3 for s in adj)
            for I in feasible:
                if len(I)!=best:continue
                X=lift(I,n,blocks,caps);lifts+=1
                assert len(X)==46*(len(E)+2*n+5)-20*(n+4)+best+2
                assert all(not(adj[v]&X) for v in X)
                assert all(len(adj[v]&X)>=2 for v in range(N0) if v not in X)
            count+=1
    print(f'PASS: {count} small input constructions, {lifts} exact lifted optima.')


if __name__ == '__main__':
    check()
    small_tests()
