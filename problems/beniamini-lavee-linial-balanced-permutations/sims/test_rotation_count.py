from itertools import permutations, combinations
from math import comb
from collections import Counter

def profile(p,k):
    out=Counter()
    for inds in combinations(range(len(p)),k):
        vals=[p[i] for i in inds]; rank={x:j for j,x in enumerate(sorted(vals))}
        out[tuple(rank[x] for x in vals)] += 1
    return out

def stats(p):
    q=profile(p,3)
    return sum(a<b for a,b in combinations(p,2)), q[(0,1,2)]+q[(2,1,0)]

def outer(p,e):
    m=len(p); n=4*m+e
    pts=[]
    for i,j in enumerate(p):
        x,y=m+i,j
        for _ in range(4):
            pts.append((x if x<2*m else x+e,y if y<2*m else y+e))
            x,y=y,4*m-1-x
    if e:pts.append((2*m,2*m))
    assert sorted(x for x,y in pts)==list(range(n));assert sorted(y for x,y in pts)==list(range(n))
    return tuple(y for x,y in sorted(pts))

if __name__=='__main__':
    rows=0
    for m in range(1,7):
        for p in permutations(range(m)):
            a,M=stats(p)
            D=comb(m,2)-a
            for e in [0,1]:
                q=profile(outer(p,e),3)
                assert q[(0,1,2)]==2*M+4*m*a+2*m*D+e*(m*m+2*a)
                assert q[(0,2,1)]==comb(m,3)-M+m**3+m*a+2*m*D+e*(m*m+D)
                pred=3*M+3*(m+e)*a-comb(m,3)-m**3-e*comb(m,2)
                assert q[(0,1,2)]-q[(0,2,1)]==pred,(p,e,pred,q)
                assert q[(0,1,2)]==q[(2,1,0)]
                assert len({q[t] for t in [(0,2,1),(1,0,2),(1,2,0),(2,0,1)]})==1
                rows+=1
    print('outer profiles checked',rows)
    rows=0
    for m in range(2,8):
        for p in permutations(range(m)):
            a,M=stats(p)
            for i in range(m-1):
                if p[i]<p[i+1]:continue
                q=list(p);q[i],q[i+1]=q[i+1],q[i]
                b,N=stats(q)
                for e in [0,1]:
                    d=(m+e)*(b-a)+(N-M)
                    assert 2+e<=d<=2*m+e-2
                    rows+=1
    print('adjacent step checks',rows)
    for m in range(1,100):
        for e in [0,1]:
            admiss=(4*m+e)%36 in [0,1,9,20,28,29]
            assert admiss==((comb(m,3)+m**3+e*comb(m,2))%3==0)
    print('integrality check passed')
