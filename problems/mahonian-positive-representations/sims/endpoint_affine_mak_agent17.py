from itertools import permutations
from collections import defaultdict
from functools import lru_cache

def mak(p):
    return sum(1+sum(x<p[i] for x in p[i+2:])+sum(x<p[i+1] for x in p[:i])
               for i in range(len(p)-1) if p[i]>p[i+1])

D={}
for n in (4,5):
    groups=[defaultdict(list),defaultdict(list)]
    for p in permutations(range(n)):
        a,b=p[0],p[-1]
        groups[int(a>b)][min(a,b),abs(a-b)-1].append(mak(p))
    D[n]=groups

def invhist(n):
    h=[1]
    for k in range(1,n+1):
        g=[0]*(len(h)+k-1)
        for i,t in enumerate(h):
            for j in range(k):g[i+j]+=t
        h=g
    return tuple(h)

def ranges(vals,N):return range(-min(vals),N-max(vals)+1)

def hist(g,n,params):
    c,a,b=params
    H=[0]*(n*(n-1)//2+1)
    for (u,v),vals in g.items():
        s=c+a*u+b*v
        for x in vals:
            if x+s<0 or x+s>=len(H):return None
            H[x+s]+=1
    return tuple(H)

def s4(g):
    N=6; groups=defaultdict(list);count=0
    for c in ranges(g[0,0],N):
        for x in ranges(g[1,0],N):
            for y in ranges(g[0,1],N):
                p=(c,x-c,y-c);h=hist(g,4,p)
                if h is not None:
                    count+=1
                    if all(x<=y for x,y in zip(h,invhist(4))):groups[h].append(p)
    return count,groups

C0,G0=s4(D[4][0]);C1,G1=s4(D[4][1])
assert (C0,C1)==(30,30)
assert sum(map(len,G0.values()))==sum(map(len,G1.values()))==15
h4=invhist(4)
pairs=[(p,q) for h,ps in G0.items() for p in ps
       for q in G1.get(tuple(a-b for a,b in zip(h4,h)),[])]
assert set(pairs)=={((0,0,0),(0,0,0)),((0,0,2),(0,0,-2)),((0,1,0),(0,-1,0))}

@lru_cache(None)
def extends(p,g):
    c,a,b=p;N=10; groups=D[5][g]
    lo=max(-min(vals)-c-a*u-b*v for (u,v),vals in groups.items())
    hi=min(N-max(vals)-c-a*u-b*v for (u,v),vals in groups.items())
    out=[]
    for d in range(lo,hi+1):
        h=hist(groups,5,(c+d,a,b))
        if h and all(x<=y for x,y in zip(h,invhist(5))):out.append((d,h))
    return out

h5=invhist(5);full=[]
for p,q in pairs:
    for d,h in extends(p,0):
        for e,j in extends(q,1):
            if tuple(x+y for x,y in zip(h,j))==h5:full.append((p+(d,),q+(e,)))
assert full==[((0,0,0,0),(0,0,0,0))]
print("PASS: 30/30 range-valid, 15/15 dominated, 3 S4 pairs, 1 S5 survivor")
