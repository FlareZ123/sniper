"""Exact certificates for A41's five near-full exponent-27 rows.
All arithmetic is integral, including the inherited A4 rational Fourier bounds.
Run in the sims directory: python nearfull_exponent27_agent41.py
"""
from math import isqrt, gcd
from itertools import combinations, combinations_with_replacement
from collections import Counter
from functools import lru_cache
from fractions import Fraction as R
from math import factorial

F = lambda m: 1 + (max(0,m)+1)**2//4

def A(M,N,m):
    return isqrt(4*min(N-1,(F(m)-1)//(M//N))-1)-1

def Q(c,C):
    q,s=divmod(max(0,c),max(1,C))
    C=max(1,C)
    return 1+(C-s)*(F(q)-1)+s*(F(q+1)-1)

def lifted(M,m,N,a,b,cap):
    NN=3*N
    while NN<M:
        C=max(1,cap(NN))
        for aa in range(a,A(M,NN,m)+1):
            z=min(M//NN,Q(m-aa-b,C))
            if max(F(a)*(M//N)+(N-F(a))*(NN//N)*z,
                   F(aa)*(M//NN)+(NN-F(aa))*z)<min(F(m),M):
                return False
        NN*=3
    return True

def line_profiles(M,m,dav):
    out=set()
    for a in range(A(M,3,m)+1):
        for z in range((m-a)//3+1):
            for y in range((m-a-3*z)//2+1):
                x=m-a-3*z-2*y
                if y+2*z>dav-a: continue
                opts=[]
                if z: opts.append((2,x+1,y,z-1))
                if a and y: opts.append((2,x,y-1,z))
                if not a and y>=2: opts.append((4,x,y-2,z))
                def excludes(opt):
                    b,i,j,k=opt
                    q=min(M//3,F(i+j+k)+F(j+k)+F(k)-2)
                    if F(a)*(M//3)+(3-F(a))*q<min(F(m),M): return False
                    return lifted(M,m,3,a,b,lambda N:sum(min(N//3,t) for t in (i+j+k,j+k,k)))
                if not any(map(excludes,opts)): out.add((a,x,y,z))
    return out

def partitions(n,cap):
    if n==0: yield (); return
    for k in range(min(n,cap),1,-1):
        for tail in partitions(n-k,k): yield (k,)+tail
    yield (1,)*n

def plane_profiles(M,m):
    N=9; out=[]
    for a in range(A(M,N,m)+1):
        for p in partitions(m-a,4):
            if len(p)>M//N-1 or max(0,a-3)+sum(max(0,x-3) for x in p)>1: continue
            g=max(N-F(a),3)
            acc=0; exclude=False
            for k,n in enumerate(p,1):
                if n<2: break
                acc+=n-1
                if acc<g: continue
                rem=sorted([x-2 for x in p[:k] if x>2]+list(p[k:]),reverse=True)
                q=min(M//N,1+sum(F(sum(x>=i for x in rem))-1 for i in range(1,max(rem,default=0)+1)))
                exclude=F(a)*(M//N)+(N-F(a))*q>=min(F(m),M) and lifted(M,m,N,a,2*k,lambda NN:min(NN//3+1,sum(rem[:NN//N])))
                break
            if not exclude: out.append((a,p))
    return out

# A4's exact rational trigonometric lower bounds and exponential upper bounds,
# reproduced here so the finite certificate is standalone.
S=10**8; V=10**36
@lru_cache(None)
def costs(r,t=0):
    def atan(q,n): return sum((R((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),R(0))
    pi0=R(314159,100000)
    assert 16*atan(5,6)-4*atan(239,3)>pi0
    c=[];B=10**16
    for j in range(r):
        x=pi0*min(j,r-j)/r
        y=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(7)),R(0)); assert 0<y<=1
        z=int(B*(1-y)/(1+y)); power=z; total=0
        for k in range(150):
            total+=power//(2*k+1);power=power*z*z//(B*B)
        c.append(4*total*S//B)
    return tuple(c[j]+(c[t*j%r] if t else 0) for j in range(r))

def exp_upper(n,den=S):
    q=min(n*10000//den,1000000);D=10000*2**16
    z=(V*(2*D*D-2*q*D+q*q)+2*D*D-1)//(2*D*D)
    for _ in range(16):z=(z*z+V-1)//V
    return z

def fourier243():
    rows=plane_profiles(243,30); assert len(rows)==88
    for r in (9,27):
        for t in (0,)+tuple(t for t in range(2,(r+1)//2) if gcd(t,r)==1):
            c=sorted(costs(r,t)[1:]); L=10**30
            if r==27:
                L=min(sum(x*y for x,y in zip(p,c)) for a,p in rows)
            else:
                c=sorted(c*3)
                for a,p in rows:
                    pp=p+(0,)*(26-len(p))
                    for i,j in combinations(range(26),2):
                        if a+pp[i]+pp[j]>A(243,27,30):continue
                        other=(x for k,x in enumerate(pp) if k not in (i,j))
                        L=min(L,sum(x*y for x,y in zip(other,c)))
            assert L>=(34 if t else 9)*S, (r,t,L)
    # For C27 x C9:
    # |G[3]|=9, |G[9]|=81, |G[27]|=243; counts 8,72,162.
    # 12 cyclic order9 orbits and 9 cyclic order27 orbits.
    mass=8*(V//4**14+1)+12*(2*exp_upper(9*S)+4*exp_upper(17*S))+9*(2*exp_upper(9*S)+16*exp_upper(17*S))
    assert mass*240<3*V
    print('all-good 243: 88 plane profiles; Parseval contradiction')

def fourier729():
    # Universal E9<=7, using only E3<=1.
    M,m,N=729,53,9
    for a in range(A(M,N,m)+1):
        g=max(N-F(a),3)
        z=min(M//N,Q(m-a-2*g,4))
        assert F(a)*(M//N)+(N-F(a))*z>=M
        assert lifted(M,m,N,a,2*g,lambda NN:NN//3+1)
        assert max(0,a-1)+g-1<=7
    # At most 7 excess elements above uniform P-coset occupancy.
    mass=0
    for r,count in [(3,8),(9,72),(27,648)]:
        c=M//(r*9); a=A(M,M//r,m)
        n0=min(a,c+7,m); e=7-max(0,n0-c); rem=m-n0; b=min(e,rem)
        q,x=divmod(rem-b,c); s=sorted(costs(r)[1:]); L=b*s[0]+c*sum(s[:q])+(x*s[q] if x else 0)
        mass+=count*exp_upper(L)
    assert mass*728<V
    print('all-good 729: E9<=7; Parseval contradiction')

def endpoint_check():
    # Elements of order 9 in C9 x C3, encoded x+9y.
    E=tuple(x for x in range(1,27) if x%3)
    def add(x,y):return (x%9+y%9)%9+9*((x//9+y//9)%3)
    def neg(x):return (-x%9)+9*((-(x//9))%3)
    @lru_cache(None)
    def zsfree(T):
        sums={0}
        for x in T:
            if neg(x) in sums:return False
            sums|={add(x,y) for y in sums}
        return True
    @lru_cache(None)
    def has(T,s):
        if len(T)==s:return zsfree(T)
        return any(has(T[:i]+T[i+1:],s) for i in range(len(T)) if i==0 or T[i]!=T[i-1])
    for slack,n,expected in [(1,3,672),(2,6,73584),(3,7,279072)]:
        total=0
        for T in combinations_with_replacement(E,n):
            c=Counter(T)
            if max(c.values())>slack:continue
            if sum(min(c[x],c[neg(x)]) for x in E if x<neg(x))>slack//2:continue
            total+=1
            assert has(T,slack+1),(slack,T)
        assert total==expected
        print('endpoint',slack,n,total)
        has.cache_clear();zsfree.cache_clear()

def quotient_search(target):
    # C27 x C3; encode sums as three 27-bit rows.
    mask=(1<<27)-1
    def code(a,b):return a%27+27*(b%3)
    def add(x,y):return code(x%27+y%27,x//27+y//27)
    def idx(a,b):return a%9+9*(b%3)
    subgroups=set()
    for x in range(81):
        xs={code(i*(x%27),i*(x//27)) for i in range(27)}
        for y in range(81):
            ys={code(i*(y%27),i*(y//27)) for i in range(27)}
            h=frozenset(add(i,j) for i in xs for j in ys)
            if 1<len(h)<81:subgroups.add(h)
    assert len(subgroups)==12
    H=sorted(subgroups,key=lambda h:(len(h),tuple(sorted(h))))
    caps=[{3:3,9:8,27:15}[len(h)] for h in H];used=[0]*12
    E=[]
    for b in range(3):
        for a in range(27):
            if a or b:E.append((a,b,min(idx(a,b),idx(-a,-b)),min(code(a,b),code(-a,-b)),tuple(i for i,h in enumerate(H) if code(a,b) in h)))
    E.sort(key=lambda e:(min(e[0],27-e[0]),e[1],e[0]));occ=[0]*27;occq=[0]*81
    def allowed(A,I,j,n):
        a,b,c,d,hs=E[j]
        if occq[d]>=2 or (n>1 and (c==0 or occ[c]>=2)):return False
        if any(used[h]+n>caps[h] for h in hs):return False
        return all(not (A[(-l*b)%3]>>((-l*a)%27)&1) for l in range(1,n)) and not (I[(-n*b)%3]>>((-n*a)%27)&1)
    def rot(x,a):return ((x<<a)|(x>>(27-a)))&mask
    def adjoin(A,I,j,n):
        a,b,*_=E[j];T=list(A);J=list(I)
        for i in range(3):
            for l in range(1,n+1):
                k=(i+l*b)%3;s=l*a%27
                T[k]|=rot(A[i],s);J[k]|=rot(A[i] if l<n else I[i],s)
        assert not J[0]&1
        return T,J
    def move(j,n,sign):
        a,b,c,d,hs=E[j]
        if n>1:occ[c]+=sign
        occq[d]+=sign
        for h in hs:used[h]+=sign*n
    calls=0
    def dfs(A,I,cand,n,left):
        nonlocal calls
        calls+=1
        if left==0:
            if n==1:return True
            return dfs(A,I,[j for j in range(80) if allowed(A,I,j,n-1)],n-1,target[n-2])
        classes={E[j][2 if n>1 else 3] for j in cand if allowed(A,I,j,n)}
        if sum(2-(occ[c] if n>1 else occq[c]) for c in classes)<left:return False
        for k,j in enumerate(cand):
            if not allowed(A,I,j,n):continue
            T,J=adjoin(A,I,j,n);move(j,n,1)
            if dfs(T,J,[i for i in cand[k:] if allowed(T,J,i,n)],n,left-1):return True
            move(j,n,-1)
        return False
    j=next(j for j,e in enumerate(E) if e[:2]==(1,0));A,I=adjoin((1,0,0),(0,0,0),j,3);move(j,3,1)
    assert not dfs(A,I,[j for j in range(80) if allowed(A,I,j,3)],3,target[2]-1),target
    print('quotient signed profile',target,'nodes',calls)

def main():
    good=lambda m:{(0,m,0,0),(0,m-2,1,0),(1,m-1,0,0)}
    bad5={(1,1,2,8),(1,2,0,9),(1,0,1,9)}
    bad6={(1,2,4,14),(1,0,5,14),(1,5,1,15),(1,3,2,15),(1,1,3,15),(1,4,0,16),(1,2,1,16),(1,0,2,16),(1,1,0,17)}
    for M,m,ds,b in [(243,30,(13,17,29),bad5),(729,53,(15,19,31,35),bad6)]:
        for d in ds:assert line_profiles(M,m,d)==good(m)|(b if d==ds[-1] else set())
    print('line profiles: all seven Davenport types PASS')
    for M,m in [(243,30),(729,53)]:
        N=9
        while N<M:
            assert Q(m-A(M,N,m)-2,N)>=M//N
            N*=3
    fourier243();fourier729();endpoint_check()
    for a,x,y,z in sorted(bad5):quotient_search((x,y,z))
    print('PASS: all five near-full rows excluded')

if __name__=='__main__':main()
