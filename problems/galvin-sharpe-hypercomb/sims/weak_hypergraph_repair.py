"""Independent exact checks of weak-star and degree-two hypertree lemmas."""
from math import comb
from random import Random


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def add(a,b,sgn=1):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=sgn*x
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def product(xs):
    a=[1]
    for b in xs: a=mul(a,b)
    return a


def lr(a,b):
    n=max(len(a),len(b)); a=a+[0]*(n-len(a)); b=b+[0]*(n-len(b))
    return all(a[i]*b[j]>=a[j]*b[i] for i in range(n) for j in range(i+1,n))


def lc(a): return all(x>=0 for x in a) and all(a[i]**2>=a[i-1]*a[i+1] for i in range(1,len(a)-1))


def partitions(n,lo=1):
    if n==0: yield ()
    for q in range(lo,n+1):
        for p in partitions(n-q,q): yield (q,)+p


def star(qs):
    s=sum(qs); b=product([[comb(q,i) for i in range(q)] for q in qs]); b+= [0]*(s+1-len(b))
    a=add([comb(s,i) for i in range(s+1)],[0]+b)
    for k in range(2,s//2+1):
        r=s-k+1; Q=comb(s,k); U=b[k]
        v=w=0
        for i,q in enumerate(qs):
            c=product([[comb(t,j) for j in range(t)] for h,t in enumerate(qs) if h!=i]); c1=c[k-q] if 0<=k-q<len(c) else 0
            v+=q*c1; w-=q*(q-1)*c1
            for j in range(i+1,len(qs)):
                t=qs[j]; c=product([[comb(u,l) for l in range(u)] for h,u in enumerate(qs) if h not in (i,j)]); z=k-q-t
                w+=2*q*t*(c[z] if 0<=z<len(c) else 0)
        assert r*b[k-1]==k*U+v and r*(r+1)*b[k-2]==k*(k-1)*U+2*(k-1)*v+w
        assert w<=k*Q and a[k]**2>a[k-1]*a[k+1]
    assert all(a[k]>=a[k+1] for k in range((s+1)//2,len(a)-1))
    assert not any(a[i-1]>a[i] and a[j-1]<a[j] for i in range(1,len(a)) for j in range(i+1,len(a)))
    return a


def dual_tree(edges, constrained, root=0):
    adj=[[] for _ in range(len(edges)+1)]
    for u,v in edges: adj[u].append(v); adj[v].append(u)
    def dfs(v,p):
        fg=[dfs(w,v) for w in adj[v] if w!=p]
        A=[f for f,g in fg]; B=[[0]+g for f,g in fg]
        P=[add(a,b) for a,b in zip(A,B)]
        F=product(P); G=add(F,product(B),-1) if v in constrained else F
        assert G[0]==F[0]==1 and lc(G) and lc(F) and lr(G,F) and lr(F,[0]+G)
        return F,G
    f,g=dfs(root,-1); return g if root in constrained else f


def brute(edges, constrained):
    masks={v:sum(1<<j for j,e in enumerate(edges) if v in e) for v in constrained}
    a=[0]*(len(edges)+1)
    for mask in range(1<<len(edges)):
        if all(mask&m!=m for m in masks.values()): a[mask.bit_count()]+=1
    while len(a)>1 and a[-1]==0:a.pop()
    return a


def main():
    cases=0
    for s in range(1,17):
        for qs in partitions(s): star(qs); cases+=1
    bad=star((5,5,5)); assert bad[14]**2<bad[13]*bad[15]
    print('weak-star partition and moment checks:',cases,'PASS; non-LC witness',bad)
    rng=Random(128)
    for n in range(2,13):
        for _ in range(200):
            edges=[(rng.randrange(v),v) for v in range(1,n)]
            deg=[sum(v in e for e in edges) for v in range(n)]
            constrained={v for v in range(n) if deg[v]>=2 and rng.randrange(2)}
            root=min(constrained) if constrained else 0
            assert dual_tree(edges,constrained,root)==brute(edges,constrained)
    print('dual-tree independent subset checks: 2200 PASS')


if __name__=='__main__':main()
