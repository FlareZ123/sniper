"""Independent literal simulator and exact two-stage family counts."""
from math import comb
from fractions import Fraction

def canonical(a):
    n=len(a)
    def go(i,H,b):
        if i==n:
            yield b; return
        x=a[i]
        if x in H:
            yield from go(i+1,H-{x},b+(0,));return
        l=max((h for h in H if h<x),default=0)
        r=min((h for h in H if h>x),default=n+1)
        if l:yield from go(i+1,H-{l},b+(x-l,))
        if r<=n:yield from go(i+1,H-{r},b+(0,))
    yield from go(0,set(range(1,n+1)),())

def parks(a,b):
    H=set(range(1,len(a)+1))
    for i,(x,k) in enumerate(zip(a,b),1):
        assert 0<=k<i
        for p in list(range(x,max(1,x-k)-1,-1))+list(range(x+1,len(a)+1)):
            if p in H:H.remove(p);break
        else:return False
    return True

def count(n,t,k,d):
    return sum(comb(n-k-1,t-1-k+r)*(comb(k,r) if r<=d else comb(k-1,d))
               for r in range(k+1) if 0<=t-1-k+r<=n-k-1)

def family(n,t,k,d):
    assert 2<=k<=t-2 and n>=2*t-1 and 0<=d<k and n-d>k+1
    return (t,)*(n-t+2)+tuple(range(t-1,k+1,-1))+(n-d,)*k

if __name__=='__main__':
    witnesses=[(6,)*8+(10,)*3+(12,)]
    for n in range(12,19):
        t=(n+1)//2
        a=family(n,t,4,2);witnesses.append(a)
        T=count(n,t,4,2);B=comb(n-1,(n-1)//2);m=n//2
        assert Fraction(T,B)==1+Fraction(m*(m-5) if n%2==0 else (m-2)*(m-6),4*(2*m-1)*(2*m-3))
    total=0;decrements=0
    for a in witnesses:
        V=list(canonical(a));assert len(V)==len(set(V))
        assert len(V)==count(len(a),(len(a)+1)//2,4,2)
        for b in V:
            assert parks(a,b)
            for i,k in enumerate(b):
                if k:assert not parks(a,b[:i]+(k-1,)+b[i+1:]);decrements+=1
        total+=len(V);print(len(a),len(V),a,flush=True)
    print('PASS',total,'distinct canonical vectors across witnesses;',decrements,'literal decrements')
