#!/usr/bin/env python3
"""Independent review A and conditional minimizer finite obligations (stdlib)."""
from fractions import Fraction as F
from math import factorial as fac, comb, prod
from itertools import permutations
from collections import defaultdict

def order(xs):
    return tuple(sorted(range(len(xs)), key=xs.__getitem__))

def rot(a):
    return a[-1:]+a[:-1]

def reps(k):
    return (a for a in permutations(range(k)) if a < tuple(k-1-x for x in a))

def overlap(a,b,d):
    k=len(a)
    A=sorted(range(k),key=lambda i:a[i])
    B=sorted(range(d,k+d),key=lambda i:b[i-d])
    SA=[i for i in A if i>=d]; SB=[i for i in B if i<k]
    if SA!=SB: return 0
    ai=bi=0; z=1
    for anchor in SA+[None]:
        na=A.index(anchor) if anchor is not None else k
        nb=B.index(anchor) if anchor is not None else k
        x,y=na-ai,nb-bi
        z*=comb(x+y,x)
        ai,bi=na+1,nb+1
    return z

def c1(a):
    b=rot(a)
    return overlap(a,a,1)+overlap(b,a,1)-overlap(a,b,1)-overlap(b,b,1)

def prefix(a,h,R):
    k=len(a); b=rot(a); aa,bb=order(a),order(b)
    states={(a[1:],0,(0,)*(k-1)+(-1,)):1,
            (b[1:],0,(0,)*(k-1)+(-1,)):1}
    cc=[0]*R; tt=[-2]+[0]*(R-1); reach=F(0)
    for d in range(1,R):
        nn=k+d-1; nxt=defaultdict(int); nr=0
        for (s,g,hs),cnt in states.items():
            for r in range(nn+1):
                w=tuple(x+(x>=r) for x in s)+(r,)
                tag=order(w)
                if tag==aa or tag==bb:
                    bit=hs[0]; weight=bit-hs[-1]
                    tt[d]+=cnt*weight
                    cc[d]+=cnt*weight*(1 if tag==aa else -1)
                    if d>=h and d-g-1<h: nr+=cnt
                    gg=0
                else:
                    bit=hs[-1]; gg=g+1
                    if gg==k-1: continue
                nxt[(w[1:],gg,hs[1:]+(bit,))]+=cnt
        reach+=F(nr,fac(k+d)); states=nxt
    return cc,tt,reach

def bounds(k):
    p=F(2,fac(k)); l=F(8,7) if k==4 else 1/(1-2*p)
    L=2*k-2; q=(k-1)*p
    block=sum(l**i for i in range(L))/(1-q*l**L)
    return p,l,block

def weighted_review(a):
    k=len(a); b=rot(a); p,l,block=bounds(k); d1=c1(a)
    if k>=6:
        return F(d1,k+1)-sum(F((overlap(a,b,d)+overlap(b,b,d))*fac(k),fac(k+d))*l**(d-1) for d in range(2,k))-fac(k)*p*p*l**(k-1)*block
    h=10 if k==4 else 1; R=h+2*k-2
    cc,tt,reach=prefix(a,h,R)
    assert cc[1]==d1
    v=[F(fac(k)*cc[d],fac(k+d)) for d in range(1,R)]
    minima=[]
    for j in range(len(v)):
        z=v[j]
        for i in range(j-1,-1,-1): z=v[i]+min(z,l*z)
        minima.append(z)
    return min(minima+[minima[-1]-fac(k)*reach*p*l**(R-1)*block])

def mul(P,Q):
    R=defaultdict(F)
    for a,c in P.items():
        for b,d in Q.items():
            R[tuple(x+y for x,y in zip(a,b))]+=c*d
    return {i:c for i,c in R.items() if c}

def add(P,Q,scale=1):
    P=P.copy()
    for i,c in Q.items(): P[i]=P.get(i,0)+scale*c
    return {i:c for i,c in P.items() if c}

u,v,w,t=[{tuple(int(i==j) for i in range(4)):F(1)} for j in range(4)]
def minus(P,Q): return add(P,Q,-1)

# out side, raw rank-order tag, input side, affine gap maps, integration bound coordinate
maps=[
(0,(1,2,0),1,(t,minus(add(u,v),t),w),0),
(0,(0,2,1),1,(add(u,t),minus(v,t),w),1),
(0,(0,1,2),0,(add(u,v),t,minus(w,t)),2),
(1,(2,1,0),1,(t,minus(u,t),add(v,w)),0),
(1,(2,0,1),0,(u,t,minus(add(v,w),t)),1),
(1,(1,0,2),0,(u,add(v,t),minus(w,t)),2)]

