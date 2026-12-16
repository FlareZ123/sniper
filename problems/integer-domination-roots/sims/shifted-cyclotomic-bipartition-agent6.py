#!/usr/bin/env python3
"""Exact replay of bipartition-size and cut prescription, standard library only.
Imports both companion checkers. Tests all imbalance residues in split finite
fields, then full modular polynomial quotients for balanced/skew color sizes.
"""
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
from math import lcm
spec=spec_from_file_location('cuts',Path(__file__).with_name('shifted-cyclotomic-exact-cuts-agent6.py'))
m=module_from_spec(spec);spec.loader.exec_module(m)
Ring,F,cyclo,conv,divmonic,chain,make_branch,pad_triple,common_hub,star_pad_hub,gcd_mod,is_prime=(getattr(m,n) for n in ('Ring','F','cyclo','conv','divmonic','chain','make_branch','pad_triple','common_hub','star_pad_hub','gcd_mod','is_prime'))


def data(k,mults):
    h=max(1,max(mults.values(),default=0)); target=[1]; Hs=[]
    for j in range(1,h+1):
        H=[1]
        for d,e in mults.items():
            assert d>1 and k%d==0 and e>=0
            if e>=j:H=conv(H,cyclo(d))
        Hs.append(H);target=conv(target,H)
    fs=F(k);other=fs
    if k%6==0:
        other,rem=divmonic(fs,cyclo(6));assert rem==[0]
    return h,Hs,target,fs,other


def fixed_pads(S,d0,p2,m1,t1,m2,t2):
    a=pad_triple(S,d0,m1+t1,m1); b=pad_triple(S,p2,m2+t2,m2)
    D,T,E=(S.mul(a[i],b[i]) for i in range(3))
    J=S.mul(S.add(a[2],S.neg(S.X(t1))),S.add(b[2],S.neg(S.X(t2))))
    assert T==E
    return D,E,J


def znumerator(S,r,s,mode,ports):
    """x^v Z with v=s for disjoint stars, or v=ports for common attachment."""
    if mode=='star':
        stars=(s-r+1,)+(1,)*(r-1)
        num=S.mul(*(S.add(S.X(b),S.mul(S.X(1),S.Y(b))) for b in stars))
        return s,S.add(num,S.neg(S.X(s)))
    return ports,S.add(S.mul(S.U(r),S.U(ports)),S.X(r))


