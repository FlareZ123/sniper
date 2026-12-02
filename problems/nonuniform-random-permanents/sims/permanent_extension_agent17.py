#!/usr/bin/env python3
"""Finite diagnostics for the two-sided permanent-minor extension inequality.
No finite tests are premises of the analytic theorem."""
from fractions import Fraction as F
from itertools import product, combinations, permutations
from functools import lru_cache

class Field:
    def __init__(self,p,mod):
        self.p=p; self.mod=mod; self.n=len(mod); self.q=p**self.n
        self.digits=[tuple((v//p**j)%p for j in range(self.n)) for v in range(self.q)]
        self.add=[[sum(((a+b)%p)*p**j for j,(a,b) in enumerate(zip(x,y))) for y in self.digits] for x in self.digits]
        self.mul=[]
        for x in self.digits:
            row=[]
            for y in self.digits:
                z=[0]*(2*self.n-1)
                for i,a in enumerate(x):
                    for j,b in enumerate(y):z[i+j]+=a*b
                for i in range(len(z)-1,self.n-1,-1):
                    for j,a in enumerate(mod):z[i-self.n+j]-=z[i]*a
                row.append(sum((z[j]%p)*p**j for j in range(self.n)))
            self.mul.append(row)
    def span(self,S):
        T={0}
        for x in S:
            T={self.add[a][self.mul[b][x]] for a in T for b in range(self.p)}
            if len(T)==self.q:break
        return T
    def linear(self,psi,x):return sum(a*b for a,b in zip(self.digits[psi],self.digits[x]))%self.p

def run(field,W,rho,shapes,psis):
    p=field.p;M=len(W);kappa=rho+(1-rho)/p
    den=(rho+(1-rho)/M).denominator
    den=den*((1-rho)/M).denominator
    weights={x:int(den*((rho if x==0 else 0)+(1-rho)/M)) for x in W}
    assert sum(weights.values())==den
    U=[set(range(p))]
    for _ in range(4): U.append(field.span({field.mul[x][y] for x in U[-1] for y in W}))
    allowed={(j,psi):{v for v in range(field.q) if all(field.linear(psi,field.mul[v][w])==0 for w in U[j])} for j in range(len(U)) for psi in psis}
    @lru_cache(None)
    def census(r,s):
        if r==0 or s==0:return {(0,j,psi):F(int(1 in allowed[j,psi])) for j in range(len(U)) for psi in psis}
        terms={d:[[tuple(i*s+j for i,j in zip(I,J)) for J in permutations(J0)] for I in combinations(range(r),d) for J0 in combinations(range(s),d)] for d in range(1,min(r,s)+1)}
        counts={(d,j,psi):0 for d in range(min(r,s)+1) for j in range(len(U)) for psi in psis}
        for A in product(W,repeat=r*s):
            wt=1
            for a in A:wt*=weights[a]
            for d in range(min(r,s)+1):
                values={1} if d==0 else set()
                if d:
                    for poly in terms[d]:
                        v=0
                        for term in poly:
                            z=1
                            for i in term:z=field.mul[z][A[i]]
                            v=field.add[v][z]
                        values.add(v)
                for j in range(len(U)):
                    for psi in psis:
                        if values<=allowed[j,psi]:counts[d,j,psi]+=wt
        return {key:F(value,den**(r*s)) for key,value in counts.items()}
    def prob(r,s,d,j,psi):return census(r,s)[d,j,psi]
    count=0
    for r,s in shapes:
        for d in range(1,min(r,s)+1):
            for j in range(4):
                for psi in psis:
                    a=prob(r,s,d,j,psi)
                    if s>d:
                        x=prob(r,s-1,d,j,psi); y=prob(r,s-1,d-1,j+1,psi)
                        z=kappa**(r-d+1)
                        assert y<=x and a<=z*x+(1-z)*y,(r,s,d,j,psi,a,x,y,z)
                        count+=1
                    if r>d:
                        x=prob(r-1,s,d,j,psi); y=prob(r-1,s,d-1,j+1,psi)
                        z=kappa**(s-d+1)
                        assert y<=x and a<=z*x+(1-z)*y,(r,s,d,j,psi,a,x,y,z)
                        count+=1
    print('extension comparisons',field.q,'W',M,'rho',rho,'kappa',kappa,'count',count,flush=True)
    return count

def main():
    shapes=[(r,s) for r in range(1,4) for s in range(1,4)]+[(2,4),(4,2)]
    n=run(Field(3,[0]),list(range(3)),F(0),shapes,[1,2])
    n+=run(Field(3,[0]),list(range(3)),F(1,2),shapes,[1])
    n+=run(Field(5,[0]),list(range(5)),F(0),[(1,3),(3,1),(2,3),(3,2)],[1])
    n+=run(Field(3,[-1,-1,0]),list(range(9)),F(1,2),[(1,3),(3,1),(2,2)],[1,3,9,13,26])
    t=F(3,4); k=F(1,3)
    R=k/t+(1-k)*(t+(1-t)*k**3)
    assert R==F(77,81)<F(24,25) and F(2,3)+t/3<F(24,25)
    assert F(24,25)*t>k
    print('uniform exact contraction',R,'<',F(24,25))
    for kappa in [F(1,3),F(1,2),F(2,3),F(3,4),F(4,5),F(9,10)]:
        H=3
        while kappa**(H+1)/(1-kappa)>F(1,2):H+=1
        b=F(1,2)
        for j in range(3,H+1):b*=1-kappa**j
        J=int(kappa/((1-kappa)*b))+1
        # 1-(1-h)^J >= Jh-J(J-1)h^2/2.
        h=min((1-kappa)/2,F(1,2), ((1-kappa)*b*J-kappa)/(2*(2*kappa+(1-kappa)*b*J*(J-1)/2)))
        assert 0<h<1-kappa
        upper=kappa/(1-h)+(1-kappa)*(1-b*(J*h-J*(J-1)*h*h/2))
        assert upper<1
        print('biased exact drift',kappa,'J',J,'strict contraction',float(1-upper))
    print('TOTAL',n,'extension comparisons; exact drift checks PASS')
if __name__=='__main__':main()
