"""Direct integer checks of circulant witnesses; no optimizer or dependencies."""
from fractions import Fraction

def witness(d,L):
    assert d >= 4 and d % 2 == 0 and L >= 3
    t,k=d//2,d-1
    n=k*L
    A=set(range(1,t))|{k}
    adj=[{(i+s)%n for a in A for s in (a,-a)} for i in range(n)]
    assert all(len(neigh)==d and v not in neigh for v,neigh in enumerate(adj))
    assert all(v in adj[w] for v,neigh in enumerate(adj) for w in neigh)
    order=[i+j*k for i in range(k) for j in range(L)]
    deg=list(map(len,adj)); live=set(range(n)); D=0
    for v in order:
        assert deg[v]==min(deg[w] for w in live)
        D+=deg[v]**2
        live.remove(v)
        for w in adj[v]&live:deg[w]-=1
    G=L*sum(j*j for j in range(1,d))+2*k
    assert D==G
    U=sum(sum(w<v for w in neigh)**2 for v,neigh in enumerate(adj))
    extra=2*(sum(j*j for j in range(2,t+1))+t)
    assert U==n*t*t+extra
    return n,G,U

def run():
    cases=0
    for d in range(4,42,2):
        for L in range(3,10):
            witness(d,L);cases+=1
    n,G,U=witness(32,18)
    assert (n,G,U)==(558,187550,145870)
    assert 7*G>9*U
    print(f'PASS {cases} parametric checks; n={n}, D={G}, U={U}, 7D-9U={7*G-9*U}, lower ratio={Fraction(G,U)}')
    # Formula search only, not a global minimal-counterexample claim.
    candidates=[]
    for d in range(16,202,2):
        t=d//2;k=d-1
        extra=2*(sum(j*j for j in range(2,t+1))+t)
        L=max(3,(9*extra-14*k)//(7*sum(j*j for j in range(1,d))-9*k*t*t)+1)
        n=k*L; G=L*sum(j*j for j in range(1,d))+2*k; U=n*t*t+extra
        assert 7*G>9*U
        candidates.append((n,d,L,G,U))
    print('Best in formula range d=16..200:',min(candidates))

if __name__=='__main__':run()
