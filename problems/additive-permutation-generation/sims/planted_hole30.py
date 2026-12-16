"""Exact finite diagnostics for the planted-hole drift and block variance.

Uses the A11 rational unit-degree weights on the literal interval. All
weighted statistics are integer numerators over a common denominator.
The script does not use a numerical optimizer or claim an asymptotic test.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations
from math import comb


def instance(r):
    n = 2*r+1
    R = r*(r+1)
    den = 12*n*R*R
    E = {}
    for a in range(-r, r+1):
        for b in range(-r, r+1):
            c = -a-b
            if abs(c) > r:
                continue
            s,t,v = sorted(map(abs,(a,b,c)))
            w = s*t
            numerator = (2*R*(r-1)*(r+2)+2*n*(3*R+2)*v
                         +21*R*v*v-6*n*v**3+6*(n*v-R)*w)
            assert numerator > 0
            E[frozenset(enumerate((a,b,c)))] = numerator
    V = [(p,x) for p in range(3) for x in range(-r,r+1)]
    assert all(sum(w for e,w in E.items() if v in e) == den for v in V)
    assert sum(E.values()) == n*den
    return n,den,E,V


def stats(E,S):
    P = L = T = 0
    for e,w in E.items():
        j=len(e&S)
        P += comb(j,2)*w
        L += (j==3)*w
        T += (j==0)*w
    return P,L,T


def check_drifts(r,max_m=2):
    n,den,E,V=instance(r)
    states={frozenset()}
    checked=0
    for t in range(max_m+1):
        nxt=set()
        for S in states:
            P,L,T=stats(E,S)
            assert T == (n-3*t)*den+P-L
            external=[v for v in V if v not in S]
            M={v:sum(w*len((e-{v})&S) for e,w in E.items() if v in e)
               for v in external}
            F={v:sum(w for e,w in E.items() if v in e and e-{v} <= S)
               for v in external}
            assert sum(M.values()) == 6*t*den-2*P
            assert sum(F.values()) == P-3*L
            # Exact transition statistics and the conditional drift numerators.
            dp=dl=0
            B=0
            d=Counter()
            for e,w in E.items():
                if e&S:
                    continue
                P1,L1,_=stats(E,S|e)
                assert P1-P == 3*w+sum(M[v] for v in e)
                assert L1-L == w+sum(F[v] for v in e)
                dp+=w*(P1-P); dl+=w*(L1-L); B+=w*w
                for v in e:d[v]+=w
                if t<max_m:nxt.add(S|e)
                checked+=1
            assert dp == 3*B+sum(d[v]*M[v] for v in external)
            assert dl == B+sum(d[v]*F[v] for v in external)
        states=nxt
    return checked


def full_matchings(n,E):
    r=(n-1)//2
    rows=defaultdict(list)
    for e in E:
        a=next(x for p,x in e if p==0)
        rows[a].append(e)
    def go(a,S,H):
        if a>r:
            yield H
            return
        for e in rows[a]:
            if not e&S:
                yield from go(a+1,S|e,H+[e])
    yield from go(-r,frozenset(),[])


def check_blocks(r,limit=25):
    n,den,E,V=instance(r)
    count=0
    for H in full_matchings(n,E):
        index={v:i for i,e in enumerate(H) for v in e}
        planted=[E[e] for e in H]
        W=Counter()
        for e,w in E.items():
            if e in H:continue
            T=frozenset(index[v] for v in e)
            assert len(T)==3
            W[T]+=w
        A=sum(W.values()); D1=D2=D3=0
        degree=Counter(); pairdegree=Counter()
        for T,w in W.items():
            D3+=w*w
            for i in T:degree[i]+=w
            for ij in combinations(sorted(T),2):pairdegree[ij]+=w
        assert all(degree[i]==3*(den-planted[i]) for i in range(n))
        assert A == n*den-sum(planted)
        D1=sum(w*w for w in degree.values())
        D2=sum(w*w for w in pairdegree.values())
        for m in range(1,n+1):
            q=lambda k:Q(comb(m,k),comb(n,k)) if k<=m and k<=n else Q(0)
            samples=list(combinations(range(n),m))
            X=[]; Y=[]
            for J in samples:
                J=frozenset(J)
                X.append(sum(Wt for T,Wt in W.items() if T<=J))
                S=frozenset(v for i in J for v in H[i])
                Y.append(stats(E,S)[1])
            mu=Q(sum(X),len(X)); var=Q(sum(x*x for x in X),len(X))-mu*mu
            assert mu==A*q(3)
            rhs=(A*A*(q(6)-q(3)**2)+D1*(q(5)-q(6))
                 +D2*(q(4)-2*q(5)+q(6))+D3*(q(3)-3*q(4)+3*q(5)-q(6)))
            assert var==rhs
            assert Q(sum(Y),len(Y))==sum(planted)*q(1)+A*q(3)
            count+=1
        if count>=limit*n:break
    assert count>0
    return count


if __name__=='__main__':
    a=sum(check_drifts(r,2) for r in (2,3,4))
    b=sum(check_blocks(r) for r in (2,3,4))
    print(f'PASS: {a} exact greedy step/drift checks; {b} exact block moment/variance checks')
