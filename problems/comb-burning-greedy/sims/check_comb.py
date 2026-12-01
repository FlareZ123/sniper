"""Exact, dependency-free replay of Agent 24's comb-burning counterexample."""
def dist(a,b):
    i,d=a; j,e=b
    return abs(d-e) if i==j else d+e+abs(i-j)

def greedy(n,T,S):
    c=[T-abs(i-S) for i in range(1,n+1)]
    for r in range(T-2,-1,-1):
        i=min(range(n),key=c.__getitem__)
        c[i]+=2*r+1
    return c

def witness(T):
    assert T>=9 and (T-9)%8==0
    m=(T*T+2*T-3)//4
    prefix=[T-abs(i-2) for i in range(1,5)]
    owners={15:2,13:4,11:1,9:3,7:3,5:1,3:4,1:4}
    for w in range(2*T-3,15,-16):
        for j in range(4):
            owners[w-2*j]=j+1
            owners[w-2*(7-j)]=j+1
    centers=[(2,0)]
    for w in range(2*T-3,0,-2):
        i=owners[w]
        centers.append((i,prefix[i-1]+(w-1)//2))
        prefix[i-1]+=w
    assert prefix==[m]*4
    return m,centers

def check(T):
    m,centers=witness(T)
    assert len(centers)==T
    assert 4*m>T*T
    for i,c in enumerate(centers):
        assert all(dist(c,centers[j])>=i-j for j in range(i))
    for tooth in range(1,5):
        for d in range(m):
            assert sum(dist((tooth,d),c)<=T-1-i for i,c in enumerate(centers))==1

assert [greedy(4,9,s) for s in range(1,5)]==[
    [25,24,23,22],[24,25,24,23],[23,24,25,24],[22,23,24,25]]
assert min(greedy(4,10,1))==28
for k in range(101):
    T=9+8*k; m=(T*T+2*T-3)//4
    assert 4*m>T*T
    assert [min(greedy(4,T,s)) for s in range(1,5)]==[m-2,m-1,m-1,m-2]
    assert min(greedy(4,T+1,1))>=m
    witness(T)
for k in range(5):
    check(9+8*k)
print("PASS: 101 exact family capacity checks; five complete graph-distance covers")
