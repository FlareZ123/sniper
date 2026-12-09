#!/usr/bin/env python3
"""Exact degree-of-lowest-term and finite-ring checks for prescribed gamma."""
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
from math import lcm
spec=spec_from_file_location('bipartition',Path(__file__).with_name('shifted-cyclotomic-bipartition-agent6.py'))
m=module_from_spec(spec);spec.loader.exec_module(m)
Ring,F,cyclo,conv,divmonic,chain,make_branch,pad_triple,common_hub,star_pad_hub,gcd_mod,is_prime,data,znumerator=(getattr(m,n) for n in ('Ring','F','cyclo','conv','divmonic','chain','make_branch','pad_triple','common_hub','star_pad_hub','gcd_mod','is_prime','data','znumerator'))


def allmark(R,p,q):
    D=R.add(R.X(p),R.X(q),R.mul(R.U(p),R.U(q)))
    T=R.add(R.X(p),R.mul(R.Y(p),R.U(q)))
    E=R.X(p)
    return D,T,E # J=E, treat as marked chain for hub correction


def small_checks():
    # Full integer polynomial, independent of cyclotomic residue argument.
    checked=0
    for d0 in (1,2,3):
        for r in range(1,d0+1):
            for h,u in ((1,0),(2,0),(1,1)):
                for t in (1,2,3):
                    for mode in ('star','common'):
                        # Two-class chains with both marked and unmarked B's,
                        # or a fully marked chain for the all-exclusions case.
                        c=max(2,d0);stars=(d0-r+1,)+(1,)*(r-1)
                        p=c;q=max(c,d0+2);ports=r
                        n= r+4*c*h+2*c*t+d0+2*c+p+q
                        R=Ring([0]*(n+1)+[1]);tr=[]
                        for _ in range(h-u):tr.append(chain(R,(c,c),(c,c),1))
                        for _ in range(u):tr.append(chain(R,(c,c),(c,c),0))
                        tr.extend(allmark(R,c,c) for _ in range(t))
                        tr.append(pad_triple(R,d0,2*c,c))
                        if mode=='star':val=star_pad_hub(R,tr,p,q,stars,[c])
                        else:val=common_hub(R,tr+[pad_triple(R,p,q,ports)],r,[c,q-ports])
                        expected=2*h-u+(1 if d0==1 else 2)+3+t
                        assert next(i for i,v in enumerate(val) if v)!=None
                        assert next(i for i,v in enumerate(val) if v)==expected,(d0,r,h,u,t,mode)
                        checked+=1
    print('full integer lowest-coefficient identities:',checked,flush=True)


def check_family(k,mults,r,s,d0,t,mode='star',ports=0):
    h,Hs,target,fs,other=data(k,mults);step=lcm(k,6);bs=list(range(2,k+2));c=max(2,d0)
    m1=step*((c+step-1)//step);stars=(s-r+1,)+(1,)*(r-1)
    cases=direct=0;primes=set()
    for pp in range(c,c+step):
        aps=[pp]+[m1]*(t-1)
        found=None
        for ell in range(5,500):
            if not is_prime(ell) or ell%k!=1 or ell<=max(bs):continue
            if len({pow(b,h,ell) for b in bs})!=k or any(b%ell==0 for b in bs):continue
            S=Ring(fs,ell);v,Z=znumerator(S,r,s,mode,ports);Xv=S.X(v)
            for qa in range(m1,m1+step*8,step):
                alltr=[allmark(S,p,qa) for p in aps]
                if any(gcd_mod(z[0],fs,ell) for z in alltr):continue
                for t1 in range(m1,m1+step*8,step):
                    pad=pad_triple(S,d0,m1+t1,m1)
                    D=S.mul(pad[0],*(z[0] for z in alltr));E=S.mul(pad[2],*(z[2] for z in alltr));J=S.X(d0+sum(aps))
                    V=S.add(S.mul(E,S.add(S.X(r+v),S.neg(Z))),S.neg(S.mul(J,Xv)))
                    if gcd_mod(D,fs,ell) or gcd_mod(V,other,ell):continue
                    found=ell,qa,t1,D,E,J,v,Z;break
                if found:break
            if found:break
        assert found
        ell,qa,t1,D,E,J,v,Z=found;primes.add(ell)
        S=Ring(fs,ell);R=Ring(conv(target,fs),ell);Xv=S.X(v)
        def reduced(b,j):
            a=S.X(j)
            return S.add(S.mul((pow(b,h,ell),),D,Xv,S.add(S.one,a)),S.mul(E,S.add(S.X(r+v),S.mul(a,Z))),S.neg(S.mul(J,Xv)))
        assert S.X(ell-1)==S.one
        for j in range(ell-1):
            assert any(gcd_mod(reduced(b,j),fs,ell)==0 for b in bs)
            cases+=1
        templates={}
        for b in bs:
            tr=[];A=r+d0+sum(aps);B=m1+t1+t*qa;M=0
            for H in Hs:
                p,q,mark=make_branch(H,step,ell,c,b)
                tr.append(chain(R,p,q,mark));A+=sum(p);B+=sum(q);M+=sum(p)
            tr.extend(allmark(R,p,qa) for p in aps)
            tr.append(pad_triple(R,d0,m1+t1,m1));templates[b]=A,B,M,tr
        assert len({A-B for A,B,_,_ in templates.values()})==1
        assert len({A%step for A,B,_,_ in templates.values()})==1
        aa=max(A for A,_,_,_ in templates.values())+m1
        bb=max(B for _,B,_,_ in templates.values())+max(c,s+2,ports+c)
        for aa,bb in ((aa,bb),(aa+step*2,bb+7)):
            good=False
            for b,(A,B,M,tr) in templates.items():
                p,q=aa-A,bb-B
                assert p%step==0 and p>=c and q>=max(c,s+2,ports+c)
                if mode=='star':val=star_pad_hub(R,tr,p,q,stars,[t1])
                else:val=common_hub(R,tr+[pad_triple(R,p,q,ports)],r,[t1,q-ports])
                quot,rem=divmonic(val,target);assert all(z%ell==0 for z in rem)
                pred=reduced(b,(q-p)%(ell-1))
                assert S.mul(S.red(quot),Xv)==S.mul(S.X(M+p),pred)
                good|=gcd_mod(quot,fs,ell)==0;direct+=1
            assert good
    print('gamma family',k,mults,r,s,d0,t,mode,'primes',sorted(primes),'imbalance residues',cases,'full quotient identities',direct,flush=True)


if __name__=='__main__':
    small_checks()
    check_family(2,{2:2},2,3,5,3)
    check_family(6,{2:0,3:0,6:0},2,2,6,2)
    check_family(6,{2:1,3:0,6:2},2,6,9,2,'common',3)
    check_family(3,{3:1},1,1,1,1,'common',1)
