from math import comb
from functools import lru_cache
from itertools import product
import random,time,sys

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)

def add(a,b,sgn=1):
    return tuple((a[i] if i<len(a) else 0)+sgn*(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))))

@lru_cache(maxsize=30000)
def ladder(n):
    return tuple(comb(n+2,i+1)*comb(n+2,i)//(n+2) for i in range(n+2))

@lru_cache(maxsize=50000)
def hstar(w):
    k=len(w)-1
    while k>0 and w[k-1]==w[-1]: k-=1
    if k<=0: return ladder(len(w))
    p,q=w[:k],len(w)-k
    a,b=hstar(p),hstar(p[:-1])
    return add(add(mul(b,ladder(q)),mul(a,ladder(q-1))),mul((1,1),mul(b,ladder(q-1))),-1)

@lru_cache(maxsize=12)
def rows(r):
    # all h coefficients mapped to d! Ehrhart coefficient vectors.
    d=2*r+2
    a=(1,)
    for i in range(1,d+1): a=mul(a,(i,1))
    out=[a]
    for i in range(1,r+1):
        # divide previous by t+d-i+1 and multiply by t+1-i.
        v=[0]*d; v[-1]=a[-1]
        for k in range(d-2,-1,-1): v[k]=a[k+1]-(d-i+1)*v[k+1]
        assert a[0]==(d-i+1)*v[0]
        a=mul(v,(1-i,1));out.append(a)
    return tuple(zip(*out))

def ehr(h):
    return tuple(sum(x*y for x,y in zip(row,h)) for row in rows(len(h)-1))

def test(w,rng,all_swaps=False):
    h=hstar(w)
    a=ehr(h)
    if min(a)<0: print('POS FAIL',w,next(i for i,v in enumerate(a) if v<0),h,flush=True);return False
    swaps=[i for i in range(1,len(w)) if w[i]==w[i-1]]
    if swaps and not all_swaps: swaps=[rng.choice(swaps)]
    for i in swaps:
        w2=w[:i]+''.join('R' if x=='L' else 'L' for x in w[i:])
        h2=hstar(w2);b=ehr(tuple(x-y for x,y in zip(h,h2)))
        if min(b)<0: print('SWAP FAIL',w,i,w2,next(i for i,v in enumerate(b) if v<0),h,h2,flush=True);return False
    return True

if __name__=='__main__':
    rng=random.Random(46)
    for n in range(1,13):
        for x in product('LR',repeat=n-1):
            if not test('L'+''.join(x),rng,True): sys.exit(1)
        print('exhaustive',n,flush=True)
    for n in (15,20,30,40,50,60,80,100,150,200,300):
        w='LR'*(n//2)+'L'*(n%2)
        for ww in [w,'L'*n,'L'*3+'RL'*((n-3)//2)+'R'*((n-3)%2)]+[''.join(rng.choices('LR',k=n)) for _ in range(100 if n<100 else 30)]:
            if not test(ww,rng,False): sys.exit(1)
        print('random',n,flush=True)
