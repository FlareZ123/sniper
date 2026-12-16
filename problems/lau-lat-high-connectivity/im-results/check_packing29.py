#!/usr/bin/env python3
"""Independent exact diagnostic for Lau's <12 d^2 construction.
The accompanying proof is universal; these finite checks are not a proof.
"""
from collections import defaultdict, deque
from itertools import combinations
from math import gcd
from functools import lru_cache
import random


@lru_cache(maxsize=256)
def reserved(H, k):
    h = H-k+1
    e = k*(k-1)//2
    edge = {}
    for i in range(k-1):
        edge[i, k-1] = i+1
    for z, ij in enumerate(combinations(range(k-1), 2), k):
        edge[ij] = z
    assert sorted(edge.values()) == list(range(1, e+1))
    inc = [0]*H
    for (i,j), l in edge.items():
        inc[i] += l; inc[j] += l
    vlab = [0]*H
    for u in range(k-1, H):
        vlab[u] = e+1+u-(k-1)
    for j,u in enumerate(sorted(range(k-1), key=lambda x:(inc[x], x))):
        vlab[u] = e+h+1+j
    assert sorted(vlab + list(edge.values())) == list(range(1,H+e+1))
    b = [v+i for v,i in zip(vlab, inc)]
    assert len(set(b[:k-1])) == k-1
    return vlab,edge,b


@lru_cache(maxsize=None)
def offset_set(q):
    pairs = {2:(0,1),3:(0,2),2*q-3:(q-3,q-1),2*q-2:(q-2,q-1)}
    for o in range(5,2*q-4):
        pairs[o] = (0,o-1) if o<=q else (q-1,o-q)
    return pairs


@lru_cache(maxsize=None)
def offset_tables(q):
    O=offset_set(q)
    diff={v-u:(u,v) for u in O for v in O}
    sums={u+v:(u,v) for u in O for v in O}
    assert set(diff)==set(range(4-2*q,2*q-3))
    assert set(sums)==set(range(4,4*q-3))
    return diff,sums


