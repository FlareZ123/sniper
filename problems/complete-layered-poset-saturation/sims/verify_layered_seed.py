from itertools import combinations, product
from functools import lru_cache
from math import comb

def params(a):
    if a==1: return 0,0
    if a==2: return 1,2
    w=next(w for w in range(1,a+1) if comb(w,w//2)>=a)
    h=(w-1)//2
    b=next(b for b in range(h,a+h) if comb(b,h)>=a)
    return h,b

def make_seed(a):
    k=len(a); hb=list(map(params,a)); h,b=zip(*hb)
    g=[int(a[i]==a[i+1]==1) for i in range(k-1)]+[0]
    p=[sum(b[j]+g[j] for j in range(i)) for i in range(k)]
    d=sum(b)+sum(g)-1; m=1<<d
    low=[x for x in range(m) if any(x.bit_count()==p[i]+h[i] and (not g[i] or not x&1) for i in range(k-1))]
    high=[x for x in range(m) if any(x.bit_count()==p[i]+b[i]-1-h[i] and (not g[i-1] or x&1) for i in range(1,k))]
    return d,low,high

def check(a,d,low,high):
    m=1<<d
    F=tuple(sorted(low+[x|m for x in high], key=lambda x:(x.bit_count(),x)))
    def strict(x,y): return x!=y and x&y==x
    @lru_cache(None)
    def contains(profile,candidates):
        if not profile: return True
        if len(candidates)<sum(profile): return False
        for layer in combinations(candidates,profile[0]):
            if any(strict(x,y) or strict(y,x) for x,y in combinations(layer,2)): continue
            if contains(profile[1:],tuple(y for y in candidates if all(strict(x,y) for x in layer))): return True
        return False
    if contains(a,F): return False,'contains P'
    for S in range(m):
        below=tuple(x for x in F if not x&m and x&S==x)
        above=tuple(x for x in F if x&m and x&S==S)
        if not any(contains(a[:i],below) and contains(a[i+1:],above) for i in range(len(a))):
            return False,f'no pivot at {S}'
    return True,'OK'

if __name__=='__main__':
    count=0
    for k in range(1,6):
        for a in product(range(1,5), repeat=k):
            if max(a)==1 or 2 in a[1:-1]: continue
            d,low,high=make_seed(a)
            if d>5: continue
            assert check(a,d,low,high)==(True,'OK'),(a,d,check(a,d,low,high))
            count+=1
    print('Analytic seed profiles checked:',count)
    for a,d,lo,hi in [((1,1,2,1,1),4,[0,2,3,4,8,10],[5,7,9,13,14,15]),((1,1,2),4,[0,1,2],[13,14]),((1,2,1,1),4,[0,2,8],[7,13,15])]:
        assert check(a,d,lo,hi)==(True,'OK'),(a,check(a,d,lo,hi))
        print('Certified finite seed:',a,d,lo,hi)
    a=(1,1,2,1,1); d,l,h=make_seed(a)
    assert check(a,d,l,h)==(False,'contains P')
    print('Negative control: unrestricted marker seed contains P at',a)
    lo=[x for x in range(32) if x.bit_count() in (1,3)]
    hi=[x for x in range(32) if x.bit_count() in (2,4)]
    assert check((2,2,2),5,lo,hi)==(False,'contains P')
    print('Negative control: 2509.10294v1 Section 6 seed contains K_(2,2,2)')
