#!/usr/bin/env python3
"""Exact certificate for A13's mixed B<=3 short-even theorem."""
from math import comb,factorial as fac
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from itertools import product, permutations

B=3
@lru_cache(None)
def F(C):
    return max(Fraction(comb(max(0,2*R+C)+2,3),2**R)
               for R in range(max(20,20-C)))

@lru_cache(None)
def caps(k,z):
    if z>k or z<1:return 0
    m=k-z
    A=fac(z)*fac(m)*2**m
    if m>z:A=min(A,max(2*z*fac(k-1),fac(z)*fac(m+1)))
    return min(A,fac(k))

def analytic_bases():
    assert 11*12*13*comb(22,3)<=fac(10)
    for d,H in ((1,12),(2,23),(3,90)):
        for a in range(10):
            for u in range(10-a):
                if d==3 and u==0:continue
                for L in range(a+1):
                    g=int(a==L==1);D=1 if g else fac(a+1)//(L+1)
                    C=2*(a+u)-2*d+2-L-g
                    assert (u+1)*(u+2)*(u+3)*fac(H+d-3-u)*F(C)<=D*fac(H)
    for a in range(10):
        for L in range(a+1):
            g=int(a==L==1);D=1 if g else fac(a+1)//(L+1);C=2*a-4-L-g
            for R in range(40):
                S=max(0,2*R+C)
                if 6*comb(S+2,3)>D*2**R:
                    assert a<=4 and R<=13 and S<=23
            assert 80+C>=7 and 6*comb(82+C,3)<=D*2**40
    for k in (88,89):
        m=k//2
        assert 2**m*k<=2*comb(k,m)
        assert 2**m*k*(k-1)<=8*comb(k,m)
    assert 1+2*276<=90*89
    assert 2*2300+8*276<=90*89*88

