from functools import lru_cache
from fractions import Fraction as Q
from itertools import combinations
from math import comb, factorial, prod


def fall(x, k):
    return prod(x-i for i in range(k))


def rise(x, k):
    return prod(x+i for i in range(k))


def pairs(s):
    return 0 if s % 2 else prod(range(1, s, 2))


@lru_cache(None)
def connected(a,b,c):
    counts=(a,b,c); n=sum(counts); s=a+2*b+3*c
    if not n or s%2: return 0
    d=next(i for i,v in enumerate(counts) if v)
    rest=list(counts); rest[d]-=1
    ans=pairs(s)
    for i in range(rest[0]+1):
        for j in range(rest[1]+1):
            for k in range(rest[2]+1):
                v=[i,j,k]; w=prod(comb(rest[t],v[t]) for t in range(3)); v[d]+=1
                if sum(v)==n: continue
                ans-=w*connected(*v)*pairs(s-v[0]-2*v[1]-3*v[2])
    return ans


def count(m,K,j=0):
    B=m+K; total=0
    for a in range(K//2+1):
        b=K-2*a; c=B-a-b
        total+=comb(B,a)*comb(B-a,b)*3**(a+b)*connected(a,b,c)*fall(a,j)
    return total


def formula(m,K,j=0):
    if K<2*j: return 0
    B=m+K; a=Q(3*m,4)
    return comb(B,m)*connected(0,0,m)*12**K*rise(a,K)*Q(fall(K,2*j),4**j)/rise(a+K-j,j)


def polynomial_mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out


def kernel_multigraphs(m):
    deg=[3]*m; edges=[]
    def rec(i):
        if i==m:
            yield tuple(edges); return
        def choose(j,left):
            if j==m:
                if left==0: yield from rec(i+1)
                return
            if j==i:
                for l in range(left//2+1):
                    if l: edges.append((i,i,l))
                    yield from choose(j+1,left-2*l)
                    if l: edges.pop()
            else:
                for k in range(min(left,deg[j])+1):
                    deg[j]-=k
                    if k: edges.append((i,j,k))
                    yield from choose(j+1,left-k)
                    if k: edges.pop()
                    deg[j]+=k
        yield from choose(i,deg[i])
    yield from rec(0)


def is_connected(m,edges,removed=frozenset()):
    remaining=set(range(m))-set(removed)
    if not remaining: return False
    seen={next(iter(remaining))}
    while True:
        t=seen|{b for a,b,k in edges if a in seen and b in remaining}|{a for a,b,k in edges if b in seen and a in remaining}
        if t==seen: return t==remaining
        seen=t


def kernel_good(m,edges):
    if m%4!=2: return False
    for J0 in combinations(range(m),(m+2)//4):
        J=set(J0)
        if any(a in J and b in J for a,b,k in edges): continue
        if sum(k for a,b,k in edges if a not in J and b not in J)!=m-len(J)-1: continue
        if is_connected(m,edges,J): return True
    return False


def kernel_data(m):
    total=good=0; poly=[0]
    for es in kernel_multigraphs(m):
        if not is_connected(m,es): continue
        w=6**m//prod(factorial(k)*(2**k if a==b else 1) for a,b,k in es)
        total+=w; good+=w*kernel_good(m,es)
        p=[1]
        for a,b,k in es:
            f=[1,-2,1] if a==b else ([1,0,-1] if k==2 else ([1,0,-3,2] if k==3 else [1]))
            p=polynomial_mul(p,f)
        poly += [0]*max(0,len(p)-len(poly))
        for i,v in enumerate(p): poly[i]+=w*v
    assert total==connected(0,0,m),(m,total,connected(0,0,m))
    return total,good,poly


def simple_count(B,m):
    K=B-m; E=(3*B-K)//2; deg=[0]*B; edges=[]; ans=0
    def rec(i,left):
        nonlocal ans
        if left==0:
            if min(deg)>0 and is_connected(B,edges): ans+=prod(fall(3,d) for d in deg)
            return
        if i>=B-1 or sum(3-d for d in deg[i:])<2*left: return
        avail=[v for v in range(i+1,B) if deg[v]<3]
        for k in range(min(3-deg[i],len(avail),left)+1):
            if deg[i]+k==0: continue
            for ns in combinations(avail,k):
                deg[i]+=k
                for v in ns: deg[v]+=1; edges.append((i,v,1))
                rec(i+1,left-k)
                for v in ns: deg[v]-=1; edges.pop()
                deg[i]-=k
    rec(0,E)
    return ans


def integral_power(a,b,h,k):
    return sum(Q(comb(k,j),j+1)*a**(k-j)*b**j*h**(j+1) for j in range(k+1))


def coefficient(k):
    return Q((-1)**(k+1),k)*(integral_power(0,-1,2,k)-integral_power(0,Q(-1,3),2,k)+integral_power(-6,1,4,k)-integral_power(-6,Q(4,3),4,k))


if __name__=='__main__':
    checked=0
    for m in (2,4,6,8):
        for K in range(9):
            for j in range(4):
                assert count(m,K,j)==formula(m,K,j),(m,K,j,count(m,K,j),formula(m,K,j))
                checked+=1
    print('connected counts and leaf factorial moments:',checked)
    for m in (2,4,6):
        total,good,p=kernel_data(m)
        print('kernel',m,'connected',total,'coherent',good,'simplicity polynomial',p)
        for B in range(m,8):
            K=B-m
            expected=comb(B,m)*12**K*sum(v*rise(Q(3*m,4)-Q(i,2),K) for i,v in enumerate(p))
            assert simple_count(B,m)==expected,(B,m,simple_count(B,m),expected)
    cs=[coefficient(k) for k in range(1,7)]
    assert cs==list(map(Q,[-4,'-80/9','-728/27','-2624/27','-472384/1215','-1214720/729']))
    print('log coefficients:',', '.join(map(str,cs)))
    print('PASS')
