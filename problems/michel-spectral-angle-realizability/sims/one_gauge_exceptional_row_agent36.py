"""Exact polynomial decision if all but one row can be made real by phase gauge.
Bit masks encode incoming neighbours. q is the order of theta modulo pi.
None means gauge condition fails for every candidate row, not infeasibility.
"""
from collections import defaultdict
from itertools import combinations

def gauge(rows,q,r):
    n=len(rows); adj=[[] for _ in rows]
    for i,row in enumerate(rows):
        if i==r: continue
        for j in range(n):
            if row>>j&1:
                adj[i].append((j,1)); adj[j].append((i,-1))
    p=[None]*n
    for i in range(n):
        if p[i] is not None: continue
        p[i]=0; todo=[i]
        while todo:
            v=todo.pop()
            for w,d in adj[v]:
                z=(p[v]+d)%q
                if p[w] is None: p[w]=z; todo.append(w)
                elif p[w]!=z: return None
    return p

def left_stop(rows,r):
    n=len(rows); s=((1<<n)-1)^(1<<r)
    cols=[sum(1<<i for i in range(n) if i!=r and(i==j or rows[i]>>j&1)) for j in range(n)]
    while True:
        old=s
        for c in cols:
            z=c&s
            if z and z&(z-1)==0: s^=z
        if old==s: return s

def peel(rows,r,allowed):
    s=allowed
    while True:
        old=s
        for i,row in enumerate(rows):
            if i==r: continue
            z=row&s
            if s>>i&1:
                if not z: s^=1<<i
            elif z and z&(z-1)==0: s^=z
        if old==s: return s

def decision_row(rows,q,r,p=None):
    n=len(rows); full=(1<<n)-1
    if p is None: p=gauge(rows,q,r)
    if p is None: return None
    if left_stop(rows,r): return True
    groups=defaultdict(int)
    for j in range(n):
        if rows[r]>>j&1: groups[(p[j]-p[r]-1)%q]|=1<<j
    gs=list(groups.items()); N=rows[r]
    for active in (False,True):
        init=full if active else full^(1<<r)
        def get(allowed):
            s=peel(rows,r,init&allowed)
            return s if s and bool(s>>r&1)==active else 0
        if not active and get(full^N): return True
        for l,g in gs:
            if active and l: continue
            s=get((full^N)|g)
            if s and (s&g).bit_count()>=(1 if active else 2): return True
        for (l,g),(k,h) in combinations(gs,2):
            cg=2 if not active or k==0 else 1
            ch=2 if not active or l==0 else 1
            s=get((full^N)|g|h)
            if s and (s&g).bit_count()>=cg and(s&h).bit_count()>=ch: return True
        s=get(full)
        if s and sum(bool(s&g) for _,g in gs)>=3: return True
    return False

def decision(rows,q):
    for r in range(len(rows)):
        p=gauge(rows,q,r)
        if p is not None: return decision_row(rows,q,r,p)
    return None

def transpose(rows):
    return [sum(1<<i for i,row in enumerate(rows) if row>>j&1) for j in range(len(rows))]

def closure(rows,S,q=2):
    """Independent fixed-support phase-closure reference, not the new algorithm."""
    n=len(rows); inds=[i for i in range(n) if S>>i&1]
    groups=list(range(n)); pots=[0]*n
    inputs=[[j for j in inds if row>>j&1] for row in rows]
    for i,I in enumerate(inputs):
        if ((S>>i&1) and not I) or (not(S>>i&1) and len(I)==1): return False
    def merge(i,j,off):
        a,b=groups[i],groups[j]; d=(pots[i]+off-pots[j])%q
        if a==b: return 0 if d==0 else -1
        for k in inds:
            if groups[k]==b: groups[k]=a; pots[k]=(pots[k]+d)%q
        return 1
    while True:
        changed=False
        for i,I in enumerate(inputs):
            if not I: continue
            d=defaultdict(list)
            for j in I: d[(groups[j],pots[j])].append(j)
            eq=None; active=S>>i&1
            if len(d)==1 and active: eq=(i,I[0],1)
            elif len(d)==2:
                (ka,a),(kb,b)=d.items(); target=(groups[i],(pots[i]+1)%q)
                if (len(a)==1 and(not active or target==kb))or(len(b)==1 and(not active or target==ka)): eq=(a[0],b[0],0)
            if eq:
                z=merge(*eq)
                if z<0: return False
                if z>0: changed=True
        if not changed: return True

if __name__=='__main__':
    import itertools,random,time
    rng=random.Random(236)
    total=0
    for n in range(2,8):
        tested=yes=no=0; st=time.time()
        if n<=4:
            unseen=set(range(1<<(n*n))); perms=list(itertools.permutations(range(n)))
            def patterns():
                while unseen:
                    mask=min(unseen); rows=[(mask>>(i*n))&((1<<n)-1) for i in range(n)]
                    for p in perms: unseen.discard(sum(1<<(p[i]*n+p[j]) for i in range(n) for j in range(n) if rows[i]>>j&1))
                    yield rows
        else:
            def patterns():
                for _ in range(3000):
                    q=rng.randrange(2,min(n+2,6)); r=rng.randrange(n); p=[rng.randrange(q) for _ in range(n)]; rho=rng.uniform(.2,.8)
                    yield [sum(1<<j for j in range(n) if(i==r or(p[j]-p[i])%q==1) and rng.random()<rho) for i in range(n)]
        for rows in patterns():
            for q in range(2,n+2):
                candidates=[]
                for r in range(n):
                    p=gauge(rows,q,r)
                    if p is not None: candidates.append((r,p))
                if not candidates: continue
                truth=any(closure(rows,s,q) for s in range((1<<n)-1,0,-1))
                for r,p in candidates:
                    a=decision_row(rows,q,r,p)
                    assert a==truth,(n,q,rows,r,p,a,truth)
                    tested+=1; yes+=a; no+=not a
        total+=tested; print('PASS',n,tested,yes,no,round(time.time()-st,3),flush=True)
    print('TOTAL',total)
