#!/usr/bin/env python3
"""Literal tests for A29 long-odd projection. Run: python3 long_odd_projection29.py 7 2.
No external packages; assertions enabled. J is a pruning limit, not a proof premise.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from math import factorial as f, comb, prod
import sys


def carry(c):
    q=[];a=0
    for x in c:
        a=max(0,a+x-1);q.append(a)
    return q+list(range(a-1,-1,-1))

@lru_cache(None)
def moves(c):
    q=carry(c);last=max((j for j,x in enumerate(c) if x==1),default=-1)
    out=[]
    for j in range(max(0,last),len(c)):
        if c[j]!=2 and j!=last:continue
        b=next(i for i in range(j,len(q)) if q[i]==0)
        out.append((j,b,q[j],c[:j]+(c[j]-1,)+c[j+1:]))
    return out

def histories(c,J):
    if not any(c):yield ();return
    for j,b,q,cc in moves(c):
        d=b-j;bad=int(d>=3 and d%2)
        if bad>J:continue
        for h in histories(cc,J-bad):yield ((j,b,q),)+h

def setup(c):
    n=len(c);q=carry(c)
    A={j for j,x in enumerate(c) if x==2 or x==1 and q[j]%2==0}
    L={j for j,x in enumerate(c) if x==2 or x==1 and q[j]%2==1}
    O={j for j,x in enumerate(c) if x+(q[j-1] if j else 0)>0}|set(range(n,n+q[n-1]))
    assert {j+1 for j in L}<=O
    return A,L,O

def regular(c,A,E,events):
    """Check abstract regular-matching hypotheses, canonical deque and suffix ranges.
    events are chronological (j,b); some events can be virtual or omitted.
    Return a deterministic data tuple for the weighted configuration bound.
    """
    n=len(c)
    assert {j for j,b in events}==A and {b for j,b in events}==E
    assert len(events)==len(A)==len(E)
    for i,(j,b) in enumerate(events):
        assert 0<=b-j and (b-j)%2==0
        assert not any(s<=b<t for s,t in events[i:])
        if c[j]==2 and j<b:
            assert sum(s<=j<t for s,t in events[i:])==1
        assert not any(c[s]==1 and s>j for s,t in events[i+1:])
    ext=[i for i,(j,b) in enumerate(events) if c[j]==1 and b>=n]
    assert ext==list(range(len(ext)))
    prefix=tuple(events[:len(ext)])
    # Deterministic inherited-exterior prefix from positive token sequence.
    aa=set(A);ee=set(E);positive=[b-j for j,b in events if b>j];got=[]
    for d in positive:
        s=max((j for j in aa if c[j]==1),default=-1)
        if s<0:break
        b=next(x for x in range(s,max(ee)+1) if sum(j<=x for j in aa)==sum(t<=x for t in ee))
        if b<n or b-s!=d:break
        got.append((s,b));aa.remove(s);ee.remove(b)
    assert tuple(got)==prefix
    ev=events[len(ext):];A=aa;E=ee
    z=sum(j==b for j,b in ev);k=sum(b<n for b in E);m=k-z
    zeros={j for j,b in ev if j==b}
    # Canonical row construction; a normal flat retains its row whether cut or zero.
    rows=[];stack=[];forced=set();actual=[];owners=[]
    for x in sorted(A|E):
        if x in A and x in E:
            if not stack:
                forced.add(x);assert x in zeros
            else:
                row=stack[0];row.append(x)
                if c[x]==1:
                    assert x not in zeros
                    stack.append(stack.pop(0))
        elif x in A:
            row=[x];rows.append(row)
            if c[x]==1:stack.append(row)
            else:stack.insert(0,row)
        else:
            assert stack;stack.pop(0).append(x)
    assert not stack
    for row in rows:
        assert row[0]%2==row[-1]%2
        for x in row[1:-1]:
            if x%2!=row[0]%2:forced.add(x)
        kept=[x for x in row if x not in zeros]
        actual.extend(zip(kept,kept[1:]))
    assert forced<=zeros and set(actual)=={(j,b) for j,b in ev if j<b}
    Q=lambda x:sum(j<=x for j in A)-sum(b<=x for b in E)
    D={}
    for b in E:
        if b<n:continue
        lev=Q(b)+1
        D[b]={b-j for j in A if c[j]==2 and (b-j)%2==0 and Q(j)==lev and all(Q(x)>=lev for x in range(j,b))}
        assert D[b]
    for j,b in ev:
        if b>=n:assert b-j in D[b]
    for b in D:
        for t in D:
            if b<t:assert max(D[b])<min(D[t])
    W=Counter(b-j for j,b in ev if b>j)
    weight=prod(f(x) for x in W.values())
    U=min(comb(k-len(forced),z-len(forced))*weight,
          f(m)*prod(sum(W[d] for d in ds) for ds in D.values()))
    if forced:assert f(z)*U<=f(k)
    else:assert f(z)*U<=f(k+1)
    return prefix,k,z,len(forced),U


def virtual(c,A,L,O,hist):
    n=len(c)
    long=[(i,j,b) for i,(j,b,q) in enumerate(hist) if (b-j)%2 and b-j>=3]
    if any(q!=1 for j,b,q in hist if (b-j)%2):return None
    dummy={j+1 for i,j,b in long};assert len(dummy)==len(long)
    assert all(c[j]==2 for j in dummy)
    assert dummy<={j for j,b,q in hist if j==b}
    E=O-{j+1 for j in L}
    ve=[];timed=[];cc=c
    for i,(j,b,q) in enumerate(hist):
        d=b-j
        if d%2 and d>=3:
            assert cc[j+1]==2 and carry(cc)[j+1]==2
            timed.append((i,j+1,b))
        elif d%2==0 and j not in dummy:timed.append((i,j,b))
        cc=cc[:j]+(cc[j]-1,)+cc[j+1:]
    assert {b for i,j,b in timed}==E
    cc=c
    for i,(j,b,q) in enumerate(hist):
        pending={s for s,t,v in hist[i:] if (t-s)%2}
        cq=carry(cc)
        for x,v in enumerate(cq):
            assert v==sum(s<=x<t for ti,s,t in timed if ti>=i)+int(x in pending)
        cc=cc[:j]+(cc[j]-1,)+cc[j+1:]
    data=regular(c,A,E,[(j,b) for i,j,b in timed])
    assert data[3]>=1
    return data


def main(N,J):
    stats=Counter()
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            if not any(c):continue
            A,L,O=setup(c);p=sum(b<n for b in O);h=(p+1)//2
            groups=defaultdict(list)
            for path in histories(c,J):groups[tuple(b-j for j,b,q in path)].append(path)
            for w,paths in groups.items():
                jcount=sum(d>=3 and d%2 for d in w);z=w.count(0)
                if not jcount:continue
                stats['fibers']+=1;stats['histories']+=len(paths)
                classes=defaultdict(list);good=[]
                for path in paths:
                    odd=[(j,b) for j,b,q in path if (b-j)%2]
                    E=O-{b for j,b in odd};k=sum(b<n for b in E)
                    alpha=tuple((i,j) for i,(j,b,q) in enumerate(path) if (b-j)%2 and b-j>=3)
                    B={j for i,j in alpha if c[j]==2}
                    beta=tuple((i,j,b) for i,(j,b,q) in enumerate(path) if (b-j)%2==0 and j in B)
                    ev=[(j,b) for j,b,q in path if (b-j)%2==0 and j not in B]
                    data=regular(c,A-B,E-{b for i,j,b in beta},ev)
                    bI=sum(b<n for i,j,b in beta);anchor=min(A) in B
                    assert data[1]==k-bI and (anchor or data[3]>=1)
                    cap=f(k-bI+int(anchor));assert cap<=f(k)
                    classes[alpha,beta].append((data,cap))
                    vd=virtual(c,A,L,O,path)
                    if vd is not None:good.append(vd)
                for seq in classes.values():
                    assert len({x for x in seq})==1
                    data,cap=seq[0];assert len(seq)<=min(cap,f(data[2])*data[4])
                stats['exception_classes']+=len(classes)
                assert len(paths)<=len(A)**jcount*len(L)**jcount*f(p-len(L)+jcount+1)
                if good:
                    assert len(set(good))==1
                    prefix,k,zz,F,U=good[0];assert zz==z-jcount
                    assert len(good)<=f(z)*U<=f(z)*f(k)//f(zz)
                    stats['virtual_fibers']+=1;stats['virtual_histories']+=len(good)
                    if len(good)==len(paths):stats['whole_virtual_fibers']+=1
                    if k+jcount<=h:stats['virtual_parity_reserve']+=1
                    if f(z)*U<=f(h):stats['virtual_weight_certificate']+=1
        print(n,dict(stats),flush=True);moves.cache_clear()

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 7,int(sys.argv[2]) if len(sys.argv)>2 else 2)
