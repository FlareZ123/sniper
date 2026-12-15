#!/usr/bin/env python3
"""Exact Vandermonde relocation, full reconstruction, and fast scalar certificates."""
from InternalGeneral45 import *
from math import lcm

def allocations(a,b,d,c,st=None,full=False,why=False):
    q=b+d;p=c+a;A=max(q,p);B=C(q,b);m=min(b,c);mp=min(q,c);s=a-1
    st=list(st if st is not None else stocks(a,b,d,c));f=rising(1,a,-1);g=bn(f,A)
    delta=[C(q,l)*C(p,l+a) for l in range(mp+1)]
    h=[[max(0,ceil(margin(a,j+1)-de*g[j+1])) for j in range(a)] for de in delta]
    # Exact Vandermonde constant relocation with literal carrier.
    G0=tuple(range(p-a+1,p+1));Gpoly=wordpoly(G0)
    signed=add(scale(f,delta[0]),scale(Gpoly,-1));assert signed[0]==0
    P=signed[1:];need0=-P[0];assert need0>0
    assert st[0][0]>=B*need0,('Vandermonde',a,b,d,c)
    donor0=constant_plan(need0,s,A);base=constant_plan(st[0][0]-B*need0,s,A)
    DP=plan_coeff(donor0,s);basepoly=add(plan_coeff(base,s),scale(DP,B))
    dif=add(st[0],scale(basepoly,-1));assert dif[0]==0
    st[1]=add(st[1],mul(dif[1:],(1,1)))
    P=add(P,DP);assert P[0]==0
    h[0]=[0]+[max(0,ceil(margin(s,j)-v)) for j,v in enumerate(bn(P,A)) if j]
    for j in range(1,a):st[1]=add(st[1],scale(wordpoly((0,)*(j-1)+(1,)+(A,)*(s-j)),-B*h[0][j]))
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
    for w,n in donor0.items():assert transport(out,S,R,n,A,(0,)+w)==B*n
    for j,n in enumerate(h[0]):
        if n:assert transport(out,S,R,n,A,(0,)+endpoint(s,j,A))==B*n
    add_word(out,R+G0,1)
    for j,n in enumerate(h[0]):P=add(P,scale(wordpoly(endpoint(s,j,A)),n))
    pp=radix(P,A);assert pp is not None
    for w,n in pp.items():add_word(out,(0,)+R+w,n)
    for source,pp in zip(Cs,remplans):
        for w,n in pp.items():add_word(out,(0,0)+source+w,n)
    for l,de in enumerate(delta[1:],1):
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


@lru_cache(None)
def fc(n):return factorial(n)
@lru_cache(None)
def polys(a,i,j):return mul(mul(rising(1,i,-1),rising(1,j,-1)),rising(0,a-1-i-j))
@lru_cache(None)
def bintr(n):return tuple(tuple((-1)**(j-i)*C(n-i,j-i) for i in range(j+1)) for j in range(n+1))

def bnnum(p,A):
    n=len(p)-1;v=[x*A**i for i,x in enumerate(p)]
    return [sum(c*x for c,x in zip(row,v)) for row in bintr(n)]

def fast_stock(a,b,d,c):
    N=a+b+d+c+1; f=fc(N);r=[(0,)*a for _ in range(min(b,c)+1)]
    bcs=[C(b,k) for k in range(len(r))]
    for j in range(a):
        g=(0,)*a
        for i in range(a-j):
            h=a-1-i-j;g=add(g,scale(polys(a,i,j),f//(fc(d+i+1)*fc(b+c+j+1)*fc(h))))
        for k in range(len(r)):r[k]=add(r[k],scale(g,bcs[k]*C(c+j,c-k)))
    return r

def fast(a,b,d,c,st=None):
    q=b+d;p=c+a;A=max(q,p);B=C(q,b);m=min(b,c);mp=min(q,c);s=a-1
    st=list(st if st is not None else fast_stock(a,b,d,c));f=rising(1,a,-1);g=bnnum(f,A);A0=A**a;A1=A**s
    delta0=C(p,a)
    Gpoly=wordpoly(tuple(range(p-a+1,p+1)));signed=add(scale(f,delta0),scale(Gpoly,-1));assert signed[0]==0
    P=signed[1:];need0=-P[0];assert need0>0 and st[0][0]>=B*need0
    DP=plan_coeff(constant_plan(need0,s,A),s);bp=add(plan_coeff(constant_plan(st[0][0]-B*need0,s,A),s),scale(DP,B))
    dif=add(st[0],scale(bp,-1));assert dif[0]==0
    st[1]=add(st[1],mul(dif[1:],(1,1)));P=add(P,DP);assert P[0]==0
    for j,v in enumerate(bnnum(P,A)):
        if j:
            h=max(0,margin(s,j)-v//A1)
            if h:st[1]=add(st[1],scale(wordpoly((0,)*(j-1)+(1,)+(A,)*(s-j)),-B*h))
    L=lcm(*range(1,max(m,mp)+1));av=[0]*a
    for k in range(1,m+1):
        for j,v in enumerate(bnnum(st[k],A)):
            z=v//A1-margin(s,j)
            if z<0:return False
            av[j]+=z*(L//k)
    need=[0]*a
    for l in range(1,mp+1):
        de=C(q,l)*C(p,l+a);w=L//l
        for j in range(a):need[j]+=max(0,margin(a,j+1)-(de*g[j+1])//A0)*w
    over=sum(L//l for l in range(1,mp+1))+2*m*L
    return all(x>=B*(y+over) for x,y in zip(av,need))

def main():
    import argparse
    ap=argparse.ArgumentParser()
    ap.add_argument('--finite-a',type=int);ap.add_argument('--lo',type=int,default=0);ap.add_argument('--hi',type=int,default=63)
    args=ap.parse_args()
    if args.finite_a:
        a=args.finite_a;succ=rad=words=0;bad=[]
        for b,d,c in cases(a,args.lo,args.hi):
            st=fast_stock(a,b,d,c)
            if fast(a,b,d,c,st):
                succ+=1
                if succ<=3 or succ%991==0:
                    assert st==stocks(a,b,d,c)
                    out=allocations(a,b,d,c,st,True);assert out is not None
                    check(a,b,d,c,out)
            else:
                out=radix(quotient(a,b,d,c),max(a+c,b+d))
                if out is None:bad.append((b,d,c));continue
                rad+=1;words+=len(out)
                if rad<=3 or rad%991==0:check(a,b,d,c,out)
        print(f'a={a}: q={args.lo}..{args.hi}, {succ} exact allocations, {rad} direct radix, {words} words; FAILED {len(bad)}',flush=True)
        assert not bad,bad[:100]
        return
    passed=0
    for a in range(2,13):
        for q in (max(a+2,12),24,48,96,192):
            if q<a+2:continue
            for b in sorted(set([a,max(a,q//2),q-2])):
                d=q-b
                for p in sorted(set([max(a+2,q-min(a,d)+1),max(a+2,q),q+b-1])):
                    c=p-a
                    if not (c>=2 and q-min(a,d)+1<=p<q+min(b,c)):continue
                    st=fast_stock(a,b,d,c);assert st==stocks(a,b,d,c)
                    assert fast(a,b,d,c,st) and allocations(a,b,d,c,st) is True
                    passed+=1
    assert passed==459
    for a in range(2,13):
        q=30+a;b=q//2;d=q-b;c=q-a
        out=allocations(a,b,d,c,full=True);assert out is not None
        check(a,b,d,c,out);print('full',a,len(out),flush=True)
    print('PASS 459 exact scalar checks and 11 full word reconstructions',flush=True)
if __name__=='__main__':main()
