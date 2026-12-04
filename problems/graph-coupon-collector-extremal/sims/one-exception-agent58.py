"""Exact small-system tests of the one-exception lower bound."""
from fractions import Fraction as F
from math import comb
from itertools import product
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def delta(T,t,d):
    if d==1:return F(0)
    den=C(T,t)
    p0=F(C(T-d,t-d),den)
    e=sum(F(j,j+1)*F(C(d-1,j)*C(T-d+1,t-(d-1-j)),den) for j in range(d))
    return 1-p0-F(d,d-1)*e

@lru_cache(None)
def W(k,H):
    if H<sum(k):return 0
    if not k:return int(H==0)
    return sum(comb(H,i)*W(k[1:],H-i) for i in range(k[0],H-sum(k[1:])+1))

def check(b,d,extra):
    n=b*d;full=(1<<n)-1;blocks=[((1<<d)-1)<<(i*d) for i in range(b)]
    profiles=[z for z in product(range(d+1),repeat=b) if sum(z)==d and tuple(sorted(z))==z]
    Ns=[sum(((1<<z[i])-1)<<(i*d) for i in range(b)) for z in profiles]
    @lru_cache(None)
    def pure(U,h):
        if h<U.bit_count():return F(0)
        k=tuple(sorted((U&B).bit_count() for B in blocks))
        return F(W(k,h),b**h)
    pre=[{full:F(1)}]
    for t in range(n+extra):
        nxt={}
        for U,p in pre[-1].items():
            for B in blocks:
                V=U&B;k=V.bit_count()
                if not k:nxt[U]=nxt.get(U,F(0))+p/b
                else:
                    while V:
                        v=V&-V;V-=v;ch=U^v;nxt[ch]=nxt.get(ch,F(0))+p/(b*k)
        pre.append(nxt)
    cnt=0;strict=0
    for H in range(n,n+extra+1):
        T=H-1;probdef=F(C(T,d-1)*W((d,)*(b-1),T-d+1),b**T);base=pure(full,H)
        for t in range(H):
            de=delta(T,t,d)
            assert de>=0 and (de>0)==(0<t<T)
            for z,N in zip(profiles,Ns):
                defect=1-sum(F(x*x,d*d) for x in z)
                val=F(0)
                for U,p in pre[t].items():
                    V=U&N;k=V.bit_count()
                    if not k:val+=p*pure(U,T-t)
                    else:
                        while V:
                            v=V&-V;V-=v;val+=p*pure(U^v,T-t)/k
                assert val-base>=probdef*de*defect,(b,d,H,t,z,val-base,probdef*de*defect)
                if de*defect>0:assert val>base;strict+=1
                cnt+=1
        hd=sum(F(1,j) for j in range(1,d+1));avg=F((d+1)*hd-2*d,(d-1)*(d+1))
        assert sum(delta(T,t,d) for t in range(H))/H==avg
    return cnt,strict
if __name__=='__main__':
    a=b=0
    for n,d in [(2,2),(2,3),(2,4),(3,2),(3,3),(4,2)]:
        x,y=check(n,d,3);a+=x;b+=y;print(n,d,x,y,flush=True)
    print('PASS',a,'exact one-exception comparisons;',b,'strict cases')
