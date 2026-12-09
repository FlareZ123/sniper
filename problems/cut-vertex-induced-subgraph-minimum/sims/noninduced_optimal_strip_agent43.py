"""Exact diagnostics of the optimal uniform two-shape strip.
Run next to noninduced_sharp_agent43.py (independent partition-Mobius counter).
These tests are not premises of the unbounded proof.
"""
from noninduced_sharp_agent43 import *
from fractions import Fraction

def beta(r): return Fraction(3) if r==5 else Fraction(r-2,2)

def K(r): return 16 if r==5 else 1+T(r-2)

def alpha(k,r):
    B=u(r-1)-r;d=D(r)-D(r-1)-1
    return r-Fraction((r+1)*B-d,k-1+B)

def split(k,r,a):
    b=r-a
    return (1+u(a))*(k+u(b)),T(k)+k*(u(a)+u(b))+u(a)*u(b)+D(a)+D(b)

def split_graph(k,r,a):
    g=rooted_chain(k,r-a);decorate(g,0,a);return g

def check(g,v,F,R,strict=True):
    k=1+len(set(nx.articulation_points(g))-{v});r=len(g)-k
    if r<5:return False
    R0,F0=L(k,r);R1,F1=fork(k,r)
    z=alpha(k,r);lo=beta(r);hi=Fraction(r)
    points=[lo,hi]+([z] if lo<=z<=hi else [])
    for lam in points:
        val=F+lam*R;tar=min(F0+lam*R0,F1+lam*R1)
        assert val>=tar,(k,r,lam,F,R,tar)
        if strict and val==tar:
            assert (rooted_iso(g,v,rooted_chain(k,r)) or rooted_iso(g,v,rooted_fork(k,r)) or
                    (r==5 and lam==3 and rooted_iso(g,v,split_graph(k,r,2)))),(k,r,lam,list(g.edges),v)
    return True

def test_arithmetic():
    pairs=tops=edges=crosses=0
    for r in range(5,501):
        lam=beta(r);B=u(r-1)-r;d=D(r)-D(r-1)-1
        assert alpha(K(r),r)==lam and alpha(K(r)-1,r)<lam
        for k in (1,K(r)-1,K(r),K(r)+1,2*K(r)):
            R0,F0=L(k,r);R1,F1=fork(k,r)
            assert Fraction(F0-F1,R1-R0)==alpha(k,r)
            crosses+=1
        for a in range(1,r//2+1):
            b=r-a;g=u(r)-u(a)-u(b);C=u(a)*u(b)-g;delta=D(r)-D(a)-D(b)
            assert C>=B and C-delta>=B-d
            assert lam*(u(a)-1)>=g-r
            if r>=6 and a>=2: assert C>B
            pairs+=1
        for a in range(1,r):
            h=r-a
            assert 5+lam*(2*h+2)+u(a)-u(r)>=0
            edges+=1
        for s in range(r):
            A=r-s
            for t in range(1,min(A,20)+1):
                if s+t<2:continue
                e0=t*r+T(t)+(s+t-1)*A
                if t==1:
                    assert e0>=2*r
                    if r==5:assert lam*e0+r+t+2>(t+1)*(T(r)+1)
                    elif A>=2:
                        e=e0+2*(s+t)*(T(A)-A)
                        assert lam*e+r+t+2>(t+1)*(T(r)+1)
                    else:
                        m=s+2
                        Fmin=m*m+1+1+(1+T(m-1)+m)
                        assert Fmin==L(2,r)[1]
                else:
                    assert e0>=(2*t-1)*r+T(t)
                    if r==5:assert lam*e0+r+t+2>(t+1)*(T(r)+1)
                    else:
                        # Minimal pair sum at fixed A,t is attained at t-1 ones.
                        pair=(t-1)*(A-t+1)+T(t-2)
                        e=e0+(s+t+1)*pair
                        assert lam*e+r+t+2>(t+1)*(T(r)+1)
                tops+=1
    return pairs,tops,edges,crosses

def main():
    graphs=roots=0
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g):continue
        F,Rs=direct(g);graphs+=1
        for v,R in Rs.items():roots+=check(g,v,F,R)
    print('atlas',graphs,'connected graphs,',roots,'rooted instances in r>=5 strip PASS')
    rng=random.Random(437196);random_cases=0
    for rep in range(2000):
        g=nx.Graph();g.add_node(0)
        for _ in range(rng.randrange(1,12)):
            v=rng.choice(list(g));m=rng.randrange(2,8);new=list(range(len(g),len(g)+m-1));B=[v]+new
            if m==2:g.add_edge(*B)
            else:
                nx.add_cycle(g,B)
                for i in range(m):
                    for j in range(i+2,m):
                        if rng.random()<0.1:g.add_edge(B[i],B[j])
        v=rng.choice(list(g));R,F=block_dp(g,v);random_cases+=check(g,v,F,R,strict=False)
    print('random rooted block graphs',random_cases,'eligible PASS')
    graphs=0
    for r in range(5,9):
        for k in (K(r)-1,K(r),K(r)+1,2*K(r)):
            for fn,counts in ((rooted_chain,L),(rooted_fork,fork),(lambda k,r:split_graph(k,r,2),lambda k,r:split(k,r,2))):
                g=fn(k,r);R,F=block_dp(g,0);assert (R,F)==counts(k,r);check(g,0,F,R,strict=False);graphs+=1
    print('explicit near-crossover rooted graphs',graphs,'PASS')
    print('mass splits, top-block estimates, linear bounds, crossover identities',test_arithmetic(),'PASS')

if __name__=='__main__':main()
