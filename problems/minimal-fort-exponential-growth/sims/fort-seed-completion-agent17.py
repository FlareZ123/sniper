from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from random import Random

D=15; d=D-2; p=Q(480798,1000000); b=1-p
A=max(comb(D,2)*b**D,(D-1)*b**(D-1))
C=(1+A)/b
assert p*p+2*p*b/d>=b*b
assert b*Q(D+1,D-1)<1 and b*Q(D,D-1)<1
assert C<Q(1937,1000)

# Diagnostic: exact mass of a single compatible reveal path, followed
# by all target-compatible seed/completion paths. Small threshold ensures
# the wide-row branches are exercised. No numerical estimate enters proof.
def check(rows,n,D,p):
    d=D-2;b=1-p
    A=max(comb(D,2)*b**D,(D-1)*b**(D-1))
    assert p*p+2*p*b/d>=b*b
    assert b*Q(D+1,D-1)<=1 and b*Q(D,D-1)<=1
    def weight(row,S): return sum(w for i,w in enumerate(row) if S>>i&1)
    def valid(S): return all(weight(row,S)!=1 for row in rows)
    atoms=[]
    for F in sorted(range(1,1<<n),key=int.bit_count):
        if valid(F) and not any(F&T==T for T in atoms): atoms.append(F)
    cases=wide=0
    for F in atoms:
        if F.bit_count()<2: continue
        K=B=0 # revealed ones and zeros
        mass=Q(1)
        for row in rows:
            free=[i for i,w in enumerate(row) if w and not ((K|B)>>i&1)]
            s=weight(row,K); k=len(free)
            if not ((s==0 and k>=D) or (s==1 and k>=D-1)): continue
            options=[]
            for T in range(1,1<<k):
                W=sum(row[free[j]] for j in range(k) if T>>j&1)
                if s+W!=1 and any(T>>j&1 and s+W-row[free[j]]==1 for j in range(k)):
                    options.append(T)
            assert len(options)*b**k<=A
            target=sum(1<<j for j,i in enumerate(free) if F>>i&1)
            if target in options:
                mass*=b**k/(1+A);wide+=1
                for i in free:
                    if F>>i&1: K|=1<<i
                    else:B|=1<<i
            else:mass*=1-len(options)*b**k/(1+A)
        free=((1<<n)-1)^(K|B); h=(F&free).bit_count(); m=free.bit_count()
        @lru_cache(None)
        def finish(S):
            if not S:return Q(0)
            if valid(S):return Q(S==F)
            choices=[]
            for row in rows:
                if weight(row,S)==1:
                    choices.append([i for i,w in enumerate(row) if w and not ((S|B)>>i&1)])
            L=min(choices,key=len)
            if not L:return Q(0)
            return sum((finish(S|1<<i) for i in L if F>>i&1),Q(0))/len(L)
        T=F&free; S=T; total=Q(0)
        while True:
            total+=p**S.bit_count()*b**(m-S.bit_count())*finish(K|S)
            if S==0:break
            S=(S-1)&T
        assert total>=b**m,(rows,F,K,B,total,b**m)
        assert mass*total>=b**n/(1+A)**len(rows)
        cases+=1
    return cases,wide

if __name__=='__main__':
    print('Exact C =',float(C),'< 1.937')
    rng=Random(1378); cases=wide=0
    for trial in range(240):
        n=rng.randrange(3,8); rows=[]
        for _ in range(rng.randrange(1,n+1)):
            rows.append(tuple(rng.choice((0,0,1,1,1,2,3)) for _ in range(n)))
        c,w=check(rows,n,5,Q(431,1000));cases+=c;wide+=w
    print('weighted diagnostic:',cases,'minimal solutions; wide reveals:',wide,'PASS')
