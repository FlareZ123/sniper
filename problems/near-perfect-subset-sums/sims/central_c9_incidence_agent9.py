"""Check the finite orbit count and two whole-fibre collisions from C++ stdout."""
from math import comb
import sys
P=[(7,2),(11,1),(17,1),(19,1),(37,1),(41,1),(43,1),(47,1),(53,1),(59,1),(61,1)]
N=comb(64,32)
assert N==2*9*49*11*17*19*37*41*43*47*53*59*61

def canon(b):
    out=[]
    for u in (1,2,4,5,7,8):
        c=tuple(b[(u*i)%9] for i in range(9))
        out.extend((c,tuple((8 if i==0 else 7)-v for i,v in enumerate(c))))
    return min(out)

def matrix(b):
    n=[0]*18
    for x in range(9):
        n[x+9*(x%2)]=(8 if x==0 else 7)-b[x]
        n[x+9*(1-x%2)]=b[x]
    labels=[i for i in range(18) if n[i]]
    dp=[[0]*18 for _ in range(33)];dp[0][0]=1
    j=0
    for x in labels:
        for _ in range(n[x]):
            j+=1
            for s in range(min(j,32),0,-1):
                for y in range(18):dp[s][y]+=dp[s-1][(y-x)%18]
    assert len(set(dp[32]))==1 and sum(dp[32])==N
    D=[]
    for x in labels:
        prev=[1]+[0]*17
        for s in range(1,32):prev=[dp[s][y]-prev[(y-x)%18] for y in range(18)]
        D.append([prev[(y-x)%18] for y in range(18)])
    return [n[i] for i in labels],labels,list(map(list,zip(*D)))

def in_span(A,v,p,e):
    q=p**e;m=len(v);a=[[z%q for z in r] for r in A];v=[x%q for x in v];k=0
    for j in range(m):
        i=next((i for i in range(k,len(a)) if a[i][j]%p),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i]
        inv=pow(a[k][j],-1,q);a[k]=[(z*inv)%q for z in a[k]]
        c=v[j];v=[(x-c*y)%q for x,y in zip(v,a[k])]
        for i in range(k+1,len(a)):
            c=a[i][j];a[i]=[(x-c*y)%q for x,y in zip(a[i],a[k])]
        k+=1
    if e==1:return not any(v)
    assert all(x%p==0 for r in a[k:] for x in r)
    if any(x%p for x in v):return False
    return in_span([[x//p for x in r] for r in a[k:]], [x//p for x in v],p,e-1)

def check(b,plus,minus):
    n,lab,D=matrix(b)
    assert set(plus).isdisjoint(minus) and set(plus+minus)<=set(lab)
    v=[(i in plus)-(i in minus) for i in lab]
    assert sum(k for k,i in zip(n,lab) if i in plus)==sum(k for k,i in zip(n,lab) if i in minus)==14
    assert sum(x*k*i for x,k,i in zip(v,n,lab))%18==0
    assert all(in_span(D,v,p,e) for p,e in P)

if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in sys.stdin if l.strip()]
    assert len(rows)==len(set(rows))==88
    orbits=sorted(set(map(canon,rows)));assert len(orbits)==16
    witnesses={
      (2,0,0,1,0,0,2,0,0):((8,16),(2,4)),
      (2,7,7,1,7,7,2,7,7):((7,17),(1,5)),
    }
    for b,(u,v) in witnesses.items():assert b in orbits;check(b,u,v)
    print('88 profiles; 16 orbits; 2 whole-fibre collisions PASS; residual representatives:')
    for b in orbits:
        if b not in witnesses:print(*b)
