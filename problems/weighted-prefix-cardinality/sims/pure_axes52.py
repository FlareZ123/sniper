"""Pure-axis and exceptional bbb marker diagnostic; imports baseline_preserving52."""
from fractions import Fraction as F
from itertools import product
import random
from baseline_preserving52 import sp, select


def reflected_axes(C):
    K=max(map(len,C)); m=3 if 'bbb' in C else 2
    pure=[len(w) for w in C if set(w)=={'a'}]
    assert len(pure)<=1
    h=pure[0] if pure else K+10
    d=[0]*(K+4);v=d.copy()
    for w in C:
        B=w.count('b');A=len(w)-B
        if B==1:d[A]+=1
        elif B==2:v[A]+=1
        elif B==3:assert w=='bbb'
    H=J=r1=r2=0;f=[];deletions=[];stocks=[];targets={}
    for s in range(len(d)):
        U=int(s<h)
        H+=U-d[s];J+=H-v[s]
        f.append(H-v[s] if m==2 else J-int(s==0))
        a=min(d[s],U+r1);r1+=U-a
        b=min(v[s],r2+r1);r2+=r1-b
        deletions.append((d[s]-a)+(v[s]-b));stocks.append(r2)
        targets[s+1,1]=a;targets[s+2,2]=b
    e=next((i for i,x in enumerate(f) if x),None)
    if e is not None:
        assert f[e]>0 and not any(deletions[:e])
        if m==3:
            assert all(stocks[s]==int(s==0) for s in range(e))
            assert not any(deletions[:2])
            for s in range(2,len(f)):
                assert deletions[s]<=abs(f[s])+abs(f[s-1])
        else:assert not any(stocks[:e])
    else:assert not any(deletions)
    if pure:targets[h,0]=1
    if m==3:targets[3,3]=1
    baseline=set();free={''}
    for k in range(1,K+1):
        free={w+c for w in free for c in 'ab' if w.count('b')+int(c=='b')<=m}
        for rank in range(m+1):
            n=targets.get((k,rank),0)
            if rank==3 and n:
                xs=['bbb'];assert 'bbb' in free
            else:xs=sorted(w for w in free if w.count('b')==rank)[:n]
            assert len(xs)==n
            baseline.update(xs);free.difference_update(xs)
    return baseline,e,stocks


def literal_test(C):
    baseline,e,_=reflected_axes(C);free={''};out=set();skips=set();K=max(map(len,C))
    for k in range(1,K+1):
        nodes={u+a for u in free for a in 'ab'}
        want={u for u in C if len(u)==k}
        if e is None or k<=e:
            selected=nodes&baseline;free=nodes-selected
            assert sum(2**u.count('a') for u in selected)==sum(2**u.count('a') for u in want)
            if e is not None and k==e:
                assert all(u.count('b')<=1 or (e==2 and u=='bb' and 'bbb' in C) for u in free)
        elif k==1:
            selected=want.copy();assert selected<=nodes;free=nodes-selected
        else:
            marker={'bbb'} if k==3 and 'bbb' in C else set()
            assert marker<=nodes
            nodes-=marker;want-=marker
            fixed={u for u in nodes&baseline if 1<=u.count('b')<=2}
            w=sum(F(2)**(2-u.count('b')) for u in want)
            chosen,free=select(nodes,fixed,w,pure_only=(len(free)==1 and 'b' not in next(iter(free))))
            selected=chosen|marker;skips|=fixed-chosen
            if 'a'*k in nodes&baseline:assert 'a'*k in selected
        for u in selected:
            if u.count('b')>=3 and u!='bbb':
                anc=[v for v in baseline if u.startswith(v)]
                assert not anc or anc[0] in skips
        out|=selected
    assert all(not v.startswith(u) for u,v in zip(sorted(out),sorted(out)[1:]))
    for k in range(1,K+1):
        assert sum(2**u.count('a') for u in out if len(u)==k)==sum(2**u.count('a') for u in C if len(u)==k)
    return e,len(skips)


def main():
    rng=random.Random(5203)
    U=[''.join(x) for k in range(2,9) for x in product('ab',repeat=k) if 1<=x.count('b')<=2 and 'a' in x]
    counts={m:0 for m in range(4)};complete=0;maxe=0;maxskip=0
    for _ in range(4000):
        m=rng.randrange(4)
        C=set(rng.sample(U,rng.randrange(1,10)))
        if m:C.add('b'*m)
        if rng.randrange(2):C.add('a'*rng.randrange(1,10))
        if not sp(C):continue
        e,sk=literal_test(C);counts[m]+=1;complete+=e is None;maxe=max(maxe,e or 0);maxskip=max(maxskip,sk)
    # Near-complete rank-two prefix families with the three-b exceptional marker.
    for j in range(1,22):
        C={'bbb','bba'}
        C|={'a'*i+'b'+'a'*(s-i)+'b' for s in range(1,j+1) for i in range(s+1)}
        assert sp(C);e,sk=literal_test(C);assert e==j+1
        maxe=max(maxe,e);counts[3]+=1;maxskip=max(maxskip,sk)
    # Complete prefix tries, with either pure axis and the adjacent pure-b marker.
    for _ in range(120):
        m=rng.randrange(1,4);leaves={'b'*m};free={('b'*i+'a') for i in range(m)}
        for _ in range(5):
            nxt=set()
            for w in free:
                if w.count('b')>=2 or rng.randrange(3)==0:leaves.add(w)
                else:nxt.update({w+'a',w+'b'})
            free=nxt
        leaves|=free
        assert sp(leaves)
        e,sk=literal_test(leaves);assert e is None
        complete+=1;counts[m]+=1;maxskip=max(maxskip,sk)
    print('axes literal UD replays by pure-b exponent 0..3:',counts,'complete:',complete,'max e:',maxe,'max skips:',maxskip)

if __name__=='__main__':main()
