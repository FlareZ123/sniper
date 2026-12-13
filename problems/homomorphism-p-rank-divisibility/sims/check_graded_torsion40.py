#!/usr/bin/env python3
"""Exact diagnostics for height-labelled alternating supports on mixed split targets.
No external packages. All matrices and subgroup counts use integer arithmetic.
"""
from itertools import product, combinations
from collections import defaultdict
from random import Random
from math import prod


def add(x,y,ms): return tuple((a+b)%m for a,b,m in zip(x,y,ms))
def mul(k,x,ms): return tuple(k*a%m for a,m in zip(x,ms))
def dot(x,y,m): return sum(a*b for a,b in zip(x,y))%m

def subgroup(gs,ms):
    z=(0,)*len(ms); S={z}
    for g in gs:
        if g not in S:
            # LCM is max because every modulus is a power of one prime.
            S={add(x,mul(k,g,ms),ms) for x in S for k in range(max(ms,default=1))}
    return frozenset(S)

def wedge(x,y,ms):
    return tuple((x[i]*y[j]-x[j]*y[i])%min(ms[i],ms[j]) for i,j in combinations(range(len(ms)),2))

def pairmod(ms): return tuple(min(ms[i],ms[j]) for i,j in combinations(range(len(ms)),2))

def scale(z,pm,pb): return tuple(a*max(m//pb,1)%m for a,m in zip(z,pm))

def contract(z,ms,pmax):
    """Columns in actual module coords, after identifying each Q pair coefficient
    with R_min via the p^(e-min-height) normalization."""
    d=len(ms); mat=[[0]*d for _ in range(d)]
    for (i,j),v in zip(combinations(range(d),2),z):
        c=pmax//min(ms[i],ms[j])*v
        assert c%(pmax//ms[i])==c%(pmax//ms[j])==0
        mat[i][j]=(c//(pmax//ms[i]))%ms[i]
        mat[j][i]=(-c//(pmax//ms[j]))%ms[j]
    return [tuple(mat[i][j] for i in range(d)) for j in range(d)]

def qsupport(z,ms,pmax):
    """Graded support: project contraction columns onto equal-height blocks."""
    cs=contract(z,ms,pmax)
    return subgroup([tuple(v if m==h else 0 for v,m in zip(c,ms))
                     for h in sorted(set(ms)) for c in cs],ms)

def beta(z,rows):return tuple(dot(z,row,h) for h,row in rows)

def colours(ms,p,e,rows):
    pm=pairmod(ms); Z=list(product(*(range(m) for m in pm)))
    return [frozenset(scale(z,pm,p**b) for z in Z
               if all(v%min(p**b,h)==0 for v,(h,_) in zip(beta(z,rows),rows)))
            for b in range(1,e+1)]

def admissible_rows(ms,p,e,rng):
    pm=pairmod(ms);rows=[]
    for _ in range(rng.randint(1,3)):
        h=p**rng.randint(1,e)
        rows.append((h,tuple(h//min(h,m)*rng.randrange(min(h,m)) for m in pm)))
    return rows

def graded_restriction():
    rng=Random(4012);checks=0
    for p,e,ms in [(2,2,(2,4)),(3,2,(3,9)),(2,2,(2,2,4)),(2,2,(2,4,4)),(3,2,(3,3,9))]:
        pm=pairmod(ms);Z=list(product(*(range(m) for m in pm)))
        groups=sorted(set(ms)); inds={h:[i for i,m in enumerate(ms) if m==h] for h in groups}
        pblocks=defaultdict(list)
        for k,(i,j) in enumerate(combinations(range(len(ms)),2)):
            pblocks[(ms[i],ms[j])].append(k)
        for _ in range(30):
            S=subgroup([tuple(rng.randrange(m) if m==h else 0 for m in ms)
                        for h in groups for _ in range(rng.randint(0,len(inds[h])+1))],ms)
            QS={z for z in Z if qsupport(z,ms,p**e)<=S}
            # Q(S) is a direct sum over pair labels. Add all annihilator
            # rows on each pair-label block with output R_min.
            annex=[]
            for (h,k),ii in pblocks.items():
                ell=min(h,k)
                proj={tuple(z[i] for i in ii) for z in QS}
                for rr in product(range(ell),repeat=len(ii)):
                    if all(dot(z,rr,ell)==0 for z in proj):
                        row=tuple(rr[ii.index(j)] if j in ii else 0 for j in range(len(pm)))
                        annex.append((ell,row))
            assert {z for z in Z if all(v==0 for v in beta(z,annex))}==QS
            rows=admissible_rows(ms,p,e,rng)
            J=colours(ms,p,e,rows)
            Jnew=colours(ms,p,e,rows+annex)
            assert all(Jnew[b]==J[b]&QS for b in range(e))
            # Check every z: the scaled membership test is equivalent
            # to the original divisibility test on beta(z).
            for b in range(1,e+1):
                for z in Z:
                    assert (scale(z,pm,p**b) in J[b-1])==all(v%min(p**b,h)==0 for v,(h,_) in zip(beta(z,rows),rows))
            checks+=1
    return checks

def map_data(p,e,ms):
    m=p**e; V=list(product(range(m),repeat=2));U=list(product(*(range(h) for h in ms)))
    labels=sorted(set(ms)); Vs={h:list(product(range(h),repeat=2)) for h in labels}
    data=defaultdict(list)
    for u,v in product(U,repeat=2):
        ims={h:tuple(tuple((a*u[i]+b*v[i])%h for i,mh in enumerate(ms) if mh==h) for a,b in Vs[h]) for h in labels}
        Ls=tuple(frozenset(x for x,y in zip(Vs[h],ims[h]) if not any(y)) for h in labels)
        data[Ls].append((u,v,ims))
    return Vs,labels,data

def logp(n,p):
    a=0
    while n>1 and n%p==0:a+=1;n//=p
    assert n==1
    return a

def rank_length(S,L,p,h):
    return logp(sum(mul(p,x,(h,h)) in L for x in S)//len(L),p),logp(len(S)//len(L),p)

def inj(r,l,p,d):
    x=p**d
    return x**(l-r)*prod(x-p**j for j in range(r))

def ext(rs,ls,rt,lt,p,d):
    x=p**d
    return x**(lt-rt-ls+rs)*prod(x-p**j for j in range(rs,rt))

def source_tensor(z,p,e,labels,b):
    # Wedge of diagonal copies of the source generators, then scale.
    sms=tuple(h for h in labels for _ in range(2)); pm=pairmod(sms)
    x=tuple(int(i%2==0) for i in range(len(sms)));y=tuple(int(i%2==1) for i in range(len(sms)))
    w=mul(z,wedge(x,y,sms),pm)
    return scale(w,pm,p**b)

def quotient_support(zs,Vs,Ls,labels,p,e):
    """Contract tensors with annihilator of the quotient kernel in each label.
    Normalized dual coordinates on each source R_h^2 are the vector g_h.
    """
    sms=tuple(h for h in labels for _ in range(2)); pmax=p**e
    ann={h:[g for g in Vs[h] if all(dot(g,l,h)==0 for l in L)] for h,L in zip(labels,Ls)}
    Ss={h:list(L) for h,L in zip(labels,Ls)}
    for z in zs:
        cols=contract(z,sms,pmax)
        for gg in product(*(ann[h] for h in labels)):
            g=sum((tuple(x) for x in gg),())
            u=tuple(sum(a*c[i] for a,c in zip(g,cols))%sms[i] for i in range(len(sms)))
            for k,h in enumerate(labels):Ss[h].append(u[2*k:2*k+2])
    return {h:subgroup(Ss[h],(h,h)) for h in labels}

def source_tests():
    p,e=3,2;m=p**e;ms=(3,9);pm=pairmod(ms)
    Vs,labels,data=map_data(p,e,ms)
    dims={h:ms.count(h) for h in labels}
    rt_cache={Ls:{h:rank_length(frozenset(Vs[h]),L,p,h) for h,L in zip(labels,Ls)} for Ls in data}
    for Ls,records in data.items():
        assert len(records)==prod(inj(*rt_cache[Ls][h],p,dims[h]) for h in labels)
    src=[]
    for b1,b2 in product(range(1,e+1),repeat=2):
        for c in range(min(b1,b2)+1):
            zz=[]
            for b in (b1,b2): zz.append([0] if b==e else [z for z in range(p**c) if p**(e-b)*z%p**c==0])
            for z1,z2 in product(*zz):src.append(((b1,b2),c,(z1,z2)))
    # Includes different central heights and both zero/nonzero commutator rows.
    targets=[[(3,(1,))],[(9,(3,))],[(3,(1,)),(9,(3,))],[(9,(0,))]]
    checks=fibers=0
    for rows in targets:
        J=colours(ms,p,e,rows);W=list(product(*(range(h) for h,_ in rows)))
        for bs,c,zs in src:
            P={h:subgroup([(p**bs[0]%h,0),(0,p**bs[1]%h)],(h,h)) for h in labels}
            rels=[[] for _ in range(e)]
            if c<e:rels[e-1].append(p**c)
            for b,z in zip(bs,zs):
                if b<e:rels[b-1].append(z)
            source_zs=[source_tensor(z,p,e,labels,b) for b,rr in enumerate(rels,1) for z in rr]
            liftfactor=prod(sum(all(p**b*x%h==0 for x,(h,_) in zip(w,rows)) for w in W) for b in bs)
            pred=direct=0
            for Ls,records in data.items():
                if not all(P[h]<=L for h,L in zip(labels,Ls)):continue
                Ss=quotient_support(source_zs,Vs,Ls,labels,p,e)
                rs={h:rank_length(Ss[h],L,p,h) for h,L in zip(labels,Ls)}
                E=prod(ext(*rs[h],*rt_cache[Ls][h],p,dims[h]) for h in labels)
                assert E*prod(inj(*rs[h],p,dims[h]) for h in labels)==len(records)
                inds={h:[i for i,x in enumerate(Vs[h]) if x in Ss[h]] for h in labels}
                allh=set();goodh=set();local=0
                for u,v,im in records:
                    key=tuple(tuple(im[h][i] for i in inds[h]) for h in labels);allh.add(key)
                    det=wedge(u,v,ms)[0]
                    good=all(scale((z*det%pm[0],),pm,p**b) in J[b-1]
                             for b,rr in enumerate(rels,1) for z in rr)
                    if good:goodh.add(key);local+=1
                    br=beta((det,),rows)
                    if all(p**c*w%h==0 for w,(h,_) in zip(br,rows)):
                        cnt=[]
                        for b,z in zip(bs,zs):
                            if b==e:cnt.append(len(W));continue
                            cnt.append(sum(all((p**b*y+z*w)%h==0 for y,w,(h,_) in zip(g,br,rows)) for g in W))
                        direct+=prod(cnt)
                assert len(allh)==prod(inj(*rs[h],p,dims[h]) for h in labels)
                assert E*len(goodh)==local
                pred+=E*len(goodh);fibers+=1
            assert direct==liftfactor*pred,(rows,bs,c,zs,direct,liftfactor*pred)
            checks+=1
    return checks,fibers,len(data)

if __name__=='__main__':
    print('graded annihilator/colour restriction cases:',graded_restriction(),flush=True)
    print('literal hom counts, kernel/support fibers, distinct kernels:',source_tests(),flush=True)
    print('PASS')
