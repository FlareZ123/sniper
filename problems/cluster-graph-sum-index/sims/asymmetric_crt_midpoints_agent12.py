"""Unequal even/odd clique counts preserving strong CRT midpoint deficits."""
from itertools import combinations
from math import prod
from strong_crt_midpoints_agent12 import strong_modular, interval, primes_from_five


def protected_types(d,t):
    """Return N<=t/4, (d+1)-coloring of [0,N), protected midpoint set E<N/2."""
    m=1
    while 4*(m+1)**d<=t: m+=1
    Q=m-m%2
    assert Q>=2
    moduli=[]; Fs=[]; Cs=[]
    primes=primes_from_five()
    for _ in range(d-1):
        p=next(primes); L=1; j=0
        while L*p<=m: L*=p; j+=1
        assert j>=1
        F,g=strong_modular(p,j)
        moduli.append(L); Fs.append(set(F)); Cs.append(g)
    M=prod(moduli); N=Q*M
    assert N%2==0 and 4*N<=t
    Et,b=interval(Q)
    types=[]; E=[]
    for u in range(N):
        for i,(L,F,g) in enumerate(zip(moduli,Fs,Cs)):
            z=u%L
            if z not in F:
                types.append([0,d-i,1][g[z]])
                break
        else:
            q=u//M
            types.append(b[q])
            if q in Et: E.append(u)
    assert len(E)==len(Et)*prod(map(len,Fs)) and all(2*e<N for e in E)
    return N,types,E


def asymmetric(d,t):
    """n=r+s, r=d+1 odd cliques, s=ceil((r+1)/2) even cliques."""
    assert d>=2
    r=d+1; s=(r+2)//2
    h=(r-1)//2; m=r-2*h
    assert 2*s>=r+1 and s>=m+1 and r>s
    N,types,E=protected_types(d,t)
    B=[[] for _ in range(s)]
    for u in range(N): B[u%2].append(2*u)
    u=N
    for a in B:
        while len(a)<t:
            a.append(2*u); u+=1
    assert u==s*t
    A=[[] for _ in range(r)]
    for u,typ in enumerate(types): A[typ].append(2*u+1)
    # Highest remaining labels of each residue modulo 4 go to h pure-padding
    # cliques. Their old-prefix labels may have both residues.
    leftovers=[]
    for p in (0,1):
        avail=list(range(N+p,r*t,2))
        for i in range(p*h,(p+1)*h):
            k=t-len(A[i]); assert 0<k<=len(avail)
            A[i].extend(2*u+1 for u in avail[-k:]); del avail[-k:]
        if avail: assert 2*max(avail)+1<2*s*t
        leftovers.extend(avail)
    leftovers.sort(); pos=0
    for i in range(2*h,r):
        k=t-len(A[i]); assert pos+k<=len(leftovers)
        A[i].extend(2*u+1 for u in leftovers[pos:pos+k]);pos+=k
    assert pos==len(leftovers)
    C={2*e+1 for e in E}
    assert all(c%2==1 and c<N for c in C)
    return A,B,C,N


def check(d,t):
    A,B,C,N=asymmetric(d,t)
    r=len(A); s=len(B)
    assert all(len(a)==t and len(set(a))==t for a in A+B)
    assert sorted(x for a in A for x in a)==list(range(1,2*r*t,2))
    assert sorted(x for a in B for x in a)==list(range(0,2*s*t,2))
    n_checks=0
    if t<=600:
        P=set()
        for a in A+B:
            for x,y in combinations(a,2):
                c=(x+y)//2
                assert c not in C and c<2*r*t-1
                assert c%2 or c<2*s*t
                P.add(c); n_checks+=1
        assert len(P)<=(r+s)*t-1-len(C)
    else:
        for a in A+B:
            S=set(a)
            for c in C:
                for x in a:
                    if x>=c: break
                    assert 2*c-x not in S
                    n_checks+=1
        # All forbidden-even-tail checks reduce to old/padding and parity.
        for a in A:
            old=[x for x in a if x<2*N]
            new=[x for x in a if x>=2*N]
            assert not old or max(old)+max(new)<4*s*t
            if len({x%4 for x in new})>1: assert max(new)<2*s*t
    return len(C),n_checks


if __name__=='__main__':
    count=0; incidences=0
    for d,tests in [(2,range(100,300)),(3,range(4*7**3,4*7**3+20)),(4,[4*11**4,4*13**4]),(5,[4*13**5])]:
        for t in tests:
            e,c=check(d,t);count+=1;incidences+=c
            if t==tests[0]: print('d,t,protected:',d,t,e,flush=True)
    print('PASS partitions',count,'explicit pair/reflection checks',incidences,flush=True)
