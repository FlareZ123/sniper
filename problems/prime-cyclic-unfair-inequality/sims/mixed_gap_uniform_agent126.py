"""Exact rational diagnostics for the uniform mass-recovery theorem."""
from fractions import Fraction as F
from random import Random
from itertools import product
from mixed_gap_boundary_agent126 import center, mix, dot, chains, prob


def verify(a, R, S, rng):
    k=len(R); B=[2*x for x in R]+[2*x+1 for x in S]; A=list(range(0,2*a,2)); Tset={x+y for x in A for y in B}
    assert len(Tset)==2*a*k
    h=[s-r+1 for r,s in zip(R,S)]; z=[2*x-1 for x in h]; h += [1-x for x in h]
    X=[2*u+1 for u in range(a-1) if all(0<=u+t<a for t in h)]
    E=[{j for j in range(k-1) if L[j+1]-L[j]==a} for L in (R,S)]
    Y=[(2*(L[j]+t)+p,p,j) for p,L in enumerate((R,S)) for j in E[p] for t in range(1,a)]
    if not X or not Y:return 0
    assert all(all(x+b in Tset for b in B) for x in X)
    assert all(all(y+a0 in Tset for a0 in A) for y,_,_ in Y)
    Ms=[center([[int(r+b in {x+v for v in B}) for r in A] for b in B]) for x in X]
    Ns=[center([[int(r+b in {y+v for v in A}) for r in A] for b in B]) for y,_,_ in Y]
    blocks=chains(k,E[0]&E[1]); sizes=[len(c) for c in blocks]; M3=sum(m**3 for m in sizes)
    C2=F(2*k**3-M3-k,3)
    assert C2<=F(2*k*(k*k-1),3)
    T=sum(F(sum(z[j] for j in c)**2,len(c)) for e in E for c in chains(k,e))
    assert T>=2
    Fa2=F(a*(a*a-1),12)
    w={c[-1]:F(len(c)+len(d),2) for c,d in zip(blocks,blocks[1:])}
    # Use sqrt(2)*G so entries rational and its pairing with V equals recovered mass.
    G=[]
    for _ in range(2):
        for c in blocks:
            for i in range(len(c)):
                x=F(2*i-len(c)+1,2)
                G.append([x]+[F(0)]*(a-2)+[-x])
    assert dot(G,G)==F(M3-k,3)
    trap=sum(w[j]*F((j+1)*(k-j-1),k) for j in w)
    assert trap==F(k**3-M3,6*k)
    for _ in range(3):
        p=prob(rng,len(X)); q=prob(rng,len(Y)); U=mix(Ms,p); V=mix(Ns,q)
        exclusive=sum(mass*w[j] for mass,(_,par,j) in zip(q,Y) if j not in E[1-par])
        assert dot(G,U)==0 and dot(G,V)==1-exclusive
        t=F(rng.randrange(1,20),rng.randrange(1,20)); Z=tuple(tuple(x+t*y for x,y in zip(u,v)) for u,v in zip(U,V)); ZZ=dot(Z,Z)
        assert ZZ>=T/(4*Fa2) and C2*ZZ>=t*t
        assert (ZZ/t)**2>=T/(4*Fa2*C2)
        assert (ZZ/t)**2>=F(9,a*(a*a-1)*k*(k*k-1))
    return 3


def main():
    rng=Random(12607); cases=0; mixes=0
    for a,k in product(range(2,8),range(2,9)):
        for pattern in ['parallel','alternating','common_tail','common_middle','random']:
            for trial in range(4):
                R=[0]; S=[rng.randrange(-1,2)]
                for j in range(k-1):
                    if pattern=='parallel':x=y=0
                    elif pattern=='alternating':x,y=j%2,1-j%2
                    elif pattern=='common_tail':x,y=(0,0) if j>=2 else (j%2,1-j%2)
                    elif pattern=='common_middle':x,y=(0,0) if 1<=j<k-2 else (j%2,1-j%2)
                    else:x,y=rng.randrange(3),rng.randrange(3)
                    R.append(R[-1]+a+x); S.append(S[-1]+a+y)
                v=verify(a,R,S,rng); cases+=bool(v); mixes+=v
    print(f'PASS: {cases} finite supports, {mixes} exact mixed residual checks (common runs, alternating, arbitrary gaps)')
if __name__=='__main__':main()
