#!/usr/bin/env python3
"""Exact spurious-profile counts for the three maximum-degree-two families."""
from collections import defaultdict, Counter
from itertools import permutations, combinations, product
from math import comb, factorial, gcd
from fractions import Fraction
from functools import lru_cache
import sys

def cuts(order):
    p=tuple(x for x in order if x)
    return tuple(sum(p[:i]) for i in range(1,len(p)))

def make_rows(p,q):
    rows=[];groups={}
    for f,(s,u) in enumerate(((p,q),(q,p))):
        for a in range(s):
            b=s-1-a;g=(f,min(a,b));C=tuple(sorted({cuts((a,u,b)),cuts((b,u,a))}));allc={cuts(z) for z in permutations((a,u,b))};X=tuple(sorted(allc-set(C)))
            if g in groups:assert groups[g]==C
            groups[g]=C;rows.append((g,X))
    return rows,groups

def path_merge_count(p,q):
    """Fixed labelled P_(p+q-1)+isolate support, only path deletion cards."""
    N=p+q-2;rows,groups=make_rows(p,q);size=Counter(g for g,X in rows)
    assert all(not X for i,(g,X) in enumerate(rows) if i in (0,p-1,p,p+q-1))
    hub={p-1,p,q-1,q};budget=2*len(hub)-4
    assert budget>=0
    # Center choices of each original mirror pair give the balanced witness.
    degree=Counter()
    for g,C in groups.items():
        if len(C)==1:
            for j in C[0]:degree[j]+=size[g]
        else:
            assert size[g]==2
            for c in C:
                for j in c:degree[j]+=1
    assert degree==Counter({j:2 for j in range(1,N+1)})
    def complete(remaining,used):
        base=used.copy();var=[];eq=[[] for _ in range(N+1)]
        for g,C in groups.items():
            r=remaining[g]
            if not r:continue
            for j in C[0]:base[j]+=r
            if len(C)==2:
                k=len(var);var.append(r)
                for j in set(C[1])-set(C[0]):eq[j].append((k,1))
                for j in set(C[0])-set(C[1]):eq[j].append((k,-1))
        # Every row contains at most two distinct variables, even after fixes.
        assert all(len(e)<=2 for e in eq)
        adjacency=[[] for _ in var];unary=[[] for _ in var]
        for j in range(1,N+1):
            e=eq[j];d=2-base[j]
            if not e:
                if d:return 0
            elif len(e)==1:
                k,s=e[0];unary[k].append(s*d)
            else:
                (k,s),(l,t)=e;adjacency[k].append((l,-s*t,d*t));adjacency[l].append((k,-s*t,d*s))
        seen=set();answer=1
        for k,r in enumerate(var):
            if k in seen:continue
            cc=[k];seen.add(k)
            for x in cc:
                for y,a,b in adjacency[x]:
                    if y not in seen:seen.add(y);cc.append(y)
            subtotal=0
            for x0 in range(r+1):
                val={k:x0};queue=[k];good=True
                for x in queue:
                    v=val[x]
                    if not 0<=v<=var[x] or any(u!=v for u in unary[x]):good=False;break
                    for y,a,b in adjacency[x]:
                        w=a*v+b
                        if y in val:
                            if val[y]!=w:good=False;break
                        else:val[y]=w;queue.append(y)
                    if not good:break
                if good:
                    weight=1
                    for x in cc:weight*=comb(var[x],val[x])
                    subtotal+=weight
            answer*=subtotal
            if not answer:return 0
        return answer
    eligible=[i for i,(g,X) in enumerate(rows) if X]
    total=0
    # At most 2|hub|-4 noncenter cards; each one uses a hub.
    def visit(start,remaining,used,left):
        nonlocal total
        total+=complete(remaining,used)
        if not left:return
        for ii in range(start,len(eligible)):
            i=eligible[ii];g,X=rows[i]
            for C in X:
                assert set(C)&hub
                if any(used[j]>=2 for j in C):continue
                remaining[g]-=1
                for j in C:used[j]+=1
                visit(ii+1,remaining,used,left-1)
                for j in C:used[j]-=1
                remaining[g]+=1
    visit(0,size,Counter(),budget)
    return total