def choose_template(k,h,fs,other,r,s,d0,p2,mode,ports):
    step=lcm(k,6);m0=step*((d0+step-1)//step);bs=list(range(2,k+2))
    for ell in range(5,10000):
        if ell%k!=1 or not is_prime(ell) or ell<=max(bs):continue
        powers=[pow(b,h,ell) for b in bs]
        if len(set(powers))!=k or 0 in powers:continue
        S=Ring(fs,ell);v,Z=znumerator(S,r,s,mode,ports);Xv=S.X(v)
        for t2 in range(m0,m0+step*8,step):
            for t1 in range(m0,m0+step*8,step):
                D,E,J=fixed_pads(S,d0,p2,m0,t1,m0,t2)
                if any(gcd_mod(z,fs,ell) for z in (D,E,J)):continue
                V=S.add(S.mul(E,S.add(S.X(r+v),S.neg(Z))),S.neg(S.mul(J,Xv)))
                if gcd_mod(V,other,ell):continue
                return ell,(m0,t1,m0,t2),bs
    raise AssertionError('no small template found')


def check_family(k,mults,r,s,d0,mode='star',ports=0):
    assert 1<=r<=s<=d0
    if mode=='common':assert ports>=r and (r*ports==s or d0==s and r*ports>=s)
    h,Hs,target,fs,other=data(k,mults);step=lcm(k,6)
    stars=(s-r+1,)+(1,)*(r-1)
    total_cases=direct_cases=max_fixed=0;primes=set();bad_counts=[]
    for p2 in range(d0,d0+step):
        ell,params,bs=choose_template(k,h,fs,other,r,s,d0,p2,mode,ports)
        primes.add(ell);m1,t1,m2,t2=params
        S=Ring(fs,ell);R=Ring(conv(target,fs),ell)
        D,E,J=fixed_pads(S,d0,p2,*params)
        v,Z=znumerator(S,r,s,mode,ports);Xv=S.X(v)
        def reduced(b,j):
            a=S.X(j)
            return S.add(S.mul((pow(b,h,ell),),D,Xv,S.add(S.one,a)),S.mul(E,S.add(S.X(r+v),S.mul(a,Z))),S.neg(S.mul(J,Xv)))
        assert S.X(ell-1)==S.one # split field, x nonzero
        badmax=0
        for j in range(ell-1):
            good=[b for b in bs if gcd_mod(reduced(b,j),fs,ell)==0]
            assert good,(k,r,s,d0,p2,ell,j)
            badmax=max(badmax,len(bs)-len(good));total_cases+=1
        bad_counts.append(badmax)
        templates={}
        for b in bs:
            tr=[];A=r+d0+p2;B=m1+t1+m2+t2;M=0
            for H in Hs:
                p,q,mark=make_branch(H,step,ell,d0,b)
                DTE=chain(R,p,q,mark);tr.append(DTE)
                A+=sum(p);B+=sum(q);M+=sum(p)
                for val,c in zip(DTE,(b,1,1)):
                    quot,rem=divmonic(val,H);assert all(w%ell==0 for w in rem)
                    assert S.red(quot)==S.mul((c,),S.X(sum(p)))
            tr.extend((pad_triple(R,d0,m1+t1,m1),pad_triple(R,p2,m2+t2,m2)))
            assert (A-(r+d0+p2-(len(target)-1)))%step==0
            templates[b]=(A,B,M,tr)
        assert len({A-B for A,B,_,_ in templates.values()})==1
        assert len({A%step for A,B,_,_ in templates.values()})==1
        amin=max(z[0] for z in templates.values())+step*((d0+step-1)//step)
        bmin=max(z[1] for z in templates.values())+max(d0,s+1,ports+d0)
        amax=amin+step*31;bmax=bmin+47
        max_fixed=max(max_fixed,amin,bmin)
        for aa,bb in ((amin,bmin),(amin,bmax),(amax,bmin),(amax,bmax),(amin+step,bmin+1)):
            chosen=None
            for b,(A,B,M,tr) in templates.items():
                p,q=aa-A,bb-B
                assert p>=d0 and p%step==0 and q>=max(d0,s+1,ports+d0)
                j=(q-p)%(ell-1);pred=reduced(b,j)
                if mode=='star':value=star_pad_hub(R,tr,p,q,stars,[t1,t2])
                else:value=common_hub(R,tr+[pad_triple(R,p,q,ports)],r,[t1,t2,q-ports])
                quotient,rem=divmonic(value,target);assert all(w%ell==0 for w in rem)
                assert S.mul(S.red(quotient),Xv)==S.mul(S.X(M+p),pred)
                if gcd_mod(quotient,fs,ell)==0:chosen=b
                direct_cases+=1
            assert chosen is not None
    print('family',k,mults,r,s,d0,mode,ports,'primes',sorted(primes),'imbalance residues',total_cases,'full quotient identities',direct_cases,'max rejected templates',max(bad_counts),'sample bound',max_fixed,flush=True)


if __name__=='__main__':
    check_family(2,{2:2},2,3,5)
    check_family(3,{3:1},2,4,7)
    check_family(6,{2:2,3:0,6:1},3,5,8)
    check_family(6,{2:0,3:0,6:0},2,2,6)
    check_family(2,{2:2},2,3,3,'common',3)
    check_family(6,{2:1,3:0,6:2},2,6,9,'common',3)
    check_family(3,{3:1},1,2,4,'common',2)
