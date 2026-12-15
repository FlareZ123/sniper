from fractions import Fraction as Q
from itertools import combinations
from math import comb
from quenched_polymer81 import (add,mul,trim,components,graph,induced_matchings,branch_polynomials)


def trace_cycle(T,l):
    n=len(T)
    U=[[(int(i==j),) for j in range(n)] for i in range(n)]
    for _ in range(l):
        V=[[(0,) for j in range(n)] for i in range(n)]
        for i in range(n):
            for k in range(n):
                for j in range(n):
                    V[i][j]=add(V[i][j],mul(U[i][k],T[k][j]))
        U=V
    out=(0,)
    for i in range(n):out=add(out,U[i][i])
    return out


def power(a,k):
    v=(1,)
    for _ in range(k):v=mul(v,a)
    return v


def cyclic_domain(l,depth):
    es=[(i,(i+1)%l) for i in range(l)]; N=l; boundary=[]
    def grow(v,h):
        nonlocal N
        if h==0: boundary.append(v); return
        for _ in range(2):
            u=N; N+=1; es.append((v,u)); grow(u,h-1)
    for v in range(l):
        u=N; N+=1; es.append((v,u)); grow(u,depth)
    return N,es,set(boundary)


def brute(l,depth):
    n,es,bd=cyclic_domain(l,depth);adj=graph(n,es); V=set(range(n)); cyc=set(range(l))
    C=[0]*(n//2+1); L=[0]*(n//2+1)
    for F,U in induced_matchings(es,adj):
        H=V-U; cs=components(H,adj)
        if not all(S&bd for S in cs):continue
        C[len(F)]+=1
        if not (cyc&U):
            # Number of cycle branches giving an infinite connection.
            k=sum(bool(S&bd) for S in components(H-cyc,adj) if any(adj[v]&cyc for v in S))
            if k==1:continue
        L[len(F)]+=1
    return trim(C),trim(L)


def exact_transfer(l,depth):
    A,B,C,D=branch_polynomials(depth); S=add(B,C)
    # Unnormalized matrix: multiply every transition by A, and assign
    # one branch weight to each marked dimer endpoint.
    T=[[add(A,S),mul((0,1),D),mul((0,1),A)],[A,S,(0,)],[(0,),A,(0,)]]
    c=add(trace_cycle(T,l),mul((-2,),power(S,l)))
    g=add(c,mul((-l,),mul(A,power(S,l-1))))
    return trim(c),trim(g)


def matmul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]


def rational_cycle_checks():
    count=0
    for n in range(1,21):
        s=Q(n,17); tau=1/(1+2*s); x=1-tau*tau; q=1-tau; u=q/2
        z=s*(1+s)*(1+2*s)/2; d=tau
        T=[[1+s,z*d,z],[1,s,0],[0,1,0]]; U=[[int(i==j) for j in range(3)] for i in range(3)]
        for l in range(1,15):
            U=matmul(U,T)
            if l<3:continue
            c=(sum(U[i][i] for i in range(3))-2*s**l)*tau**l
            g=c-l*tau*u**(l-1)
            formula=1-2*u**l+(2*(-x/8)**(l//2) if l%2==0 else 0)
            assert c==formula and g==formula-l*tau*u**(l-1)
            assert c>g>0
            count+=1
        rho=3*x/(2*(8+x)); D=1-2*rho/3; C=1-6*rho
        sigma=1/(1/rho-1/(3*D)+9/C)
        assert rho*D/sigma==(1+x/2)/(tau*tau)
        assert x/4+q+q*q/2==2*q-x/4
        assert x/4+q-q*q/2==3*x/4
    print('exact rational cycle factors:',count,'; 20 prefactor/exponent identities')


if __name__=='__main__':
    for l,depth in [(3,0),(4,0),(5,0),(6,0),(7,0),(8,0),(3,1),(4,1),(5,1)]:
        a=brute(l,depth);b=exact_transfer(l,depth)
        assert a==b,(l,depth,a,b)
        print('cycle',l,'branch depth',depth,a)
    rational_cycle_checks()
    print('PASS')
