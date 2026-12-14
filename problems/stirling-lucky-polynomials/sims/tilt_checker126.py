from collections import Counter
from functools import lru_cache
from top_gap_fair126 import states, physical

def tokens(h):
    m=len(h);c=Counter(h);M=h[-1] if h else 0
    return [(v,s) for v in range(1,m+2) for s in [0]*c[v]+[int(v>=M)]]

def child(h,v):
    return tuple(sorted(h+(v,v))[:-1])

def covercheck(maxm=8):
    covers=ranks=exceptional=coal=0
    for m in range(1,maxm+1):
        for h in states(m):
            hs=tokens(h)
            assert Counter((child(h,v),s) for v,s in hs)==Counter(physical(h,g) for g in range(2*m+1))
            for i,a in enumerate(h):
                if i+1<m and a==h[i+1]:continue
                if a>=i+1:continue
                t=h[:i]+(a+1,)+h[i+1:];ts=tokens(t)
                covers+=1; star=a+sum(v<=a for v in h)
                diffmax=t[-1]>h[-1]
                for r,((v,s),(w,u)) in enumerate(zip(hs,ts),1):
                    x,y=child(h,v),child(t,w);ranks+=1
                    assert all(i<=j for i,j in zip(x,y))
                    if r==star:
                        exceptional+=1
                        assert (v,w)==(a,a+1)
                        assert (s,u)==(int(diffmax),0)
                        k=2 if diffmax else 3
                        assert Counter(y)-Counter(x)==Counter({a+1:k})
                        assert Counter(x)-Counter(y)==Counter({a:k})
                    elif diffmax and r<star:
                        coal+=1
                        assert v==w and s==u==0 and x==y
                    else:
                        assert v==w and s==u
                        assert Counter(y)-Counter(x)==Counter({a+1:1})
                        assert Counter(x)-Counter(y)==Counter({a:1})
    print('unit covers',covers,'rank pairs',ranks,'special ranks',exceptional,'coalescing ranks',coal,'PASS')

@lru_cache(None)
def physical_word(n,m,p,mask):
    if m==n:return 1
    assert len(p)==min(m,n-m)
    ell=mask&1; total=0
    for g in range(2*m+1):
        if int(not p or g<p[0])!=ell:continue
        t=tuple(sorted([x+2*(x>g) for x in p]+[g+1,g+2])[1:1+min(m+1,n-m-1)])
        total+=physical_word(n,m+1,t,mask>>1)
    return total

def w(n,S):return physical_word(n,0,(),1+2*S)

def obstructioncheck():
    n=13;S=3616;i=256;j=16
    v=[w(n,S),w(n,S|i),w(n,S|j),w(n,S|i|j)]
    assert v==[296233440,99944640,253714704,85878576]
    assert v[0]*v[3]-v[1]*v[2]==82681236794880
    n=12;S=1792;r=8;idx=[1<<i for i in range(r)];a=[w(n,S|i) for i in idx];B=[[0 if i==j else w(n,S|i|j) for j in idx]for i in idx]
    z=[0,-1,1,-4,6,-12,15,-37];base=w(n,S);dot=sum(x*y for x,y in zip(a,z));quad=sum(z[i]*B[i][j]*z[j] for i in range(r) for j in range(r))
    assert base==14112000
    assert 8*base*quad-7*dot*dot==7384005301906737
    h=(1,2,2,2);m=len(h);p=tuple(m+1+i-v for i,v in enumerate(reversed(h),1))
    v=[physical_word(9,4,p,24+z) for z in [0,4,1,5]]
    assert v==[7782,3300,7028,2989] and v[0]*v[3]>v[1]*v[2]
    print('negative lattice and non-Lorentzian exact witnesses PASS',physical_word.cache_info())

if __name__=='__main__':covercheck();obstructioncheck()
