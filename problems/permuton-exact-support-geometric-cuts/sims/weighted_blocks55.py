"""Exact finite integer-fibre checks for weighted block bounds.

Tests the finite-horizon construction by independently computing periodic
fixed-channel optima on rational grids, and verifies the averaged block
matching balances both marginals. No floating point.
"""
from itertools import combinations
from functools import lru_cache
from random import Random
from fractions import Fraction

def run(seed=55, instances=180):
    rng=Random(seed); cases=0; horizons=0; total_transitions=0
    for _ in range(instances):
        L=rng.randint(2,11); a=rng.randint(1,L-1); b=L-a
        M=rng.randint(L, min(5*L-1,31)); q,r=divmod(M,L)
        T=lambda t:(t+a)%L
        m=lambda t:q+(t<r)
        W={}
        for t in range(L):
            for i in range(m(t)):
                x=t+i*L
                for y in (x,x+a,x-b):
                    if 0<=y<M: W[x,y]=rng.randint(-5,5)
        bound=5*(q+1)
        # q downward/upward occurrences suffice; the extra 1 makes a
        # deliberately conservative gap bound for all phases.
        B=q*(1+max((L+a-1)//a,(L+b-1)//b))
        for k in range(q+1):
            D=tuple(range(k))
            C={t:list(combinations(range(m(t)),k)) for t in range(L)}
            E={}
            for t in range(L):
                u=T(t)
                for I in C[t]:
                    for J in C[u]:
                        pairs=tuple((t+i*L,u+j*L) for i,j in zip(I,J))
                        if all(y-x in (a,-b) for x,y in pairs):
                            diag=tuple((t+i*L,t+i*L) for i in range(m(t)) if i not in I)
                            edges=pairs+diag
                            E[t,I,J]=(sum(W[e] for e in edges),edges)
                            total_transitions+=1
            def path(t,n,init=None,end=None):
                # exact max weight with fixed or free endpoints, recording
                # a literal path to replay the average
                dp={I:(0,(I,)) for I in C[t] if init is None or I==init}
                u=t
                for j in range(n):
                    v=T(u); nd={}
                    for I,(value,seq) in dp.items():
                        for J in C[v]:
                            edge=E.get((u,I,J))
                            if edge is None:continue
                            new=value+edge[0]
                            if J not in nd or new>nd[J][0]: nd[J]=(new,seq+(J,))
                    dp=nd;u=v
                return max((z for I,z in dp.items() if end is None or I==end),default=None)
            # independent closed-orbit optimum, with k channels at every phase
            seen=set(); V=0
            for t in range(L):
                if t in seen:continue
                orbit=[];u=t
                while u not in seen:
                    seen.add(u);orbit.append(u);u=T(u)
                V+=max(path(t,len(orbit),I,I)[0] for I in C[t])
            # Uniform controllability verified separately from weighted DP.
            for t in range(L):
                u=(t+B*a)%L
                assert all(path(t,B,I,D) is not None for I in C[t])
                assert all(path(t,B,D,J) is not None for J in C[u])
            for n in (1,2,3,7,2*B,2*B+5):
                Fs=[];Ps=[];rows=[0]*M;cols=[0]*M
                off_count=[0]*L; avg_value=0
                for t in range(L):
                    F=path(t,n); P=path(t,n,D,D)
                    Fs.append(F[0]);Ps.append(P[0])
                    assert P[0]<=F[0]
                    if n>=2*B: assert F[0]-P[0]<=4*B*bound
                    u=t
                    for I,J in zip(P[1],P[1][1:]):
                        val,edges=E[u,I,J]
                        avg_value+=val
                        for x,y in edges:
                            rows[x]+=1;cols[y]+=1
                            if x!=y:off_count[x%L]+=1
                        u=T(u)
                assert rows==[n]*M and cols==[n]*M
                assert off_count==[k*n]*L
                assert avg_value==sum(Ps)
                assert sum(Ps)<=n*V<=sum(Fs)
                horizons+=1
            cases+=1
    print(f"PASS {instances} grids, {cases} fixed-channel optima, {horizons} horizon bounds, {total_transitions} weighted transitions")
if __name__=="__main__":run()
