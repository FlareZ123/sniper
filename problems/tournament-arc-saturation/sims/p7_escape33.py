from itertools import combinations

def check(n,mask):
    adj=[0]*n
    for i,(a,b) in enumerate(combinations(range(n),2)):
        if mask>>i&1: adj[a]|=1<<b
        else: adj[b]|=1<<a
    full=(1<<n)-1
    for c in range(n):
        X=[a for a in range(n) if adj[c]>>a&1]
        Y=full^(adj[c]|1<<c)
        for a,b in combinations(X,2):
            if (adj[a]&adj[b]&Y).bit_count()>=2: return False
    return True

n=7
pairs=list(combinations(range(n),2))
P=sum(1<<i for i,(a,b) in enumerate(pairs) if (b-a)%n in {1,2,4})
assert check(n,P)
for d,expected in [(1,0),(2,0),(3,28)]:
    safe=0
    for I in combinations(range(len(pairs)),d):
        safe+=check(n,P^sum(1<<i for i in I))
    assert safe==expected,(d,safe)
    print(d,safe)
assert check(n,P^sum(1<<pairs.index((0,j)) for j in (1,2,4)))
print("All 21+210+1330 distinct patches checked; radius=3.")
