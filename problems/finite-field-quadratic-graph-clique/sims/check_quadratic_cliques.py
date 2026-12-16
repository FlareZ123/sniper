"""Exact small-field regression, not a proof of the universal theorem.
Requires numpy, networkx, sympy; Python 3.13 tested.
"""
from itertools import product, combinations
from random import Random
import numpy as np
import networkx as nx
import sympy as sp

class Field:
    def __init__(self, p, n):
        self.p, self.n, self.N = p,n,p**n
        x=sp.symbols('x')
        for c in product(range(p),repeat=n):
            if c[0] and sp.Poly(x**n+sum(c[i]*x**i for i in range(n)),x,modulus=p).is_irreducible:
                self.c=c; break
        self.digits=np.array([[(v//p**i)%p for i in range(n)] for v in range(self.N)],dtype=np.int64)
        self.powers=np.array([p**i for i in range(n)],dtype=np.int64)
        self.add_table=((self.digits[:,None,:]+self.digits[None,:,:])%p)@self.powers
        self.mul_table=np.array([[self.mul(a,b) for b in range(self.N)] for a in range(self.N)],dtype=np.int64)
    def mul(self,a,b):
        p,n=self.p,self.n
        f=[0]*(2*n-1)
        for i in range(n):
            for j in range(n):
                f[i+j]+=int(self.digits[a,i])*int(self.digits[b,j])
        for k in range(2*n-2,n-1,-1):
            for j,c in enumerate(self.c): f[k-n+j]-=f[k]*c
        return sum((f[i]%p)*p**i for i in range(n))
    def span(self,basis):
        S={0}
        for u in basis:
            S={int(self.add_table[a,self.mul_table[t,u]]) for a in S for t in range(self.p)}
        return S
    def scaled_subfield(self,S):
        if S=={0}: return False
        u=min(S-{0}); inv=int(np.flatnonzero(self.mul_table[u]==1)[0])
        T={int(self.mul_table[inv,s]) for s in S}
        return all(self.mul_table[x,y] in T for x in T for y in T)
    def clique_number(self,b,S):
        sq=self.mul_table.diagonal()
        allowed=np.zeros(self.N,dtype=bool);allowed[list(S)]=True
        vals=self.add_table[self.add_table[sq[:,None],sq[None,:]],self.mul_table[b,self.mul_table]]
        A=allowed[vals];np.fill_diagonal(A,False)
        return nx.graph_clique_number(nx.from_numpy_array(A)) if hasattr(nx,'graph_clique_number') else max(map(len,nx.find_cliques(nx.from_numpy_array(A))))

def main():
    rng=Random(6218); total=0; maxima={}
    for p,n,ds in [(3,3,[2]),(3,4,[2,3]),(3,5,[2,3]),(5,3,[2])]:
        K=Field(p,n)
        for d in ds:
            done=0
            while done<25:
                S=K.span(rng.sample(range(1,K.N),d))
                if len(S)!=p**d or K.scaled_subfield(S): continue
                for b in (p-2, rng.randrange(1,K.N)):
                    w=K.clique_number(b,S)
                    bound=max(p+1,5) if d==2 else p**(d-1)
                    assert w<=bound,(p,n,d,b,S,w,bound)
                    maxima[p,n,d]=max(w,maxima.get((p,n,d),0)); total+=1
                done+=1
    # Sharp d=2 construction: work in F_(p^3), which embeds in F_(p^6).
    for p in (3,5,7):
        K=Field(p,3); b=p # polynomial generator
        A,B,C=K.c[2],K.c[1],K.c[0]
        s=B*pow(2*C,-1,p)%p
        inv=int(np.flatnonzero(K.mul_table[b]==1)[0]); z=int(K.add_table[s,inv]); V=K.span([1,b])
        assert z not in range(p) and not K.scaled_subfield(V)
        for u,v in combinations([*range(p),z],2):
            value=K.add_table[K.add_table[K.mul_table[u,u],K.mul_table[v,v]],K.mul_table[b,K.mul_table[u,v]]]
            assert value in V
    print('exact graph clique maxima:',maxima)
    print('PASS:',total,'graph instances plus 3 sharp d=2 clique witnesses')

if __name__=='__main__': main()
