#!/usr/bin/env python3
"""Exact profile completion for the fixed-B repeated-long scalar certificate."""
from short_even54_b5 import *
import ast

@cache(None)
def prefix(n,aug):
    if n==0:return ((0,0,0),)
    if n==1:return ((aug,aug,(1+aug)%2),)
    return tuple(sorted({(a+b,r+(b and o),(1-o) if b else 1)
                         for a,r,o in prefix(n-1,aug) for b in (0,1)}))
@cache(None)
def profiles(maxm,first,aug):
    out=set()
    for m in range(1,maxm+1):
        q=max(1,m-B)
        for a,r,o in prefix(q,aug):
            for bits in product((0,1),repeat=m-q):
                prev=[(a,r,o)]
                for b in bits:
                    a0,r0,o0=prev[-1]
                    prev.append((a0+b,r0+(b and o0),(1-o0) if b else 1))
                A,R,_=prev[-1];data=[]
                for s in range(1,B+1):
                    k=m-s
                    if k<first:data.extend((-1,0,0));continue
                    if k==0:a1=r1=0
                    else:a1,r1,_=prev[k-q];a1-=aug
                    pp=sum(bits[-(s-1):]) if s>=2 else 0
                    data.extend((R-r1,a1,s-pp))
                out.add((m,A,R,A-aug,*data))
    return tuple(sorted(out))
def literal_profile_check():
    for m in range(1,11):
      for first,g in ((0,0),(1,0),(1,1)):
        out=set()
        for bits in product((0,1),repeat=m-1):
            def ar(k):
                if k==0:return 0,0
                b=(1,)*g+bits[:k-1]
                run=1;rank=0
                for x in b:
                    if x:run+=1
                    else:rank+=run//2;run=1
                return sum(b),rank+run//2
            A,R=ar(m);data=[]
            for s in range(1,B+1):
                k=m-s
                if k<first:data.extend((-1,0,0));continue
                aa,rr=ar(k)
                data.extend((R-rr,aa-(g if k else 0),s-sum(bits[-(s-1):]) if s>=2 else s))
            out.add((m,A,R,A-g,*data))
        assert {p for p in profiles(m,first,g) if p[0]==m}==out
    print('PASS literal profile equivalence m<=10',flush=True)
@cache(None)
def rankpoly(ps):
    # g_l = l! [X^l] product( sum_{i=0}^p comb(p,i) X^i/i! )
    coeff=[1]
    for p in ps:
        new=[0]*(len(coeff)+p)
        for l,v in enumerate(coeff):
            for i in range(p+1):new[l+i]+=C(l+i,i)*C(p,i)*v
        coeff=new
    return tuple(coeff)
@cache(None)
def waterfill(n,ps):
    # Minimum factorial product with capped chains ps and one uncapped inherited chain.
    if n<0:return 0
    caps=list(ps)+[n];levels=[0]*len(caps);D=1
    for _ in range(n):
        i=min((i for i in range(len(caps)) if levels[i]<caps[i]),key=levels.__getitem__)
        levels[i]+=1;D*=levels[i]
    return D
