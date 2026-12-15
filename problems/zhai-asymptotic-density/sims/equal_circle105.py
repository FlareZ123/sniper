"""Exact checks for arbitrary-phase equal-cost, nonwrapping circle theorem.
Integers are grid units; Fraction is used only for the final ratios.
This is a finite regression, not the proof of the all-real-phase theorem.
"""
from fractions import Fraction as F
from heapq import heappop, heappush


def gaps(points, period):
    p = sorted(set(points))
    return [b-a for a,b in zip(p,p[1:]+[p[0]+period])]


def gap_metric(q, N, theta, x):
    """x in integer grid units, circumference N; require q*x >= N."""
    assert q*x >= N
    gg = [gaps([(j*theta)%N for j in range(n+1)],N) for n in range(q)]
    D = max(n*x+max(g) for n,g in enumerate(gg))
    mu = F((q-1)*x,2) + F(sum(z*z for g in gg for z in g),2*q*N)
    return gg, D, mu


def dijkstra(q,N,u,v,x):
    """Independent exact grid metric; both jumps advance one component."""
    d = [10**30]*(q*N)
    d[0] = 0
    todo = [(0,0)]
    while todo:
        w,k = heappop(todo)
        if w != d[k]:
            continue
        n,z = divmod(k,N)
        for a,b,c in [(n,(z+1)%N,1),((n+1)%q,(z+u)%N,x),((n+1)%q,(z+v)%N,x)]:
            i = a*N+b
            if w+c < d[i]:
                d[i] = w+c
                heappush(todo,(d[i],i))
    # Add an independent half-open interval of length one to every state.
    return max(d)+1, F(sum(d),q*N)+F(1,2)


def envelope_check(q,N,theta,x):
    gg,D,mu = gap_metric(q,N,theta,x)
    # Normalized q, x and G as in the manuscript.
    X=F(x,N); DD=F(D,N); G=DD-(q-1)*X; u=1-G
    assert F(1,q)<=G<=1 and DD>=1
    # Uncovered lengths at every knot; exact integer arithmetic.
    def uncovered(g,t):
        return sum(max(z-t,0) for z in g)
    for k in range(1,q):
        t=D-k*x
        if 0<=t<N:
            vals=[uncovered(g,t) for g in gg]
            assert vals[k]==0
            assert all(vals[n+1]-vals[n]>=vals[n]-vals[n-1] for n in range(1,q-1))
            assert 2*sum(vals)<=(N-t)*(k+1)
    bound = F(q-1,2)*X + (1+G)/4 - u**3/(12*q*X) + u*X/(12*q)
    K=F(2,3)-F(1,6*q*q)
    assert mu/N <= bound <= K*DD, (q,N,theta,x,mu,D,bound)
    if mu/N == K*DD:
        assert q*x==N and (theta*q)%N==0
        assert theta in (N//q,N-N//q)
    return mu/D


def main():
    cases=direct=sharp=0
    for q in range(2,16):
        for N in range(1,41):
            for theta in range(N):
                for x in sorted({(N+q-1)//q,(N+q-1)//q+1,N}):
                    ratio=envelope_check(q,N,theta,x)
                    cases+=1
                    sharp+=ratio==F(2,3)-F(1,6*q*q)
    for q in range(2,8):
        for N in range(1,13):
            x=(N+q-1)//q
            for u in range(N):
                for v in range(N):
                    _,D,mu=gap_metric(q,N,(v-u)%N,x)
                    assert dijkstra(q,N,u,v,x)==(D,mu)
                    direct+=1
    print(f'PASS: {cases} exact phase/cost envelope checks; {direct} independent grid Dijkstra checks; {sharp} sharp equalities')


if __name__=='__main__':
    main()
