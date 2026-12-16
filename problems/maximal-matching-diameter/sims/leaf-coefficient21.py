"""Exact independent matching-pattern check; no numerical arithmetic."""
from collections import defaultdict
from sys import argv

def submasks(t):
    s=t
    while True:
        yield s
        if not s: return
        s=(s-1)&t

def stats(d,T):
    m=d-1
    cnt=defaultdict(int); siz=defaultdict(int)
    for mask in range(1<<(m-1)):
        if mask&(mask<<1): continue
        covered=mask|(mask<<1)
        elig=T&~covered
        for S in submasks(elig):
            cov=covered|S
            if T&~cov: continue
            unc=((1<<m)-1)^cov
            if unc&(unc<<1): continue
            for v in submasks(S):
                cnt[v]+=1
                siz[v]+=mask.bit_count()+S.bit_count()
    return cnt,siz

def delta(d,T):
    m=d-1; cnt,siz=stats(d,T)
    refcnt,refsiz=stats(d,1|(1<<(m-1)))
    s=T.bit_count()-2
    C0=refcnt[0]+s*refcnt[1]; C1=refcnt[1]
    Z0=refsiz[0]+s*refsiz[1]; Z1=refsiz[1]
    D=defaultdict(int)
    for v in cnt:
        t=tuple((v>>i)&1 for i in range(m))
        D[t]+=siz[v]*C0-cnt[v]*Z0
        for i in range(m):
            if T>>i&1:
                a=list(t); a[i]+=1
                D[tuple(a)]+=siz[v]*C1-cnt[v]*Z1
    return D

if __name__=='__main__':
    for d in range(3,int(argv[1])+1 if len(argv)>1 else 13):
        if d==4: continue
        m=d-1; c=z=0
        for I in range(1<<(m-2)):
            T=1|(I<<1)|(1<<(m-1))
            D=delta(d,T)
            assert all(v>=0 for v in D.values()),(d,T)
            if I: assert D[(0,)*m]>0,(d,T)
            else: assert D[(1,)+(0,)*(m-2)+(1,)]>0,(d,T)
            c+=len(D); z+=sum(v==0 for v in D.values())
        print(d,'supports',1<<(m-2),'coeffs',c,'zeros',z,flush=True)