def cycle_factor(p,q,c):
    L=p+q
    if p==q:F=Fraction(1,2**(L//2))
    else:
        g=gcd(p,q);h=L//g
        F=Fraction(1) if h%2 else (1+Fraction(2,2**(h//2)))**g
    a=factorial(c*L)*F**c
    assert a.denominator==1
    return a.numerator

def merged_profile_count(p,q,c):return path_merge_count(p,q)*cycle_factor(p,q,c)

def extra_cycle_profile_count(r,c):
    """Row 3 count via univariate inclusion-exclusion, exact rational."""
    M=c*r;K=c+1
    # P(t)^K, truncate at M; coefficients rational factorial reciprocals.
    P=[Fraction(1,factorial(k)*factorial(2*r-2*k)) for k in range(min(r,M)+1)]
    D=[Fraction(1)]
    for _ in range(K):
        E=[Fraction(0)]*min(M+1,len(D)+len(P)-1)
        for i,x in enumerate(D):
            for j,y in enumerate(P[:len(E)-i]):E[i+j]+=x*y
        D=E
    coef=sum((-1)**j*comb(M,j)*factorial(2*r*K-2*j)*factorial(j)*D[j] for j in range(len(D)))/2**M
    ans=coef*(factorial(2*r)//2**r)**K*6**((r-2)//2)
    assert ans.denominator==1 and ans>0
    return ans.numerator

def path_cycle_count(L):
    """Row 1: independent direct coefficient DP on circular edge cuts."""
    rows=[tuple(1<<j for j in range(L))]*2
    for a in range(1,L):rows.append(tuple(sorted({(1<<j)|(1<<((j+a)%L)) for j in range(L)})))
    return count_rows(rows,L)

def count_rows(rows,N):
    dp={(0,0):1}
    for opts in sorted(rows,key=len):
        nd=defaultdict(int)
        for (one,two),w in dp.items():
            for x in opts:
                if not x&two:nd[one|x,two|(one&x)]+=w
        dp=nd
    return dp.get(((1<<N)-1,)*2,0)

def direct(g,h):
    from low_degree_deck20 import cards,choices,edges
    C=choices(h);return count_rows([C.get(a,()) for a in cards(g)],len(edges(h)))

def alpha_permanent_count(L):
    """Small independent alpha=1/2 permanent coefficient; dummy index L."""
    cnt=[0]*(L//2+1);cnt[0]=2
    for a in range(1,L):cnt[min(a,L-a)]+=1
    N=L+1;total=Fraction(0)
    for p in permutations(range(N)):
        if any(i==j for i,j in enumerate(p)):continue
        col=[0]*len(cnt)
        for i,j in enumerate(p):
            d=0 if L in (i,j) else min(abs(i-j),L-abs(i-j));col[d]+=1
        if col!=cnt:continue
        seen=set();k=0
        for i in range(N):
            if i in seen:continue
            k+=1;j=i
            while j not in seen:seen.add(j);j=p[j]
        total+=Fraction(1,2**k)
    for d in cnt:total*=factorial(d)
    assert total.denominator==1
    return total.numerator

def test():
    for p in range(2,9):
        for q in range(p,13-p):
            g=((p,q),());h=((1,p+q-1),())
            a=path_merge_count(p,q);b=direct(g,h);assert a==b,(p,q,a,b)
            print('merge',p,q,a)
    for p,q,c in [(2,2,1),(2,3,1),(3,3,1),(2,2,2)]:
        g=((p,q),(p+q,)*c);h=((1,p+q-1),(p+q,)*c)
        a=merged_profile_count(p,q,c);b=direct(g,h);assert a==b,(g,a,b)
        print('merge cycles',p,q,c,a)
    for r,c in [(3,0),(4,0),(5,0),(6,0),(3,1),(4,1),(3,2)]:
        g=((r,r),(r,)*c);h=((1,r-1),(r,)*(c+1));a=extra_cycle_profile_count(r,c);b=direct(g,h);assert a==b,(g,a,b)
        print('extra cycle',r,c,a)
    for L in range(3,9):
        a=path_cycle_count(L);b=alpha_permanent_count(L);assert a==b,(L,a,b)
        print('path cycle',L,a)
    print('PASS')
if __name__=='__main__':test()
