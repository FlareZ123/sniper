"""Direct connected-subset oracle and exact decoders for stars and bistars.
No computation is needed for the accompanying proof."""
from collections import Counter
from itertools import product
from math import comb
from random import Random

def subsets_graph(adj):
    n=len(adj);out=[[] for _ in range(n+1)]
    for mask in range(1,1<<n):
        seen=mask&-mask;todo=seen
        while todo:
            b=todo&-todo;todo-=b
            d=adj[b.bit_length()-1]&mask&~seen;todo|=d;seen|=d
        if seen==mask:
            out[mask.bit_count()].append(tuple(i for i in range(n)if mask>>i&1))
    return out

def graph(edges,n):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    return a

def oracle(subs,w,k):
    cache={}
    def query(s):
        if s not in cache:
            d=Counter()
            for I in subs[s]:
                c=[0]*k
                for i in I:c[w[i]]+=1
                d[tuple(c)]+=1
            cache[s]=d
        return cache[s]
    return query,cache

def sums(d,k):return [sum(c[i]*t for c,t in d.items())for i in range(k)]
def unit(k,i):return tuple(int(i==j)for j in range(k))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def counts(a,k):return tuple(a.count(i)for i in range(k))

def star_decode(L,k,Q):
    s=sums(Q(L),k);c=next(i for i,x in enumerate(s)if x%(L-1))
    return c,tuple((x-L*int(i==c))//(L-1)for i,x in enumerate(s))

def bistar_decode(l,r,k,Q):
    L=l+r;n=L+2
    D=Q(n-1)
    if len(D)>1:
        T=tuple(max(c[i]for c in D)for i in range(k))
        E=[0]*k
        for c,t in D.items():
            v=sub(T,c);i=v.index(1);E[i]+=t
        E=tuple(E);C=sub(T,E)
    else:
        c=next(iter(D));options=[i for i in range(k)if c[i]>=L-1]
        if len(options)>1:
            # only L=3, 2+2 tie; centers homogeneous in the other label.
            D2=Q(2);u=next(i for i in options if D2.get(tuple(2*x for x in unit(k,i)),0))
            v=next(i for i in options if i!=u)
            return canonical_bistar(l,r,u,u,tuple(l*x for x in unit(k,v)),tuple(r*x for x in unit(k,v)))
        v=options[0];E=tuple(L*x for x in unit(k,v));C=sub(c,tuple((L-1)*x for x in unit(k,v)))
    centers=[i for i in range(k)for _ in range(C[i])];u,v=centers
    if u!=v:
        D2=Q(2).copy();D2[add(unit(k,u),unit(k,v))]-=1
        A=[0]*k;B=[0]*k
        for i in range(k):
            if i not in (u,v):A[i]=D2[add(unit(k,u),unit(k,i))];B[i]=D2[add(unit(k,v),unit(k,i))]
        A[u]=D2[tuple(2*x for x in unit(k,u))];B[v]=D2[tuple(2*x for x in unit(k,v))]
        A[v]=E[v]-B[v];B[u]=E[u]-A[u]
    else:
        P=Q(3).copy()
        for i,t in enumerate(E):P[add(tuple(2*x for x in unit(k,u)),unit(k,i))]-=t
        G=[[0]*k for _ in range(k)]
        for i in range(k):
            for j in range(k):
                p=P[add(unit(k,u),add(unit(k,i),unit(k,j)))]
                prod=2*p+E[i] if i==j else p
                G[i][j]=2*prod-E[i]*E[j]
        from math import isqrt
        d=[0]*k
        for i in range(k):
            if G[i][i]:
                d[i]=isqrt(G[i][i]);assert d[i]**2==G[i][i]
                for j in range(k):
                    assert G[i][j]%d[i]==0;d[j]=G[i][j]//d[i]
                break
        A=[(E[i]+d[i])//2 for i in range(k)];B=[E[i]-A[i]for i in range(k)]
    if sum(A)!=l:
        assert sum(B)==l
        u,v=v,u;A,B=B,A
    return canonical_bistar(l,r,u,v,tuple(A),tuple(B))

def canonical_bistar(l,r,u,v,A,B):
    x=((u,A),(v,B));return min(x,x[::-1]) if l==r else x

def star2_decode(a,b,k,Q):
    d=a+b;n=1+a+2*b
    s2=sums(Q(2),k);sN=sums(Q(n-1),k)
    U=[(x-y)//(d-2)for x,y in zip(sN,s2)]
    V=[s2[i]-2*U[i]for i in range(k)]
    opts=[i for i in range(k)if V[i]>0]
    if not opts:opts=[i for i in range(k)if U[i]>=d]
    M4=Q(4)
    if len(opts)==2:
        # center and leaves share one label, all long neighbors the other.
        opts=[i for i in opts if any(c[i]==1 and any(c[j]==3 for j in opts if j!=i)for c in M4)]
    assert len(opts)==1;C=opts[0]
    T=add(U,unit(k,C));E=tuple(d*int(i==C)-V[i]for i in range(k));I=sub(sub(T,E),unit(k,C))
    D=Counter()
    for c,t in Q(n-2).items():D[sub(T,c)]+=t
    for i in range(k):
        for j in range(i,k):
            t=comb(E[i],2) if i==j else E[i]*E[j]
            D[add(unit(k,i),unit(k,j))]-=t
    assert all(v>=0 for v in D.values())
    Btotal=sums(D,k);short=sub(E,sub(Btotal,I));N=add(short,I)
    # degree-3 log P over exact rational coefficients; use numerator times 3.
    P1=Counter({unit(k,i):v for i,v in enumerate(N)if v})
    P2=D.copy()
    for i in range(k):
        for j in range(i,k):
            v=comb(N[i],2) if i==j else N[i]*N[j]
            P2[add(unit(k,i),unit(k,j))]+=v
    P3=Counter({sub(c,unit(k,C)):v for c,v in M4.items()})
    def mul(A,B):
        D=Counter()
        for x,a in A.items():
            for y,b in B.items():D[add(x,y)]+=a*b
        return D
    L3=Counter({x:3*v for x,v in P3.items()});L3.subtract({x:3*v for x,v in mul(P1,P2).items()});L3.update(mul(mul(P1,P1),P1))
    pairs=[]
    for i in range(k):
        for j in range(k):
            x=add(tuple(2*v for v in unit(k,i)),unit(k,j))
            z=(N[i]*int(i==j)-L3[x])
            assert z%3==0 and z>=0
            pairs.append(z//3)
    assert sum(pairs)==b
    return C,short,tuple(pairs)

def main():
    total=0
    for L in range(3,10):
        n=L+1;S=subsets_graph(graph([(0,i)for i in range(1,n)],n))
        for k in (2,3):
            for w in product(range(k),repeat=n):
                if k==3 and n>7:break
                Q,cache=oracle(S,w,k);assert star_decode(L,k,Q)==(w[0],counts(w[1:],k));assert len(cache)==1;total+=1
    print('one-query star PASS',total,flush=True)
    total=0;rng=Random(57)
    for l in range(1,5):
        for r in range(l,6):
            if l+r<3:continue
            n=l+r+2;S=subsets_graph(graph([(0,1)]+[(0,i)for i in range(2,2+l)]+[(1,i)for i in range(2+l,n)],n))
            for k in (2,3,4):
                cases=product(range(k),repeat=n) if k**n<=10000 else [tuple(rng.randrange(k)for _ in range(n))for _ in range(500)]
                for w in cases:
                    Q,cache=oracle(S,w,k);expected=canonical_bistar(l,r,w[0],w[1],counts(w[2:2+l],k),counts(w[2+l:],k));got=bistar_decode(l,r,k,Q)
                    assert got==expected,(l,r,k,w,got,expected);assert len(cache)<=2;total+=1
    print('two-query bistars PASS',total,flush=True)
    total=0
    for a in range(5):
        for b in range(1,6):
            if a+b<3:continue
            n=1+a+2*b;S=subsets_graph(graph([(0,i)for i in range(1,a+1)]+[(0,a+1+2*j)for j in range(b)]+[(a+1+2*j,a+2+2*j)for j in range(b)],n))
            for k in (2,3,4):
                cases=product(range(k),repeat=n) if k**n<=10000 else [tuple(rng.randrange(k)for _ in range(n))for _ in range(200)]
                for w in cases:
                    Q,cache=oracle(S,w,k);pairs=[0]*(k*k)
                    for j in range(b):pairs[w[a+1+2*j]*k+w[a+2+2*j]]+=1
                    expected=(w[0],counts(w[1:a+1],k),tuple(pairs));got=star2_decode(a,b,k,Q)
                    assert got==expected,(a,b,k,w,got,expected);assert len(cache)<=4;total+=1
    print('four-query once-subdivided stars PASS',total,flush=True)
if __name__=='__main__':main()
