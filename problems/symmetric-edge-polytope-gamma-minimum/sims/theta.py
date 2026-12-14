from math import comb
from functools import lru_cache
from time import perf_counter
BITS=128
MASK=(1<<BITS)-1
@lru_cache(None)
def Q(a,U):
    if U<0 or U>=a:return 0
    U=min(U,a-1-U)
    return sum(comb(a,u)*sum(1<<(BITS*j) for j in range(u,a-u)) for u in range(U+1))
def hstar(a):
    d=1+sum(k-1 for k in a);m=len(a)
    assert sum(a)+d-1+(sum(a)+m).bit_length()<BITS
    H=0
    for P in range(-min(a),min(a)+1):
        A=[Q(k,(k+P-1)//2) for k in a]
        B=[Q(k,(k+P)//2) for k in a]
        suf=[1]*(m+1)
        for i in range(m-1,-1,-1):suf[i]=B[i]*suf[i+1]
        pref=1
        for i,k in enumerate(a):
            if (k+P)%2==0:
                u=(k+P)//2
                H+=pref*suf[i+1]*comb(k,u)<<(BITS*u)
            pref*=A[i]
            if not pref:break
    h=[(H>>(BITS*i))&MASK for i in range(d+1)]
    assert H>>(BITS*(d+1))==0
    assert h==h[::-1] and h[0]==1,(a,h)
    return h
@lru_cache(None)
def gmat(d):return [[comb(d-2*j,i-j) for j in range(i)] for i in range(d//2+1)]
def gamma(h):
    d=len(h)-1;g=[]
    for i,cs in enumerate(gmat(d)):g.append(h[i]-sum(x*y for x,y in zip(g,cs)))
    return g
def parts(n,k=1):
    if n==0:yield ()
    else:
        for i in range(k,n+1):
            for p in parts(n-i,i):yield (i,)+p
def census(D):
    total=0;start=perf_counter()
    for d in range(1,D+1):
        cnt=0;fail=[]
        for p in parts(d-1):
            a=tuple(k+1 for k in p)
            for b in (a,(1,)+a):
                if len(b)<2:continue
                cnt+=1;h=hstar(b);g=gamma(h)
                if min(g)<0:fail.append((b,[(i,v) for i,v in enumerate(g) if v<0]))
        total+=cnt
        print(d,cnt,len(fail),f'{perf_counter()-start:.2f}s',flush=True)
        if fail:
            print('FAIL',fail,flush=True);return d,total,fail
    return D,total,[]
if __name__=='__main__':
    import sys
    for a in ((1,2),(2,2),(3,3),(8,)*5,(5,8,8,8,8),(6,7,8,8,8)):
        h=hstar(a);g=gamma(h);print(a,h,g,flush=True)
    D=int(sys.argv[1]) if len(sys.argv)>1 else 33
    result=census(D)
    if D==33:
        assert result==(33,87606,[((5,8,8,8,8),[(15,-236544)]),((6,7,8,8,8),[(15,-236544)])])
    print(result)
