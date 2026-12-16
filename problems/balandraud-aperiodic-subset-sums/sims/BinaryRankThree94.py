"""Exact scalar and F2^4 checks for binary-rank-three minimum-counterexample reduction."""
from math import isqrt, comb
from itertools import combinations
from functools import reduce
from operator import xor

def F(m): return 1+(m+1)**2//4
def Q(c,L):
    t,r=divmod(max(0,c),L)
    return 1+(L-r)*(F(t)-1)+r*(F(t+1)-1)
def divisors(M):
    return sorted({d for i in range(1,isqrt(M)+1) if M%i==0 for d in (i,M//i)})
def ellf(q):
    e=max(1,isqrt(4*q)-1)
    while F(e)<=q: e+=1
    while e>1 and F(e-1)>q: e-=1
    return e
def ellt(q):
    e=2
    while 3+e*(e-1)//2<=q: e+=1
    return e

def lift_rows(m,M,j,b,k):
    """k=None means no S-bin cap (tiny groups); else occupancy <= k."""
    for h in divisors(M):
        if h%j or h==M: continue
        q=M//h; p2=max(j,16//(q&-q))
        if h%p2: continue
        L=h if k is None else k*h//p2
        acap=h-p2 if k is None else L-k
        am=min(acap,isqrt(4*min(h-1,(F(m)-1)//q)-1)-1)
        for a in range(am+1):
            z=Q(m-a-b,L); B=max(F(a),h-h//p2)
            yield h,a,z,B,p2

def succeeds(m,M,row):
    h,a,z,B,p2=row; q=M//h; D=max(1,M-F(m)+1)
    return z>=q or (q-z)*(h//p2)<D or h*z+(q-z)*B>=F(m)

def large():
    rows=good=lc=tri=proj=free=freelifts=0; bad=[]
    for m in range(14,434):
        for M in range((F(m-1)+16)//16*16,16*(F(m)-1)//15+1,16):
            if M<100: continue
            if m<60 and m*16<=M-16:
                free+=1
                for row in lift_rows(m,M,2,ellf(M//16),1):
                    freelifts+=1; assert succeeds(m,M,row)
            if m*16>2*(M-16): continue
            D=max(1,M-F(m)+1)
            if 2*m-3-4*D<0: continue
            vs=[v for v in range(m%2,min(m-2,isqrt(2*m-3-4*D))+1,2)
                if M//2+F((m-v)//2-1)+F((m+v)//2-1)-1<F(m)]
            if not vs: continue
            v=max(vs); d=(m-v)//2; n=max(0,(d-v)//2)
            e=ellf(M//16); et=ellt(M//16); rows+=1
            assert e<=(m+1)//2-1
            if et<=n: e=min(e,et); tri+=1
            else: proj+=1
            failed=[]
            for row in lift_rows(m,M,4,e+2,2):
                lc+=1
                if not succeeds(m,M,row): failed.append(row)
            if failed: bad.append((m,M,v,d,n,e,D,failed))
            else: good+=1
    assert bad==[(32,272,6,13,3,8,1,[(136,22,1,133,8)])],bad
    # In the only residual, every index-two H containing E has >=4 outside
    # distinct E-bins after the reserve; choose 8 from >=15 bins.
    assert 15*comb(8,4)<comb(15,4)
    print('collision-free profiles/lifts',free,freelifts)
    print('paired profiles/direct passes/lifts/triangle/projected',rows,good,lc,tri,proj)
    print('one index-two residual excluded by union bound')
    assert (rows,good,lc,tri,proj)==(5741,5740,5054717,4899,842)

def planes4(A):
    a,b,c,d=A
    return [frozenset((0,a^x,y^z,a^x^y^z))
            for x,y,z in [(b,c,d),(c,b,d),(d,b,c)]] if a^b^c^d else [frozenset((0,a^b,a^c,a^d))]

def matching(A):
    if not A: yield (); return
    a=A[0]
    for i,b in enumerate(A[1:],1):
        for r in matching(A[1:i]+A[i+1:]): yield (a^b,)+r

def small():
    cases=[(M,m) for M in range(16,100,16) for m in range(1,M-15)
           if F(m-1)<M and F(m)-1>=15*M//16]
    assert cases==[(32,10),(32,11),(48,13),(64,15),(80,17),(96,18),(96,19)],cases
    for m,j,b in [(18,4,4),(19,8,6),(19,4,2)]:
        l=list(lift_rows(m,96,j,b,None)); assert all(succeeds(m,96,r) for r in l)
        print('tiny lifts',m,j,b,len(l))
    c5=c6=c0=0
    for A in combinations(range(16),5):
        I=set.intersection(*(set(J) for B in combinations(A,4) for J in planes4(B)))
        assert I=={0}; c5+=1
    for A in combinations(range(16),6):
        if reduce(xor,A)==0: c0+=1; continue
        assert any(len(set(D))==3 and reduce(xor,D)!=0 for D in matching(A));c6+=1
    assert (c5,c6,c0)==(4368,7560,448)
    print('F2^4 exact five-set/six-set/zero XOR',c5,c6,c0)

if __name__=='__main__':
    large();small();print('PASS')
