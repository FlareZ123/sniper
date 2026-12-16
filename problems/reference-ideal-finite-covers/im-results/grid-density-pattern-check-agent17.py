from math import comb
from itertools import product

def B(w,r):
    if r<0: return 0
    return sum(comb(w,j)*2**j*comb(r,j) for j in range(min(w,r)+1))

def vectors(w,r):
    if not w:
        yield ()
    else:
        for x in range(-r,r+1):
            for v in vectors(w-1,r-abs(x)):
                yield (x,)+v

checks=0
for w in range(2,5):
    arcs=[(i,j) for i in range(w) for j in range(w) if i!=j]
    for mask in range(1<<len(arcs)):
        E=[e for k,e in enumerate(arcs) if mask>>k&1]
        count=sum(all(not(s>>i&1) or s>>j&1 for i,j in E) for s in range(1<<w))
        if len(E)>=2:
            assert count*8<=5*2**w
        if len(E)==1: assert count*4==3*2**w
        for r in (w,w+2):
            if w<=3 or mask in (0,1,3,7,(1<<len(arcs))-1):
                brute=sum(all(x) and all(x[i]<=0 or x[j]>=0 for i,j in E) for x in vectors(w,r))
                assert brute==count*comb(r,w),(w,E,r,brute,count)
                checks+=1
        checks+=1

def profile(w,r, f):
    left=(B(w,r)+B(w-1,r))//2
    right=sum(B(w-2,r-a-b) for a in range(1,r+1) for b in range(f(a),r-a+1))
    return left+right

for w in (2,3,4):
    for p,q in [(0,1),(1,3),(1,1),(3,2),(5,1)]:
        f=lambda a:max(1,(p*a+q-1)//q)
        for r in (5,8):
            n=profile(w,r,f)
            brute=sum(x[0]<=0 or x[1]>=f(x[0]) for x in vectors(w,r))
            assert n==brute
            checks+=1
        r=200
        density=profile(w,r,f)/B(w,r)
        target=.5+q/(4*(p+q))
        assert abs(density-target)<0.02,(w,p,q,density,target)
        checks+=1
print('PASS',checks,'exact sign/profile and limiting formula diagnostic cases')
N,H=20,400
f=lambda a: 1 if a<N else H
for r in [H,H*H]:
    left=(B(2,r)+B(1,r))//2
    right=sum(max(0,r-a-f(a)+1) for a in range(1,r+1))
    print('staircase',r,'density',(left+right)/B(2,r))
