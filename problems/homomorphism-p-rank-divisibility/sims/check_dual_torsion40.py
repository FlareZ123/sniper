#!/usr/bin/env python3
"""Exact small-module diagnostics for the dual-tensor, coloured profile theorem.
No external packages; tests use finite R-modules, not floating-point algebra.
"""
from itertools import product, combinations
from collections import defaultdict
from random import Random


def add(a,b,m): return tuple((x+y)%m for x,y in zip(a,b))
def mul(k,a,m): return tuple(k*x%m for x in a)
def dot(a,b,m): return sum(x*y for x,y in zip(a,b))%m

def subgroup(gs,m,d):
    S={(0,)*d}
    for g in gs:
        if g not in S:
            S={add(x,mul(k,g,m),m) for x in S for k in range(m)}
    return frozenset(S)

def all_subgroups(m,d):
    U=list(product(range(m), repeat=d)); z=frozenset({(0,)*d})
    seen={z}; stack=[z]
    while stack:
        S=stack.pop()
        for g in U:
            if g not in S:
                T=subgroup(list(S)+[g],m,d)
                if T not in seen:
                    seen.add(T);stack.append(T)
    return seen

def rank_length(S,L,p,m):
    """r(S/L), length(S/L), for submodules L <= S."""
    def logp(n):
        a=0
        while n>1 and n%p==0: a+=1;n//=p
        assert n==1
        return a
    return logp(sum(mul(p,x,m) in L for x in S)//len(L)), logp(len(S)//len(L))

def inj(r,l,p,d):
    x=p**d; n=x**(l-r)
    for j in range(r): n*=x-p**j
    return n

def ext(rs,ls,rt,lt,p,d):
    x=p**d; n=x**(lt-rt-ls+rs)
    for j in range(rs,rt): n*=x-p**j
    return n

def wedge(x,y,m): return tuple((x[i]*y[j]-x[j]*y[i])%m for i,j in combinations(range(len(x)),2))

def columns(z,d,m):
    mat=[[0]*d for _ in range(d)]
    for (i,j),v in zip(combinations(range(d),2),z):
        mat[i][j]=v;mat[j][i]=(-v)%m
    return [tuple(mat[i][j] for i in range(d)) for j in range(d)]

def q_submodule(S,m,d):
    return frozenset(z for z in product(range(m),repeat=d*(d-1)//2)
                     if all(c in S for c in columns(z,d,m)))

def beta(z,rows): return tuple(dot(z,row,h) for h,row in rows)

def coloured(m,p,e,d,rows):
    """J_k = p^(e-k) {z: beta(z) in p^k W}."""
    F=list(product(range(m),repeat=d*(d-1)//2));out=[]
    for k in range(1,e+1):
        out.append(frozenset(mul(p**(e-k),z,m) for z in F
                   if all(v%min(p**k,h)==0 for v,(h,_) in zip(beta(z,rows),rows))))
    return out

def support_colour_tests():
    rng=Random(401209);count=0
    for p,e,d in [(3,2,2),(3,3,2),(2,2,2),(3,1,3)]:
        m=p**e;n=d*(d-1)//2
        F=list(product(range(m),repeat=n))
        if d==2 and m<=9: subs=list(all_subgroups(m,d))
        else: subs=[subgroup([tuple(rng.randrange(m) for _ in range(d)) for _ in range(rng.randrange(d+1))],m,d) for _ in range(40)]
        for _ in range(8):
            rows=[(h,tuple(rng.randrange(h) for _ in range(n))) for h in [p**rng.randint(1,e) for _ in range(rng.randrange(1,4))]]
            J=coloured(m,p,e,d,rows)
            for T in subs:
                QT=q_submodule(T,m,d)
                # Add all free-coordinate annihilators of Q(T).
                annih=[v for v in F if all(dot(v,w,m)==0 for w in QT)]
                assert frozenset(w for w in F if all(dot(v,w,m)==0 for v in annih))==QT
                Jnew=coloured(m,p,e,d,rows+[(m,v) for v in annih])
                assert all(Jnew[k]==J[k]&QT for k in range(e))
                for k in range(e-1):
                    assert Jnew[k]<=Jnew[k+1]
                    assert all(mul(p,z,m) in Jnew[k] for z in Jnew[k+1])
                count+=1
    return count

def block_support_tests():
    rng=Random(4004);count=0
    for p,e in [(2,2),(3,2)]:
        m=p**e
        # Two skew blocks on two directions each; every such tensor is a pair.
        for _ in range(25):
            a,b=rng.randrange(m),rng.randrange(m)
            z=(a,0,0,0,0,b)
            cs=columns(z,4,m)
            S=subgroup(cs,m,4)
            S1=subgroup([(a,0,0,0),(0,a,0,0)],m,4)
            S2=subgroup([(0,0,b,0),(0,0,0,b)],m,4)
            assert len(S)==len(S1)*len(S2)
            assert S==frozenset(add(x,y,m) for x in S1 for y in S2)
            # Arbitrary T, including non-block submodules with the indicated support.
            T=subgroup(list(cs)+[tuple(rng.randrange(m) for _ in range(4))],m,4)
            assert all(c in T for c in cs)==(S1<=T and S2<=T)
            count+=1
    return count

def map_data(p,e,d):
    m=p**e; V=list(product(range(m),repeat=2));U=list(product(range(m),repeat=d));z=(0,)*d
    data=defaultdict(list)
    for u,v in product(U,repeat=2):
        images=tuple(add(mul(a,u,m),mul(b,v,m),m) for a,b in V)
        L=frozenset(x for x,y in zip(V,images) if y==z)
        data[L].append((u,v,images))
    return V,U,data

def source_tests():
    p,e,d=3,2,2;m=p**e
    V,U,data=map_data(p,e,d);zero=frozenset({(0,0)})
    rt_cache={L:rank_length(frozenset(V),L,p,m) for L in data}
    for L,records in data.items():
        rt,lt=rt_cache[L]
        assert len(records)==inj(rt,lt,p,d)
    # Class-two Lie ring presentations: [x,y] has exponent p^c;
    # p^b_i x_i = -z_i[x,y] when b_i<e. All choices below satisfy
    # the ideal-closure and torsion conditions.
    src=[]
    for b1,b2 in product(range(1,e+1),repeat=2):
        for c in range(min(b1,b2)+1):
            zz=[]
            for b in (b1,b2):
                zz.append([0] if b==e else [z for z in range(p**c) if (p**(e-b)*z)%p**c==0])
            for z1,z2 in product(*zz): src.append(((b1,b2),c,(z1,z2)))
    targets=[[(3,(1,))],[(9,(1,))],[(9,(3,))],[(3,(1,)),(9,(3,))],[(9,(0,))]]
    checks=0; fibers=0
    for rows in targets:
        J=coloured(m,p,e,d,rows); W=list(product(*(range(h) for h,_ in rows)))
        for bs,c,zs in src:
            P=subgroup([(p**bs[0]%m,0),(0,p**bs[1]%m)],m,2)
            # L_k on free V, represented by scalar skew coefficient.
            rels=[[] for _ in range(e)]
            if c<e: rels[e-1].append(p**c)
            for b,z in zip(bs,zs):
                if b<e: rels[b-1].append(p**(e-b)*z%m)
            raw=0;pred=0;direct=0
            liftfactor=1
            for b in bs: liftfactor*=sum(all(p**b*x%h==0 for x,(h,_) in zip(w,rows)) for w in W)
            for L,records in data.items():
                if not P<=L:continue
                # Support S of the quotient relation forms: contract only with
                # L-annihilating covectors and reduce modulo L.
                ann=[g for g in V if all(dot(g,l,m)==0 for l in L)]
                sg=list(L)
                for rr in rels:
                    for z in rr:
                        sg.extend(((z*g[1]%m,-z*g[0]%m) for g in ann))
                Spre=subgroup(sg,m,2)
                rs,ls=rank_length(Spre,L,p,m);rt,lt=rt_cache[L]
                E=ext(rs,ls,rt,lt,p,d)
                assert E*inj(rs,ls,p,d)==len(records)
                inds=[i for i,x in enumerate(V) if x in Spre]
                allh=set(); goodh=set(); local=0
                for u,v,im in records:
                    hkey=tuple(im[i] for i in inds);allh.add(hkey)
                    det=wedge(u,v,m)[0]
                    good=all((z*det%m,) in J[k] for k,rr in enumerate(rels) for z in rr)
                    if good:goodh.add(hkey);local+=1
                    # Independent literal Lie-ring relation evaluation.
                    bracket=beta((det,),rows)
                    if all(p**c*w%h==0 for w,(h,_) in zip(bracket,rows)):
                        counts=[]
                        for b,z in zip(bs,zs):
                            if b==e:counts.append(len(W));continue
                            counts.append(sum(all((p**b*y+z*w)%h==0 for y,w,(h,_) in zip(g,bracket,rows)) for g in W))
                        direct+=counts[0]*counts[1]
                assert len(allh)==inj(rs,ls,p,d)
                assert E*len(goodh)==local
                raw+=local;pred+=E*len(goodh);fibers+=1
            assert raw==pred
            assert direct==liftfactor*pred,(rows,bs,c,zs,direct,liftfactor*pred)
            checks+=1
    return checks, fibers, len(data)

if __name__=='__main__':
    print('coloured restriction/annihilator tests:',support_colour_tests())
    print('block-support tests:',block_support_tests())
    print('literal hom counts, kernel/support fibers, distinct kernels:',source_tests())
    print('PASS')
