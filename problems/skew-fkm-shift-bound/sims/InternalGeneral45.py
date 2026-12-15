#!/usr/bin/env python3
"""Arbitrary fixed internal length: exact Bernstein allocation and certificate."""
from collections import Counter
from fractions import Fraction as F
from math import factorial,ceil,floor
from functools import lru_cache
from FourRunRankOne45 import add,scale,mul,rising,chain,C,stocks,quotient,evaluate,order_count
from InternalUnit45 import add_word,transport,product
from InternalThree45 import radix

def wordpoly(w):return product(tuple(sorted(w)))
def plan_coeff(plan,degree):
    p=(0,)*(degree+1)
    for w,n in plan.items():
        assert len(w)==degree and n>0
        p=add(p,scale(wordpoly(w),n))
    return p

@lru_cache(None)
def margin(n,j):return j*n-j*(j-1)//2

def bn(p,A):
    n=len(p)-1
    return tuple(sum(F((-1)**(j-i)*C(n-i,j-i)*p[i],A**(n-i)) for i in range(j+1)) for j in range(n+1))

def endpoint(n,j,A):return (0,)*j+(A,)*(n-j)

def threshold(a):
    s=a-1;U=C(s+3,3);L=2*4**s*factorial(s)*s;G=2**a*factorial(a+1);F0=2**(2*a)*factorial(a+1);E=1+a*(a+1)//2
    T=2*((1+2**s)*U+s*4**s)+2**(s+1)*s*(G+E)
    return max(4096*a**3,8*F0*(E+4),4*T*L,4*2**s*(U+1)*L,8*2**s*E*L,64*G*L)

def constant_plan(x,s,A):
    out=Counter();w=endpoint(s,0,A);n,r=divmod(x,A**s);add_word(out,w,n)
    for i in range(s-1,-1,-1):
        z,r=divmod(r,A**i)
        if z:add_word(out,(A,)*i+(z,)+(1,)*(s-i-1),1)
    assert r==0
    return out

