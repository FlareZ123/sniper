"""Finite diagnostics for the exact commensurate digit-lane theorem."""
from functools import lru_cache
from itertools import product

def state(n,k,s):
    out=[[] for _ in range(s)]; i=0
    while n:
        n,d=divmod(n,k)
        if d: out[i%s].append(d)
        i+=1
    return tuple(map(tuple,out))

def steps(w,k):
    s=len(w)
    for r,lane in enumerate(w):
        for i in range(len(lane)-1):
            c,d=divmod(lane[i]+lane[i+1],k)
            base=list(w)
            base[r]=lane[:i]+((d,) if d else ())+lane[i+2:]
            if not c: yield tuple(base); continue
            q=(r+1)%s
            spots=[i+(d!=0)] if s==1 else range(len(base[q])+1)
            for j in spots:
                z=base[:]; z[q]=base[q][:j]+(1,)+base[q][j:]; yield tuple(z)

@lru_cache(None)
def closure(w,k):
    ans={w}
    for z in steps(w,k): ans.update(closure(z,k))
    return frozenset(ans)

def moves(n,b,m):
    p=1
    while p<=n:
        q=b
        while p*q<=b*n:
            a,x=divmod(n//p,q)
            if a==0 and x<q//b: break
            yield n+(m-1)*x*p
            if x%m==0: yield n-(m-1)*(x//m)*p
            q*=b
        p*=b

def binary(w,z):
    s=len(w); d=[len(a)-len(b) for a,b in zip(w,z)]
    return any(z) and all((v:=sum(d[(r-j)%s]<<(s-1-j) for j in range(s)))>=0 and v%((1<<s)-1)==0 for r in range(s))

if __name__=='__main__':
    count=0
    for k,s,u in [(2,1,1),(2,2,1),(2,3,2),(2,4,3),(3,1,1),(3,2,1),(3,3,2),(4,1,1),(4,2,1),(5,2,3)]:
        b,m=k**u,k**s
        for n in range(1,1001):
            w=state(n,k,s)
            for y in moves(n,b,m):
                assert state(y,k,s) in closure(w,k),(k,s,u,n,y,w,state(y,k,s))
                count+=1
        closure.cache_clear()
    print('literal-move projections:',count)
    count=0
    for s in range(1,6):
        states=[tuple((1,)*c for c in cs) for cs in product(range(4),repeat=s) if 0<sum(cs)<=7]
        for w in states:
            C=closure(w,2)
            for z in states:
                assert binary(w,z)==(z in C),(w,z)
                count+=1
        closure.cache_clear()
    print('binary formula comparisons:',count)
