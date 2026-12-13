#!/usr/bin/env python3
"""Local-rank factorization and weighted odd catalogue for mixed even-two words.
Run diagnostic: python3 cluster_rank113.py 7 (all ternary states <=7).
The coefficient routine is exact (Fraction), no chronological enumeration.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product
from math import comb, factorial
import sys

def carries(c):
    q=0; Q=[]
    for x in c+(0,)*(sum(c)+1):
        q=max(0,q+x-1);Q.append(q)
    return Q

def clusters(c):
    ans=[]
    for j,x in enumerate(c):
        if x!=2:continue
        if not ans or j-ans[-1][-1]>2:ans.append([])
        ans[-1].append(j)
    return ans

def local_choices(c):
    """List of cluster factor terms (B, long_doubles, multiplicity, rank1s).
    Return [] for no clusters, None for impossible inherited even carry.
    """
    Q=carries(c);q=lambda j:Q[j-1] if j else 0
    inherited={j for j,x in enumerate(c) if x==1 and q(j)==2}
    if any(x==1 and q(j)%2==0 and q(j)>2 for j,x in enumerate(c)):return None
    factors=[]
    for cl in clusters(c):
        terms=[]
        for b in range(len(cl)+1):
            pos=set(cl[len(cl)-b:]) if b else set()
            P=pos|inherited
            if any(j not in pos and (j-1 in P or j-2 in P) for j in cl):continue
            x=sum(j not in pos and j+1 in cl and j+1 not in pos for j in cl)
            force1=force2=free=0;bad=False
            for j in pos:
                one=q(j)>=1 and j-1 not in P
                two=q(j)>=2
                if one and two:free+=1
                elif one:force1+=1
                elif two:force2+=1
                else:bad=True;break
            if bad:continue
            for a in range(free+1):
                terms.append((b,x+force2+a,comb(free,a),force1+free-a))
        factors.append(terms)
    return factors

def polynomial(c,weighted=False):
    factors=local_choices(c)
    if factors is None:return {}
    P={(0,0):Fraction(1)}
    for terms in factors:
        Q=defaultdict(Fraction)
        for (b,l),v in P.items():
            for b0,l0,m,u in terms:
                Q[b+b0,l+l0]+=v*Fraction(m,factorial(u) if weighted else 1)
        P=dict(Q)
    return P

def spatial(c,ranks):
    Q=carries(c);ends={}
    for j,x in enumerate(c):
        if x==1:ends[j]=(j+(Q[j-1] if j else 0),)
        elif x==2:
            k=j+ranks[j]
            ends={i:tuple(e+2*(e>=k) for e in es) for i,es in ends.items()}
            ends[j]=(k,k+1)
    return tuple((j,es) for j,es in ends.items())

def check(c):
    Q=carries(c);q=lambda j:Q[j-1] if j else 0
    D=[j for j,x in enumerate(c) if x==2];t=len(D);cl=clusters(c)
    inherited={j for j,x in enumerate(c) if x==1 and q(j)==2}
    v=sum(x==1 and q(j)%2==1 for j,x in enumerate(c))
    enum=set();counts=Counter();weight=defaultdict(Fraction)
    for values in product(*(range(q(j)+1) for j in D)):
        ranks=dict(zip(D,values));P={j for j in D if ranks[j]>0}|inherited
        local=all(a<=2 for a in values) and not any(x==1 and q(j)%2==0 and q(j)>2 for j,x in enumerate(c))
        local=local and all((j+1 not in ranks or ranks[j+1]==2) and (j+2 not in ranks or ranks[j+2]>=1) for j in P)
        E=spatial(c,ranks);even_two=all((e-j)%2 or e-j<=2 for j,es in E for e in es)
        assert local==even_two
        if not local:continue
        enum.add(E)
        L=sum((ranks[j]==2 or ranks[j]==0 and ranks.get(j+1)==0) for j in D)
        actual=sum(e-j>=3 and (e-j)%2 for j,es in E if c[j]==2 for e in es)
        assert L==actual
        b=sum(a>0 for a in values);counts[b,L]+=1
        den=1
        for block in cl:den*=factorial(sum(ranks[j]==1 for j in block))
        weight[b,L]+=Fraction(1,den)
    P=polynomial(c);W=polynomial(c,True)
    assert P==dict(counts) and W==dict(weight)
    literal=set();fib=Counter();hist=0
    def walk(s,w,E):
        nonlocal hist
        if not any(s):
            hist+=1;fib[w]+=1
            ends=defaultdict(list)
            for j,d in E:ends[j].append(j+d)
            literal.add(tuple((j,tuple(sorted(ends[j]))) for j in sorted(ends)))
            # Rank-1 odd labels descend inside each positive cluster.
            for block in cl:
                labs=[j for j,d in E if d==1 and j in block and j+2 in ends[j]]
                assert labs==sorted(labs,reverse=True)
            return
        Qs=carries(s);m=max((j for j,x in enumerate(s) if x==1),default=-1)
        for j,x in enumerate(s):
            if not ((x==1 and j==m)or(x==2 and j>m)):continue
            e=j
            while Qs[e]>0:e+=1
            d=e-j
            if d%2==0 and d>2:continue
            walk(s[:j]+(x-1,)+s[j+1:],w+(d,),E+((j,d),))
    walk(c,(),());assert literal==enum
    improved=0
    for w,N in fib.items():
        b=w.count(2)-len(inherited);L=sum(d>=3 and d%2 for d in w);mult=1
        for z in Counter(d for d in w if d%2).values():mult*=factorial(z)
        upper=mult*sum((W.get((b,l),0) for l in range(max(0,L-v),min(t,L)+1)),Fraction(0))
        assert N<=upper
        old=mult*2**b*comb(t,b)
        improved+=upper<old
    return hist,len(enum),len(fib),improved

def main():
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 7
    total=[0]*4
    for n in range(lim+1):
        a=[0]*4
        for c in product(range(3),repeat=n):
            a=[x+y for x,y in zip(a,check(c))]
        total=[x+y for x,y in zip(total,a)]
        print(n,*a,flush=True)
    print('TOTAL histories spatial_assignments fibers improved_over_binary_subset:',*total)
if __name__=='__main__':main()
