#!/usr/bin/env python3
"""Exact diagnostics for skew-tensor hom-spectrum classification of class-two 2-groups.
Run from sims/ alongside check_graded_torsion40.py and check_nonsplit_torsion40.py.
No external dependencies. Integer arithmetic; fixed random seed.
"""
from itertools import product, combinations
from collections import defaultdict
from math import prod
from random import Random
from check_graded_torsion40 import add, mul, dot, subgroup, wedge, pairmod, scale, contract, map_data, source_tensor
from check_nonsplit_torsion40 import elems, zero, all_subgroups, mobius_interval, Flag, minimum, direct_sum_flags


def modw(b, ws): return tuple(min(2**b,w) for w in ws)

def diag_of(u,b,us): return tuple(m//2*(a%2) if m==2**b else 0 for a,m in zip(u,us))

def skew_tensor(z,u,b,us):
    pm=pairmod(us); s=scale(z,pm,2**b)
    q=tuple((a*c*2**(b-1))%m if us[i]==us[j]==2**b else 0
            for (i,j),m in zip(combinations(range(len(us)),2),pm) for a,c in [(u[i],u[j])])
    return add(s,q,pm),diag_of(u,b,us)

def skew_elems(us,b=None):
    pm=pairmod(us)
    offs=[range(0,m,max(m//2**b,1)) if b is not None else range(m) for m in pm]
    diags=[(0,m//2) if b is None or m==2**b else (0,) for m in us]
    for z in product(*offs):
        for d in product(*diags):yield z,d

def skew_contract(t,us,e):
    z,d=t; cs=contract(z,us,2**e)
    return [tuple((a+(d[i] if i==j else 0))%m for i,(a,m) in enumerate(zip(c,us))) for j,c in enumerate(cs)]

def graded_support(t,us,e):
    return subgroup([tuple(v if m==h else 0 for v,m in zip(c,us)) for h in sorted(set(us)) for c in skew_contract(t,us,e)],us)

class BinaryTarget:
    def __init__(self,e,us,ws,twists,rows):
        self.e=e; self.us=tuple(us); self.ws=tuple(ws); self.twists=tuple(map(tuple,twists)); self.rows=tuple(map(tuple,rows))
        self.U=elems(us); self.pm=pairmod(us); self.Z=elems(self.pm)
        assert len(twists)==len(us) and all(2<=m<=2**(e-1) for m in us)
        for m,t in zip(us,twists): assert mul(2**e//m,t,ws)==zero(ws)
        for h,row in zip(ws,rows):assert all(m*a%h==0 for m,a in zip(self.pm,row))
        self.ds={b:{u:self.delta(u,b) for u in self.U if mul(2**b,u,us)==zero(us)} for b in range(1,e+1)}
        self.ks={b:{u for u,v in d.items() if not any(v) and not any(diag_of(u,b,us))} for b,d in self.ds.items()}
        self.js={};self.gammas={}
        for b in range(1,e+1):
            mods=modw(b,ws); D={(diag_of(u,b,us),mul(-1,v,mods)) for u,v in self.ds[b].items()}
            J={}
            for t in skew_elems(us,b):
                v=self.B(t,b)
                if (t[1],v) in D:J[t]=v
            self.js[b]=set(J);self.gammas[b]=J
    def delta(self,u,b):
        assert mul(2**b,u,self.us)==zero(self.us)
        return tuple(sum((2**b*a//m)*t[j] for a,m,t in zip(u,self.us,self.twists))%h for j,h in enumerate(modw(b,self.ws)))
    def B(self,t,b):
        z,d=t;zz=tuple(a//max(m//2**b,1) for a,m in zip(z,self.pm))
        return tuple(dot(zz,row,h) for h,row in zip(modw(b,self.ws),self.rows))
    def bracket(self,u,v): return tuple(dot(wedge(u,v,self.us),row,h) for h,row in zip(self.ws,self.rows))
    def affine(self,u,t,b):
        return u in self.ds[b] and t in self.js[b] and t[1]==diag_of(u,b,self.us) and not any(add(self.ds[b][u],self.gammas[b][t],modw(b,self.ws)))
    def multiply(self,x,y):
        u,w=x;v,z=y
        carry=tuple(sum(((a+c)//m)*t[j] for a,c,m,t in zip(u,v,self.us,self.twists))%h for j,h in enumerate(self.ws))
        coc=tuple(sum((-u[j]*v[i])*r for (i,j),r in zip(combinations(range(len(self.us)),2),row))%h for h,row in zip(self.ws,self.rows))
        return add(u,v,self.us),add(add(add(w,z,self.ws),carry,self.ws),coc,self.ws)
    def power(self,x,n):
        y=(zero(self.us),zero(self.ws))
        # independent square-and-multiply from group operation
        while n:
            if n&1:y=self.multiply(y,x)
            n//=2
            if n:x=self.multiply(x,x)
        return y


def sources(e):
    for b1,b2 in product(range(1,e+1),repeat=2):
        for c in range(min(b1,b2,e-1)+1):
            zz=[]
            for b in (b1,b2):zz.append([0] if b==e else [z for z in range(2**c) if 2**(e-b)*z%2**c==0])
            for z1,z2 in product(*zz):yield (b1,b2),c,(z1,z2)

def literal(H,bs,c,zs):
    ans=0;W=elems(H.ws)
    # direct generator-image count by group powers, not the obstruction formula
    powers={(u,b):[H.power((u,w),2**b) for w in W] for u in H.U for b in set(bs)}
    for u,v in product(H.U,repeat=2):
        br=H.bracket(u,v)
        if mul(2**c,br,H.ws)!=zero(H.ws):continue
        ns=[]
        for a,b,z in zip((u,v),bs,zs):
            ns.append(sum(x==zero(H.us) and add(y,mul(z,br,H.ws),H.ws)==zero(H.ws) for x,y in powers[a,b]))
        ans+=prod(ns)
    return ans


def skew_quotient_support(ts,Vs,Ls,labels,e):
    sms=tuple(h for h in labels for _ in range(2));ann={h:[g for g in Vs[h] if all(dot(g,l,h)==0 for l in L)] for h,L in zip(labels,Ls)}
    Ss={h:list(L) for h,L in zip(labels,Ls)}
    for t in ts:
        cs=skew_contract(t,sms,e)
        for gg in product(*(ann[h] for h in labels)):
            g=sum((tuple(x) for x in gg),())
            u=tuple(sum(a*c[i] for a,c in zip(g,cs))%sms[i] for i in range(len(sms)))
            for k,h in enumerate(labels):Ss[h].append(u[2*k:2*k+2])
    return {h:subgroup(Ss[h],(h,h)) for h in labels}


def full_transform(H,bs,c,zs,Vs,labels,data,subs):
    e=H.e;pm=H.pm; sms=tuple(h for h in labels for _ in range(2))
    P={h:subgroup([(2**bs[0]%h,0),(0,2**bs[1]%h)],(h,h)) for h in labels}
    ts=[(source_tensor(2**c,2,e,labels,e),zero(sms))]
    for i,(b,z) in enumerate(zip(bs,zs)):
        if b<e:
            w=source_tensor(z,2,e,labels,e);u=tuple(int(j%2==i) for j in range(len(sms)))
            ts.append(skew_tensor(w,u,b,sms))
    records_all=[(L,r) for L,rs in data.items() if all(P[h]<=l for h,l in zip(labels,L)) for r in rs]
    good_cache={}
    def good(u,v):
        if (u,v) in good_cache:return good_cache[u,v]
        w=wedge(u,v,H.us);br=H.bracket(u,v)
        g=mul(2**c,br,H.ws)==zero(H.ws) and all(b==e or H.affine(a,skew_tensor(mul(z,w,pm),a,b,H.us),b) for a,b,z in zip((u,v),bs,zs))
        good_cache[u,v]=g;return g
    pred=0;fibers=mob=diagchecks=0
    for L,records in data.items():
        if not all(P[h]<=l for h,l in zip(labels,L)):continue
        S=skew_quotient_support(ts,Vs,L,labels,e)
        # Diagonal of each source power tensor is in its contraction support.
        for i,b in enumerate(bs):
            h=2**b
            if b<e and h in S:
                x=(h//2,0) if i==0 else (0,h//2)
                assert x in S[h];diagchecks+=1
        inds={h:[i for i,x in enumerate(Vs[h]) if x in S[h]] for h in labels}
        def key(im):return tuple(tuple(im[h][i] for i in inds[h]) for h in labels)
        keys={key(im) for u,v,im in records}
        zkey=tuple(tuple(zero(tuple(m for m in H.us if m==h)) for _ in inds[h]) for h in labels)
        choices=[[(K,mobius_interval(l,K,2,h)) for K in subs[h] if l<=K and K&S[h]==l and mobius_interval(l,K,2,h)] for h,l in zip(labels,L)]
        totals=defaultdict(int)
        for choice in product(*choices):
            Ks=tuple(K for K,mu in choice);mu=prod(mu for K,mu in choice)
            aff=defaultdict(int);N=0
            for ker,(u,v,im) in records_all:
                if not all(K<=l for K,l in zip(Ks,ker)):continue
                ky=key(im)
                if ky==zkey and all(b==e or a in H.ks[b] for a,b in zip((u,v),bs)):N+=1
                if ky in keys and good(u,v):aff[ky]+=1
            assert N>=1
            for ky,n in aff.items():
                assert n==N,(H.us,H.ws,H.twists,H.rows,bs,c,zs,n,N)
                totals[ky]+=mu*N;fibers+=1
            mob+=1
        direct=defaultdict(int)
        for u,v,im in records:
            if good(u,v):direct[key(im)]+=1
        assert all(totals[k]==direct[k] for k in keys)
        pred+=sum(totals.values())
    lift=prod(sum(mul(2**b,w,H.ws)==zero(H.ws) for w in elems(H.ws)) for b in bs)
    return lift*pred,fibers,mob,diagchecks


def hom_tests():
    setups=[(2,(2,2),(2,),((0,),(0,)),((1,),)),
            (2,(2,2),(2,),((1,),(1,)),((1,),)),
            (2,(2,2),(4,),((2,),(0,)),((2,),)),
            (3,(2,4),(2,),((1,),(0,)),((1,),)),
            (3,(2,4),(4,),((1,),(2,)),((2,),)),
            (3,(4,4),(4,),((2,),(2,)),((1,),)),
            (3,(2,2),(2,4),((1,1),(0,3)),((1,),(2,))),
            (3,(2,4),(8,),((2,),(4,)),((4,),))]
    checks=fibers=mob=diag=powerchecks=0;cache={}
    for e,us,ws,t,rows in setups:
        H=BinaryTarget(e,us,ws,t,rows)
        for b in range(1,e+1):
            for u in H.ds[b]:
                x,y=H.power((u,zero(ws)),2**b)
                assert x==zero(us)
                q=skew_tensor(zero(H.pm),u,b,us)
                expected=add(H.ds[b][u],H.B(q,b),modw(b,ws))
                assert tuple(a%m for a,m in zip(y,modw(b,ws)))==expected
                powerchecks+=1
        if us not in cache:
            Vs,labels,data=map_data(2,e,us)
            cache[us]=(Vs,labels,data,{h:all_subgroups((h,h)) for h in labels})
        for bs,c,zs in sources(e):
            v,f,m,d=full_transform(H,bs,c,zs,*cache[us]);lit=literal(H,bs,c,zs)
            assert v==lit,(e,us,ws,t,rows,bs,c,zs,v,lit)
            checks+=1;fibers+=f;mob+=m;diag+=d
    return checks,fibers,mob,diag,powerchecks


def restriction_tests():
    rng=Random(401240);checks=affchecks=0
    for e,us in [(2,(2,2)),(3,(2,4)),(3,(4,4)),(3,(2,2,4)),(4,(2,4,8))]:
        pm=pairmod(us);pairs=list(combinations(range(len(us)),2));Q=list(skew_elems(us));labels=sorted(set(us))
        supports={t:graded_support(t,us,e) for t in Q}
        blocks=defaultdict(list)
        for i,(j,k) in enumerate(pairs):blocks[us[j],us[k]].append(i)
        for h in labels:blocks[h,h] # include singleton diagonal block
        for _ in range(20):
            S=subgroup([tuple(rng.randrange(m) if m==h else 0 for m in us) for h in labels for _ in range(rng.randrange(3))],us)
            QS={t for t in Q if supports[t]<=S}
            # Enumerate all local annihilator functionals. Each becomes a new
            # central row, and its diagonal evaluations become order-two twists.
            rows=[]
            for (h,k),ii in blocks.items():
                l=min(h,k);di=[j for j,m in enumerate(us) if m==h] if h==k else []
                for rr in product(range(l),repeat=len(ii)):
                    for aa in product((0,1),repeat=len(di)):
                        if all((sum(z[i]*r for i,r in zip(ii,rr))+sum(d[j]*a for j,a in zip(di,aa)))%l==0 for z,d in QS):
                            row=tuple(rr[ii.index(j)] if j in ii else 0 for j in range(len(pm)))
                            twist=tuple(l//2*aa[di.index(j)] if j in di else 0 for j in range(len(us)))
                            rows.append((l,row,twist,di,aa))
            for b in range(1,e+1):
                for t in skew_elems(us,b):
                    z,d=t
                    # choose u with the prescribed b-label parity, arbitrary other labels
                    u=tuple(2*a//m if m==2**b else (rng.randrange(m)//max(m//2**b,1))*max(m//2**b,1) for a,m in zip(d,us))
                    assert diag_of(u,b,us)==d and mul(2**b,u,us)==zero(us)
                    zz=tuple(a//max(m//2**b,1) for a,m in zip(z,pm))
                    ok=True
                    for l,row,twist,di,aa in rows:
                        v=(sum((2**b*a//m)*x for a,m,x in zip(u,us,twist))+sum(a*r for a,r in zip(zz,row)))%min(2**b,l)
                        target=(sum(a*r for a,r in zip(z,row))+sum(d[j]*a for j,a in zip(di,aa)))%l
                        # individual row equivalence; no unintended other-height twist
                        assert (v==0)==(target==0),(e,us,b,t,u,l,row,twist,v,target)
                        ok &= v==0
                        affchecks+=1
                    assert ok==(t in QS)
            checks+=1
    return checks,affchecks


def gluing_test():
    # Four label-1 directions, independent twists and all cross brackets.
    e=3; H1=BinaryTarget(e,(2,2),(4,),((1,),(2,)),((2,),));H2=BinaryTarget(e,(2,2),(2,),((1,),(0,)),((1,),))
    us=(2,)*4;ws=(4,2,2,2,2,2)
    rows=((2,0,0,0,0,0),(0,0,0,0,0,1))+tuple(tuple(int(i==j) for i in range(6)) for j in (1,2,3,4))
    ts=((1,0,0,0,0,0),(2,0,0,0,0,0),(0,1,0,0,0,0),(0,)*6)
    G=BinaryTarget(e,us,ws,ts,rows); n=0
    for b in range(1,e+1):
        expected={((a[0][0],0,0,0,0,c[0][0]),a[1]+c[1]) for a,c in product(H1.js[b],H2.js[b])}
        assert G.js[b]==expected
        assert G.ks[b]=={a+c for a,c in product(H1.ks[b],H2.ks[b])}
        for t in expected:
            z,d=t; a=((z[0],),d[:2]);c=((z[-1],),d[2:])
            assert G.gammas[b][t]==H1.gammas[b][a]+H2.gammas[b][c]+(0,)*4
            for u in G.ds[b]:
                assert G.affine(u,t,b)==(H1.affine(u[:2],a,b) and H2.affine(u[2:],c,b));n+=1
    return n


def flag_test():
    # e=4, labels 1 and 3; diagonal condition at level 2, no label 2.
    p,e=2,4;P1=minimum(p,e,2);P3=minimum(p,e,8)
    Y=Flag(p,e,(2,8),{1:{(0,0),(0,4)},2:{(0,0),(1,2),(0,4),(1,6)},3:{(0,0),(1,0),(0,2),(1,2),(0,4),(1,4),(0,6),(1,6)},4:set(elems((2,8)))})
    def restricted(F):
        return all(not any(a%2 for a,m in zip(x,F.ms) if m==2**b) for b in range(1,e) for x in F.K[b])
    assert restricted(Y) and restricted(P1) and restricted(P3)
    src=[P1,P3,Y];end=list(Y.homs(Y));nonunits=[im for im in end if len({Y.image(x,im,Y) for x in Y.U})<len(Y.U)]
    # Instead of constructing a huge direct sum of all nonretractions, test its
    # exact image on each Hom space by generating the subgroup of composites.
    copies=[];ims=[]
    for X in src:
        for f in X.homs(Y):
            if not any(any(v) for v in f):continue
            if X is Y and f not in nonunits:continue
            copies.append(X);ims.append(f)
    out=[]
    for X in src:
        dst=list(X.homs(Y));ms=Y.ms*len(X.ms);gens=[]
        for T,f in zip(copies,ims):
            for g in X.homs(T):gens.append(sum((T.image(v,f,Y) for v in g),()))
        image=subgroup(gens,ms)
        expected={sum(x,()) for x in (nonunits if X is Y else dst)}
        assert image==expected
        out.append((len(dst),len(image)))
    # The minimal projective copies alone make the universal map onto in each label.
    gen=[v for f in ims for v in f];assert len(subgroup(gen,Y.ms))==len(Y.U)
    assert out[-1][0]==2*out[-1][1] and all(a==b for a,b in out[:-1])
    return len(end),len(nonunits),len(copies),out

if __name__=='__main__':
    print('binary literal counts, affine fibers, Mobius terms, diagonal supports, power checks:',hom_tests(),flush=True)
    print('skew annihilator restriction cases, individual row tests:',restriction_tests(),flush=True)
    print('block-gluing tests:',gluing_test(),flush=True)
    print('restricted flag universal image:',flag_test(),flush=True)
    print('PASS',flush=True)
