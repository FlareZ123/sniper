"""Regression for profile-based heavy-port replacement on fragile cycle shores."""
from itertools import combinations
from random import Random
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
spec=spec_from_file_location("heavy",Path(__file__).with_name("heavy-port-check-agent43.py"))
heavy=module_from_spec(spec)
spec.loader.exec_module(heavy)
threshold=heavy.threshold

def components(n, edges, deleted):
    left=set(range(n))-set(deleted)
    adj=[set() for _ in range(n)]
    for u,v,w in edges:
        adj[u].add(v); adj[v].add(u)
    while left:
        stack=[left.pop()]; c=set(stack)
        while stack:
            u=stack.pop()
            new=adj[u]&left
            left-=new; c|=new; stack.extend(new)
        yield c

def check_profile(n, edges, W, groups, k):
    p=len(groups)
    for h in range(p):
        for H in combinations(range(n),h):
            assert any(c & W and sum(bool(c & g) for g in groups)>=p-h for c in components(n,edges,H))
    for mask in range(1,(1<<n)-1):
        S={i for i in range(n) if mask>>i&1}
        cut=sum(w for u,v,w in edges if (u in S)!=(v in S))
        if S&W and W-S:
            assert cut>=k

def main():
    rng=Random(43154)
    total=yes=gain=0
    for k in (4,5,6):
        r=(k+1)//2
        for _ in range(40):
            a=rng.randint(3,k+1)
            A=[(i,i+1,rng.randint(1,2)) for i in range(a-1)]
            A += [(i,j,rng.randint(1,3)) for i in range(a) for j in range(i+2,a) if rng.random()<.3]
            B=[(i,(i+1)%4,r) for i in range(4)]
            if rng.random()<.5: B.append((rng.randrange(4),4,1))
            nB=1+max(max(u,v) for u,v,_ in B)
            ds=[1,1,1]
            for j in range(rng.randrange(k-3)):
                ds[rng.randrange(3)]+=1
            groups=[{i} for i in range(3)]
            W={0,1,2}
            check_profile(nB,B,W,groups,k)
            old=A+[(a+u,a+v,w) for u,v,w in B]+[(i,a+i,ds[i]) for i in range(3)]
            new=A+[(a+i,a+j,k) for i in range(3) for j in range(i+1,3)]+[(i,a+i,ds[i]) for i in range(3)]
            ans=threshold(a+nB,old,k,(1<<a)-1)
            assert ans==threshold(a+3,new,k,(1<<a)-1)==threshold(a+3,new,k)
            total+=1; yes+=ans; gain+=ans and not threshold(a,A,k)
    print(total,yes,total-yes,gain)
if __name__=='__main__': main()
