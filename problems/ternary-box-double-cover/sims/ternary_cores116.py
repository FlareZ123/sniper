"""Exact finite core completions (Agent116), Python standard library."""
from itertools import product,combinations
from collections import Counter
from fractions import Fraction

def data(d):
    W=list(product(range(3),repeat=d))
    A=[sum(1<<j for j,x in enumerate(W) if all(a!=b for a,b in zip(w,x))) for w in W]
    inv=[[i for i in range(len(W)) if A[i]>>j&1] for j in range(len(W))]
    return W,A,inv

def enum(d,sz):
    W,A,inv=data(d)
    def dfs(O,D,T):
        if not O:
            if len(T)==sz:yield T
            return
        if len(T)==sz:return
        j=(O&-O).bit_length()-1
        for i in inv[j]:
            if i in T or A[i]&D:continue
            yield from dfs(O^A[i],D|(O&A[i]),T+(i,))
    return W,A,dfs(A[0],0,(0,))

def e3(T):
    d=len(T[0]); S=len(T)
    h=lambda t,u:sum(a!=b for a,b in zip(t,u))
    Lnorm=sum((Fraction(h(t,u),3*2**h(t,u)) for t,u in combinations(T,2)),Fraction(0))
    n6=0
    for fr in combinations(range(d),3):
        fixed=[i for i in range(d) if i not in fr]
        for x in product(range(3),repeat=len(fixed)):
            if sum(all(t[i]!=a for i,a in zip(fixed,x)) for t in T)==6:n6+=1
    return Fraction(S,2)-Lnorm+Fraction(2*n6,2**d)

def check(d,na,nb):
    W,A,it=enum(d,na+nb);stats=Counter();minima={};seen=set()
    for T in it:
        if any(len({W[i][k] for i in T})==1 for k in range(d)):continue
        for X in combinations(T,na):
            Y=set(T)-set(X)
            counts=[sum(A[i]>>j&1 for i in X) for j in range(len(W))]
            counts2=[sum(A[i]>>j&1 for i in Y) for j in range(len(W))]
            assert all(a+b in (0,2) for a,b in zip(counts,counts2))
            P=sum(1<<j for j,c in enumerate(counts) if c==1)
            F=sum(1<<j for j,c in enumerate(counts) if c==2 or counts2[j]==2)
            Z=[i for i,a in enumerate(A) if not a&F];masks=[A[i]&P for i in Z]
            assert all(masks)
            sols=[]
            def cover(R,C):
                if not R:
                    if all(sum(A[i]>>j&1 for i in C) in (0,2) for j in range(len(W)) if not (P>>j&1)):
                        sols.append(C)
                    return
                j=(R&-R).bit_length()-1
                for i,m in zip(Z,masks):
                    if m>>j&1 and m&~R==0:cover(R^m,C+(i,))
            cover(P,())
            if not sols:stats['impossible']+=1;continue
            assert len(sols)==1 and set(sols[0])==set(Z)
            for i in Z:
                assert any(P>>j&1 and A[i]>>j&1 and sum(A[l]>>j&1 for l in Z)==1 for j in range(len(W)))
            stats[len(Z)]+=1
            K=tuple(sorted([(0,)+W[i] for i in X]+[(1,)+W[i] for i in Y]+[(2,)+W[i] for i in Z]))
            if K in seen:continue
            seen.add(K)
            assert all(len({t[j] for t in K})>=2 for j in range(d+1))
            assert all(sum(all(a!=b for a,b in zip(t,x)) for t in K) in (0,2) for x in product(range(3),repeat=d+1))
            k=len(K)-len(K[0])-2;ev=e3(K)
            assert k>=0
            minima[k]=min(minima.get(k,ev),ev)
    assert all(ev>=(Fraction(15,16) if k==3 else 1) for k,ev in minima.items() if k<=3)
    print('case',d,na,nb,'stats',dict(stats),'core E3 minima',minima)
    return dict(stats),minima

if __name__=='__main__':
    cases={
        (2,2,2):{1:8,2:16},
        (3,2,3):{1:60,2:120,3:120},
        (3,2,4):{'impossible':120},
        (3,3,3):{2:144,3:16},
        (4,2,4):{1:720,2:1440,3:1728,4:1152},
        (4,3,3):{1:576,2:1152,3:2304,'impossible':2688},
    }
    n=0
    for args,expected in cases.items():
        stats,minima=check(*args)
        assert stats==expected
        n+=sum(stats.values())
    assert n==12364
    print('PASS:',n,'labelled slice partitions')
