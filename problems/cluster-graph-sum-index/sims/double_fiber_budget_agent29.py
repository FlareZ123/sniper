#!/usr/bin/env python3
"""Exact support/decoder replay plus supplementary entropy diagnostics.
No numerical computation is a premise of the analytic theorems.
Labels use doubled integer units to keep arithmetic exact.
"""
from collections import defaultdict
from itertools import product, combinations
from fractions import Fraction as F
from random import Random
from math import log2

def H(weights):
    p=list(weights);return -sum(float(x)*log2(float(x)) for x in p if x)

def entropy(m):return H(m.values())
def add(m,k,p):m[k]+=p

def audit(fibers,weights,full_ap=False):
    # t,B are integers; Z uses doubled units z=2X_j+B.
    X=[];rows=[];pt={};cond={};S={};Z={}
    for t,bs,z in fibers:
        S[t]=set(bs);Z[t]=dict(zip(bs,z));pt[t]=sum(weights[t,b] for b in bs)
        cond[t]={b:weights[t,b]/pt[t] for b in bs}
        for b,v in zip(bs,z):
            X.append((2*t+b,-2*t+b,*[x-b for x in v]));rows.append((t,b))
    if any(len({x[j] for x in X})!=len(X) for j in range(5)):return None
    marg=[defaultdict(F) for _ in range(10)];pm=defaultdict(F)
    for (t,b),x in zip(rows,X):
        add(pm,b,weights[t,b])
        for m,(j,k) in zip(marg,combinations(range(5),2)):add(m,x[j]+x[k],weights[t,b])
    ht={t:H(q.values()) for t,q in cond.items()};h=sum(float(pt[t])*ht[t] for t in pt)
    r={t:sum(len({Z[t][b][j] for b in S[t]})==1 for j in range(3)) if len(S[t])>1 else 0 for t in S}
    special={t:[j for j in range(3) if len({Z[t][b][j]-2*b for b in S[t]})==1] if len(S[t])>1 else [] for t in S}
    critical={t:special[t][0] for t in S if r[t]==2 and len(special[t])==1}
    wedges=[];alph=defaultdict(F);loss=0.;collisions=defaultdict(list)
    for j in range(3):
        obs=defaultdict(lambda:defaultdict(F))
        for t,bs in S.items():
            for b,c in product(bs,repeat=2):
                if full_ap:
                    w=Z[t][b][j]-2*b
                    if Z[t][c][j]-2*c!=w:continue
                    den=sum(cond[t][d] for d in bs if Z[t][d][j]-2*d==w)
                    q=cond[t][b]*cond[t][c]/den
                elif critical.get(t)==j:q=cond[t][b]*cond[t][c]
                elif b==c:q=cond[t][b]
                else:continue
                y=(2*t+Z[t][b][j],-2*t+Z[t][c][j]);add(obs[y],t,pt[t]*q)
        a=defaultdict(F);c=defaultdict(F)
        for (u,v),d in obs.items():
            q=sum(d.values());add(a,u,q);add(c,v,q)
            if len(d)>1:
                assert not full_ap
                for t,v in combinations(d,2):assert not S[t]&S[v]
                for t,x in d.items():alph[t]+=x/pt[t]
                loss+=float(q)*H(x/q for x in d.values())
                for t,x in d.items():
                    if len(S[t])==1:collisions[t].append((j,x,sum(d.values())-x))
        assert a==marg[j+1] and c==marg[j+4]
        wedges.append(obs)
    # Triangle coupling. Index j denotes omitted vertex, order (12,02,01).
    tri=defaultdict(lambda:defaultdict(F))
    for t,bs in S.items():
        for b0,b1,b2 in product(bs,repeat=3):
            b=[b0,b1,b2]
            if r[t]==3:q=cond[t][b0]*cond[t][b1]*cond[t][b2]
            elif r[t]==2 and (full_ap or not special[t]):
                l=next(j for j in range(3) if len({Z[t][a][j] for a in bs})>1)
                j,k=[i for i in range(3) if i!=l]
                if b[j]!=b[k]:continue
                q=cond[t][b[l]]*cond[t][b[j]]
            elif b0==b1==b2:q=cond[t][b0]
            else:continue
            y=tuple(sum(Z[t][b[j]][k] for k in range(3) if k!=j)-2*b[j] for j in range(3))
            add(tri[y],t,pt[t]*q)
            decoded=tuple(F(sum(y)-2*y[j],2) for j in range(3))
            num=sum(any(decoded[j]==Z[t][a][j]-a for a in bs) for j in range(3))
            if not full_ap:assert num>=2
    for y,d in tri.items():assert len(d)==1
    for j,m in enumerate((marg[9],marg[8],marg[7])):
        got=defaultdict(F)
        for y,d in tri.items():add(got,y[j],sum(d.values()))
        assert got==m
    total=sum(entropy(m) for m in marg);hu=H(weights.values());mi=entropy(pm)-h
    R0=sum(float(pt[t])*ht[t] for t in pt if r[t]==0)
    kap=max(alph.values(),default=F(0));assert loss<=float(kap)*mi+1e-10
    if full_ap:assert total>=4*hu-1e-10
    else:assert total>=4*hu+(1-float(kap))*mi+R0-1e-10
    delta=0.;duplicated=0
    if len(pm)<=3 and not full_ap:
        assert kap<=2
        for t,ls in collisions.items():
            assert len(ls)<=2
            if len(ls)==2:
                duplicated+=1;q=float(pt[t]);p1,p2=(float(x[2]) for x in ls)
                def f(p,q):return (p+q)*H([p/(p+q),q/(p+q)])
                delta+=f(p1,q)+f(p2,q)-f(p1+p2,q)
        assert total>=4*hu+R0-min(mi,delta)-1e-10
    return kap,duplicated

