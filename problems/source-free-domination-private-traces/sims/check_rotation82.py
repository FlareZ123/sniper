"""Exact small diagnostic for three-rotation inequalities (not a proof premise)."""
from random import Random

def bits(x):
    while x:
        l=x&-x
        yield l.bit_length()-1
        x-=l

def masks(x):
    s=x
    while True:
        yield s
        if not s: break
        s=(s-1)&x

def min_cover(inc,inside,outside):
    return min((s for s in masks(inside) if all(inc[v]&s for v in bits(outside))),key=int.bit_count)

def check(inc):
    n=len(inc);allv=(1<<n)-1
    if not all(inc):return
    mins=[];g=n;p=0
    for s in range(allv+1):
        k=s.bit_count()
        if k>g:continue
        traces={inc[v]&s for v in bits(allv^s)}
        if 0 in traces:continue
        if k<g:g=k;mins=[];p=0
        mins.append(s);p=max(p,len(traces))
    s=mins[0];w=allv^s
    H=min_cover(inc,s,w);A=s^H
    aa=list(bits(A));a=len(aa)
    f={v:next(bits(inc[v])) for v in aa}
    assert all(not(inc[v]&s) for v in aa) and len(set(f.values()))==a
    B=sum(1<<b for b in f.values());U=w^B;S1=H|B
    h=min_cover(inc,H,U);C=H^h;c=C.bit_count()
    t1=p-a;t2=p-c
    assert S1 in mins and h.bit_count()<=t1 and g<=p+c and c<=a
    badC1=[v for v in bits(C) if inc[v]&U];assert len(badC1)<=t1
    z={v:next(bits(inc[v]&U if v in badC1 else inc[v])) for v in bits(C)}
    Z=sum(1<<v for v in z.values());assert Z.bit_count()==c
    S2=h|B|Z;assert S2 in mins
    R=(A|U)^Z;H2=min_cover(inc,h|B,R);D=(h|B)^H2
    assert H2.bit_count()<=t2
    assert sum(bool(inc[v]&R) for v in bits(D))<=t2
    badA=[v for v in aa if inc[v]!=(1<<f[v])]
    badB=[v for v in bits(B) if not(inc[v].bit_count()==1 and inc[v]&C and D>>v&1)]
    badC=[v for v in bits(C) if not(inc[v].bit_count()==1 and inc[v]&A)]
    assert len(badA)<=a-c+t1 and len(badB)<=a-c+2*t2 and len(badC)<=a-c+2*t1
    bad=set(badA+badB+badC);K=A|B|C
    pred={v:next(bits(inc[v])) for v in bits(K) if v not in bad}
    assert len(set(pred.values()))==len(pred)
    assert all(K>>v&1 for v in pred.values())
    succ={v:u for u,v in pred.items()};seen=set();paths=[];cycles=[]
    for v in sorted(bad):
        path=[]
        while v not in seen:
            path.append(v);seen.add(v)
            if v not in succ:break
            v=succ[v]
        paths.append(path)
    for v in bits(K):
        if v in seen:continue
        cycle=[]
        while v not in seen:
            cycle.append(v);seen.add(v);v=succ[v]
        assert v==cycle[0] and len(cycle)%3==0
        cycles.append(cycle)
    assert len(seen)==K.bit_count() and len(paths)==len(bad)
    T=h
    for path in paths+cycles:
        T|=sum(1<<v for v in path[::2])
    assert all(inc[v]&T for v in bits(allv^T))
    assert T.bit_count()>=g
    o=sum(len(c)%2 for c in cycles)
    tau=sum(len(c)==3 for c in cycles)
    assert c<=len(bad)+o and 3*o<=c+2*tau and 17*g<=32*p+2*tau
    if 2*p==g:
        assert not bad and not h and not U and all(len(c)==3 for c in cycles)
    forward=back=1
    for _ in range(n):
        for v in range(n):
            if inc[v]&forward:forward|=1<<v
            if back>>v&1:back|=inc[v]
    if forward==back==allv and n!=3:assert 6*g<=11*p
    return True

if __name__=='__main__':
    count=0
    for n in range(2,5):
        es=[(u,v) for v in range(n) for u in range(n) if u!=v]
        for m in range(1<<len(es)):
            inc=[0]*n
            for i,(u,v) in enumerate(es):
                if m>>i&1:inc[v]|=1<<u
            count+=bool(check(inc))
    print('exhaustive',count,flush=True)
    rng=Random(8206);random_count=0
    for n in range(5,12):
        for _ in range(800):
            p=rng.random()*.5+.02
            inc=[sum(1<<u for u in range(n) if u!=v and rng.random()<p) for v in range(n)]
            for v in range(n):
                if not inc[v]:inc[v]=1<<rng.choice([u for u in range(n) if u!=v])
            random_count+=bool(check(inc))
    print('random',random_count,flush=True)