def pack(d,k,H,Q):
    assert d>=3 and d%4==3 and 1<=k<=d and d<=H<=3*d-3 and Q>=6*d-k
    h = H-k+1; q=d+1; e=k*(k-1)//2; M=H+e; S=2*M+2*q*Q+1
    _, _, b = reserved(H,k)
    B0=max(M,2*e+1); E=Q-H
    assert E>=h
    m=[d]*H
    if h>=d:
        f,r=divmod(d*E,h)
        for j in range(h): m[k-1+j] += f + (j<r)
    else:
        for u in range(k-1,H): m[u]+=E
        for u in range(d-h): m[u]+=E
    top=max(m[k-1:]); assert min(m[k-1:])>=top-1
    forbidden={b[u]+S*(m[u]-top) for u in range(k-1)}
    B=B0 if h>=d else next(z for z in range(B0,B0+k) if z not in forbidden)
    assert B not in forbidden
    target=[b[u]+S*m[u] if u<k-1 else B+S*top for u in range(H)]
    assert len(set(target[:k-1]+target[k-1:k]))==k
    assert min(target)>q*S//2
    diff,sums=offset_tables(q)
    sr=[]; dr=[]; small=[]
    for u in range(k-1,H):
        delta=B-b[u]; assert delta>=0
        if m[u]<top:
            X=2*M+1+delta; c=(X+4+2*q-1)//(2*q)
            o1,o2=sums[2*q*c-X]; sr.append((c,u,o1,o2))
        elif delta>=4:
            gap=max(1,(delta+q)//(2*q))
            o1,o2=diff[delta-2*q*gap]; dr.append((gap,u,o1,o2))
        else: small.append((u,delta))
    if h>=d:
        C=5+(3*e+2*q-1)//(2*q); D=2+e//(2*q)
        assert C+D<=k+6 and Q>=2*h+C+D-2
        assert all(1<=c<=C for c,*_ in sr) and all(1<=g<=D for g,*_ in dr)
    else:
        assert not sr; C=0; D=d
        assert all(1<=g<=D for g,*_ in dr) and Q>=2*h+D-1
    plans={}; used=set(); ns=len(sr)
    def put(u,a,b_,x,y):
        assert 0<=a<Q and 0<=b_<Q and a!=b_ and a not in used and b_ not in used
        used.update((a,b_)); plans[u]=((a,x),(b_,y))
    for j,(c,u,o1,o2) in enumerate(sorted(sr)):
        put(u,j,Q-c-j,('large',o1,1),('large',o2,1))
    a=ns
    for g,u,o1,o2 in sorted(dr):
        while a in used: a+=1
        assert a+g<=Q-C-ns if h>=d else a+g<Q
        put(u,a,a+g,('large',o1,1),('large',o2,-1))
    free=iter(x for x in range(Q) if x not in used)
    for u,z in small:
        a,b_=next(free),next(free)
        op1=('small',1 if z==2 else z) if z else None
        op2=('small',1) if z==2 else None
        put(u,a,b_,op1,op2)
    assert len(used)==2*h
    def value(b_,op):
        if op is None: return 0
        if op[0]=='small':return op[1]
        _,o,sign=op;return sign*(2*q*(Q-b_)-o)
    for u,pp in plans.items():
        assert b[u]+S*m[u]+sum(value(a,op) for a,op in pp)==target[u]
    return b, target, plans, m


def literal(d,k,H,Q,check_conn=False):
    h=H-k+1; q=d+1;e=k*(k-1)//2;M=H+e;S=2*M+2*q*Q+1
    b, target, plans, m=pack(d,k,H,Q)
    vs,edges,_=reserved(H,k)
    neigh=[[(u+i)%H for i in range(d)] for u in range(H)]
    if h>=d:
        neigh += [[k-1+(d*j+i)%h for i in range(d)] for j in range(Q-H)]
        g=gcd(d,h); copies=defaultdict(int); ext={}
        for j in range(h):
            s=d*j%h; v=k-1+s+copies[s];copies[s]+=1
            assert v not in ext and v in neigh[H+j];ext[v]=H+j
    else:
        neigh += [list(range(k-1,H))+list(range(d-h)) for j in range(Q-H)]
        ext={u:H+u-(k-1) for u in range(k-1,H)}
    assert len(ext)==h
    incidence=[0]*H
    for A in neigh:
        assert len(A)==len(set(A))==d
        for u in A:incidence[u]+=1
    assert incidence==m
    physical={}
    for u,pp in plans.items():
        physical[u]=(u,*pp[0]);physical[ext[u]]=(u,*pp[1])
    used={b_ for _,b_,op in physical.values()};free=iter(x for x in range(Q) if x not in used)
    labels=vs+list(edges.values()); weight=b.copy();peripheral=[]
    adj=[set() for _ in range(H+2*Q)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    O=offset_set(q)
    for j,A in enumerate(neigh):
        if j in physical:u,b_,op=physical[j]
        else:u,b_,op=None,next(free),None
        high=[i%4 in (1,2) for i in range(q)]
        if op is None: p=0;pos=dict(zip(A,range(1,q)))
        else:
            assert u in A
            if op[0]=='small':
                p,r=(1,2) if op[1]==1 else (3,0)
            else:
                _,o,sgn=op;i,r=O[o]
                for z,want in [(i,True),(r,False)]:
                    if high[z]!=want:
                        for x in range(4*(z//4),4*(z//4)+4):high[x]=not high[x]
                assert high[i] and not high[r]
                p=i
                if sgn==-1:p,r=r,p
            pos={u:r};pos.update(zip([x for x in A if x!=u],[x for x in range(q) if x not in (p,r)]))
        lo=[M+1+q*b_+i for i in range(q)]
        col1=[S-x if hi else x for x,hi in zip(lo,high)];col2=[S-x for x in col1]
        assert sum(col1)==sum(col2)==q*S//2
        for c,col in enumerate((col1,col2)):
            v=H+2*j+c
            labels+=col
            vals={x:col[i] for x,i in pos.items()};vl=col[p]
            if c==0 and op is not None: vl,vals[u]=vals[u],vl
            peripheral.append(vl+sum(vals.values()))
            for x,w in vals.items():weight[x]+=w;adj[x].add(v);adj[v].add(x)
    assert sorted(labels)==list(range(1,M+2*q*Q+1))
    assert weight==target and set(peripheral)=={q*S//2}
    w=weight+peripheral
    assert len(set(w))==k+1 and all(w[u]!=w[v] for u,A in enumerate(adj) for v in A)
    assert sum(map(len,adj))//2-(H+2*Q)+1==e+2*(d-1)*Q-H+1
    clique=list(range(k))+[H]
    assert all(v in adj[u] for u,v in combinations(clique,2))
    def conn(deleted):
        remain=set(range(len(adj)))-set(deleted)
        seen={next(iter(remain))};queue=deque(seen)
        while queue:
            u=queue.popleft()
            for v in adj[u]&remain-seen:seen.add(v);queue.append(v)
        return seen==remain
    assert not conn(neigh[0]); checks=0
    if check_conn:
        for z in range(d):
            for D in combinations(range(len(adj)),z):assert conn(D);checks+=1
    return len(labels),checks


def main():
    rng=random.Random(2920261212);compressed=0;literal_count=0;labels=0;checks=0
    for d in [3,7,11,15,19,31,63,127]:
        ks=range(1,d+1) if d<=19 else sorted({1,2,d//3,d//2,d-1,d,*[rng.randint(1,d) for _ in range(5)]})
        for k in ks:
            for H in range(d,3*d-2):
                for Q in {6*d-k,6*d-k+rng.randrange(1,12*d)}:
                    pack(d,k,H,Q);compressed+=1
    for d in [3,7,11,15,31]:
        for k in sorted({1,2,d//2,d}):
            for H in sorted({d,min(3*d-3,d+k-1),3*d-3}):
                L,C=literal(d,k,H,6*d-k+(H%3),check_conn=(d==3));literal_count+=1;labels+=L;checks+=C
    # Extra arbitrary-gap stress, independent of graph parameters.
    for n in range(1,101):
        gs=sorted(rng.randint(1,1000) for _ in range(n));u=set();a=0
        for g in gs:
            while a in u:a+=1
            assert a+g not in u;u.update([a,a+g])
        assert len(u)==2*n and max(u)<2*n+max(gs)-1
    print(f'PASS {compressed} compressed, {literal_count} literal, {labels} labels, {checks} exhaustive deletions, 100 arbitrary-gap sequences; seed=2920261212')

if __name__=='__main__':main()
