"""Exact residue-face dynamic programming for positively weighted directed trees."""
from random import Random
from fractions import Fraction
NEG = float("-inf")

def prepare(weights, arrows, root=0):
    n=len(weights); M=sum(weights)
    adj=[[] for _ in weights]; out=[0]*n
    for a,b in arrows:
        adj[a].append((b,1));adj[b].append((a,0));out[a]+=1
    par=[-2]*n;par[root]=-1;order=[root];children=[[] for _ in weights]
    for a in order:
        for b,forward in adj[a]:
            if b==par[a]:continue
            assert par[b]==-2
            par[b]=a;children[a].append((b,forward));order.append(b)
    assert len(order)==n
    mass=list(weights)
    for a in reversed(order[1:]):mass[par[a]]+=mass[a]
    tails=[M-mass[b] if forward else mass[b] for a in order for b,forward in children[a]]
    return weights,M,out,children,order,mass,tails

def face_dimension(prep, n, R):
    weights,M,out,children,order,mass,tails=prep
    assert M*n%R==0
    positive=[None]*len(weights);zero=[0]*len(weights)
    for a in reversed(order):
        F={(weights[a]+M*(n-1)*(1-out[a]))%R:0};Z=0
        for b,forward in children[a]:
            G=positive[b]; W=zero[b]
            Z += W if forward else max(W, G.get(0,NEG)+1)
            close = max(G.get(0,NEG)+1,W if forward else NEG)
            H={}
            for i,c in F.items():
                if close>NEG:H[i]=max(H.get(i,NEG),c+close)
                for j,d in G.items():
                    r=(i+j)%R;H[r]=max(H.get(r,NEG),c+d)
            F=H
        positive[a]=F;zero[a]=Z
    a=order[0]
    return max(zero[a],positive[a].get(0,NEG)+1)

def pole_cap(prep,n,R):
    return face_dimension(prep,n,R)-1-sum(s%R==0 for s in prep[-1])

def valuation_cap(prep,n,ell,k):
    M=prep[1];u=0;m=M
    while m%ell==0:m//=ell;u+=1
    if not u:return Fraction(0)
    k0=k
    while k0%ell==0:k0//=ell
    D=[pole_cap(prep,n,(M//ell**j)*k0) for j in range(1,u+1)]
    return sum((Fraction(D[j-1],ell**j) for j in range(1,u)),Fraction(0))+Fraction(D[-1],(ell-1)*ell**(u-1))

def brute_dim(weights,arrows,n,R):
    K=len(weights);M=sum(weights);out=[0]*K
    for a,b in arrows:out[a]+=1
    E=[weights[a]+M*(n-1)*(1-out[a]) for a in range(K)]
    best=0
    for Z in range(1<<K):
        if any((Z>>a&1) and not(Z>>b&1) for a,b in arrows):continue
        active=[(a,b) for a,b in arrows if not(Z>>a&1 or Z>>b&1)]
        for mask in range(1<<len(active)):
            par=list(range(K))
            def find(x):
                while par[x]!=x:x=par[x]
                return x
            for j,(a,b) in enumerate(active):
                if mask>>j&1:par[find(a)]=find(b)
            sums={}
            for a in range(K):
                if not Z>>a&1:
                    j=find(a);sums[j]=sums.get(j,0)+E[a]
            if all(e%R==0 for e in sums.values()):best=max(best,len(sums))
    return best

def diagnostics():
    rng=Random(408104);checks=0
    for _ in range(180):
        K=rng.randint(1,9);w=[rng.randint(1,5) for i in range(K)];M=sum(w);n=rng.randint(2,5)
        und=[(i,rng.randrange(i)) for i in range(1,K)]
        edges=[e if rng.randrange(2) else e[::-1] for e in und]
        prep=prepare(w,edges,rng.randrange(K))
        for R in range(1,M*n+1):
            if M*n%R:continue
            a=face_dimension(prep,n,R);b=brute_dim(w,edges,n,R)
            assert a==b,(w,edges,n,R,a,b)
            checks+=1
    print('PASS brute face comparisons',checks,flush=True)

def random_search(N=50000):
    rng=Random(408109);stats={}; examples=[]
    for _ in range(N):
        K=rng.randint(10,27);cuts=sorted(rng.sample(range(1,27),K-1));w=[b-a for a,b in zip([0]+cuts,cuts+[27])]
        und=[(rng.randrange(i),i) for i in range(1,K)]
        if sum(a==0 for a,b in und)<2:continue
        typ=rng.randrange(2)
        if typ:edges=und
        else:
            deg=[0]*K
            for a,b in und:deg[a]+=1;deg[b]+=1
            edges=[(a,b) if deg[b]==1 or (deg[a]>1 and rng.randrange(2)) else (b,a) for a,b in und]
        prep=prepare(w,edges)
        D=[pole_cap(prep,2,R) for R in (18,6,2)]
        key=(typ,6*D[0]+2*D[1]+D[2]);stats[key]=stats.get(key,0)+1
        if key[1]>=18 and len(examples)<10:examples.append((key,w,edges,D))
    print('MAX',[(i,max(k for t,k in stats if t==i),sum(v for (t,k),v in stats.items() if t==i and k>=18),sum(v for (t,k),v in stats.items() if t==i)) for i in (0,1)])
    for e in examples:print(e)

if __name__=='__main__':
    diagnostics();random_search()