@cache(None)
def exact_unit_bound(t,z,x,ps):
    root_units=t-B-x;need=z-root_units
    if need<0:return 0,0
    ans=0
    for l,g in enumerate(rankpoly(ps)):
        nu=need-l
        if nu>=0:ans+=g*(fac(z)//(fac(l)*fac(nu)))
    return ans,waterfill(need,ps)

def check_profile(cell):
    h,d,a,u,L,R,A,K=cell[:8];r=a+u;t=h+d-r;g=int(a==1 and L==1)
    D=1 if g else fac(a+1)//(L+1)
    scale=fac(B)*D*2**R;ef=prod(range(u+1,u+B+1))*fac(h+d-B-u);target=scale*fac(h)
    k0=h+1-d;k1=h+2-d;A0=A-g
    fs=profiles(t-K+1,1,g);gs=profiles(t-K+1,0,0)
    count=0;bad=[];maxnum=0
    def evaluate(ps):
        nonlocal count,maxnum
        count+=1
        coeff=[1]+[0]*B
        for p in ps:
            new=coeff.copy()
            for s in range(1,B+1):
                l=p[4+3*(s-1)]
                if l<0:break
                for q in range(s,B+1):new[q]+=C(q,s)*2**l*coeff[q-s]
            coeff=new
        if ef*coeff[B]<=target:maxnum=max(maxnum,ef*coeff[B]);return
        cs=[]
        def pos(i,left,inds,loss,den,x,rankcaps):
            if left==0:
                cs.append((inds,fac(B)*2**loss//den,x,tuple(sorted(rankcaps))));return
            for j in range(i,K):
                p=ps[j]
                for s in range(1,left+1):
                    l,xx,pp=p[4+3*(s-1):7+3*(s-1)]
                    if l<0:break
                    pos(j+1,left-s,inds+(j,),loss+l,den*fac(s),x-(p[3]-xx),rankcaps+(pp,))
        pos(0,B,(),0,1,A0,())
        assert coeff[B]==sum(w for _,w,_,_ in cs)
        # Group by exact suffix profile; evaluate each potential terminal cluster.
        groups=Counter((w,x,rp) for _,w,x,rp in cs)
        sel=[Counter() for _ in ps]
        for inds,w,x,rp in cs:
            for i in inds:sel[i][(w,x,rp)]+=1
        unique=[i for i in range(1,K) if i==1 or ps[i]!=ps[i-1]]
        zlo=max(1,min(t-B-x for w,x,rp in groups))
        for z in range(zlo,k1+1):
            dd={};b0=0
            for (w,x,rp),n in groups.items():
                uu,div=exact_unit_bound(t,z,x,rp)
                if not div:continue
                bb=[min(ef*w,scale*(caps(k,z)//div)) for k in (k0,k1)]
                rr=[scale*min(uu,fac(z)*C(k-1,z-1)//div) for k in (k0,k1)]
                dd[(w,x,rp)]=(bb,rr);b0+=n*bb[0]
            def combine(c0,c1,mask0,mask1):return min(c0,mask0)+min(c1,mask1)
            mask=[scale*max_mask(h,d,r,z,0,k) for k in (k0,k1)]
            mx=min(b0,mask[0]);worst=-1
            for term in unique:
                x0=sum(n*dd[key][0][0] for key,n in sel[term].items() if key in dd)
                x1=sum(n*dd[key][0][1] for key,n in sel[term].items() if key in dd)
                val=combine(b0-x0,x1,*mask)
                if val>mx:mx=val;worst=term
            if mx<=target:maxnum=max(maxnum,mx);continue
            for j in range(k1-z+1):
                W=fac(j+1)
                vv={key:tuple(min(bb[de],rr[de]*W) if j<=k0+de-z else 0 for de in (0,1)) for key,(bb,rr) in dd.items()}
                common=sum(groups[key]*v[0] for key,v in vv.items())
                mask=[scale*max_mask(h,d,r,z,j,k) for k in (k0,k1)]
                mx=min(common,mask[0]);worst=-1
                for term in unique:
                    x0=sum(n*vv[key][0] for key,n in sel[term].items() if key in vv)
                    x1=sum(n*vv[key][1] for key,n in sel[term].items() if key in vv)
                    val=combine(common-x0,x1,*mask)
                    if val>mx:mx=val;worst=term
                maxnum=max(maxnum,mx)
                if mx>target:
                    bad.append((ps,z,j,worst,mx,target));return
    def go(ps,lo,m,aa,rr,k):
        if k==0:
            if m==aa==rr==0:evaluate(ps)
            return
        if m<k or aa<0 or rr<0 or aa>m-k or not rr<=aa<=2*rr:return
        for ix in range(lo,len(gs)):
            p=gs[ix];s,b,c=p[:3]
            if s>m-k+1:break
            if b<=aa and c<=rr:go(ps+(p,),ix,m-s,aa-b,rr-c,k-1)
    for p in fs:
        m,aa,rr=p[:3];go((p,),0,t-m,A-aa,R-rr,K-1)
    return count,maxnum,target,bad

def main():
    literal_profile_check()
    cells=[ast.literal_eval(line) for line in open('/tmp/bad54_'+str(B)+'.txt') if line.strip()]
    lo=int(sys.argv[2]) if len(sys.argv)>2 else 0
    hi=int(sys.argv[3]) if len(sys.argv)>3 else len(cells)
    total=0;fail=[];t0=time.time();bestn=0;bestd=1
    for i,c in enumerate(cells[lo:hi],lo):
        n,m,den,bad=check_profile(c);total+=n
        if m*bestd>bestn*den:bestn,bestd=m,den
        if bad:
            fail.append((c,bad));print('FAIL',i,c,n,len(bad),bad[0],flush=True)
        if i%10==0 or i+1==hi:print('PROFILE',i,total,len(fail),'sec',round(time.time()-t0,1),flush=True)
    print('PROFILE TOTAL',lo,hi,total,len(fail),'MAX',bestn,bestd,'sec',round(time.time()-t0,1),flush=True)
    open('/tmp/fail54_'+str(B)+'.txt','w').write(repr(fail))
    assert not fail
if __name__=='__main__':main()
