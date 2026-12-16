#!/usr/bin/env python3
"""Exact replay of two padding constructions for prescribed vertex/edge cuts.
Imports the chain and polynomial-ring checker from the companion file.
All polynomial arithmetic is exact integer or finite-ring arithmetic.
"""
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
from itertools import product
from math import lcm

spec = spec_from_file_location('chain_module', Path(__file__).with_name('shifted-cyclotomic-bipartite-agent6.py'))
m = module_from_spec(spec);spec.loader.exec_module(m)
Ring,trim,conv,divmonic,F,cyclo,chain,make_branch,explicit_graph,brute = (getattr(m,n) for n in ('Ring','trim','conv','divmonic','F','cyclo','chain','make_branch','explicit_graph','brute'))


def pad_triple(R,p,q,marks):
    assert 0<marks<q
    d=R.add(R.X(p),R.X(q),R.mul(R.U(p),R.U(q)))
    t=R.add(R.X(p),R.mul(R.X(q-marks),R.Y(marks)),R.mul(R.U(p),R.U(q)))
    e=R.add(R.X(p),R.X(q-marks),R.mul(R.U(p),R.U(q-marks)))
    return d,t,e


def common_hub(R,triples,r,pad_unselected):
    """All marks adjacent to every hub twin; no private class."""
    A,B,C=(R.mul(*(z[i] for z in triples)) for i in range(3))
    # Pad marks absent AND dominated is J=E-x^(q-marks).
    # Chain marks absent are automatically dominated by a forced A vertex.
    J=R.mul(*(z[2] for z in triples[:-len(pad_unselected)]),*(R.add(z[2],R.neg(R.X(t))) for z,t in zip(triples[-len(pad_unselected):],pad_unselected)))
    return R.add(A,R.mul(R.U(r),B),R.neg(R.mul(R.add(R.U(r),R.neg(R.X(r))),C)),R.neg(J))


def star_pad_hub(R,triples,p,q,stars,pad_unselected=()):
    """Each pad B-port adjacent to exactly one hub vertex.
    Exact sum over hub subsets, including absent-hub corrections.
    """
    r=len(stars);s=sum(stars);assert all(b>0 for b in stars) and q>s
    A,B,C=(R.mul(*(z[i] for z in triples)) for i in range(3))
    if pad_unselected:
        C0=R.mul(*(z[2] for z in triples[:-len(pad_unselected)]),*(R.add(z[2],R.neg(R.X(t))) for z,t in zip(triples[-len(pad_unselected):],pad_unselected)))
    else:C0=C
    out=R.zero
    for bits in product((0,1),repeat=r):
        i=sum(bits);ms=sum(b for b,flag in zip(stars,bits) if flag)
        empty_a=R.mul(R.X(q-ms),R.Y(ms))
        T=R.add(R.X(p),R.mul(R.U(p),R.U(q)),empty_a)
        if i==r:U=T
        else:
            U=R.add(empty_a,R.mul(R.U(p),R.Y(q-s+ms),*(R.U(b) for b,flag in zip(stars,bits) if not flag)))
        out=R.add(out,R.mul(R.X(i),R.add(R.mul(A if i==0 else B,T),R.neg(R.mul(C0 if i==0 else C,R.add(T,R.neg(U)))))))
    return out


