#!/usr/bin/env python3
"""Literal-vertex checks of directional sweep and endpoint LP-envelope attainment."""
from itertools import product

def counts(w):
    return sum(a!=b for a,b in zip(w,w[1:])),sum(a==1 and b==2 for a,b in zip(w,w[1:]))

def step(w,p,r):
    if p==len(w):return p
    c=p;d=0
    while c+1<len(w) and d+w[c+1]<=r:
        c+=1;d+=w[c]
    q=c+1;d=0
    while q<len(w) and d+w[q-1]<=r:
        d+=w[q-1];q+=1
    return q

def exact(w,H):
    D=[0]*(1<<H)
    for mask in range(1,1<<H):
        x=mask
        while x:
            bit=x&-x;x-=bit
            D[mask]=max(D[mask],step(w,D[mask^bit],bit.bit_length()-1))
    return D[-1]==len(w)

def cap(B,R,ell):
    E=(B+1)//2;O=B//2
    if R==0:
        assert ell in (0,2)
        return B*B+(B%2 if ell==0 else 0)
    return B*B+E+min(R,(R+2*O-ell)//2,2*O+E-1-ell)

def tile(r,x,y,mixed=False):
    if r==0:
        assert x==y and not mixed
        return [x]
    if x==y==2 and not mixed:return [2]*(2*(r//2)+1)
    if x==y==1:return [1]*(2*r+1)
    def arm(z):
        if z==1:return [1]*r
        k=(r-1)//2
        return [1]*(r-1-2*k)+[2]*(k+1)
    return arm(x)[::-1]+[1]+arm(y)

def construct(B,R,ell):
    assert B>=2 and R%2==ell%2
    if R==0:
        z=1 if ell==2 else 2
        return [(r,tile(r,z,z)) for r in range(B)]
    O=B//2;E=(B+1)//2
    odd=list(range(1,B,2));even=list(range(2,B,2))
    if ell==2 and B==2:return [(1,tile(1,1,2)),(0,[1])]
    if ell==2 and B==3:return [(1,tile(1,1,2)),(0,[2]),(2,tile(2,2,1))]
    hh=[];ll=[];cross=[]
    def use_cross(r):cross.append(r)
    def hh_mix(r):hh.append((r,tile(r,2,2,True)))
    def hh_pure(r):hh.append((r,tile(r,2,2)))
    def ll_pure(r):ll.append((r,tile(r,1,1)))
    if ell==0:
        if R<2*O:
            use_cross(odd.pop());use_cross(odd.pop())
            for _ in range((R-2)//2):hh_mix(odd.pop())
            for r in odd:ll_pure(r)
        else:
            for r in odd:hh_mix(r)
            for _ in range(min((R-2*O)//2,E-1)):hh_mix(even.pop())
    elif ell==1:
        R=min(R,2*B-3)
        if R<2*O:
            use_cross(odd.pop())
            for _ in range((R-1)//2):hh_mix(odd.pop())
            for r in odd:ll_pure(r)
        else:
            for r in odd:hh_mix(r)
            use_cross(even.pop())
            for _ in range((R-2*O-1)//2):hh_mix(even.pop())
    else:
        use_cross(odd.pop());use_cross(odd.pop())
        if R<2*O:
            for _ in range((R-2)//2):hh_mix(odd.pop())
            for r in odd:ll_pure(r)
        else:
            for r in odd:hh_mix(r)
            for _ in range(min((R-2*O)//2,E-2)+1):hh_mix(even.pop())
    for r in even:hh_pure(r)
    hh_pure(0)
    if ell==0:
        if not cross:return hh
        a,b=cross
        return hh+[(a,tile(a,2,1))]+ll+[(b,tile(b,1,2))]
    if ell==1:
        a,=cross
        return hh+[(a,tile(a,2,1))]+ll
    a,b=cross
    return ll+[(a,tile(a,1,2))]+hh+[(b,tile(b,2,1))]

def checks():
    intervals=pairs=0
    for n in range(1,10):
      for w in product((1,2),repeat=n):
        for p in range(n):
          for r in range(0,n*2,2):
            q=step(w,p,r)
            if q<n:
                s=step(w,q,r+1)
                if s<n:
                    assert 4*r+4-sum(w[p:s])<=2*counts(w[p:s])[1],(w,p,r,q,s)
                    pairs+=1
        for x in range(n):
          for y in range(x,n):
            m=sum(w[x:y+1]);t=counts(w[x:y+1])[0]
            for c in range(x,y+1):
                r=max(sum(w[x+1:c+1]),sum(w[c:y]));odd=r%2
                z=m-(2*r+2-odd)
                assert z<=t and 2*z<=t+2*odd-(4-w[x]-w[y]),(w,x,y,c,r)
                intervals+=1
    print('Literal interval-center checks:',intervals,'; nonfinal pairs:',pairs,flush=True)
    cs=0
    for B in range(2,51):
        for ell in (0,1,2):
            for R in range(ell%2,2*B+7,2):
                tiles=construct(B,R,ell);w=[v for _,tile_ in tiles for v in tile_]
                assert sorted(r for r,_ in tiles)==list(range(B))
                assert counts(w)[0]<=R and (w[0]==1)+(w[-1]==1)==ell,(B,R,ell)
                assert sum(w)==cap(B,R,ell),(B,R,ell,sum(w),cap(B,R,ell))
                for r,t in tiles:assert step(t,0,r)==len(t),(r,t)
                cs+=1
    print('Constructed envelopes:',cs,flush=True)
    cases=0
    for B in (2,3,4):
        mx=B*B+2*B-1 if B<4 else 16
        def words(remaining,w=()):
            if not remaining:yield w
            else:
                yield from words(remaining-1,w+(1,))
                if remaining>=2:yield from words(remaining-2,w+(2,))
        for S in range(2,mx+1):
            for w in words(S):
                if len(w)<2:continue
                if exact(w,B):
                    R=counts(w)[0];ell=(w[0]==1)+(w[-1]==1)
                    assert S<=cap(B,R,ell),(B,S,w)
                cases+=1
    print('Small literal words (all, including infeasible):',cases,flush=True)
    w=[1]*18+[2]*14+[1]*18
    p=0
    for r in range(8):p=step(w,p,r)
    assert sum(w[:p])==62
    print('Both-direction ascending sweep example: H=8, mass=64, reach=62.')

if __name__=='__main__':checks()
