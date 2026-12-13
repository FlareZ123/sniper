"""Exact arithmetic for the direct later-neighbor witness induction.

Python 3.10+; imports the two previous exact checker modules. No floats.
"""
from functools import lru_cache
from HeightFiveSwitch65 import params
from HeightFiveRefined65 import tight_count

@lru_cache(None)
def binary_dp(k,n,m,p,C,O,P):
    # No parity exclusions: lambda=1/2, profile rho(n,v)=(2/3)^v.
    D=3**n; E=3**m
    u=tuple(2**v*3**(n-v) for v in range(n+1))
    v=tuple(2**w*3**(m-w) for w in range(m+1))
    B=p*n-O;T=p*m-P
    if B<0 or T<0 or m+O>=C or n+P>=C:return True
    goal=(2*D-u[n-O])*(2*E-v[m-P]);root=u[n]*v[m]
    dp={(0,0):0}
    for x,y,num in [(1,0,n),(0,1,m),(0,0,k-2-n-m)]:
        cap=C if x+y else C-1
        base=u[n-x]*v[m-y]
        options=[(i,j,u[n-x-i]*v[m-y-j]-base)
                 for i in range(min(B,n-x,cap-x-y)+1)
                 for j in range(min(T,m-y,cap-x-y-i)+1)]
        for _ in range(min(num,B+T)):
            new=dp.copy()
            for (i,j),val in dp.items():
                for e,f,g in options:
                    if i+e<=B and j+f<=T:
                        ij=(i+e,j+f);z=val+g
                        if z>new.get(ij,-1):new[ij]=z
            dp=new
        dp={ij:z+num*base for ij,z in dp.items()}
    return max(dp.values())+root<goal

@lru_cache(None)
def binary_count(k,N,d,C):
    p=d-2
    for n in range(N//2+1):
        m=N-n
        for O in range(min(n,p*n,C-1-m)+1):
            for P in range(min(m,p*m,C-1-n)+1):
                if not binary_dp(k,n,m,p,C,O,P):return False
    return True

@lru_cache(None)
def thresholds(k,r,d):
    M=1;vals=[]
    for p in range(d):
        s=d-1-p;C=1 if p==0 else M;bad=[]
        for n in range(1,min(k-r,k-s)+1):
            if p and n<M:bad.append(n);continue
            passed=any(tight_count(k-s,n,p,C,r,s,mode,False,True) for mode in (0,1))
            if not passed and s==0 and r==2:passed=binary_count(k,n,d,C)
            if not passed:bad.append(n)
        M=1+max(bad,default=0);vals.append(M)
    return vals

def witnesses3(k,r,U):
    # Sum 2^di <= r*2^U; use even this relaxed bound.
    h=max(h for h in range(min(k-r,r*U)+1) if 2**h<=1+k-r+h+r*2**U)
    return k-r-h

def replay():
    count=0;least=None;min3=10**9;min4=10**9
    for k in range(22,28):
        _,R,U=params(k)
        w3=min(witnesses3(k,r,U) for r in range(R+1))
        assert w3>=4
        min3=min(min3,w3)
        for r in range(1,R+1):
            M=[thresholds(k,r,d)[-1] for d in (2,3,4)]
            # Arbitrary height-four root: same extra root failure term.
            w4=k-r-sum(x-1 for x in M[:2])
            assert w4>=2
            min4=min(min4,w4)
            margin=k-r-sum(x-1 for x in M)
            assert margin>0,(k,r,M,margin)
            key=(margin,k,r,M)
            least=key if least is None else min(least,key)
            count+=1
            print(k,r,'thresholds',M,'height4 witnesses',w4,'height5 margin',margin)
    print('PASS',count,'cases; min witnesses height3',min3,'height4',min4,'min margin',least)

if __name__=='__main__':replay()