def power(P,n):
    R={(0,)*4:F(1)}
    for _ in range(n): R=mul(R,P)
    return R

def advance(P,a,b):
    R=[{},{}]
    for out,tag,inp,forms,s in maps:
        if tag in (a,b): continue
        for powers,c in P[inp].items():
            X={(0,)*4:c}
            for form,n in zip(forms,powers): X=mul(X,power(form,n))
            for j,h in X.items():
                z=list(j[:3]); z[s]+=j[3]+1; z=tuple(z)
                R[out][z]=R[out].get(z,0)+h/(j[3]+1)
    return [{i:c for i,c in x.items() if c} for x in R]

def integrated(P):
    return sum(c*F(prod(fac(i) for i in j),fac(sum(j)+2)) for p in P for j,c in p.items())

def elevate(P):
    R=[{},{}]
    for i,p in enumerate(P):
        for j,c in p.items():
            for s in range(3):
                z=list(j); z[s]+=1; z=tuple(z)
                R[i][z]=R[i].get(z,0)+c
    return [{i:c for i,c in x.items() if c} for x in R]

def cone_review():
    cases=[
        ((0,1,2),4,0,(9,11),[F(1,8),F(1,20),F(31,720)]),
        ((0,2,1),8,0,(44,43),[F(1,24),F(1,60),F(1,144),F(11,2520),F(17,6720),F(587,362880),F(103,90720)]),
        ((1,0,2),6,4,(66,55),[F(1,24),F(1,60),F(1,80),F(7,720),F(1,168)])]
    for a,d,e,counts,expected in cases:
        b=rot(a); P=[{},{}]
        for out,tag,inp,forms,s in maps:
            if tag in (a,b): P[out][tuple(int(i==s) for i in range(3))]=F(1 if tag==b else -1)
        vals=[]
        for i in range(2,d+1): P=advance(P,a,b); vals.append(integrated(P))
        for _ in range(e): P=elevate(P)
        assert vals==expected and tuple(map(len,P))==counts
        assert all(c>0 for p in P for c in p.values())
        print("cone",a,counts,vals)

def conditional(k):
    p,l,block=bounds(k)
    H=F(8*(k-1),fac(k)-2*(k-1))
    R=4*F(k*k,(2*k-1)*fac(k))+H
    U=F(6*(k+3),(k+2)*(k-1))+F(3,k+2)*F(4,k+3)**(k-3)+(k+1)*H
    f=lambda d:F(comb(2*d,d)*fac(k),fac(k+d))
    hw=fac(k)*p*p*l**k*block
    sw=sum(f(d)*l**d*(F(3,2) if d==k-1 else 1) for d in range(2,k))
    rw=4*f(k-1)*l**(k-1)+hw
    um=(l/(k+1)+rw)/(2-3*l/(k+1)-rw)
    return l,H,R,U,hw,sw,rw,um

def companion():
    k=8; l,H,R,U,hw,sw,rw,um=conditional(k)
    gaps=[]; exceptional=[]
    for a in reps(k):
        b=rot(a); c=c1(a)
        if c==1:
            exceptional.append(a); continue
        D=F(c,k+1)-sum(F((overlap(a,b,d)+overlap(b,b,d))*fac(k),fac(k+d))*l**d for d in range(2,k))-hw
        gaps.append(D/(2+hw)-um)
    assert len(gaps)==20159 and len(exceptional)==1
    assert min(gaps)>F(29,1000)
    print("k=8 conditional minimum gap > 29/1000")
    l,H,R,U,hw,sw,rw,um=conditional(9)
    assert (2-10*(sw+hw))/(2+hw)-um>F(33,1000)
    M=F(102,100)
    assert 1-3*(l-1)*11*12-2*M*R*10*11*12>F(3,8)
    l,H,R,U,hw,sw,rw,um=conditional(10)
    assert (2-M*U)/(2+M*H)-(l+11*M*R)/(2-3*l/11-M*R)>F(52,1000)
    print("k=9 and k=10 exact comparison margins PASS")

def main():
    expected=[
        F(263137366659566574857196511,2429794594922523719684668875),
        F(1056607586597614483749403,27025898869715543881336968),
        F(28010596832658783587126517989807,478239824373573482081741715610334),
        F(434974169212453221911231078441923596320274202362219847,5205057853819231680922846896751987269077660952233933176)]
    for k,target in zip(range(4,8),expected):
        vals=[weighted_review(a) for a in reps(k)]
        assert len(vals)==fac(k)//2 and min(vals)==target and target>0
        print("weighted",k,len(vals),target,flush=True)
    cone_review(); companion()

if __name__=="__main__": main()
