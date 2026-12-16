"""Vertex-cover hull capacity (Agent 68). Pure stdlib, exact arithmetic."""
from fractions import Fraction as F
from random import Random

def setup(w, arrows):
    m=sum(w); adj=[[] for _ in w]
    for a,b in arrows:
        adj[a].append((b,1));adj[b].append((a,0))
    I=[i for i in range(len(w)) if len(adj[i])>=2]
    N={i:[j for j,_ in adj[i] if len(adj[j])>=2] for i in I}
    assert all(len(adj[i])!=1 or adj[i][0][1]==0 for i in range(len(w)))
    return m,adj,I,N

def lambdas(w, arrows, k0):
    m,adj,I,N=setup(w,arrows); caps={}
    for i in I:
        leaves=sorted(w[j] for j,_ in adj[i] if len(adj[j])==1)
        eta=sum(d for j,d in adj[i] if j in N[i])
        mass=w[i]+sum(leaves); best=F(0)
        for j in range(len(leaves)+1):
            if j+len(N[i])>=2:
                gamma=(-eta-j)%k0+1
                best=max(best,F(mass,gamma))
            if j<len(leaves):mass-=leaves[j]
        caps[i]=best
    return caps

def mincover(N, inc, exc):
    """min sum inc for cover vertices + exc for its complement, forest."""
    seen=set()
    def dfs(i,p):
        seen.add(i);a,b=inc[i],exc[i]
        for j in N[i]:
            if j==p:continue
            c,d=dfs(j,i);a+=min(c,d);b+=c
        return a,b
    return sum(min(dfs(i,None)) for i in N if i not in seen)

def active(w,arrows,n,R):
    M,adj,I,N=setup(w,arrows); A=set()
    for i in I:
        E=w[i]+M*(n-1)*(1-sum(d for _,d in adj[i]))
        tab={E%R:0}
        for j,d in adj[i]:
            if len(adj[j])!=1:continue
            e=w[j]+M*(n-1); new={}
            for a,b in tab.items():
                new[a]=max(new.get(a,-1),b+1)
                q=(a+e)%R;new[q]=max(new.get(q,-1),b)
            tab=new
        if tab.get(0,-1)>=max(0,2-len(N[i])):A.add(i)
    return A

def cap(w,arrows,n,R,s):
    M,adj,I,N=setup(w,arrows); A=active(w,arrows,n,R)
    z=mincover(N,{i:1 for i in I},{i:int(i in A) for i in I})
    return max(0,min(len(I)-1,M//s-2,z-1))

def valuation_cap(w,arrows,n,ell,k):
    M,adj,I,N=setup(w,arrows);a=M;u=0;v=0
    while a%ell==0:a//=ell;u+=1
    while k%ell==0:k//=ell;v+=1
    if not u:return F(0),F(0)
    assert (ell-1)%k==0
    ds=[cap(w,arrows,n,(M//ell**j)*k,M//ell**j) for j in range(1,u+1)]
    omega=[F(1,ell**j) for j in range(1,u)]+[F(1,(ell-1)*ell**(u-1))]
    lamb=lambdas(w,arrows,k)
    costs={i:sum(o for j,o in enumerate(omega,1) if M//ell**j<=lamb[i]) for i in I}
    b=mincover(N,{i:F(1,ell-1) for i in I},costs)-F(1,ell-1)
    return sum(x*y for x,y in zip(ds,omega)),max(F(0),b)

def brute_faces(w,arrows,n,R):
    K=len(w);M,adj,I,N=setup(w,arrows)
    E=[w[i]+M*(n-1)*(1-sum(d for _,d in adj[i])) for i in range(K)]
    e=0
    for a,b in arrows:
        stack=[(a,b)];s=0
        while stack:
            x,p=stack.pop();s+=w[x]
            stack.extend((j,x) for j,_ in adj[x] if j!=p)
        e+=s%R==0
    best=0
    for Z in range(1<<K):
        if any(Z>>a&1 and not Z>>b&1 for a,b in arrows):continue
        es=[(a,b) for a,b in arrows if not(Z>>a&1 or Z>>b&1)]
        for mask in range(1<<len(es)):
            p=list(range(K))
            def find(x):
                while p[x]!=x:x=p[x]
                return x
            for j,(a,b) in enumerate(es):
                if mask>>j&1:p[find(a)]=find(b)
            sums={}
            for a in range(K):
                if not Z>>a&1:
                    j=find(a);sums[j]=sums.get(j,0)+E[a]
            if all(x%R==0 for x in sums.values()):best=max(best,len(sums))
    return best-1-e

def diagnostics():
    rng=Random(6804081);checks=0
    for _ in range(400):
        K=rng.randint(3,8); w=[rng.randint(1,5) for i in range(K)]
        es=[(i,rng.randrange(i)) for i in range(1,K)];deg=[0]*K
        for a,b in es:deg[a]+=1;deg[b]+=1
        es=[(a,b) if deg[b]==1 or (deg[a]>1 and rng.randrange(2)) else (b,a) for a,b in es]
        M=sum(w);n=rng.randint(2,8)
        for ell in (2,3,5,7):
            if M%ell:continue
            for k in range(1,n+1):
                if n%k or (ell-1)%k:continue
                a=M;u=0;actual=F(0)
                while a%ell==0:a//=ell;u+=1
                for j in range(1,u+1):
                    s=M//ell**j;R=s*k
                    x=brute_faces(w,es,n,R);y=cap(w,es,n,R,s)
                    assert x<=y,(w,es,n,ell,k,j,x,y)
                    actual+=x*(F(1,ell**j) if j<u else F(1,(ell-1)*ell**(u-1)))
                    checks+=1
                b,c=valuation_cap(w,es,n,ell,k)
                assert actual<=b and actual<=c,(w,es,n,ell,k,actual,b,c)
    print('PASS',checks,'exhaustive face/cut comparisons')
if __name__=='__main__':diagnostics()
