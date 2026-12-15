#!/usr/bin/env python3
"""Internal length four: exact cubic Bernstein stock and integer certificates."""
from collections import Counter
from fractions import Fraction as F
from math import factorial,ceil
import argparse
from FourRunRankOne45 import stocks,quotient,mul,add,scale,chain,rising,evaluate,order_count
from InternalUnit45 import C,add_word,transport,product
from InternalThree45 import Poly,radix

def prod(xs):
    r=1
    for x in xs:r*=x
    return r

def tail_numerators(b,d,c,A,m):
    q=b+d; N=q+c+5;D=d+2;E=b+c+2
    H=6*prod(D+i for i in range(3))*prod(E+j for j in range(3))
    st=[Poly() for _ in range(4)]
    for i in range(4):
        for j in range(4-i):
            h=3-i-j
            w=(6//(factorial(j)*factorial(h)))*prod(D+u for u in range(i,3))*prod(E+u for u in range(j,3))*prod(c+1+u for u in range(j))
            pol=mul(mul(rising(1,i,-1),rising(1,j,-1)),rising(0,h))
            for e,x in enumerate(pol):st[e]+=w*x
    a0,a1,a2,a3=st;A2=A*A;A3=A2*A
    Rn=24*prod(N-i for i in range(4))*prod(b+c+1+i for i in range(1,m+1))
    Rd=(m+1)*prod(c+1+i for i in range(4))*prod(b+i for i in range(1,m+1))
    return [a0*Rn-56*H*Rd,(a1*A-3*a0)*Rn-H*Rd*A,
            (a2*A2-2*a1*A+3*a0)*Rn-14*H*Rd*A2,
            20*(a3*A3-a2*A2+a1*A-a0)*Rn-H*Rd*A3]

def check_tail():
    x,y,z=[Poly({tuple(int(i==j) for i in range(3)):1}) for j in range(3)]
    n=terms=0
    for m in (2,3,4):
        for e in range(-m+1,4):
            free=[0,1] if e==3 else [0]
            if m==4:free.append(2)
            sh=ceil(F(64-4-m,len(free)))
            for v in free:
                xx=x+(sh if v==0 else 0);yy=y+(sh if v==1 else 0);zz=z+(sh if v==2 else 0)
                d=m if m<4 else m+zz;b=4+xx+yy if e==3 else 4+xx
                p=b+d+e+(xx if e==3 else 0);c=p-4;A=p if e>=0 else b+d
                for k,P in enumerate(tail_numerators(b,d,c,A,m)):
                    assert P.p and min(P.p.values())>=0,(m,e,v,k)
                    n+=1;terms+=len(P.p)
    assert (n,terms)==(112,17924)
    q=64;c=q-7
    ratio=512*F((q+1)**2*(q+2)*(q+3)*(q+4),(q+7)**5)*F(q-3,q-2)*(1-F(840,(c+4)*(c+5)*(c+6)*(c+7)))**2/(1+3*(F(1,q+2)+F(1,c+2)+F(2,(q+2)*(c+2))))
    assert ratio>320
    a=F(13,30);A=64
    assert (F(1,4)-65*a/160-3*a/A)*A>3
    assert (F(3,20)-38*a/160-2*F(4,3)/A)*A*A>5
    assert (F(19,1200)-2*a/160-F(1,2)/A-a/A**3)*A**3>6
    assert C(A-3,4)>=A**3
    assert F(2)-F(76,A)>F(4,5)
    print(f'PASS {n} unbounded symbolic inequalities, {terms} nonzero terms; marked rational margins',flush=True)

K=(100,65,38,2)
KW={(4,5,5):1,(0,0,24):1}
OW={(1,2,3,4):1,(0,0,5,13):1,(0,0,0,0):1}

def wp(w):return product(tuple(sorted(w)))

def plan_coeff(plan,degree):
    r=(0,)*(degree+1)
    for w,m in plan.items():
        assert len(w)==degree and m>0
        r=add(r,scale(wp(w),m))
    return r

def base_plan(p,A):
    delta=C(p,4);base=tuple(range(p-3,p+1));g=wp(base)
    s=ceil(F(50*delta+g[1],A**3));n=ceil(F(12*delta+g[3],A))
    donor=add(scale(wp((A,A,A)),s),scale(wp((0,0,A)),n))
    r=add(add(scale(rising(1,4,-1),delta),(0,)+donor),scale(g,-1))
    assert r[0]==0
    pp=radix(r[1:],A)
    if pp is None:return None
    out=Counter();add_word(out,base,1)
    for w,m in pp.items():add_word(out,(0,)+w,m)
    assert plan_coeff(out,4)==add(scale(rising(1,4,-1),delta),(0,)+donor)
    return s,n,donor,out

def separated(b,d,c,st,construct=False):
    q=b+d;p=c+4;A=max(p,q);B=C(q,b);m=min(b,c)
    if A<24:return None
    bp=base_plan(p,A)
    if bp is None:return None
    s,n,donor,base=bp
    rem=radix(add(st[0],scale(donor,-B)),A)
    if rem is None:return None
    stock=[];remplans=[]
    for g in st[1:]:
        z=max(0,g[0]//160);pp=radix(add(g,scale(K,-z)),A)
        if pp is None:
            lo=0;hi=z
            while lo<hi:
                mid=(lo+hi+1)//2
                if radix(add(g,scale(K,-mid)),A) is None:hi=mid-1
                else:lo=mid
            z=lo;pp=radix(add(g,scale(K,-z)),A)
        if pp is None:return None
        assert plan_coeff(pp,3)==add(g,scale(K,-z))
        stock.append(z);remplans.append(pp)
    assert plan_coeff(rem,3)==add(st[0],scale(donor,-B))
    de=[C(q,l)*C(p,l+4) for l in range(1,min(q,c)+1)]
    W=sum(F(x,l) for l,x in enumerate(de,1));over=sum(F(1,l) for l in range(1,len(de)+1))+2*m
    if sum(F(x,B*k) for k,x in enumerate(stock,1))<W+over:return None
    if not construct:return True
    R=tuple(range(1,q+1));S=tuple(sorted(tuple(range(1,b+1))+tuple(range(1,d+1))))
    Cs=[tuple(x for i,x in enumerate(S) if i!=S.index(k)) for k in range(1,m+1)]
    Ts=[tuple(x for x in R if x!=l) for l in range(1,len(de)+1)]
    out=Counter()
    for w,h in rem.items():add_word(out,(0,)+S+w,h)
    for w,h in base.items():add_word(out,R+w,h)
    for w,h in [((A,A,A),s),((0,0,A),n)]:
        if h:assert transport(out,S,R,h,A,(0,)+w)==B*h
    for source,pp in zip(Cs,remplans):
        for w,h in pp.items():add_word(out,(0,0)+source+w,h)
    k=0
    for l,(target,D) in enumerate(zip(Ts,de),1):
        for w,h in OW.items():add_word(out,(0,)+target+w,D*h)
        while D:
            assert k<m,(b,d,c,l,D)
            n=min(D,stock[k]*l//(B*(k+1))-1)
            if n<=0:k+=1;continue
            used=transport(out,Cs[k],target,n,A,(0,0)+(4,5,5))
            assert transport(out,Cs[k],target,n,A,(0,0)+(0,0,24))==used
            stock[k]-=used;D-=n
            if D:k+=1
    for source,n in zip(Cs,stock):
        for w,h in KW.items():add_word(out,(0,0)+source+w,n*h)
    return out

def check_words(out,b,d,c):
    q=b+d;A=max(q,c+4);assert out is not None
    assert all(len(w)==q+4 and 0<=min(w)<=max(w)<=A and n>0 for w,n in out.items())
    p=plan_coeff(out,q+4);assert p==quotient(4,b,d,c),(b,d,c)
    f=factorial(q+c+5);p=mul((0,1),mul(chain(c),p))
    for t in (1,2,3,7):assert evaluate(p,t)==f*order_count(4,b,d,c,t),(b,d,c,t)

def cases(maxq):
    for q in range(6,maxq+1):
        for b in range(4,q-1):
            d=q-b
            for p in range(max(6,q-min(4,d)+1),q+b):
                c=p-4
                if p<q+min(b,c):yield b,d,c

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--lo',type=int,default=6);ap.add_argument('--hi',type=int,default=63);ap.add_argument('--sample',type=int,default=5);ap.add_argument('--tail-only',action='store_true');a=ap.parse_args()
    assert plan_coeff(KW,3)==K
    assert plan_coeff(OW,4)==add(rising(1,4,-1),(0,)+K)
    if a.tail_only:
        check_tail()
        for b,d,c in [(4,60,57),(62,2,119),(32,32,60),(50,20,90),(64,3,124),(50,50,95),(7,75,79)]:
            check_words(separated(b,d,c,stocks(4,b,d,c),True),b,d,c)
        print('PASS 7 explicit large constructive examples',flush=True);return
    scalar=rad=words=literal=0;failed=[]
    for b,d,c in cases(a.hi):
        if b+d<a.lo:continue
        st=stocks(4,b,d,c);A=max(b+d,c+4)
        if separated(b,d,c,st):
            scalar+=1
            if scalar<=a.sample or scalar%997==0:
                check_words(separated(b,d,c,st,True),b,d,c);literal+=4
        else:
            out=radix(quotient(4,b,d,c),A)
            if out is None:failed.append((b,d,c));continue
            rad+=1;words+=len(out)
            assert all(len(w)==b+d+4 and 0<=min(w)<=max(w)<=A and n>0 for w,n in out.items())
            if rad<=a.sample or rad%997==0:
                check_words(out,b,d,c);literal+=4
    print(f'PASS q={a.lo}..{a.hi}: {scalar} scalar stock certificates, {rad} full radix certificates ({words} words), {literal} independent weak-map evaluations; FAILED {len(failed)}',flush=True)
    if failed:print('failed first 100',failed[:100],flush=True)
    assert not failed
if __name__=='__main__':main()
