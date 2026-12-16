"""Independent exact regression for rank-two polynomial formula, Agent48."""
from itertools import product

def rank_mod(a,q,m,n):
    a=[list(a[i*n:(i+1)*n]) for i in range(m)]
    r=0
    for j in range(n):
        i=next((i for i in range(r,m) if a[i][j]),None)
        if i is None: continue
        a[i],a[r]=a[r],a[i]
        v=pow(a[r][j],-1,q)
        a[r]=[(v*x)%q for x in a[r]]
        for i in range(r+1,m):
            v=a[i][j]
            a[i]=[(x-v*y)%q for x,y in zip(a[i],a[r])]
        r+=1
    return r

def sum_formula(B,q,m,n):
    t=q+1; x=q-1; ans=0
    def num(d): return sum(t**i for i in range(d))
    for rb in range(1<<m):
        R=[i for i in range(m) if rb>>i&1]
        r=len(R)
        if r<2: continue
        for cb in range(1<<n):
            C=[j for j in range(n) if cb>>j&1]
            c=len(C)
            if c<2: continue
            adj=[[] for _ in range(r+c)]
            for i,ri in enumerate(R):
                for j,cj in enumerate(C):
                    if not(B>>(ri*n+cj)&1):
                        adj[i].append(r+j); adj[r+j].append(i)
            a=sum(not adj[i] for i in range(r))
            b=sum(not adj[j] for j in range(r,r+c))
            seen=set(); h=0
            for i in range(r+c):
                if i in seen or not adj[i]: continue
                h+=1; seen.add(i); stack=[i]
                while stack:
                    j=stack.pop()
                    for k in adj[j]:
                        if k not in seen: seen.add(k); stack.append(k)
            v=(t*q*num(r-1)*num(c-1) if h==0 else
                t**(a+b)*num(h-1)+q*num(a)*num(b))
            ans+=x**(r+c-4)*v
    return ans*x*x

def census(q,m,n):
    N=m*n; cnt=[0]*(1<<N)
    for a in product(range(q),repeat=N):
        if rank_mod(a,q,m,n)==2:
            mask=sum(1<<j for j,v in enumerate(a) if v)
            cnt[mask]+=1
    for j in range(N):
        for B in range(1<<N):
            if B>>j&1: cnt[B]+=cnt[B^(1<<j)]
    for B,actual in enumerate(cnt):
        predicted=sum_formula(B,q,m,n)
        assert predicted==actual,(q,m,n,B,predicted,actual)
    return len(cnt)

if __name__=='__main__':
    total=0
    for q in (2,3,5):
        for m,n in ((2,2),(2,3),(3,2),(3,3)):
            if q==5 and m*n>6: continue
            k=census(q,m,n); total+=k
            print(f'PASS q={q} {m}x{n}: {k} boards')
    print(f'PASS {total} board/field pairs')