def simple_checks():
    ct=0
    for p,q,marks in product((1,2),range(2,5),(1,2)):
        if marks>=q:continue
        n,ed,ms=explicit_graph((p,),(q,),0)
        ms=ms[-marks:]
        R=Ring([0]*(n+1)+[1]);D,T,E=pad_triple(R,p,q,marks)
        assert D==brute(n,ed) and T==brute(n,ed,ms) and E==brute(n,ed,delete=ms)
        ct+=1
    print('complete bipartite pad triples:',ct)
    ct=0
    n,ed,marks=explicit_graph((1,1),(1,1),1)
    for r in (1,2,3):
        for p in (1,2):
            for stars in ((1,)*r,(2,)+(1,)*(r-1)):
                for q in (sum(stars)+1,sum(stars)+2):
                    hu=list(range(n,n+r));pa=list(range(n+r,n+r+p));pb=list(range(n+r+p,n+r+p+q))
                    E=ed+[(u,v) for u in hu for v in marks]+[(u,v) for u in pa for v in pb]
                    offset=0
                    for u,b in zip(hu,stars):
                        E.extend((u,v) for v in pb[offset:offset+b]);offset+=b
                    R=Ring([0]*(n+r+p+q+1)+[1]);tr=chain(R,(1,1),(1,1),1)
                    assert star_pad_hub(R,[tr],p,q,stars)==brute(n+r+p+q,E)
                    ct+=1
    print('disjoint-star padding full graph identities:',ct)
    ct=0
    for r,p1,q1,m1,p2,q2,m2 in [(1,1,2,1,2,3,1),(2,2,3,2,1,2,1),(2,1,3,1,2,2,1)]:
        hu=list(range(n,n+r));N=n+r;E=ed+[(u,v) for u in hu for v in marks]
        for p,q,marks_i in ((p1,q1,m1),(p2,q2,m2)):
            pa=list(range(N,N+p));pb=list(range(N+p,N+p+q));N+=p+q
            E.extend((u,v) for u in pa for v in pb);E.extend((u,v) for u in hu for v in pb[-marks_i:])
        R=Ring([0]*(N+1)+[1]);tr=chain(R,(1,1),(1,1),1)
        assert common_hub(R,[tr,pad_triple(R,p1,q1,m1),pad_triple(R,p2,q2,m2)],r,[q1-m1,q2-m2])==brute(N,E)
        ct+=1
    print('two-pad complete hub identities:',ct)
    ct=0
    for r,p1,q1,m1,p2,stars in [(1,1,2,1,2,(2,)),(2,2,3,2,1,(1,1)),(2,1,3,1,2,(2,1))]:
        hu=list(range(n,n+r));N=n+r;E=ed+[(u,v) for u in hu for v in marks]
        pa=list(range(N,N+p1));pb=list(range(N+p1,N+p1+q1));N+=p1+q1
        E.extend((u,v) for u in pa for v in pb);E.extend((u,v) for u in hu for v in pb[-m1:])
        q2=sum(stars)+1;pa=list(range(N,N+p2));pb=list(range(N+p2,N+p2+q2));N+=p2+q2
        E.extend((u,v) for u in pa for v in pb);offset=0
        for u,b in zip(hu,stars):
            E.extend((u,v) for v in pb[offset:offset+b]);offset+=b
        R=Ring([0]*(N+1)+[1]);tr=chain(R,(1,1),(1,1),1)
        assert star_pad_hub(R,[tr,pad_triple(R,p1,q1,m1)],p2,q2,stars,[q1-m1])==brute(N,E)
        ct+=1
    print('fixed-degree plus disjoint-star pad identities:',ct)


def gcd_mod(a,b,prime):
    a=trim([x%prime for x in a]);b=trim([x%prime for x in b])
    while b!=[0]:
        inv=pow(b[-1],-1,prime);_,rem=divmonic(a,[x*inv%prime for x in b]);a,b=b,trim([x%prime for x in rem])
    return len(a)-1


def is_prime(n):return n>=2 and all(n%d for d in range(2,int(n**.5)+1))


