"""Independent F2 boundary ranks, atlas tests, and explicit filtration replay."""
from math import comb
import networkx as nx

def Q(p,s,j):
    return (2*(s-j)+1)*p+2*j+comb(s,2)-comb(j,2)

def B(p,s,q):
    if q<p+s or q>Q(p,s,0): return 0
    if q<=Q(p,s,s): return 2**(q-p-s)
    for j in range(1,s+1):
        a=q-Q(p,s,j)
        if a>0 and q<=Q(p,s,j-1):
            return 2**(j-1)+(2**(j-1-a) if a<j else 0)
    raise AssertionError((p,s,q))

def rank(cols):
    basis={}
    for x in cols:
        while x:
            h=x.bit_length()-1
            if h in basis: x^=basis[h]
            else: basis[h]=x; break
    return len(basis)

def betti(n,E,p):
    adj=[0]*n
    for a,b in E: adj[a]|=1<<b; adj[b]|=1<<a
    faces=[[0]]
    for k in range(1,p+2):
        level=[]
        for f in faces[-1]:
            for i in range(f.bit_length(),n):
                if not adj[i]&f: level.append(f|(1<<i))
        faces.append(level)
    def boundary(k):
        idx={f:i for i,f in enumerate(faces[k-1])}
        return rank(sum(1<<idx[f^(1<<i)] for i in range(n) if f>>i&1) for f in faces[k])
    return len(faces[p])-boundary(p)-boundary(p+1)

def witness(p,s):
    n=2*p+s
    E={(2*i,2*i+1) for i in range(p)}
    E|={(i,j) for i in range(n) for j in range(max(i+1,2*p),n)}
    yield E.copy()
    for j in range(s):
        x=2*p+j
        for i in range(2*p):
            if i//2!=j:
                E.remove((i,x)); yield E.copy()
        for i in range(j):
            E.remove((2*p+i,x)); yield E.copy()
    for j in range(s):
        E.remove((2*j,2*j+1)); yield E.copy()

if __name__=='__main__':
    a=w=0
    for g in nx.graph_atlas_g():
        n=len(g)
        for p in range(1,n//2+1):
            s=n-2*p
            if s<=p:
                assert betti(n,g.edges(),p)<=B(p,s,g.number_of_edges()),(n,p,g.edges())
                a+=1
    for p in range(2,7):
        for s in range(p+1):
            n=2*p+s
            total=0
            for E in witness(p,s):
                b=betti(n,E,p); assert b==B(p,s,len(E)),(p,s,len(E),b)
                total+=b; w+=1
            assert total==(n-1)*(2**s-1)+1,(p,s,total)
    print('atlas inequalities:',a,'witness stages:',w)
