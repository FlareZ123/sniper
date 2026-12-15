"""Seeded exact-integer diagnostic of the no-pure-a stock theorem."""
from random import Random
from math import comb

def deg(h):
    return next((i for i in range(len(h)-1,-1,-1) if h[i]),-1)

def expand(h):
    assert h[-1]==0
    return tuple(c+(h[i-1] if i else 0) for i,c in enumerate(h))

def verify(d,seed=121):
    rng=Random(seed+d);r=d-5;m=d-2;cap=1<<(r+1);s=cap-1
    U=tuple(1<<(d-j) for j in range(d+1))
    E=tuple(2**j*3**(d-j) for j in range(d+1))
    def mass(h):return sum(x*y for x,y in zip(h,U))
    def evaluate(h):return sum(x*y for x,y in zip(h,E))
    def admissible(h):return h[0]==1 and h[deg(h)]>0 and mass(h)>=0 and evaluate(h)>=0
    def pay(g,w):
        a=list(expand(g));rem=w
        for j,u in enumerate(U):
            c=min(a[j],rem//u);a[j]-=c;rem-=c*u
        assert rem==0,(d,g,w,tuple(a),rem)
        return tuple(a)
    def check(g,h):
        n=deg(g); assert mass(g)==mass(h)
        assert h[0]==1 and all(x>=0 for x in h[:r+1])
        u=h[r];a=h[r+1];b=h[r+2]
        if n<0 or n>=d-1:return False
        if n==m and g[m]>=2 and deg(h)<=m:return False
        if n<=r+2:
            assert deg(h)<=n and 0<=h[n]<=g[n] and a>=-s,(d,g,h)
        if n==r+1:assert a<=2*u
        if n==r+2:
            assert a<=4*u and b<=4*u
            if g[n]<=2:assert a<=3*u
        if n==m:
            assert deg(h)<=m and g[m]==1
            if h[m]!=1:
                assert r==0 and g==tuple(int(j==m) for j in range(d+1))
                assert h[:4] in ((1,-2,-1,3),(1,-1,-4,5))
                bad=list(expand(h));bad[m+1]-=1
                assert evaluate(bad)<0
                return False
            assert b<=g[m-1] and b<=5*u and (b<2 or a>=-s),(d,g,h)
            if g[m-1]==b==1:assert a<=2*u
            if r==0 and b>=2 and a<0:assert (a,b)==(-1,2)
        return True
    root=(1,)+(0,)*d;accepted=0;walks=0;high=0;low=0
    for _ in range(120):
        g=h=root
        for k in range(1,3*d+25):
            if not check(g,h):break
            H=expand(h);top=min(k,deg(H));available=mass(expand(g))
            candidates=set()
            for i in range(120):
                v=[0]*(d+1);rem=available
                js=list(range(1,top+1));rng.shuffle(js)
                for j in js:
                    c=1 if j<=r else cap if j==r+1 else rem//U[j]
                    c=min(c,rem//U[j],comb(k,j),H[j] if j==deg(H) else c)
                    if c<0:c=0
                    v[j]=rng.choice((0,c,rng.randrange(c+1)))
                    rem-=v[j]*U[j]
                candidates.add(tuple(v))
            candidates.add((0,)*(d+1))
            if top==deg(H) and top>0 and H[top]>0:
                v=[0]*(d+1);v[top]=1;candidates.add(tuple(v))
            nxt=[]
            for v in candidates:
                hp=tuple(x-y for x,y in zip(H,v))
                if not admissible(hp):continue
                gn=pay(g,mass(v));accepted+=1
                if v[r+1]>2:high+=1
                if check(gn,hp):
                    low+=1;nxt.append((gn,hp))
            if not nxt:break
            g,h=rng.choice(nxt)
        walks+=1
    return walks,accepted,high,low

def main():
    totals=[0]*4
    for d in range(5,15):
        ans=verify(d)
        print('D',d,'walks, accepted, cap>2, low',ans,flush=True)
        totals=[x+y for x,y in zip(totals,ans)]
    print('PASS',totals)

if __name__=='__main__':main()
