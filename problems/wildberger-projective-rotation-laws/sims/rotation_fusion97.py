"""Independent exact fusion-table verification for SO(3,F_p), odd p.

Enumerates every invertible quaternion ray once. For a fixed representative
of every nonidentity class, compares actual quaternion product class counts
with the analytic fiber formula. No precomputed class labels or counts.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse


def verify(p):
    squares = {i*i % p for i in range(1,p)}
    def eta(x):
        x %= p
        return 0 if not x else (1 if x in squares else -1)
    def Q(v): return sum(x*x for x in v) % p
    def cls(a):
        x,*v = a
        A = Q(v)
        N = (x*x+A) % p
        assert N
        if not any(v): return ('id',)
        H = A*pow(N,-1,p) % p
        return (H,eta(N))
    def mul(a,b):
        x,r,s,t=a; y,u,v,w=b
        return tuple(j%p for j in (x*y-r*u-s*v-t*w,
                   x*u+y*r+s*w-t*v,
                   x*v+y*s+t*u-r*w,
                   x*w+y*t+r*v-s*u))
    classes=defaultdict(list)
    # x=1 affine patch; trace-zero patch has first nonzero vector entry 1.
    for i in range(4):
        for tail in product(range(p),repeat=3-i):
            a=(0,)*i+(1,)+tail
            if (a[0]**2+Q(a[1:]))%p:
                classes[cls(a)].append(a)
    assert sum(map(len,classes.values())) == p*(p*p-1)
    # Representatives of pure vectors of each norm class for involutions.
    norms={1:1,-1:next(x for x in range(1,p) if eta(x)==-1)}
    reps={}
    for c,els in classes.items():
        if c==('id',):continue
        x,*v=els[0]
        if x==0:
            b=norms[c[1]]
            l=next(i for i in range(1,p) if i*i*Q(v)%p==b)
            v=[l*z%p for z in v]
        reps[c]=(x,*v)
        A=Q(v)
        if c[0]==0: expected=p*p-1
        elif c[0]==1: expected=p*(p+eta(-A))//2
        else: expected=p*(p+eta(-A))
        assert len(els)==expected,(p,c,len(els),expected)
    def fiber(A,B,d):
        if A:
            e=eta(-A)
            C=(B-d*d*pow(A,-1,p))%p
            return p-e if C else p+e*(p-1)
        # For null v, v-perp / v has norm square class eta(-1).
        return p if d else p*(1+eta(-B))
    trials=0
    for c,a in reps.items():
        x,*v=a; A=Q(v); N1=(x*x+A)%p
        for k,b in reps.items():
            y,*u=b; B=Q(u); N2=(y*y+B)%p
            spin=eta(N1*N2)
            invN=pow(N1*N2%p,-1,p)
            pred=Counter()
            for d in range(p):
                f=fiber(A,B,d)
                if B==0 and d==0: f-=1  # remove forbidden zero parabolic vector
                H=(1-(x*y-d)**2*invN)%p
                if f: pred[H,spin]+=f
            if y==0:
                assert all(z%2==0 for z in pred.values())
                pred=Counter({c:z//2 for c,z in pred.items() if z})
            if c==k:  # every class invariant under inverse
                assert pred[0,1]>0
                pred[0,1]-=1
                pred['id',]+=1
            pred=+pred
            actual=Counter(cls(mul(a,b)) for b in classes[k])
            assert actual==pred,(p,c,k,actual,pred)
            trials+=len(classes[k])
    return len(classes),trials

if __name__=='__main__':
    ap=argparse.ArgumentParser(); ap.add_argument('p',type=int,nargs='*',default=[3,5,7,11,13,17,19,23,29,31]); args=ap.parse_args()
    for p in args.p:
        c,t=verify(p); print(f'p={p}: {c} classes, {t} products, PASS',flush=True)