def choose_prime(k,levels,b,r,stars,degree):
    # Norm-avoidance checks directly in the finite quotient (equivalent to resultant).
    # Clear all x denominators in W using x**s. For P_6, test all q mod 3.
    fs=F(k);s=sum(stars);step=lcm(k,6);m1=step*((degree+step-1)//step)
    for ell in range(5,1000):
        if not is_prime(ell) or b*k%ell==0:continue
        R=Ring(fs,ell);Xs=R.X(s)
        Wnum=R.mul(*(R.add(R.X(j),R.mul(R.X(1),R.Y(j))) for j in stars))
        diff=R.add(Wnum,R.neg(Xs))
        for t1 in range(m1,m1+step*20,step):
            D1,T1,E1=pad_triple(R,degree,m1+t1,m1)
            if any(gcd_mod(z,fs,ell) for z in (D1,T1,E1)):continue
            K=R.add(R.mul((b**levels,),D1,Xs),R.mul(T1,diff))
            if gcd_mod(K,fs,ell):continue
            if k%6==0:
                P=cyclo(6);S=Ring(P,ell);xs=S.X(s);dn=S.red(diff);D=S.red(D1)
                if any(gcd_mod(S.add(S.mul(D,S.add(S.mul((b**levels,),xs,S.add(S.one,S.X(j))),S.mul(xs,S.X(r)),S.mul(S.X(j),dn))),S.neg(S.mul(xs,S.X(degree)))),P,ell) for j in range(3)):continue
            return ell,m1,t1
    raise AssertionError('no prime in tested range')


def check_cuts(k,mults,r,edge,mindeg,b):
    levels=max(1,max(mults.values(),default=0));stars=(edge-r+1,)+(1,)*(r-1)
    ell,m1,t1=choose_prime(k,levels,b,r,stars,mindeg)
    Hs=[];target=[1];fs=F(k)
    for j in range(1,levels+1):
        H=[1]
        for d,e in mults.items():
            if e>=j:H=conv(H,cyclo(d))
        Hs.append(H);target=conv(target,H)
    R=Ring(conv(target,fs),ell);S=Ring(fs,ell);tr=[];N=r
    for H in Hs:
        p,q,h=make_branch(H,k,ell,mindeg,b)
        a=chain(R,p,q,h);tr.append(a);N+=sum(p)+sum(q)
        for val,coef in zip(a,(b,1,1)):
            quot,rem=divmonic(val,H);assert all(v%ell==0 for v in rem)
            assert S.red(quot)==S.mul((coef,),S.X(sum(p)))
    tr.append(pad_triple(R,mindeg,m1+t1,m1));N+=mindeg+m1+t1
    p=lcm(k,6)*((mindeg+lcm(k,6)-1)//lcm(k,6))
    good=[]
    for q in range(max(edge+1,mindeg),max(edge+1,mindeg)+6*k):
        v=star_pad_hub(R,tr,p,q,stars,[t1]);quot,rem=divmonic(v,target)
        assert all(w%ell==0 for w in rem)
        if k%6==0:assert gcd_mod(quot,cyclo(6),ell)==0
        if gcd_mod(quot,fs,ell)==0:good.append(q)
    assert good
    print('independent cut witness:',(k,mults,r,edge,mindeg,b,ell), 'order',N+p+good[0], 'finite-ring passes',len(good))


def check_dh_cuts(k,mults,r,edge,b,ell):
    levels=max(1,max(mults.values(),default=0));fs=F(k);target=[1];Hs=[]
    for j in range(1,levels+1):
        H=[1]
        for d,e in mults.items():
            if e>=j:H=conv(H,cyclo(d))
        Hs.append(H);target=conv(target,H)
    R=Ring(conv(target,fs),ell);S=Ring(fs,ell);tr=[];N=r
    for H in Hs:
        p,q,h=make_branch(H,k,ell,edge,b);a=chain(R,p,q,h);tr.append(a);N+=sum(p)+sum(q)
    step=lcm(k,6);m1=step*((edge+step-1)//step)
    for t1 in range(m1,m1+step*20,step):
        p1=pad_triple(R,edge,t1+m1,m1)
        if all(gcd_mod(S.red(x),fs,ell)==0 for x in p1):break
    else:raise AssertionError('pad1 search failed')
    tr.append(p1);N+=edge+t1+m1
    p2=m1
    # Search a fixed m2 whose variable-q coefficient is a unit in the test ring.
    A,B,C=(S.mul(*(S.red(divmonic(val,H)[0]) for val,H in zip((z[i] for z in tr),Hs+[[1]]))) for i in range(3))
    G=S.add(S.mul(S.U(r),B),S.neg(S.mul(S.add(S.U(r),S.neg(S.X(r))),C)))
    for m2 in range(m1,m1+step*20,step):
        if gcd_mod(S.add(S.mul(S.X(m2),A),G),fs,ell)==0:break
    else:raise AssertionError('pad2 search failed')
    good=[]
    for q in range(m2+edge,m2+edge+6*k):
        v=common_hub(R,tr+[pad_triple(R,p2,q,m2)],r,[t1,q-m2]);quot,rem=divmonic(v,target)
        assert all(w%ell==0 for w in rem)
        if k%6==0:assert gcd_mod(quot,cyclo(6),ell)==0
        if gcd_mod(quot,fs,ell)==0:good.append(q)
    assert good
    print('DH exact cut witness:',(k,mults,r,edge,b,ell), 'order',N+p2+good[0], 'finite-ring passes',len(good))

if __name__=='__main__':
    simple_checks()
    check_cuts(2,{2:2},2,3,5,8)
    check_cuts(3,{3:1},2,4,7,10)
    check_cuts(6,{2:2,3:0,6:1},3,5,8,16)
    check_cuts(6,{2:0,3:0,6:0},2,2,6,12)
    check_dh_cuts(2,{2:2},2,3,6,11)
    check_dh_cuts(6,{2:1,3:0,6:2},2,5,6,11)
