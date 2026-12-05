from itertools import combinations
from functools import lru_cache

RULES=('Z','ZD','ZT','TD','ZTD')

def graph(n, edges):
    g=[0]*n
    for a,b in edges:
        g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

def solver(g,r):
    n=len(g); full=(1<<n)-1
    @lru_cache(None)
    def win(white):
        if white==0:return True
        for i,adj in enumerate(g):
            v=1<<i; target=adj&white
            if v&white:
                if 'D' in r and not target and win(white^v):return True
                if 'T' not in r:continue
            elif 'Z' not in r:continue
            if target and target&(target-1)==0 and win(white^target):return True
        return False
    def connected(s):
        if not s:return True
        seen=s&-s; q=seen
        while q:
            x=q&-q;q^=x
            a=g[x.bit_length()-1]&s&~seen
            seen|=a;q|=a
        return seen==s
    def opt(kind,lo=0,hi=None):
        if hi is None:hi=n
        for k in range(lo,hi+1):
            for I in combinations(range(n),k):
                s=sum(1<<v for v in I)
                if kind=='conn' and not connected(s):continue
                if kind=='co' and not connected(full^s):continue
                if kind=='total' and any(not g[v]&s for v in I):continue
                if win(full^s):return k
        return None
    return opt

def append(p,q,edges,r,kind):
    E=list(edges); l=p+q; rr=l+1;n=rr+1
    E.append((l,rr));E.extend((i,rr) for i in range(p));E.extend((i,l) for i in range(p,p+q))
    def arm(h,size,mode):
        nonlocal n
        E.extend((i,i+1) for i in range(n,n+size-1));E.append((h,n))
        if mode=='cycle' or mode=='double-cycle':E.append((n,n+size-1))
        if mode=='double-path':E.append((h,n+size-1))
        if mode=='double-cycle':E.append((h,n+2))
        n+=size
    for h in (l,rr):
        if kind=='seed':
            if r in ('Z','ZT'):
                for _ in range(3):arm(h,1,'path')
            elif r=='ZD':
                for _ in range(2):arm(h,3,'double-path')
                arm(h,2,'path')
            else:
                for _ in range(2):arm(h,4,'double-cycle')
                if r=='ZTD':arm(h,4,'cycle')
            d=6
        elif r in ('Z','ZD'):
            for _ in range(2):arm(h,2,'path')
            d=2
        else:
            arm(h,1,'path')
            if r=='ZTD':arm(h,4,'cycle')
            d=0
    return graph(n,E),d

def main():
    count=0
    for p,q in ((0,0),(0,1),(1,0),(1,1),(1,2),(2,1)):
        U=[(i,p+j) for i in range(p) for j in range(q)]
        for m in range(1<<len(U)):
            E=[e for j,e in enumerate(U) if m>>j&1]
            for r in RULES:
                z=solver(graph(p+q,E),r)('plain')
                g,d=append(p,q,E,r,'seed');opt=solver(g,r)
                for kind in ('conn','total'):
                    assert opt(kind,hi=z+d)==z+d,(p,q,E,r,kind,z,d)
                    count+=1
                g,d=append(p,q,E,r,'co');opt=solver(g,r)
                for kind in ('plain','co'):
                    assert opt(kind,hi=z+d)==z+d,(p,q,E,r,kind,z,d)
                    count+=1
        print('shores',p,q,'cumulative identities',count,flush=True)
    print('PASS',count)
if __name__=='__main__':main()
