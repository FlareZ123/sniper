#!/usr/bin/env python3
"""Exact F2 checks for degree-k barcodes on 2k+3 vertices."""
from itertools import combinations
import random


def rank(columns):
    piv={}
    for c in columns:
        while c:
            i=c.bit_length()-1
            if i in piv:c^=piv[i]
            else:piv[i]=c;break
    return len(piv)


def betti(n,k,E):
    def faces(d):
        return [s for s in combinations(range(n),d+1) if all(e in E for e in combinations(s,2))]
    A,B,C=faces(k-1),faces(k),faces(k+1)
    def boundary(X,Y):
        pos={s:i for i,s in enumerate(X)}
        return [sum(1<<pos[s[:i]+s[i+1:]] for i in range(len(s))) for s in Y]
    return len(B)-rank(boundary(A,B))-rank(boundary(B,C))


def core(n,H):
    for x in range(n):
        M=[(u,v) for u,v in H if x not in (u,v)]
        if len(M)*2==n-1 and len({u for e in M for u in e})==n-1:
            return x,set(M)
    return None


def neighbors(H,x):
    return {v if u==x else u for u,v in H if x in (u,v)}


def classified(n,H):
    if any(not neighbors(H,x) for x in range(n)):return 0
    c=core(n,H)
    if c:
        x,M=c;S=neighbors(H,x)
        return 2 if any(S==set(e) for e in M) else 1
    # Complement C5 plus independent matching edges.
    todo=set(range(n));sizes=[]
    while todo:
        v=todo.pop();C={v};queue=[v]
        while queue:
            for w in neighbors(H,queue.pop())&todo:
                todo.remove(w);C.add(w);queue.append(w)
        sizes.append((len(C),tuple(sorted(len(neighbors(H,w)) for w in C))))
    return int(sorted(sizes)==[(2,(1,1))]*((n-5)//2)+[(5,(2,2,2,2,2))])


def predicted_barcode(n,k,order):
    """Returns sorted (birth,death) times; convention start empty at 0."""
    H=set(combinations(range(n),2));first=None
    for t,e in enumerate(order,1):
        H.remove(e)
        if classified(n,H):first=t;break
    if first is None:return []
    start=first;bars=[];c=core(n,H)
    # Vertex-minimal C5 support: first deletion either kills or preserves.
    if c is None:
        e=order[first];H.remove(e);first+=1;c=core(n,H)
        if not classified(n,H):return [(start,first)]
        assert c is not None
    x,M=c;S=neighbors(H,x);second=None
    if any(S==set(e) for e in M):second=first
    # Same octahedral core until first deletion of a matching edge.
    for t in range(first+1,len(order)+1):
        e=order[t-1];H.remove(e)
        if e in M:
            bars.append((start,t))
            if not set(e)<=S:
                if second is not None:bars.append((second,t))
                return sorted(bars)
            # Both endpoints are leaves at x. Any further matching-edge
            # removal or lost spoke to a leaf permanently kills H_k.
            if second is not None:
                assert S==set(e);newbirth=second
            else:newbirth=t if S==set(e) else None
            remaining=M-{e}
            for u in range(t+1,len(order)+1):
                f=order[u-1];H.remove(f)
                if f in remaining or (x in f and (set(f)-{x})<=set(e)):
                    if newbirth is not None:bars.append((newbirth,u))
                    return sorted(bars)
                S=neighbors(H,x)
                if S==set(e) and newbirth is None:newbirth=u
            raise AssertionError('filtration did not terminate')
        S=neighbors(H,x)
        if not S:
            bars.append((start,t))
            if second is not None:bars.append((second,t))
            return sorted(bars)
        ispair=any(S==set(f) for f in M)
        if ispair and second is None:second=t
        elif not ispair and second is not None:
            bars.append((second,t));second=None
    raise AssertionError('filtration did not terminate')


def actual_barcode(n,k,order):
    time={e:i+1 for i,e in enumerate(order)}
    allfaces=[]
    for d in range(k+2):
        for s in combinations(range(n),d+1):
            t=max((time[e] for e in combinations(s,2)),default=0)
            allfaces.append((t,d,s))
    allfaces.sort();index={s:i for i,(_,_,s) in enumerate(allfaces)}
    piv={};births=set();bars=[]
    for j,(t,d,s) in enumerate(allfaces):
        if d==0:continue
        c=sum(1<<index[s[:i]+s[i+1:]] for i in range(len(s)))
        while c and c.bit_length()-1 in piv:c^=piv[c.bit_length()-1]
        if not c:
            if d==k:births.add(j)
        else:
            p=c.bit_length()-1;piv[p]=c
            if d==k+1 and p in births:
                b=allfaces[p][0];births.remove(p)
                if b<t:bars.append((b,t))
    assert not births
    return sorted(bars)


def main():
    n,k=5,1;edges=list(combinations(range(n),2));U=set(edges)
    for mask in range(1<<len(edges)):
        H={e for j,e in enumerate(edges) if mask>>j&1}
        assert betti(n,k,U-H)==classified(n,H),(H,betti(n,k,U-H),classified(n,H))
    print('PASS 1024 static n=5 graphs',flush=True)
    rng=random.Random(44);total=0;nonzero=0;two=0
    for k in range(1,5):
        n=2*k+3;edges=list(combinations(range(n),2));U=set(edges)
        for rep in range(160):
            # Half uniformly random; half biased to produce nontrivial cores.
            order=edges[:];rng.shuffle(order)
            if rep>=80:
                perm=list(range(n));rng.shuffle(perm);x=perm[-1]
                M={tuple(sorted(perm[i:i+2])) for i in range(0,n-1,2)}
                S={tuple(sorted((x,y))) for y in perm[:-1] if rng.randrange(2)}
                H=M|S
                first=[e for e in order if e not in H];last=[e for e in order if e in H]
                order=first+last
            a=actual_barcode(n,k,order);b=predicted_barcode(n,k,order)
            assert a==b,(k,order,a,b)
            total+=1;nonzero+=bool(a);two+=len(a)==2
        print('PASS k',k,flush=True)
    print('PASS',total,'barcodes,',nonzero,'nonempty,',two,'two-bar maxima')

if __name__=='__main__':main()
