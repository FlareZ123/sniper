"""Exact diagnostics for A61 joint rank-growth, martingale and order theorem."""
from fractions import Fraction as F


def data(Q,a,N):
    P=[F(1)]; K=[F(1)]; A=[F(1)]; C=[F(1)]; d=[F(1)]
    for n in range(1,N+1):
        P.append(P[-1]*(1-Q**n)); K.append(K[-1]*(1+a*Q**(n-1)))
        A.append(A[-1]*a*Q**(n-1)/(1-Q**n))
        C.append(((1-a)*C[-1]+(a*C[-2] if n>=2 else 0))/(1-Q**n))
        d.append(C[-1]-C[-2])
    return P,K,A,C,d


def joint(P,K,A,C,D):
    return {(u,v):P[D]*A[u]*A[v]*C[D-u-v]/K[D]
            for u in range(D+1) for v in range(D-u+1)}


def add(p,uv,x):
    p[uv]=p.get(uv,0)+x


def marginal(p,D):
    m={k:F(0) for k in range(-D,D+1)}
    for (u,v),x in p.items(): m[u-v]+=x
    return m


def tail(m,k):
    return sum(x for j,x in m.items() if abs(j)>=k)


def call(m,k):
    return sum(max(j-k,0)*x for j,x in m.items())


def test(Q,a,N=11):
    P,K,A,C,d=data(Q,a,N)
    prev={(0,0):F(1)}; f={0:F(1)}; bern=[F(1)]
    flux_checks=tail_checks=regression_checks=0
    for D in range(1,N+1):
        p=joint(P,K,A,C,D)
        beta=a*Q**(D-1)/(1+a*Q**(D-1))
        new={}; T={}
        for (u,v),w in prev.items():
            t=D-1-u-v
            r=d[t]/(Q**t*C[t]); b=beta*r; c=beta*(1-r)
            if a<=Q:
                assert 0<=b<=beta and 0<=c<=beta and 1-2*b-c>=0
            assert d[t]+(a*d[t-1] if t else 0)==Q**t*C[t]
            add(new,(u,v),(1-2*b-c)*w)
            add(new,(u+1,v),b*w); add(new,(u,v+1),b*w)
            if c: add(new,(u+1,v+1),c*w)
            T[u-v]=T.get(u-v,0)+b*w
            if a==Q: assert r==int(t%2==0)
            flux_checks+=1
        assert all(new.get(uv,0)==p.get(uv,0) for uv in new.keys()|p.keys())
        bern=[(1-beta)*(bern[u] if u<len(bern) else 0)
              +beta*(bern[u-1] if u else 0) for u in range(D+1)]
        assert [sum(p.get((u,v),0) for v in range(D+1)) for u in range(D+1)]==bern
        g=marginal(p,D)
        for k in range(-D,D+1):
            assert call(g,k)-call(f,k)==T.get(k,0)
            if abs(k)<=D-1 and a<Q: assert T[k]>0
            if abs(k)<=D-1 and a==Q: assert (T[k]>0)==((D-1-k)%2==0)
            if D>=2 and a>Q and abs(k)==D-2: assert T[k]<0
            flux_checks+=1
        for k in range(1,D+1):
            diff=tail(g,k)-tail(f,k)
            assert diff==2*(T.get(k-1,0)-T.get(k,0))
            if a<=Q/(1+Q):
                assert diff>=0
                assert (diff==0)==(a==Q/(1+Q) and D==2 and k==1)
            if D==2 and k==1:
                assert diff==2*a*(Q-a*(1+Q))/((1+a)*(1+a*Q))
            tail_checks+=1
        # All conditional laws U|V=v; exact adjacent conditional tail flux.
        for s in range(1,D+1):
            x=[P[s]*A[u]*C[s-u] for u in range(s+1)]
            y=[P[s-1]*A[u]*C[s-1-u] for u in range(s)]
            for k in range(1,s+1):
                diff=sum(x[k:])-sum(y[k:])
                assert diff==a*P[s-1]*A[k-1]*Q**(k-1)*d[s-k]
                if a<=Q: assert diff>=0
                regression_checks+=1
        if a<=Q:
            for k in range(1,D+1):
                for l in range(1,D+1):
                    joint_tail=sum(w for (u,v),w in p.items() if u>=k and v>=l)
                    assert joint_tail<sum(bern[k:])*sum(bern[l:])
                    regression_checks+=1
        prev=p; f=g
    return flux_checks,tail_checks,regression_checks


def main():
    pairs={(F(i,24),F(j,24)) for i in range(1,13) for j in range(1,13)}
    for Q in (F(1,2),F(2,5),F(1,3),F(1,4),F(1,10),F(1,30)):
        pairs.add((Q,Q/(1+Q)))
    counts=[0,0,0]
    for Q,a in sorted(pairs):
        counts=[x+y for x,y in zip(counts,test(Q,a))]
    print('PASS',len(pairs),'parameter pairs;',counts,'exact flux, tail, regression/dependence checks')

if __name__=='__main__': main()
