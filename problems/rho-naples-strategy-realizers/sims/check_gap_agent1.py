"""Independent exact checks of the adjacent-free-gap recurrence.
Run python3 check_gap_agent1.py. No external dependencies.
"""
from itertools import product
import random


def choose(holes, a, r):
    for x in range(a, max(1,a-r)-1, -1):
        if x in holes:
            return x
    return min((x for x in holes if x>a), default=None)


def trace(a, r, holes=None):
    H=set(range(1,len(a)+1)) if holes is None else set(holes)
    out=[]
    for x,k in zip(a,r):
        p=choose(H,x,k)
        if p is None: return None
        H.remove(p); out.append(p)
    return out


def certificate(a, r, out):
    n=len(a)
    prev=list(range(-1,n+1)); nxt=list(range(1,n+3))
    left=[]; right=[]
    for z in out:
        l,s=prev[z],nxt[z]
        left.append(l); right.append(s)
        nxt[l]=s; prev[s]=l
    t=[0]*(n+2); essential=[False]*n
    snapshots=[None]*(n+1); snapshots[n]=[]
    for i in range(n-1,-1,-1):
        z,l,s=out[i],left[i],right[i]
        b=max(1,a[i]-r[i])
        if r[i]>0 and a[i]-z==r[i]:
            essential[i] = s==n+1 or t[s]>z
        if s==n+1:
            t[z]=max(l+1,b)
        else:
            old=t[s]
            t[z]=max(l+1,min(b,old))
            t[s]=z+1 if old<=z else max(old,a[i]+1)
        H=sorted(out[i:])
        snapshots[i]=[(q,t[q]) for q in H]
    return essential,snapshots


def check(a,r,out,all_gaps):
    # Normalize to the actual successful outcome, independently check each
    # one-coordinate decrement; also verify the entire gap domain.
    c=tuple(max(0,x-z) for x,z in zip(a,out))
    assert trace(a,c)==out
    E,T=certificate(a,c,out)
    dchecks=gchecks=0
    for i,k in enumerate(c):
        if k:
            d=list(c);d[i]-=1
            assert E[i]==(trace(a,d) is None),(a,c,out,i,E)
            dchecks+=1
    if all_gaps:
        for i in range(len(a)):
            H=set(out[i:]); l=0
            for q,t in T[i]:
                assert l<t<=q,(a,c,out,i,q,t)
                for p in range(l+1,q+1):
                    actual=trace(a[i:],c[i:],(H-{q})|{p}) is not None
                    assert actual==(p>=t),(a,c,out,i,q,p,t)
                    gchecks+=1
                l=q
    return dchecks,gchecks


def main():
    w=success=dchecks=gchecks=0
    for n in range(1,6):
        for a in product(range(1,n+1),repeat=n):
            for r in product(*(range(i) for i in range(1,n+1))):
                w+=1;out=trace(a,r)
                if out is None:continue
                success+=1
                d,g=check(a,r,out,True);dchecks+=d;gchecks+=g
        print(n,w,success,dchecks,gchecks,flush=True)
    rng=random.Random(31057)
    for _ in range(10000):
        n=rng.randrange(6,41)
        a=tuple(rng.randrange(1,n+1) for _ in range(n))
        r=tuple(rng.randrange(i) for i in range(1,n+1))
        out=trace(a,r)
        if out is not None:
            d,g=check(a,r,out,False);dchecks+=d;gchecks+=g
    print('PASS',w,success,dchecks,gchecks)

if __name__=='__main__':main()
