from collections import Counter
from itertools import combinations
from math import comb
def pairs(n): return list(combinations(range(n),2))
def edge(i,j): return tuple(sorted((i,j)))
def regular(n,d):
    assert 0<=d<n and n*d%2==0
    E={edge(i,(i+j)%n) for i in range(n) for j in range(1,d//2+1)}
    if d%2: E.update(edge(i,i+n//2) for i in range(n//2))
    assert all(sum(i in e for e in E)==d for i in range(n))
    return E
def near_regular(n,d):
    assert n%2==d%2==1 and d<=(n-1)//2
    E=regular(n,d-1)
    E.update((i,i+(n-1)//2) for i in range(1,(n+1)//2))
    assert [sum(i in e for e in E) for i in range(n)]==[d-1]+[d]*(n-1)
    return E
def parameters(a,b):
    k=(a+1)//2
    alpha=comb(a//2,2)+comb((a+1)//2,2)
    m=2*comb(a,2);q,R=divmod(alpha*b,m)
    D=(k-1)*(b-1)//2-(2*k-1)*q if b%2 else None
    t=max(0,-D,D-k) if b%2 else 0
    gap=(k-1)*t if a%2 else k*t+(k*t)%2
    return k,alpha,m,q,R,D,t,gap
def delta_arrays(a,b):
    k,alpha,m,q,R,D,t,gap=parameters(a,b);E=pairs(a)
    X={e:[0,0] for e in E};d=[b//2]*a
    if b%2==0:
        if a%2: high=set(E[:R//2])
        else: high=regular(a,(k-1)*b//2-(2*k-1)*q)
        for e in high:X[e]=[1,1]
        return X,d
    rev=D>k; DD=k-D if rev else D; RR=m-R if rev else R
    p=k-1 if a%2 else k
    high=set(range(p));low=set(range(p,a))
    d=[(b+1)//2 if i in high else (b-1)//2 for i in range(a)]
    same=[e for e in E if (e[0] in high)==(e[1] in high)]
    cross=[e for e in E if e not in same]
    def setsame(e,plus):
        if e[0] in high:X[e]=[0,1] if plus else [-1,0]
        else:X[e]=[1,0] if plus else [0,-1]
    if DD>=0:
        for e in same:setsame(e,True)
        if a%2:
            for e in cross[:(RR-alpha)//2]:X[e]=[1,1]
        else:
            for i in range(k):
                for j in range(DD):X[i,k+(i+j)%k]=[1,1]
    elif a%2:
        plus=(alpha+RR)//2
        for i,e in enumerate(same):setsame(e,i<plus)
    else:
        tt=-DD;odd=(k*tt)%2
        G=near_regular(k,tt) if odd else regular(k,tt)
        for e in same:
            z=e if e[0]<k else (e[0]-k,e[1]-k)
            setsame(e,z not in G)
        if odd:X[0,k]=[-1,-1]
    if rev:
        X={e:[1-x[0],1-x[1]] for e,x in X.items()};d=[b-x for x in d]
    assert sum(sum(x) for x in X.values())==R
    assert sum(sum(y*y for y in x) for x in X.values())==R+2*gap
    assert all(X[i,j][1]-X[i,j][0]==d[i]+d[j]-b for i,j in E)
    return X,d
def signed_decompose(v,k,X):
    P=pairs(v);degree=[sum(X[e] for e in P if i in e) for i in range(v)]
    assert all(x%(k-1)==0 for x in degree)
    d=[x//(k-1) for x in degree];assert sum(d)%k==0
    b=sum(d)//k
    C=Counter({tuple(range(k)):b});anchor=v-1
    for i in range(v-1):
        c=d[i]-(b if i<k else 0)
        if c:
            T=[j for j in range(v) if j not in (i,anchor)][:k-1]
            C[tuple(sorted(T+[i]))]+=c;C[tuple(sorted(T+[anchor]))]-=c
    def getcounts(C):
        Y=Counter()
        for S,c in C.items():
            for e in combinations(S,2):Y[e]+=c
        return Y
    Y=getcounts(C);G={e:X[e]-Y[e] for e in P}
    assert all(sum(G[e] for e in P if i in e)==0 for i in range(v))
    def trade(a,b,c,d,z):
        T=[i for i in range(v) if i not in (a,b,c,d)][:k-2]
        for i,j,s in [(a,b,1),(c,d,1),(a,c,-1),(b,d,-1)]:
            C[tuple(sorted(T+[i,j]))]+=s*z;G[edge(i,j)]-=s*z
    for i,j in combinations(range(2,v),2):
        if G[i,j]:trade(i,j,0,1,G[i,j])
    for i in range(3,v):
        if G[0,i]:trade(0,i,2,1,G[0,i])
    assert all(z==0 for z in G.values()),G
    Y=getcounts(C);assert all(X[e]==Y[e] for e in P)
    assert sum(C.values())==b
    return C
def signed_witness(a,b):
    k,alpha,m,q,R,D,t,gap=parameters(a,b);X,d=delta_arrays(a,b)
    Y={e:q+z[1] for e,z in X.items()}
    if a%2:
        d.append(k*b-sum(d))
        for i in range(a):Y[i,a]=(k-1)*d[i]-sum(Y[edge(i,j)] for j in range(a) if j!=i)
    v=2*k
    assert all(sum(Y[e] for e in pairs(v) if i in e)==(k-1)*d[i] for i in range(v))
    C=signed_decompose(v,k,Y)
    for i,j in pairs(a):
        for c in (0,1):
            x=sum(z for S,z in C.items() if (i in S)==bool(c) and (j in S)==bool(c))
            assert x==q+X[i,j][c]
    return C,gap
if __name__=='__main__':
    tests=0
    for k in range(2,10):
        for a in (2*k-1,2*k):
            for b in range(1,4*(2*k-1)+1):
                C,g=signed_witness(a,b)
                assert g==parameters(a,b+2*(2*k-1))[-1]
                tests+=1
    print('PASS:',tests,'signed templates and periodic gaps')
