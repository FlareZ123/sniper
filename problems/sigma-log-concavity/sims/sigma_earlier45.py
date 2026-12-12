from collections import defaultdict
from functools import lru_cache
from math import comb, factorial, prod

@lru_cache(None)
def surj(n,a):
    return sum((-1)**i*comb(a,i)*(a-i)**n for i in range(a+1))

def sun(p,q,k):
    total=0
    for a in range(1,k-1):
        for b in range(1,k-a):
            for c in range(1,k-a-b+1):
                d=k-a-b-c
                mult=factorial(k)//prod(factorial(x) for x in (a,b,c,d))
                total+=mult*prod(surj(m,j)*(j+d)**t for m,j,t in zip(p,(a,b,c),q))
    return total

def sunS(p,q,k):
    value=sum((-1)**i*comb(k,i)*sun(p,q,k-i) for i in range(k+1))
    assert value%factorial(k)==0
    return value//factorial(k)

def blowup(E,sizes,K):
    n=len(sizes);em=[(1<<a)|(1<<b) for a,b in E]
    inds=[tuple((m>>i)&1 for i in range(n)) for m in range(1,1<<n) if all(m&e!=e for e in em)]
    counts={(0,)*n:1};out={}
    for k in range(1,max(K)+1):
        nxt=defaultdict(int)
        for a,v in counts.items():
            for b in inds:nxt[tuple(x+y for x,y in zip(a,b))]+=v
        counts=nxt
        if k in K:
            total=sum(v*prod(surj(m,j) for m,j in zip(sizes,a)) for a,v in counts.items() if min(a)>0)
            assert total%factorial(k)==0
            out[k]=total//factorial(k)
    return [out[k] for k in K]

if __name__=='__main__':
    K=(4,5,6)
    E=[(0,4),(0,5),(0,6),(1,3),(1,5),(1,6),(2,3),(2,4),(2,6),(3,4),(3,5),(4,5),(4,6),(5,6)]
    for name,v,expected in [
        ('96',[sunS((20,)*3,(12,)*3,k) for k in K],[75161915391,27934764862616132755,10865615353805273545006339608]),
        ('65',blowup(E,(1,9,12,16,14,12,1),K),[2162687,2327049415158,2648489583996908851])]:
        assert v==expected
        assert v[1]**2<v[0]*v[2]
        print(name,v,v[0]*v[2]-v[1]**2)
    maxima=[]
    for k in K:
        m=max((a*b*c)**3*((a+d)*(b+d)*(c+d))**2 for a in range(1,k-1) for b in range(1,k-a) for c in range(1,k-a-b+1) for d in [k-a-b-c])
        maxima.append(m)
    assert maxima==[64,1152,32768]
    assert maxima[1]**2*128==81*maxima[0]*maxima[2]
    print('maxima',maxima)
