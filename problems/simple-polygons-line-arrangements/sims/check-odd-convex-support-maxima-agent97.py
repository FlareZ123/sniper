"""Regular odd circle-tangent arrangement; exact three-omission construction."""
from itertools import combinations

def check(n):
    assert n>=3 and n%2==1
    m=n//2
    omit=set(combinations((0,1,m),2)) if n>=7 else set()
    rows=[[(i+d)%n for d in list(range(-m,0))+list(range(1,m+1))]
          for i in range(n)]
    adj={}; activity={}
    for i,row in enumerate(rows):
        v=[]
        for j in row:
            k=tuple(sorted((i,j)))
            if k in omit:
                activity[i,j]=len(v)%2
            else:
                v.append(k)
        assert len(v)%2==0
        for a,b in zip(v[::2],v[1::2]):
            adj.setdefault(a,[]).append(b)
            adj.setdefault(b,[]).append(a)
    for i,j in omit: assert not(activity[i,j] and activity[j,i])
    assert len(adj)==n*(n-1)//2-len(omit)
    assert all(len(v)==2 for v in adj.values())
    start=next(iter(adj)); stack=[start]; seen={start}
    while stack:
        for v in adj[stack.pop()]:
            if v not in seen:seen.add(v);stack.append(v)
    assert len(seen)==len(adj)
    return len(seen)

if __name__=="__main__":
    for n in range(3,202,2):check(n)
    print("PASS regular odd orders 3 through 201")
