#!/usr/bin/env python3
"""Linear-sweep exact extremal positive/nonnegative inertia profiles."""
from fractions import Fraction as F
from itertools import combinations

# Correction None is +infinity for positive count, -infinity for nonnegative.
def key(v,b,nonnegative=False):
    p,c,_=v
    return p,((-1 if nonnegative else 1),0) if c is None else (0,c-b)

def advance(v,a,word=(),nonnegative=False):
    p,c,_=v
    if c is None:return p+(not nonnegative),F(0),word
    y=c+a
    if y==0:return p+nonnegative,None,word
    return p+(y>0),-2/y,word

def profile(H,N,maximum=True,words=False,nonnegative=False):
    """Return {(h,n):(p or p+z, zero indicator, signature or ())}."""
    states={0:(0,F(0),())};out={}
    comp=(lambda a,b:a>b) if maximum else (lambda a,b:a<b)
    for j in range(1,min(2*H,N)+1):
        nxt={};best=None;score=None;bb=None
        for n in range(j,N+1):
            b=n-1
            if b in states:
                v=states[b];k=key(v,b,nonnegative)
                if score is None or comp(k,score):best,score,bb=v,k,b
            if best is None:continue
            m=n-bb
            w=best[2]+(m,) if words else ()
            nxt[n]=advance(best,m-(2 if j==1 else 0),w,nonnegative)
            if j%2==0:
                p,c,v=advance(best,m-2,w,nonnegative)
                out[j//2,n]=p-j//2+1,c is None,v
        states=nxt
    return out

def exact(word,nonnegative=False):
    v=0,F(0),()
    for i,m in enumerate(word):v=advance(v,m-2*(i==0 or i==len(word)-1),(),nonnegative)
    return v[0]-len(word)//2+1,v[1] is None

def verify(N=15):
    for nonnegative in [False,True]:
        lo=profile(N//2,N,False,True,nonnegative)
        hi=profile(N//2,N,True,True,nonnegative)
        total=0
        for n in range(2,N+1):
            for h in range(1,n//2+1):
                values=set()
                for cuts in combinations(range(1,n),2*h-1):
                    m=tuple(b-a for a,b in zip((0,)+cuts,cuts+(n,)))
                    p,z=exact(m,nonnegative)
                    values.add(p)
                    assert exact(m,True)[0]-exact(m,False)[0]==int(z)
                    total+=1
                assert values==set(range(min(values),max(values)+1))
                for a,p in [(lo,min(values)),(hi,max(values))]:
                    v,z,w=a[h,n]
                    assert v==p and exact(w,nonnegative)==(v,z)
        print('exhaustive', 'nonnegative' if nonnegative else 'positive',total,'signatures passed')

def baseline_data(h):
    L=2*h;D=[1,-1]
    for _ in range(2,L):D.append(D[-1]-2*D[-2])
    det=-D[-1]-2*D[-2]
    num=[D[i]*D[L-1-i] for i in range(L)]
    if any(n*det>0 for n in num):return None
    caps=[abs(det)//abs(n) for n in num]
    return max(caps),sum(caps)

def sweep_min_threshold(h):
    z=baseline_data(h)
    if z is None:return None
    low,high=z
    if low==high:return low
    R=high+1;states=[(0,F(0),())]+[None]*R
    for j in range(1,2*h+1):
        nxt=[];best=None;score=None;bb=None
        for r,v in enumerate(states):
            if v is not None:
                k=key(v,r)
                if score is None or k<score:best,score,bb=v,k,r
            nxt.append(advance(best,1+r-bb-2*(j==1 or j==2*h)))
        states=nxt
    return max(r for r,v in enumerate(states) if v[0]==states[0][0])

if __name__=='__main__':
    import argparse,time
    ap=argparse.ArgumentParser();ap.add_argument('--check',type=int,default=15);ap.add_argument('--n',type=int,default=500);ap.add_argument('--records',type=int,default=2500);args=ap.parse_args()
    if args.check:verify(args.check)
    if args.n:
        t=time.monotonic();a=profile(args.n//2,args.n,False);b=profile(args.n//2,args.n,True)
        print('positive full min/max profile through order',args.n,'in',round(time.monotonic()-t,3),'seconds')
    if args.records:
        for h in range(1,args.records+1):
            z=baseline_data(h)
            if z is not None:print('exceptional h',h,'threshold bounds',z)
