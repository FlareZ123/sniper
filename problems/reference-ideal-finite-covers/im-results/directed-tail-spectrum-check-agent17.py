from itertools import product
from math import comb, isqrt

def data(w,edges):
    E=set(edges)|{(i,i) for i in range(w)}
    O=[{j for j in range(w) if (i,j) in E} for i in range(w)]
    I=[{j for j in range(w) if (j,i) in E} for i in range(w)]
    A=[(i,j) for i,j in E if i!=j and O[j]<=O[i]]
    Z=[(i,j) for i,j in E if i!=j and I[i]<=I[j]]
    return E,O,I,A,Z

def counts(w,edges,upper=None,lower=None):
    E,O,I,A,Z=data(w,edges)
    U=set(range(w)) if upper is None else set(upper)
    D=set(range(w)) if lower is None else set(lower)
    N=M=0
    for bits in range(1<<w):
        S={i for i in range(w) if bits>>i&1}
        T=set(range(w))-S
        if not (S<=U and T<=D):continue
        if any(i in S and j in T for i,j in E):continue
        N+=1
        if not(any(i in S and j in S for i,j in A) or any(i in T and j in T for i,j in Z)):M+=1
    return M,N

n=0
for w in range(1,5):
    arcs=[(i,j) for i in range(w) for j in range(w) if i!=j]
    for mask in range(1<<len(arcs)):
        G=[e for k,e in enumerate(arcs) if mask>>k&1]
        E,O,I,A,Z=data(w,G)
        assert all((i,k) in E for i,j in A for j2,k in E if j==j2)
        assert all((i,k) in E for i,j in E for j2,k in Z if j==j2)
        assert all((i,k) in A or i==k for i,j in A for j2,k in A if j==j2)
        assert all((i,k) in Z or i==k for i,j in Z for j2,k in Z if j==j2)
        M,N=counts(w,G)
        assert 0<=M<=N<=2**w
        if not G:assert M==N==2**w
        if len(G)==1: assert (M,N)==(2**(w-2),3*2**(w-2))
        if len(G)==w*(w-1) and w>=2: assert (M,N)==(0,2)
        n+=1
print('PASS',n,'all directed graphs through width four: neighborhood composition and sign counts')

# Finite truncations of the exact construction. Arrows are upper-to-lower.
# Direct and transitively closed graph/cut tests validate the combinatorial model,
# not the analytic asymptotic theorem.

def sample(w,G,U,D,kind,ratio=(1,2),L=4):
    E,O,I,A,Z=data(w,G)
    U,D=set(U),set(D)
    chains=[list(range(-L if i in D else 0,L+1 if i in U else 2)) for i in range(w)]
    nodes=[(i,a) for i,c in enumerate(chains) for a in c]
    idx={v:i for i,v in enumerate(nodes)}
    edges=[]
    def add(a,b):
        if a in idx and b in idx and a!=b:edges.append((idx[a],idx[b]))
    for i,c in enumerate(chains):
        for a,b in zip(c[1:],c):add((i,a),(i,b))
    for i,j in G:add((i,1),(j,0))
    p,q=ratio
    for i,j in A:
        if i not in U or j not in U:continue
        for a in range(2,L+1):
            if kind=='min':h=a-1 if O[i]==O[j] else a*a
            elif kind=='max':h=1
            else:h=p*a//q if O[i]==O[j] else p*a//(q-p)
            for b in range(2,min(L,h)+1):add((i,a),(j,b))
    for i,j in Z:
        if i not in D or j not in D:continue
        for a in range(1,L+1):
            if kind=='min':g=a+1 if I[i]==I[j] else isqrt(a-1)+1
            elif kind=='max':g=L+1
            else:g=(q*a+p-1)//p if I[i]==I[j] else ((q-p)*a+p-1)//p
            for b in range(max(1,g),L+1):add((i,-a),(j,-b))
    reach=[0]*len(nodes)
    for a,b in edges:reach[a]|=1<<b
    for k in range(len(nodes)):
        for i in range(len(nodes)):
            if reach[i]>>k&1:reach[i]|=reach[k]
    assert all(not(reach[i]>>i&1) for i in range(len(nodes)))
    actual={(a[0],b[0]) for i,a in enumerate(nodes) for j,b in enumerate(nodes) if reach[i]>>j&1 and a[0]!=b[0]}
    assert actual==set(G),(G,actual)
    assert all(not(reach[idx[(i,0)]]>>idx[(j,0)]&1) for i in range(w) for j in range(w) if i!=j)
    # Every generator-respecting cut is an ideal of the transitive closure.
    for cut in product(*(range(c[0]-1,c[-1]+1) for c in chains)):
        s=sum(1<<i for i,(j,a) in enumerate(nodes) if cut[j]>=a)
        gen=all(not(s>>a&1) or s>>b&1 for a,b in edges)
        full=all(not(s>>i&1) or reach[i]&~s==0 for i in range(len(nodes)))
        assert gen==full
    return len(nodes)

cases=0
for w in (2,3):
    arcs=[(i,j) for i in range(w) for j in range(w) if i!=j]
    for mask in range(1<<len(arcs)):
        G=[e for k,e in enumerate(arcs) if mask>>k&1]
        for U,D in [(range(w),range(w)),(range(1,w),range(w)),(range(w),range(w-1)),(range(1,w),range(w-1))]:
            for kind,ratio in [('max',(1,2)),('min',(1,2)),('linear',(1,3)),('linear',(3,4))]:
                sample(w,G,U,D,kind,ratio,L=3)
                cases+=1
print('PASS',cases,'finite truncation models: antisymmetry, exact graph, width witness and all cut checks')
