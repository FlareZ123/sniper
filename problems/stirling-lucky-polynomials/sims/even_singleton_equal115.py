#!/usr/bin/env python3
"""Diagnostics: equal adjusted lengths with even-carry inherited singletons."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb, factorial
from random import Random
from timing_classes115 import carries, large_layouts, count, random_history
from equal_length115 import closed, comb_chain, sample_equal
from threshold_words115 import reconstruct


def marked_tiles(c,D):
    n=len(c); q=carries(c)
    assert all(q[j]%2==0 for j,a in enumerate(c) if a==1)
    R=[v-int(j<n and c[j]==2) for j,v in enumerate(q)]
    m=[]
    for j,v in enumerate(R):m.append(v-(R[j-1] if j else 0)+(m[j-D] if j>=D else 0))
    assert all(v in (0,1) for v in m),(c,D,m)
    marks={j for j,a in enumerate(c) if a==1 and q[j]>0}
    S=[j for j,v in enumerate(m) if v]
    assert marks<=set(S)
    C=[]
    for s in S:
        if not C or s-C[-1][-1]>D:C.append([])
        C[-1].append(s)
    out=[]
    for U in C:
        V=U[:];fixed={};P=u=0;mark=marks.intersection(U)
        while len(V)>1:
            if V[-1] in mark:
                fixed[V.pop()]=0;continue
            gap=V[-1]-V[-2]
            if gap==D:
                fixed[V.pop()]=0;u+=1
            else:
                assert gap==1 and len(V)>=3 and V[-2] not in mark,(c,D,U,V,mark)
                fixed[V.pop()]=1;fixed[V.pop()]=0;P+=1
        assert V[0] not in mark
        a=V[0]-1;b=U[-1]+D
        t=sum(c[j]==2 for j in range(a,min(b+1,n)))
        r=sum(c[j]==1 for j in range(a,min(b+1,n)))
        assert c[a:a+2]==(2,2)
        assert r==len(mark) and 2*t+r==b-a+1
        assert t>=P+(u+1)*(D//2)+1
        out.append((U,fixed,P,u,t,r))
    return out,marks


def cap(c,D,blocks,marks,K):
    n=len(c);e=carries(c)[n-1];t=c.count(2);r=c.count(1);f=(e-r)//2;C=len(blocks)
    if f<=0:return Fraction(factorial(t)),False,0
    E=e-1;d=D//2;P=sum(v[2] for v in blocks);u=sum(v[3] for v in blocks)
    ext=sum(s+D>n for s in marks);anchor=blocks[-1][2]
    assert anchor>=(E-ext)//2 and d>=f
    residual=anchor<f
    if residual:assert e-r==2*f and ext==r and anchor==f-1
    x=K-P
    assert 0<=x<=C
    total=Fraction(0);groups=Counter()
    for A in combinations(range(C),x):
        S=set(A)
        pi=1 if not residual or C-1 in S else 0
        M=0;den=1;y=0
        for i,(_,_,P_i,u_i,ti,ri) in enumerate(blocks):
            same=((i in S)==bool(pi));a=P_i+(u_i if pi==0 else 0)+same
            y+=not same;M+=a;den*=factorial(a+(ri if pi==0 else 0))
        if not pi:assert residual and len(marks)==r
        total_large=M+(r if pi==0 else 0);s=t-M
        val=Fraction(factorial(total_large)*factorial(s),den*2**y)
        groups[pi]+=val;total+=val
    target=factorial(t-f)
    assert total<=target,(c,D,blocks,marks,K,total,target,groups)
    return total,residual,x


def check_word(c,w,all_layout=True,exact=False):
    q=carries(c);t=c.count(2);r=c.count(1);e=q[len(c)-1]
    if (e-r)//2<=0:return None
    if not all(q[j]%2==0 for j,a in enumerate(c) if a==1):return None
    large=tuple(a for a in w if a>=2);Ds={a-a%2 for a in large}
    if len(Ds)!=1:return None
    D=next(iter(Ds));blocks,marks=marked_tiles(c,D)
    assert len(large)==sum(len(U) for U,*_ in blocks)
    bound,residual,x=cap(c,D,blocks,marks,sum(a%2 for a in large))
    H=large_layouts(c,large) if all_layout else ()
    for h in H:
        by_start={j+a%2:a%2 for j,a in zip(h,large)}
        assert len(by_start)==len(large)
        for U,F,P_i,u_i,ti,ri in blocks:
            assert [j+a%2 for j,a in zip(h,large) if j+a%2 in U]==U[::-1]
            assert all(by_start[s]==p for s,p in F.items())
    if exact:assert count(c,w)<=bound
    return residual,len(H),len(blocks),x,t,e


def random_state(rng):
    n=rng.randrange(2,19);c=[];q=0
    for _ in range(n):
        a=rng.choice((0,2,2,1) if q%2==0 else (0,2,2));c.append(a);q=max(0,q+a-1)
    return tuple(c)


def check():
    rng=Random(1154171);small=wide=layouts=exact=0;res=Counter();groups=set()
    for _ in range(16000):
        c=random_state(rng)
        if not c.count(1):continue
        w=random_history(c,rng)
        v=check_word(c,w,True,small<150)
        if v:
            small+=1;res[v[0]]+=1;layouts+=v[1];groups.add((v[0],v[2],v[3]));exact+=small<=150
    # Construct the deficient-anchor family: a terminal chain with one even
    # inherited exterior mark and E=2f contiguous starts. Attach arbitrary
    # closed equal-length components; optionally add an idle singleton.
    for _ in range(1200):
        f=rng.randrange(1,7);E=2*f;e=E+1;D=E+2*rng.randrange(1,4);N=D+e
        R=[0]*N
        for s in range(1,E+1):
            for j in range(s,s+D):R[j]+=1
        c=reconstruct(R,{E},(N-1)//2,e)
        if c is None:continue
        P=[]
        for _ in range(rng.randrange(4)):
            if rng.randrange(2):P.append(closed(D,2*rng.randrange(D//2)+1))
            else:P.append(comb_chain(D,rng.randrange(1,3)))
        # idle inherited singleton goes above the terminal region, rather
        # than preceding it: may be blocked or not depending on state. An
        # idle singleton below all components is simpler and always valid.
        idle=(1,) if rng.randrange(4)==0 else ()
        c=idle+tuple(a for p in P for a in p)+c
        w=sample_equal(c,D,rng)
        if w is None:continue
        L=sum(a>=2 for a in w);ok=wide<40 and sum(c)<=44 and L<=6
        v=check_word(c,w,L<=10 and sum(c)<=56,ok)
        if v:
            wide+=1;res[v[0]]+=1;layouts+=v[1];groups.add((v[0],v[2],v[3]));exact+=ok
    scalar=0
    for d in range(1,21):
        for alpha in range(1,2*d+1):
            for C in range(2,32):
                for y in range(C):
                    j=C-1-y;s=d*C+y
                    Q=Fraction(comb(C-1,j)*factorial(alpha+j)*factorial(s),factorial(alpha)*factorial(s+j))
                    assert Q<=2 and (y!=0 or Q<=1)
                    if y==1:
                        if C!=3:assert Q<=1
                        else:assert Q<=Fraction(4,3)
                    scalar+=1
    print('small',small,'wide',wide,'layouts',layouts,'exact spot checks',exact,'ordinary/residual',dict(res),'scalar',scalar)
    print('orientation groups',sorted(groups))
    print('PASS')

if __name__=='__main__':check()