@lru_cache(None)
def group(n,even,B):
    ans=[]
    for n3 in range(min(n,B//3)+1):
        for n2 in range(min(n-n3,(B-3*n3)//2)+1):
            for n1 in range(min(n-n3-n2,B-3*n3-2*n2)+1):
                s=n1+2*n2+3*n3;k=n1+n2+n3
                ans.append((s,k,comb(n,n3)*comb(n-n3,n2)*comb(n-n3-n2,n1),
                            even*n1+n2+(1+even)*n3,2**n2*6**n3))
    return ans

@lru_cache(None)
def types(K,J,term,t):
    n0=K-J-(term==0);n1=J-(term==1)
    if min(n0,n1)<0:return ()
    ans=Counter()
    for s0,k0,nc0,l0,d0 in group(n0,0,B):
        for s1,k1,nc1,l1,d1 in group(n1,1,B-s0):
            sT=B-s0-s1
            if sT<0 or (term==-1 and sT):continue
            sel=k0+k1+bool(sT)
            if K+B-sel>t:continue
            lT=(sT+term)//2 if term>=0 else 0
            D=d0*d1*fac(sT);w=6*2**(l0+l1+lT)//D
            assert 6*2**(l0+l1+lT)%D==0
            adj=k1+(term==1 and sT>0)
            ans[(int(sT>0),w,adj)]+=nc0*nc1
    return tuple((delta,w,adj,nc) for (delta,w,adj),nc in ans.items())

def check_scalar(h,d,a,u,L,R,A,K):
    t=h+d-a-u;g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
    scale=6*D*2**R;ef=(u+1)*(u+2)*(u+3)*fac(h+d-B-u);target=scale*fac(h)
    le=2*R-A;zlo=max(1,t-B-A+g);k0=h+1-d;k1=h+2-d
    best=0;worst=None
    for J in range(min(K,le)+1):
        for term in (-1,0,1):
            ts=types(K,J,term,t)
            if not ts:continue
            even=ef*sum(w*n for de,w,adj,n in ts)
            if even<=target:continue
            for z in range(zlo,k1+1):
                c0=scale*caps(k0,z);c1=scale*caps(k1,z);v=[0,0]
                for de,w,adj,n in ts:
                    if z<max(1,t-B-A+g+adj):continue
                    v[de]+=n*min(ef*w,c1 if de else c0)
                if z==k0:v[0]=min(v[0],scale*fac(k0))
                if z==k1:v[1]=min(v[1],scale*fac(k1))
                x=sum(v)
                if x>best:best=x;worst=(J,term,z)
    return best<=target,Fraction(best,target),worst

def residuals(hmax=90):
    pre=0;cnt=0;bad=[]
    for d in (1,2,3):
        for h in range(12,hmax+1):
            for a in range(10):
                for u in range(10-a):
                    t=h+d-a-u
                    if t<4:continue
                    ef=(u+1)*(u+2)*(u+3)*fac(h+d-B-u)
                    for L in range(a+1):
                        g=int(a==1 and L==1);D=1 if g else fac(a+1)//(L+1)
                        C=2*(a+u)-2*d+2-L-g
                        if ef*F(C)<=D*fac(h):pre+=1;continue
                        for R in range((t+g)//2+1):
                            S=max(0,2*R+C)
                            if ef*comb(S+2,3)<=D*2**R*fac(h):continue
                            for A in range(max(R,g),min(2*R,t+g-1)+1):
                                for K in range(2,min(t,(2*h-t)//2+1,A+C,t+g-A)+1):
                                    k0=h+1-d;k1=h+2-d
                                    if comb(K+1,3)*fac(k0)+comb(K+1,2)*fac(k1)<=fac(h):continue
                                    cnt+=1;ok,val,w=check_scalar(h,d,a,u,L,R,A,K)
                                    if not ok:bad.append((h,d,a,u,L,R,A,K,val,w))
            if h%5==0 or h==12:print('d',d,'h',h,'pre',pre,'tested',cnt,'bad',len(bad),flush=True)
    print('SCALAR',pre,cnt,len(bad),flush=True)
    assert (pre,cnt,len(bad))==(50252,170983,184)
    return bad

@lru_cache(None)
def prefix(n,aug):
    if n==0:return ((0,0,0),)
    if n==1:return ((aug,aug,(1+aug)%2),)
    return tuple(sorted({(a+b,r+(b and o),(1-o) if b else 1)
                         for a,r,o in prefix(n-1,aug) for b in (0,1)}))

@lru_cache(None)
def profiles(maxm,first,aug):
    out=set()
    for m in range(1,maxm+1):
        q=max(1,m-3)
        for a,r,o in prefix(q,aug):
            for bits in product((0,1),repeat=m-q):
                prev=[(a,r,o)]
                for b in bits:
                    a0,r0,o0=prev[-1]
                    prev.append((a0+b,r0+(b and o0),(1-o0) if b else 1))
                A,R,_=prev[-1];data=[]
                for s in (1,2,3):
                    k=m-s
                    if k<first:data.extend((-1,0,0));continue
                    if k==0:a1=r1=0
                    else:a1,r1,_=prev[k-q];a1-=aug
                    pp=sum(bits[-(s-1):]) if s>=2 else 0
                    data.extend((R-r1,a1,s-pp))
                out.add((m,A,R,A-aug,*data))
    return tuple(sorted(out))


def literal_profile_check():
    # Independently construct each binary gap pattern and recompute run ranks.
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
                    data.extend((R-rr,aa-(g if k else 0),
                                 s-sum(bits[-(s-1):]) if s>=2 else s))
                out.add((m,A,R,A-g,*data))
            assert {p for p in profiles(m,first,g) if p[0]==m}==out
    print('PASS literal profile equivalence m<=10',flush=True)

def check_profile(cell):
    h,d,a,u,L,R,A,K=cell[:8];t=h+d-a-u;g=int(a==1 and L==1)
    D=1 if g else fac(a+1)//(L+1)
    scale=6*D*2**R;ef=(u+1)*(u+2)*(u+3)*fac(h+d-B-u);target=scale*fac(h)
    k0=h+1-d;k1=h+2-d
    cap0=[scale*caps(k0,z) for z in range(k1+1)]
    cap1=[scale*caps(k1,z) for z in range(k1+1)]
    fs=profiles(t-K+1,1,g);gs=profiles(t-K+1,0,0)
    count=0;fails=[]
    def evaluate(ps):
        nonlocal count
        count+=1
        base=t-B-sum(p[3] for p in ps)
        cs=[]
        for i,p in enumerate(ps):
            if p[10]>=0:cs.append(((i,),2**p[10],max(1,base+p[3]-p[11])))
            if p[7]>=0:
                for j,q in enumerate(ps):
                    if j!=i and q[4]>=0:
                        cs.append(((i,j),3*2**(p[7]+q[4]),max(1,base+p[3]-p[8]+q[3]-q[5])))
            if p[4]>=0:
                for j in range(i):
                    q=ps[j]
                    if q[4]<0:continue
                    for k in range(j):
                        v=ps[k]
                        if v[4]>=0:
                            cs.append(((i,j,k),6*2**(p[4]+q[4]+v[4]),max(1,base+p[3]-p[5]+q[3]-q[5]+v[3]-v[5])))
        if ef*sum(w for _,w,_ in cs)<=target:return
        for z in range(max(1,base),k1+1):
            common=0;diff=[0]*K;term0=[0]*K
            for inds,w,zlo in cs:
                if z<zlo:continue
                v0=min(ef*w,cap0[z]);v1=min(ef*w,cap1[z]);common+=v0
                for i in inds:diff[i]+=v1-v0;term0[i]+=v0
            for term in range(1,K):
                v0=common-term0[term];v1=term0[term]+diff[term]
                if z==k0:v0=min(v0,scale*fac(k0))
                if z==k1:v1=min(v1,scale*fac(k1))
                bound=v0+v1
                if bound>target:fails.append((ps,z,term,Fraction(bound,target)))
            bound=min(common,scale*fac(k0)) if z==k0 else common
            if bound>target:fails.append((ps,z,-1,Fraction(bound,target)))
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
    return count,fails

def shape(p):
    m,A,R,A0=p[:4]
    if m==1:return (2,)
    if A0==m-1:return (2,)*m
    if m==2 and A0==0:return (2,0,2)
    raise ValueError(p)

def candidate_shapes(fails):
    ans=set()
    for c,fs in fails:
        h,d,a,u,L,R,A,K=c[:8]
        assert (d,u,L)==(2,0,0)
        for ps,z,i,val in fs:
            assert i>0 and z==h-2
            rem=tuple(shape(p) for j,p in enumerate(ps) if j not in (0,i))
            for mid in set(permutations(rem)):
                sh=(shape(ps[0]),)+mid+(shape(ps[i]),)
                arr=tuple(x for j,s in enumerate(sh) for x in ((0,0) if j else ())+s)
                assert len(arr)==2*h
                ans.add((h,a,arr))
    return ans

def states(fails):
    for h,a,sh in sorted(candidate_shapes(fails)):
        js=[i for i,x in enumerate(sh) if x==0]
        for bits in product((0,1),repeat=len(js)):
            c=list(sh)
            for i,x in zip(js,bits):c[i]=x
            q=0;a0=u=v=0
            for x in c:
                if x==0 and q==0:break
                if x==1:
                    if q==0:a0+=1
                    elif q%2:v+=1
                    else:u+=1
                q=max(0,q+x-1)
            else:
                if a0==a and u==0:yield h,tuple(c)

def clusterize(c):
    C=[]
    for j,x in enumerate(c):
        if x==2:
            if C and j-C[-1][-1]<=2:C[-1].append(j)
            else:C.append([j])
    return C

def suffixes(C,b):
    def rec(i,left,S,D):
        if i==len(C):
            if left==0:yield S,D
            return
        for s in range(min(left,len(C[i])-(i==0))+1):
            yield from rec(i+1,left-s,S|set(C[i][-s:] if s else []),D*fac(s))
    return rec(0,b,set(),1)

def seqs(ext,inter,inh):
    out=Counter();N=len(ext)+len(inter)
    def rec(i,J,w,hi):
        if len(w)==N:out[w]+=1;return
        if i<len(ext):
            j,d=ext[i]
            if j not in inh or j<hi:rec(i+1,J,w+(d,),j if j in inh else hi)
        for k in J:
            j,d=inter[k]
            if j not in inh or j<hi:rec(i,J-{k},w+(d,),j if j in inh else hi)
    rec(0,set(range(len(inter))),(),10**9)
    return out

def check_state(h,c):
    n=len(c);z=h-2;C=clusterize(c);q=0;prev=[];a=[];inh=set();even=[];t=c.count(2)
    for j,x in enumerate(c):
        prev.append(q)
        if x==2:even.append(j)
        elif x==1:
            if q==0:a.append(j);even.append(j)
            else:assert q%2;inh.add(j)
        q=max(0,q+x-1)
    e=q;assert e>=3 and n==2*h and t+len(a)==h+2
    total=Counter();nrank=0
    for S,chain in suffixes(C,3):
        roots=[j for j in even if c[j]==2 and j not in S];R=0;i=0
        while i+1<len(roots):
            if roots[i+1]==roots[i]+1:R+=1;i+=2
            else:i+=1
        D=1
        for j in a:D*=sum(k<=j and k not in S for k in even)
        Ecap=6*fac(h-1)//(chain*D*2**R)
        odd=Counter()
        zbase=sum(j+1 not in roots for j in roots)
        if zbase>z:continue
        for ranks in product((1,2),repeat=3):
            if zbase+ranks.count(1)>z:continue
            r=dict(zip(sorted(S),ranks))
            if any(r[j]>prev[j] for j in S):continue
            if any((j+1<n and c[j+1]==2 and r.get(j+1,0)!=2) or
                   (j+2<n and c[j+2]==2 and r.get(j+2,0)==0) for j in S):continue
            ends=[]
            for j,x in enumerate(c):
                if x==1:ends.append((j,j+prev[j]))
                elif x==2:
                    k=j+r.get(j,0)
                    ends=[(i,b+2 if b>=k else b) for i,b in ends]
                    ends.extend(((j,k),(j,k+1)))
            if any((b-j)%2==0 and b-j!=(2 if j in S else 0) for j,b in ends):continue
            assert sorted(b for j,b in ends)==list(range(n+e))
            units=[j for j,b in ends if b-j==1]
            if len(units)!=z:continue
            v0=sum(j in inh for j in units)
            ext=[(j,b-j) for j,b in sorted(ends,key=lambda x:-x[1]) if b-j>=3 and (b-j)%2 and b>n]
            inter=[(j,b-j) for j,b in ends if b-j>=3 and (b-j)%2 and b<=n]
            assert len(inter) in (1,2)
            assert len(ext)+len(inter)+z==t+len(inh)
            nrank+=1;mul=fac(z)//fac(v0)
            for w,num in seqs(ext,inter,inh).items():odd[w]+=mul*num
        for w,num in odd.items():total[w]+=min(Ecap,num)
    return max(total.values(),default=0),nrank

def main():
    analytic_bases()
    literal_profile_check()
    bad=residuals();total=0;fails=[]
    for c in bad:
        n,fail=check_profile(c);total+=n
        if fail:fails.append((c,fail));print('PROFILE RESIDUAL',c[:8],len(fail),flush=True)
    print('PROFILE',len(bad),total,len(fails),sum(len(f) for _,f in fails),flush=True)
    assert (len(bad),total,len(fails),sum(len(f) for _,f in fails))==(184,18508,5,7)
    assert len(candidate_shapes(fails))==86
    mx=Fraction(0);count=nr=0
    for h,c in states(fails):
        b,r=check_state(h,c);count+=1;nr+=r
        mx=max(mx,Fraction(b,fac(h)))
        assert b<=fac(h),(h,c,b)
        if count%500==0:print('STATE',count,nr,mx,flush=True)
    assert (count,nr,mx)==(4016,456,Fraction(5,84))
    print('PASS',count,nr,mx)

if __name__=='__main__':main()
