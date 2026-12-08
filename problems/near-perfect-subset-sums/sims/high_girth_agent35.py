"""Independent exact regression for parity reversal and high-girth rigidity."""
from itertools import product
import sys


def data(k,h,kap):
    n=k*h
    def at(i,j):
        q,i=divmod(i,k)
        return i*h+(j+q*kap)%h
    a=[at(i+1,j) for i in range(k) for j in range(h)]
    b=[at(i+1,j+1) for i in range(k) for j in range(h)]
    ai=[at(i-1,j) for i in range(k) for j in range(h)]
    bi=[at(i-1,j-1) for i in range(k) for j in range(h)]
    for G in range(1,h+1):
        if (-G*kap)%h<=k*G:
            g=k*G; break
    return n,at,a,b,ai,bi,g


def lap(v,a,b):
    return [2*x-v[a[i]]-v[b[i]] for i,x in enumerate(v)]


def verify_large(N):
    cnt=eq=patterns=0
    for k in range(1,N+1):
        for h in range(1,N//k+1):
            for kap in range(h):
                n,at,a,b,ai,bi,g=data(k,h,kap)
                cnt+=1
                if n!=3*g: continue
                eq+=1
                has_char=h%3==0 and (k+2*kap)%6==0
                # Independent check of the presentation condition.
                if has_char:
                    assert n%6==0
                    m=n//6
                    u=at(2,1)
                    orb=[at(2*j,j) for j in range(m)]
                    assert len(set(orb))==m and at(2*m,m)==0
                    K=orb.index(at(6,0))
                    assert m<=3 or K==3 or (m==4 and K==1)
                    for v0,v1 in [(1,1),(1,0),(0,-1),(-1,-1),(-1,0),(0,1)]:
                        p=[v0,v1,v1-v0,-v0,-v1,v0-v1]
                        f=[p[(i-2*j)%6]+1 for i in range(k) for j in range(h)]
                        assert sorted(set(f))==[0,1,2]
                        assert lap(f,a,b)==[x-1 for x in f]
                        patterns+=1
    return cnt,eq,patterns


def verify_small(N):
    checks=ternary=boundary=0
    for k in range(1,N+1):
        for h in range(1,N//k+1):
            for kap in range(h):
                n,at,a,b,ai,bi,g=data(k,h,kap)
                eq_count=0
                for f in product(range(4),repeat=n):
                    if min(f)!=0: continue
                    checks+=1
                    z=lap(f,a,b)
                    zr=lap(f,ai,bi)
                    assert sum(x*x for x in z)==sum(x*x for x in zr)
                    assert sum(x%2 for x in z)==sum(x%2 for x in zr)
                    if max(map(abs,z))>1: continue
                    ternary+=1
                    assert max(map(abs,zr))<=1
                    for x in range(n):
                        y=b[a[x]]
                        assert f[y]-f[x] in (0,-z[x])
                    M=max(f)
                    if M>=2: assert n>=3*g
                    if M>=3: assert n>=4*g
                    if n==3*g and M>=2:
                        eq_count+=1
                        assert M==2 and z==[x-1 for x in f]
                    if n<4*g and M==2:
                        s=n-3*g
                        assert sum(x!=y-1 for x,y in zip(z,f))<=2*s
                if n==3*g:
                    has_char=h%3==0 and (k+2*kap)%6==0
                    assert eq_count==(6 if has_char else 0)
                    boundary+=eq_count
    return checks,ternary,boundary


if __name__=='__main__':
    print('PASS presentations, equality_girth, six_patterns:',*verify_large(120))
    print('PASS normalized_integer_arrays, ternary_arrays, equality_arrays:',*verify_small(int(sys.argv[1]) if len(sys.argv)>1 else 8))
