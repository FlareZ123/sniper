"""Exact rational checks for the small-weight extremal reduction."""
from fractions import Fraction as F
import sys

def threshold_degree_squares(N):
    q = [[], [0]]
    for n in range(2, N+1):
        m = n*(n-1)//2
        arr = [-1]*(m+1)
        for e,v in enumerate(q[-1]):
            if v < 0:
                continue
            arr[e] = max(arr[e], v)
            j = e+n-1
            arr[j] = max(arr[j], v+4*e+n*(n-1))
        assert min(arr) >= 0
        q.append(arr)
    return q

def clique(n,k):
    x=F(k*(k-1),n)
    return abs(x-F(n-1,2)), F(k*(k-1)*(n-k)*(n-k+1),n*n)

def loss(A,B):
    u,d=A; v,e=B
    return d+e+(u-v)**2/2

def cubic(P,A,B,C,D):
    u=F(A*P-B,2*P)
    v=(2*A*u+C-3*u*u)/(2*P)
    return (-(6*u-2*A)*P*v-u**3+A*u*u+C*u-D)/(2*P)

def main(N):
    qs=threshold_degree_squares(N)
    stats={}
    for n in range(1,N+1):
        stats[n]=[]
        for e,Q in enumerate(qs[n]):
            x=F(2*e,n)
            u=abs(x-F(n-1,2))
            h=F(Q,n)-x*x
            d=F((n-1)**2,4)-2*h-u*u
            stats[n].append((u,d))
    pairs=0
    for a in range(1,N+1):
        for b in range(a,N+1):
            # exact integer scaling avoids rational overhead in the DP comparison
            scale=8*a*a*b*b
            def values(n,other):
                den=2*n
                # u = U/den; D = Dnum/n^2 times 1/4
                return [(int(u*2*n), int(d*4*n*n)) for u,d in stats[n]]
            aa,bb=values(a,b),values(b,a)
            got=min(2*b*b*d+2*a*a*e+(b*u-a*v)**2
                    for u,d in aa for v,e in bb)
            candidates=[(loss(clique(a,k),clique(b,l)),k,l)
                        for k in range(1,a+1) for l in range(1,b+1)]
            ans=min(x[0] for x in candidates)
            assert F(got,scale)==ans,(a,b,got,ans)
            d=b-a
            ce=F(d*d,8)
            bad=(d>=4 or (a,b) in {(1,4),(2,5)})
            assert (ans<ce)==bad
            if (a,b) in {(1,3),(1,4),(2,5),(3,6)}:
                print(a,b,ans,[(k,l) for z,k,l in candidates if z==ans])
            pairs+=1
    assert cubic(3,1,1,0,0)+cubic(3,0,-4,2,0)==F(-1,27)
    assert cubic(18,4,12,0,0)+cubic(18,2,-30,5,10)==F(-5,27)
    print("PASS",pairs,"exact DP versus clique-pair minima, two cubic ties")

if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 20)
