"""Exact rational diagnostics for the pendant-star inequality; stdlib only."""
from fractions import Fraction as Q
from itertools import product
import random


def covers(n, edges, private=None, distinguished=None):
    """Literal incidence-subset enumeration, including minimum cover size."""
    if private is None:
        private=[Q(1)-sum(w for (i,j),w in edges.items() if v in (i,j)) for v in range(n)]
    assert all(w>=0 for w in private)
    types=[(1<<i,w) for i,w in enumerate(private) if w]
    types += [((1<<i)|(1<<j),w) for (i,j),w in edges.items() if w]
    W=E=B=Q(0); tau=n
    for bits in range(1<<len(types)):
        chosen=[(m,w) for j,(m,w) in enumerate(types) if bits>>j&1]
        counts=[sum(bool(m>>i&1) for m,_ in chosen) for i in range(n)]
        if not all(counts) or not all(any(counts[i]==1 and m>>i&1 for i in range(n)) for m,_ in chosen):continue
        weight=Q(1)
        for _,w in chosen:weight*=w
        W+=weight; tau=min(tau,len(chosen))
        if distinguished is not None:
            v=distinguished; inc=[m for m,w in chosen if m>>v&1]
            if any(m==(1<<v) for m in inc):continue
            if all(any(i!=v and counts[i]==1 and m>>i&1 for i in range(n)) for m in inc):E+=weight
            else:B+=weight
    return W,n-tau,E,B


def matching(n,edges):
    e=[(i,j) for (i,j),w in edges.items() if w]
    def go(k,used):
        if k==len(e):return 0
        i,j=e[k]; mask=(1<<i)|(1<<j)
        return max(go(k+1,used),1+go(k+1,used|mask) if not used&mask else 0)
    return go(0,0)


def q(D):return 1-Q(D,D+1)**(D+1)


def pendant(core_n, edges, v, y, xs):
    # The old vertex v can be isolated or part of a cyclic core.
    oldpriv=[Q(1)-sum(w for (i,j),w in edges.items() if u in (i,j)) for u in range(core_n)]
    W,delta,E,B=covers(core_n,edges,oldpriv,v)
    assert y<=oldpriv[v]
    remain=[i for i in range(core_n) if i!=v]; mp={i:j for j,i in enumerate(remain)}
    A=covers(core_n-1,{(mp[i],mp[j]):w for (i,j),w in edges.items() if v not in (i,j)},[oldpriv[i] for i in remain])[0]
    assert W==oldpriv[v]*A+E+B
    assert B<=(1-oldpriv[v])*A
    b=sum(xs,Q(0)); t=b+y; assert t<=1
    P=Q(1)
    for x in xs:P*=1-x
    new=dict(edges); new[v,core_n]=y
    for k,x in enumerate(xs):new[core_n,core_n+1+k]=x
    Wnew,dnew,_,_=covers(core_n+1+len(xs),new)
    assert Wnew==(1-P*t)*W+P*y*(t*A+E)
    assert Wnew>=q(len(xs)+1)*W
    return Wnew,dnew


def random_weights(n, pairs, rng, denominator=5):
    caps=[denominator]*n; e={}
    for i,j in pairs:
        x=rng.randint(0,min(caps[i],caps[j])); caps[i]-=x; caps[j]-=x
        if x:e[i,j]=Q(x,denominator)
    return e


def main():
    rng=random.Random(391203); forests=0; attachments=0; paths=0
    for n in range(1,8):
        for raw in product(range(4),repeat=n-1):
            if any(a+b>3 for a,b in zip(raw,raw[1:])):continue
            e={(i,i+1):Q(x,3) for i,x in enumerate(raw) if x}
            W,d,_,_=covers(n,e)
            assert d==matching(n,e) and W>=q(2)**d
            paths+=1
    for n in range(2,9):
        for _ in range(100):
            pairs=[(rng.randrange(j),j) for j in range(1,n)]
            e=random_weights(n,pairs,rng)
            W,d,_,_=covers(n,e); D=max(sum(i in edge for edge in e) for i in range(n))
            assert d==matching(n,e) and W>=q(D)**d
            forests+=1
    for _ in range(300):
        n=rng.randrange(1,6); pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
        rng.shuffle(pairs); e=random_weights(n,pairs[:n+1],rng)
        v=rng.randrange(n); cap=5-int(5*sum(w for ij,w in e.items() if v in ij))
        a=rng.randrange(cap+1); rem=5-a; xs=[]
        for _ in range(rng.randrange(1,4)):
            b=rng.randrange(rem+1); rem-=b; xs.append(Q(b,5))
        pendant(n,e,v,Q(a,5),xs); attachments+=1
    for D in range(1,8):
        e={(0,i):Q(1,D+1) for i in range(1,D+1)}
        W,d,_,_=covers(D+1,e); assert d==1 and W==q(D)
    print(f'{paths} exact path profiles; {forests} seeded weighted forests; {attachments} arbitrary-core pendant attachments; 7 sharp stars PASS')
if __name__=='__main__':main()