def main():
    rng=Random(2902092);checked=collided=duplicate=ap=0
    examples=[[(0,[0,2],[(0,20,40),(4,20,40)]),(1,[1],[(2,25,45)])]]
    # Two critical double neighbors with different special indices around one singleton.
    examples.append([(0,[0,2],[(0,20,40),(4,20,40)]),(1,[1],[(2,62,81)]),(2,[0,2],[(100,60,90),(100,64,90)])])
    for fs in examples:
        ws={(t,b):F(1,sum(len(bs) for _,bs,_ in fs)) for t,bs,_ in fs for b in bs}
        out=audit(fs,ws);assert out is not None
        checked+=1;collided+=bool(out[0]);duplicate+=out[1]
        print('constructed example',out)
    for mode in range(3):
        for _ in range(1800):
            fs=[];raw={};n=rng.randrange(1,8)
            for t in rng.sample(range(-24,25),n):
                bs=[0,1,2] if mode==2 else sorted(rng.sample(range(3) if mode==0 else range(12),rng.randrange(1,3)))
                z=[]
                for j in range(3):
                    v=rng.randrange(-60,61)*2;typ=rng.randrange(3)
                    if typ==0:col=[v]*len(bs)
                    elif typ==1:col=[v+2*b for b in bs]
                    else:
                        col=[v+2*rng.randrange(-8,9) for b in bs]
                        if mode==2 and len(set(col))!=3:col=[v+3*b for b in bs]
                    z.append(col)
                fs.append((t,bs,list(zip(*z))))
                for b in bs:raw[t,b]=rng.randrange(1,20)
            ws={k:F(v,sum(raw.values())) for k,v in raw.items()}
            out=audit(fs,ws,mode==2)
            if out is not None:
                checked+=1;collided+=bool(out[0]);duplicate+=out[1];ap+=mode==2
    print('valid models',checked,'ambiguous-wedge models',collided,'duplicated singletons',duplicate,'full common AP models',ap,'PASS')
if __name__=='__main__':main()
