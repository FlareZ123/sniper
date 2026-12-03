#!/usr/bin/env python3
"""Exact bounded incidence enumeration and alternative row orders."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
P=F(632121,10**6)
q=[F(1),F(3,4),F(19,27),F(175,256)]

@lru_cache(None)
def path(b):
    if not b:return F(1)
    n=len(b)
    return max([q[x+(i>0)+(i<n-1)]*path(b[:i])*path(b[i+1:]) for i,x in enumerate(b)]
               +[q[b[i]+(i>0)]*q[b[i+1]+(i+2<n)]*path(b[:i])*path(b[i+2:]) for i in range(n-1)])

def types(R,g):
    L=[((2,),False,1,2,0,0,q[2]),((3,),False,1,3,0,0,q[3])]
    for n in range(2,R+1):
        for x,y in [(1,1),(1,2),(2,2)]:
            b=(x,)+(1,)*(n-2)+(y,)
            L.append((b,False,n,sum(b),n-1,b.count(1),path(b)))
        if n>=g:L.append(((1,)*n,True,n,n,n,n,max(q[3]*path((1,)*(n-1)),q[2]**2*path((1,)*(n-2)))))
    return L

def patterns(n,a,m):
    R=n-a; T=types(R,5);target=P**((n-1)//2)
    def rec(i,r,b,e,s,prod,l):
        if s>a or b>3*a or b+e>m:return
        if r==0:
            if b>=2*a and b+e==m and e>0 and prod<target:
                yield b,e,s,prod,l
            return
        for j in range(i,len(T)):
            x,cy,n_,b_,e_,s_,v=T[j]
            if n_<=r:yield from rec(j,r-n_,b+b_,e+e_,s+s_,prod*v,l+[(x,cy)])
    return list(rec(0,R,0,0,0,F(1),[]))

def instances(n,a,pattern):
    b=[];R=[];r=n-a
    for seq,cy in pattern:
        off=len(b);b.extend(seq);R.extend([0]*len(seq))
        for i in range(len(seq)-1):
            R[off+i]|=1<<(off+i+1);R[off+i+1]|=1<<(off+i)
        if cy:
            R[off]|=1<<(off+len(seq)-1);R[off+len(seq)-1]|=1<<off
    assert len(b)==r
    options={k:[sum(1<<j for j in c) for c in combinations(range(a),k)] for k in (1,2,3)}
    order=sorted(range(r),key=lambda i:(-b[i],-R[i].bit_count()))
    masks=[0]*r;deg=[0]*a
    forb=[[bool((R[i]>>j)&1 or R[i]&R[j]) for j in range(r)]for i in range(r)]
    def rec(k,used,single):
        if k==r:
            if min(deg)<2:return
            G=[0]*n
            for i in range(r):
                G[a+i]=masks[i]|(R[i]<<a)
                for j in range(a):
                    if masks[i]>>j&1:G[j]|=1<<(a+i)
            yield tuple(G);return
        i=order[k]
        for m in options[b[i]]:
            add=m>>used;num=add.bit_count()
            if add!=(1<<num)-1:continue # canonical introduction of I labels
            if b[i]==1 and m&single:continue
            if any(deg[j]>=3 for j in range(a) if m>>j&1):continue
            if any((m&masks[j]).bit_count()>1 or (forb[i][j] and m&masks[j]) for j in order[:k]):continue
            masks[i]=m
            for j in range(a):deg[j]+=(m>>j)&1
            yield from rec(k+1,used+num,single|(m if b[i]==1 else 0))
            for j in range(a):deg[j]-=(m>>j)&1
            masks[i]=0
    yield from rec(0,0,0)

def independent_order(G,I):
    n=len(G);allmask=(1<<n)-1;R=allmask^I
    b={i:(G[i]&I).bit_count() for i in range(n) if R>>i&1}
    if any(v==0 for v in b.values()):return F(0)
    seen=0;ans=F(1)
    for i in b:
        if seen>>i&1:continue
        component=[];stack=[i];seen|=1<<i
        while stack:
            j=stack.pop();component.append(j);m=G[j]&R&~seen
            while m:
                l=m&-m;m^=l;seen|=l;stack.append(l.bit_length()-1)
        deg={j:(G[j]&R).bit_count() for j in component}
        if max(deg.values())>2:return F(0)
        if len(component)==1:ans*=q[b[i]];continue
        if min(deg.values())==2:
            k=len(component);assert all(b[j]==1 for j in component)
            ans*=max(q[3]*path((1,)*(k-1)),q[2]**2*path((1,)*(k-2)));continue
        start=next(j for j in component if deg[j]==1);seq=[];prev=-1;cur=start
        while cur>=0:
            seq.append(b[cur]);rest=G[cur]&R
            if prev>=0:rest&=~(1<<prev)
            prev,cur=cur,rest.bit_length()-1
        assert len(seq)==len(component)
        ans*=path(tuple(seq))
    return ans

def independent_sets(G,a):
    n=len(G)
    def rec(rem,I,k):
        if k>=a:yield I
        if k+rem.bit_count()<a:return
        while rem:
            l=rem&-rem;rem^=l;i=l.bit_length()-1
            yield from rec(rem&~G[i],I|l,k+1)
    yield from rec((1<<n)-1,0,0)

if __name__ == '__main__':
    totals = {}
    for n, amin in ((11,4),(13,5),(19,7)):
        target = P**((n-1)//2)
        n_patterns = n_instances = 0
        for a in range(amin,(n-1)//2+1):
            for m in range(n,(3*n-1)//2+1):
                for b,e,s,v,pat in patterns(n,a,m):
                    n_patterns += 1
                    for G in instances(n,a,pat):
                        n_instances += 1
                        assert any(independent_order(G,I)>=target
                                   for I in independent_sets(G,a)), (n,a,m,pat,G)
        totals[n]=(n_patterns,n_instances)
        print(n, totals[n], flush=True)
    assert totals == {11:(56,1564),13:(7,1552),19:(0,0)}
    print('PASS: all residual girth-five subcubic core orders')
