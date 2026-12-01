#!/usr/bin/env python3
"""Finite reachability automaton: positive radius iff eraser/cyclic wrap."""
from collections import defaultdict, deque
from itertools import permutations, combinations

def rank(xs):
    return tuple(1+sum(y<x for y in xs) for x in xs)

def closure(rows):
    rows=list(rows)
    for k in range(len(rows)):
        for i in range(len(rows)):
            if rows[i]&(1<<k):rows[i]|=rows[k]
    return None if any(row&(1<<i) for i,row in enumerate(rows)) else tuple(rows)

def chain_order(rows,vertices):
    return tuple(sorted(vertices,key=lambda j:sum(bool(rows[i]&(1<<j)) for i in vertices)))

def chain_rank(rows,vertices):
    order=chain_order(rows,vertices)
    return tuple(order.index(i)+1 for i in vertices)

def initial_states(allowed,d):
    result={}
    for p in permutations(range(1,2*d+1)):
        if any(rank(p[i:i+d+1]) not in allowed for i in range(d)):continue
        rows=[0]*(2*d)
        for i in range(2*d):
            for j in range(i+1,min(i+d+1,2*d)):
                a,b=(i,j) if p[i]<p[j] else (j,i);rows[a]|=1<<b
        result.setdefault(closure(rows),p)
    return result

def step(rows,p,d):
    n=2*d
    assert rank(p[:-1])==chain_rank(rows,tuple(range(d,n)))
    r=list(rows)+[0]
    for i in range(d):
        if p[i]<p[-1]:r[d+i]|=1<<n
        else:r[n]|=1<<(d+i)
    r=closure(r)
    if r is None:return None
    keep=list(range(d))+list(range(d+1,n+1))
    return tuple(sum(1<<j for j,v in enumerate(keep) if r[u]&(1<<v)) for u in keep)

def eraser(rows,d):
    mask=(1<<d)-1
    if any(rows[i]>>d for i in range(d)) or any(rows[i]&mask for i in range(d,2*d)):return False
    return chain_rank(rows,tuple(range(d)))==chain_rank(rows,tuple(range(d,2*d)))

def wrap(rows,allowed,d):
    F=chain_order(rows,tuple(range(d)));T=chain_order(rows,tuple(range(d,2*d)))
    for chosen in combinations(range(2*d),d):
        chosen=set(chosen);fi=iter(F);ti=iter(T)
        order=tuple(next(fi) if j in chosen else next(ti) for j in range(2*d))
        r=[order.index(i) for i in range(2*d)]
        if any(rows[i]&(1<<j) and r[i]>=r[j] for i in range(2*d) for j in range(2*d)):continue
        if all(rank(r[d+i:]+r[:i+1]) in allowed for i in range(d)):return tuple(r)
    return None

def decision(allowed,d,method='eraser'):
    allowed=set(allowed);byprefix=defaultdict(list)
    for p in allowed:byprefix[rank(p[:-1])].append(p)
    pred={};q=deque()
    for s,init in initial_states(allowed,d).items():
        for p in byprefix[chain_rank(s,tuple(range(d,2*d)))]:
            t=step(s,p,d)
            if t is not None and t not in pred:pred[t]=(None,init,p);q.append(t)
    found=None
    while q:
        s=q.popleft()
        accept=eraser(s,d) if method=='eraser' else wrap(s,allowed,d) is not None
        if accept:found=s;break
        for p in byprefix[chain_rank(s,tuple(range(d,2*d)))]:
            t=step(s,p,d)
            if t is not None and t not in pred:pred[t]=(s,None,p);q.append(t)
    if found is None:return False,len(pred),None
    seq=[];s=found
    while True:
        old,init,p=pred[s];seq.append(p)
        if old is None:break
        s=old
    seq.reverse();n=2*d+len(seq);rows=[0]*n
    for i in range(2*d):
        for j in range(i+1,min(i+d+1,2*d)):
            a,b=(i,j) if init[i]<init[j] else (j,i);rows[a]|=1<<b
    for k,p in enumerate(seq,2*d):
        for i in range(d):
            a=k-d+i;b=k
            if p[i]>p[-1]:a,b=b,a
            rows[a]|=1<<b
    if method=='eraser':
        period=n-d;rr=[0]*period
        for i,row in enumerate(rows):
            for j in range(n):
                if row&(1<<j):rr[i%period]|=1<<(j%period)
        rows=rr
    else:
        period=n;r=wrap(found,allowed,d)
        for i in range(d):
            for j in range(i+1):
                a=n-d+i;b=j
                if r[d+i]>r[j]:a,b=b,a
                rows[a]|=1<<b
    c=closure(rows);assert c is not None
    order=sorted(range(period),key=lambda j:sum(bool(row&(1<<j)) for row in c))
    word=tuple(order.index(i)+1 for i in range(period))
    assert all(rank(tuple(word[(i+j)%period] for j in range(d+1))) in allowed for i in range(period))
    return True,len(pred),word

def test():
    for d,expected in ((1,1),(2,18)):
        pats=list(permutations(range(1,d+2)));positives=0
        for mask in range(1<<len(pats)):
            allowed={p for i,p in enumerate(pats) if mask>>i&1}
            a,_,_=decision(allowed,d,'eraser');b,_,_=decision(allowed,d,'wrap')
            assert a==b;positives+=a
        assert positives==expected
        print('d',d,'supports',1<<len(pats),'positive',positives)
    d=2;pats=list(permutations(range(1,4)));minimal=[]
    for k in range(1,7):
        for ps in combinations(pats,k):
            s=set(ps)
            if not any(t<=s for t in minimal) and decision(s,d)[0]:minimal.append(s)
    print('minimal positive supports length3',sorted(' '.join(''.join(map(str,p)) for p in sorted(s)) for s in minimal))
    ex4={tuple(map(int,p)) for p in ('4321','1243','1324','2143','1423')}
    assert not decision(ex4,3)[0]
    a4={tuple(map(int,p)) for p in ('1432','2431','3214','4213','2143','3142')}
    assert decision(a4,3)[0] and not decision(a4-{(1,4,3,2)},3)[0]
    a5={p for p in permutations(range(1,6)) if ''.join('1' if x<y else '0' for x,y in zip(p,p[1:])) in {'1101','1011','0110','0010','0100','1001','1110'}}
    assert decision(a5,4)[0]
    print('bounded zero-radius and positive-radius examples PASS')
if __name__=='__main__':test()
