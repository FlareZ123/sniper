"""Integer geometry and parity-chain sanity checks (not a proof dependency)."""
from itertools import product
from random import Random

def canonical(d):
    return [(i,a,b) for i in range(d+1)
            for a in range(1<<(d-i)) for b in range(1<<i)]

def rect(d,r):
    i,a,b=r
    return (a<<i,(a+1)<<i,b<<(d-i),(b+1)<<(d-i))

def contains2(box,p):
    x,X,y,Y=box
    a,b=p
    return 2*x<a<2*X and 2*y<b<2*Y

def chains(d,S,allR):
    S=set(S)
    T={r for r in allR if ((r[1]+r[2])%2 ==
        int((r[0],r[1]//2*2,r[2]//2*2) in S))}
    paths=[]
    for r in sorted(T):
        if r[0]: continue
        path=[r]
        for i in range(d):
            _,a,b=path[-1]
            nxt=[(i+1,a//2,2*b+e) for e in (0,1)
                 if (i+1,a//2,2*b+e) in T]
            assert len(nxt)==1
            path+=nxt
        paths.append(path)
    assert len(paths)==1<<(d-1)
    assert len({r for path in paths for r in path})==len(T)==len(paths)*(d+1)
    assert S.isdisjoint(T)
    for path in paths:
        x=path[0][1]
        y=path[-1][2]
        p=(2*x+1,2*y+1)
        assert all(contains2(rect(d,r),p) for r in path)
        assert all(not contains2(rect(d,r),p) for r in S)
    return paths

def intersects(A,B):
    return max(A[0],B[0])<=min(A[1],B[1]) and max(A[2],B[2])<=min(A[3],B[3])

def run():
    rng=Random(471130)
    for d in range(1,7):
        R=canonical(d)
        F=[r for r in R if r[1]%2==r[2]%2==0]
        q=1<<(d-1)
        assert 2*len(F)==(d+3)*q
        for _ in range(40):
            S=[r for r in F if rng.randrange(2)]
            paths=chains(d,S,R)
            assert set(F)-set(S) <= {r for p in paths for r in p}
        # Verify integer-coordinate intersections after scaling by eight.
        # Shrunk ground rectangles: inward one unit; target half-sides 1 and 2.
        if d<=5:
            boxes=[rect(d,r) for r in F]
            shr=[(8*x+1,8*X-1,8*y+1,8*Y-1) for x,X,y,Y in boxes]
            for A,B,C,D in ((A,B,shr[i],shr[j]) for i,A in enumerate(boxes)
                            for j,B in enumerate(boxes)):
                assert intersects(C,D)==(max(A[0],B[0])<min(A[1],B[1]) and
                                         max(A[2],B[2])<min(A[3],B[3]))
            t=(d+3)//4
            P=[]
            for x,y in product(range(1<<d),repeat=2):
                p=(2*x+1,2*y+1)
                Fp=[i for i,B in enumerate(boxes) if contains2(B,p)]
                if len(Fp)<max(1,t):continue
                P.append(p)
                for h in (1,2):
                    T=(4*p[0]-h,4*p[0]+h,4*p[1]-h,4*p[1]+h)
                    assert [i for i,B in enumerate(shr) if intersects(T,B)]==Fp
            print(d,len(F),len(P))
    print("All parity-chain and geometric sanity checks passed.")

if __name__=="__main__":run()