def allocations(a,b,d,c,st=None,full=False,why=False):
    q=b+d;p=c+a;A=max(q,p);B=C(q,b);m=min(b,c);mp=min(q,c);s=a-1
    st=list(st if st is not None else stocks(a,b,d,c));f=rising(1,a,-1);g=bn(f,A)
    delta=[C(q,l)*C(p,l+a) for l in range(mp+1)]
    h=[[max(0,ceil(margin(a,j+1)-de*g[j+1])) for j in range(a)] for de in delta]
    base=constant_plan(st[0][0],s,A);ep=endpoint(s,0,A)
    if base[ep]<B*h[0][0]:return ('base',) if why else None
    basepoly=plan_coeff(base,s);dif=add(st[0],scale(basepoly,-1));assert dif[0]==0
    st[1]=add(st[1],mul(dif[1:],(1,1)))
    for j in range(1,a):st[1]=add(st[1],scale(wordpoly((0,)*(j-1)+(1,)+(A,)*(s-j)),-B*h[0][j]))
    base[ep]-=B*h[0][0]
    if not base[ep]:base.pop(ep,None)
    caps=[];remplans=[]
    for k in range(1,m+1):
        z=[floor(v-margin(s,j)) for j,v in enumerate(bn(st[k],A))]
        if min(z)<0:return ('stock',k,z.index(min(z))) if why else None
        caps.append(z);rem=st[k]
        for j,n in enumerate(z):rem=add(rem,scale(wordpoly(endpoint(s,j,A)),-n))
        rp=radix(rem,A);assert rp is not None,(a,b,d,c,k,rem)
        if full:remplans.append(rp)
    H=sum(F(1,l) for l in range(1,mp+1));over=H+2*m
    for j in range(a):
        avail=sum(F(z[j],B*k) for k,z in enumerate(caps,1));need=sum(F(h[l][j],l) for l in range(1,mp+1))
        if avail<need+over:return ('weight',j) if why else None
    if not full:return True
    R=tuple(range(1,q+1));S=tuple(sorted(tuple(range(1,b+1))+tuple(range(1,d+1))))
    Cs=[tuple(x for i,x in enumerate(S) if i!=S.index(k)) for k in range(1,m+1)]
    Ts=[tuple(x for x in R if x!=l) for l in range(1,mp+1)]
    out=Counter()
    for w,n in base.items():add_word(out,(0,)+S+w,n)
    for j,n in enumerate(h[0]):
        if n:assert transport(out,S,R,n,A,(0,)+endpoint(s,j,A))==B*n
    for source,pp in zip(Cs,remplans):
        for w,n in pp.items():add_word(out,(0,0)+source+w,n)
    for l,de in enumerate(delta):
        p1=scale(f,de)
        for j,n in enumerate(h[l]):p1=add(p1,(0,)+scale(wordpoly(endpoint(s,j,A)),n))
        cert=radix(p1,A);assert cert is not None
        prefix=R if l==0 else (0,)+Ts[l-1]
        for w,n in cert.items():add_word(out,prefix+w,n)
    for j in range(a):
        k=0;w=endpoint(s,j,A)
        for l,Tl in enumerate(Ts,1):
            demand=h[l][j]
            while demand:
                assert k<m,(a,b,d,c,j,l,demand)
                n=min(demand,caps[k][j]*l//(B*(k+1))-1)
                if n<=0:k+=1;continue
                used=transport(out,Cs[k],Tl,n,A,(0,0)+w)
                assert used<=caps[k][j]
                caps[k][j]-=used;demand-=n
                if demand:k+=1
        for source,z in zip(Cs,caps):add_word(out,(0,0)+source+w,z[j])
    return out

def check(a,b,d,c,out):
    q=b+d;A=max(c+a,q);assert all(len(w)==q+a and 0<=min(w)<=max(w)<=A and n>0 for w,n in out.items())
    p=plan_coeff(out,q+a);assert p==quotient(a,b,d,c),(a,b,d,c)
    f=factorial(q+c+a+1);p=mul((0,1),mul(chain(c),p))
    for t in (1,2,3,7):assert evaluate(p,t)==f*order_count(a,b,d,c,t),(a,b,d,c,t)

def cases(a,lo,hi):
    for q in range(max(a+2,lo),hi+1):
        for b in range(a,q-1):
            d=q-b
            for p in range(max(a+2,q-min(a,d)+1),q+b):
                c=p-a
                if p<q+min(b,c):yield b,d,c

def check_stock(a,b,d,c,st):
    s=a-1;M=factorial(a+b+d+c+1)//(factorial(d+1)*factorial(b+c+1))
    L=2*4**s*factorial(s)*s;U=C(s+3,3)
    for k,p in enumerate(st):
        norm=M*C(b,k)*C(c,k)
        assert sum(abs(v) for v in p)<=U*norm
        if k:
            assert p[0]>=0 and all(L*v>=norm for v in p[1:]),(a,b,d,c,k,p)

def main():
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--finite-a',type=int);ap.add_argument('--lo',type=int,default=0);ap.add_argument('--hi',type=int,default=30);ap.add_argument('--full',action='store_true');args=ap.parse_args()
    if args.finite_a:
        a=args.finite_a;succ=rad=words=0;fail=[]
        for b,d,c in cases(a,args.lo,args.hi):
            st=stocks(a,b,d,c);check_stock(a,b,d,c,st)
            z=allocations(a,b,d,c,st)
            if z is True:
                succ+=1
                if succ<=3 or succ%991==0:
                    out=allocations(a,b,d,c,st,True);check(a,b,d,c,out)
            else:
                out=radix(quotient(a,b,d,c),max(a+c,b+d))
                if out is None:fail.append((a,b,d,c));continue
                rad+=1;words+=len(out)
                if rad<=3 or rad%991==0:check(a,b,d,c,out)
        print(f'a={a}: q={args.lo}..{args.hi}, {succ} general allocations, {rad} direct radix cases, {words} words, FAILED {len(fail)}',flush=True)
        print('failures',fail[:100],flush=True);assert not fail;return
    fail=Counter();passed=0
    for a in range(2,13):
        succ=0
        for q in (max(a+2,12),24,48,96,192):
            if q<a+2:continue
            for b in sorted(set([a,max(a,q//2),q-2])):
                d=q-b
                for p in sorted(set([max(a+2,q-min(a,d)+1),max(a+2,q),q+b-1])):
                    c=p-a
                    if not (c>=2 and q-min(a,d)+1<=p<q+min(b,c)):continue
                    st=stocks(a,b,d,c);check_stock(a,b,d,c,st)
                    z=allocations(a,b,d,c,st,why=True)
                    if z is True:succ+=1;passed+=1
                    else:fail[(a,z[0])]+=1
        print(a,'success',succ,'failures',[(k,v) for k,v in fail.items() if k[0]==a],flush=True)
    print('total',passed,fail,flush=True)
    assert passed==444 and sum(fail.values())==15 and all(k[1]=='base' for k in fail)
    for a in range(2,13):
        q=30+a;b=q//2;d=q-b;c=q-a
        z=allocations(a,b,d,c,full=True);assert z is not None
        check(a,b,d,c,z);print('full',a,len(z),flush=True)
    print('PASS general exact allocation and marked positivity checks',flush=True)

if __name__=='__main__':main()
