#!/usr/bin/env python3
"""Exact marginal/decoder checks for variable interval and parity-palette theorems.
Entropy numerics are supplementary; all structural checks use integer/rational arithmetic.
Models store D=2T, B, and P_i=2Z_i, so actual X_i and Y_ij are integers.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import log
from random import Random
EDGES=((0,1),(0,2),(1,2))

def H(weights): return -sum(float(p)*log(float(p)) for p in weights if p)
def push(rows,key):
    out=defaultdict(F)
    for r,p in rows: out[key(r)]+=p
    return out

def check_model(data,mode,stats):
    # D -> (sorted B support, three doubled Z columns, positive integer row weights)
    total=sum(sum(w) for S,P,w in data.values()); labels=[set() for _ in range(5)]
    rows=[]; pt={D:F(sum(w),total) for D,(S,P,w) in data.items()}
    support={D:set(S) for D,(S,P,w) in data.items()}
    allB=set.union(*support.values())
    if mode=='parity': assert max(sum(b%2==r for b in allB) for r in range(2))<=2
    for D,(S,P,w) in data.items():
        n=len(S); assert len(w)==n and S==sorted(set(S)) and all(v>0 for v in w)
        if mode=='interval':
            assert all(b-a==2 for a,b in zip(S,S[1:]))
            for i in range(3):
                for col in (P[i],[P[i][j]-2*S[j] for j in range(n)]):
                    for v in set(col):
                        p=[j for j,x in enumerate(col) if x==v]
                        assert len(p)==p[-1]-p[0]+1
        for k,b in enumerate(S):
            xx=(D+b,-D+b,*(P[i][k]-b for i in range(3)))
            assert all(x%2==0 for x in xx)
            for i,x in enumerate(xx): assert x not in labels[i]; labels[i].add(x)
            rows.append(((D,b,tuple(P[i][k] for i in range(3))),F(w[k],total)))
    orig={(1,2):push(rows,lambda r:r[1])}
    for i in range(3):
        orig[1,i+3]=push(rows,lambda r,i=i:(r[0]+r[2][i])//2)
        orig[2,i+3]=push(rows,lambda r,i=i:(-r[0]+r[2][i])//2)
    for i,j in EDGES: orig[i+3,j+3]=push(rows,lambda r,i=i,j=j:(r[2][i]+r[2][j])//2-r[1])
    hu=H([p for r,p in rows]); ht=H(pt.values()); hb=H(orig[1,2].values()); h=hu-ht
    cinfo=0.; scrit=[0.]*3; r0=0.; wedges=[[] for _ in range(3)]; tri=[]
    for D,(S,P,w) in data.items():
        W=sum(w); pd=pt[D]; n=len(S); Wcol=[[P[i][k]-2*S[k] for k in range(n)] for i in range(3)]
        Z=lambda k:tuple(P[i][k] for i in range(3))
        critical=lambda i,k:(Wcol[i][k],*(P[j][k] for j in range(3) if j!=i))
        hloc=H([F(x,W) for x in w])
        if mode=='interval':
            def hp(cols):
                masses=defaultdict(int)
                for k,v in enumerate(w): masses[tuple(P[i][k] for i in cols)]+=v
                return H([F(v,W) for v in masses.values()])
            c=hp(range(3))+sum(hp([i]) for i in range(3))-sum(hp(ij) for ij in EDGES)
            assert c>=-1e-10; cinfo+=float(pd)*c
        r=sum(len(set(P[i]))==1 for i in range(3)) if n==2 else 0
        s=sum(len(set(Wcol[i]))==1 for i in range(3)) if n==2 else 0
        if mode=='parity' and r==0:r0+=float(pd)*hloc
        sloc=[]
        for i in range(3):
            groups=defaultdict(list)
            for k,b in enumerate(S):
                key=critical(i,k) if mode=='interval' else (0 if (n==2 and r==2 and s==1 and len(set(Wcol[i]))==1) else k)
                groups[key].append(k)
            sm=0.
            for bs in groups.values():
                q=sum(w[k] for k in bs); sm+=q/W*H([F(w[k],q) for k in bs])
                for a,b in product(bs,repeat=2):
                    prob=pd*F(w[a]*w[b],W*q)
                    wedges[i].append(((D,(D+P[i][a])//2,(-D+P[i][b])//2,S[a],S[b]),prob))
            sloc.append(sm); scrit[i]+=float(pd)*sm
        if mode=='interval':
            assert sum(sloc)<=hloc+1e-10
            Qmass=defaultdict(int)
            for k,v in enumerate(w): Qmass[Z(k)]+=v
            for Q,v in Qmass.items():
                bs=[[k for k in range(n) if P[i][k]==Q[i] and P[j][k]==Q[j]] for i,j in EDGES]
                den=[sum(w[k] for k in b) for b in bs]
                for ks in product(*bs):
                    prob=pd*F(v,W)
                    for e,k in enumerate(ks):prob*=F(w[k],den[e])
                    K=tuple((Q[i]+Q[j])//2-S[k] for (i,j),k in zip(EDGES,ks))
                    tri.append(((D,Q,K,tuple(S[k] for k in ks)),prob))
        else:
            # Agent29 double-fiber triangle couplings.
            amb=[i for i in range(3) if n==2 and len(set(P[i]))==1]
            if r==3:
                for ks in product(range(n),repeat=3):
                    prob=pd
                    for k in ks: prob*=F(w[k],W)
                    K=tuple((P[i][k]+P[j][k])//2-S[k] for (i,j),k in zip(EDGES,ks))
                    tri.append(((D,None,K,None),prob))
            elif r==2 and s==0:
                e=EDGES.index(tuple(amb))
                for a,b in product(range(n),repeat=2):
                    ks=[b]*3;ks[e]=a
                    K=tuple((P[i][k]+P[j][k])//2-S[k] for (i,j),k in zip(EDGES,ks))
                    tri.append(((D,None,K,None),pd*F(w[a]*w[b],W*W)))
            else:
                for k,v in enumerate(w):
                    K=tuple((P[i][k]+P[j][k])//2-S[k] for i,j in EDGES)
                    tri.append(((D,None,K,None),pd*F(v,W)))
    alphas=defaultdict(F); losses=[]
    for i,rs in enumerate(wedges):
        d=defaultdict(set)
        for (D,a,c,b1,b2),p in rs:d[a,c].add(D)
        for key,ds in d.items():
            if mode=='parity': assert len(ds)==1
            for D,E in combinations(ds,2):assert not support[D]&support[E]
        for (D,a,c,b1,b2),p in rs:
            if len(d[a,c])>1: alphas[D]+=p/pt[D]; stats['ambiguous_wedge_latent']+=1
        assert push(rs,lambda r:r[1])==orig[1,i+3]
        assert push(rs,lambda r:r[2])==orig[2,i+3]
        loss=H(push(rs,lambda r:(r[0],r[1],r[2])).values())-H(push(rs,lambda r:(r[1],r[2])).values())
        losses.append(max(0.,loss));stats['wedge_outcomes']+=len(rs)
    d=defaultdict(set); candidates=defaultdict(list)
    for (D,Q,K,bs),p in tri:d[K].add(D);candidates[D,K].append((Q,bs))
    assert all(len(s)==1 for s in d.values())
    for e,(i,j) in enumerate(EDGES):assert push(tri,lambda r,e=e:r[2][e])==orig[i+3,j+3]
    if mode=='interval':
        for (D,K),cs in candidates.items():
            Qs={Q for Q,bs in cs}
            if len(Qs)>1:
                varying=[i for i in range(3) if len({Q[i] for Q in Qs})>1];assert len(varying)==1
                i=varying[0];inc=[e for e,(j,k) in enumerate(EDGES) if i in (j,k)]
                assert all(bs[inc[0]]==bs[inc[1]] for Q,bs in cs)
                vals={Q[i]-2*bs[inc[0]] for Q,bs in cs};assert len(vals)==1
                assert len({bs[inc[0]] for Q,bs in cs})==len(Qs)
                S,P,w=data[D]
                for Q,bs in cs:assert tuple(P[j][S.index(bs[inc[0]])] for j in range(3))==Q
                stats['critical_triangle_ambiguities']+=1
    lhs=sum(H(d.values()) for d in orig.values()); info=hb-h;kap=float(max(alphas.values(),default=F(0)))
    assert sum(losses)<=kap*info+1e-9
    if mode=='parity':assert lhs+1e-9>=4*hu+info+r0
    else:
        penalty=sum(min(a,b) for a,b in zip(losses,scrit))
        assert lhs+1e-9>=4*hu+info+cinfo-penalty
        assert lhs+1e-9>=4*hu+info+cinfo-min(h,kap*info)
        if kap<=1:assert lhs+1e-9>=4*hu
    stats['models']+=1;stats['rows']+=len(rows);stats['triangle_outcomes']+=len(tri)
    if kap>1:stats['kappa_gt_one']+=1
    if len({tuple(S) for S,P,w in data.values()})>1:stats['variable_support']+=1

def rand_model(rng,mode):
    nT=rng.randint(1,5); used=[set() for _ in range(5)];out={}
    for r in range(nT):
        if mode=='interval':
            start=rng.randint(-8,8);S=list(range(start,start+2*rng.randint(1,6),2))
        else:
            p=rng.randrange(2);S=[p,p+2*(2+p)];S=S if rng.randrange(3) else [rng.choice(S)]
        n=len(S);par=S[0]%2
        for trial in range(1000):
            D=2*rng.randint(-20*nT,20*nT)+par;x1={D+b for b in S};x2={-D+b for b in S}
            if D not in out and not used[0]&x1 and not used[1]&x2:break
        else:raise AssertionError('no D')
        used[0]|=x1;used[1]|=x2;P=[]
        for i in range(3):
            z=[]
            if mode=='interval':
                a=0
                while len(z)<n:
                    k=rng.randint(1,n-len(z));slope=rng.randrange(2)
                    z.extend(a+4*slope*j for j in range(k));a=z[-1]+4*n+2*rng.randint(1,5)
            else:
                z=[0] if n==1 else [0,rng.choice([0,2*(S[1]-S[0]),2*(S[1]-S[0])+4])]
            for trial in range(1000):
                shift=2*rng.randint(-20*n*nT,20*n*nT)+par; col=[v+shift for v in z];xs={v-b for v,b in zip(col,S)}
                if len(xs)==n and not used[i+2]&xs:break
            else:raise AssertionError('no column')
            used[i+2]|=xs;P.append(col)
        out[D]=(S,P,[rng.randint(1,9) for b in S])
    return out

def main():
    rng=Random(20261205);stats=Counter()
    # Reciprocal wedge ambiguities with disjoint B supports; kappa>1, sharp via no-copy budget.
    ex={0:([0,2],[[0,4],[62,62],[100,100]],[1,1]),2:([10,12],[[2,2],[60,64],[200,200]],[1,1])}
    check_model(ex,'interval',stats);assert stats['kappa_gt_one']==1
    # True triangle ambiguity; critical classes strictly refine a long W class.
    ex2={0:([0,2,4,6,8],[[0,4,8,12,16],[0,0,20,20,20],[0,4,40,40,40]],[1,3,2,7,5]),31:([1,3,5],[[201,201,213],[301,305,309],[401,401,401]],[4,2,3])}
    check_model(ex2,'interval',stats)
    for _ in range(750):check_model(rand_model(rng,'interval'), 'interval',stats)
    assert stats['critical_triangle_ambiguities']>0
    print('INTERVAL PASS',dict(stats))
    stats=Counter()
    for _ in range(750):check_model(rand_model(rng,'parity'),'parity',stats)
    assert stats['ambiguous_wedge_latent']==0
    print('PARITY PASS',dict(stats))
if __name__=='__main__':main()
