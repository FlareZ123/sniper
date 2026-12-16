#!/usr/bin/env python3
"""Exact rational diagnostics for guarded interleaved length-five cut rounding.
Run: python3 guarded_cut_agent24.py [seed] [trials]
Uses integer units 1/m throughout, no floating point or solver. Randomly generates
rank bands, guard sets, paths and compatible A,B,R,S residue tables. Checks all
independent assignments, including the shared-singleton exceptional branch.
The manuscript's proof is analytic for arbitrary real residues; this is a check.
"""
from itertools import product
import random,sys

class UF:
    def __init__(self,n): self.p=list(range(n))
    def find(self,i):
        while self.p[i]!=i:
            self.p[i]=self.p[self.p[i]];i=self.p[i]
        return i
    def join(self,a,b): self.p[self.find(a)]=self.find(b)

TYPES=[(i,j,s) for i in range(3) for j in range(3) for s in range(1+(i==j))]
IDX={k:i for i,k in enumerate(TYPES)}
def cat(u):return u//100
def typ(u,v):return IDX[cat(u),cat(v),int(cat(u)==cat(v) and u<v)]
def edges(p):return list(zip(p,p[1:]))

def random_case(rng,m,lgcats,rgcats):
    left=[100*c+2*k for c in range(3) for k in range(1,9)]
    right=[100*c+2*k+1 for c in range(3) for k in range(1,9)]
    L=[u for u in left if rng.randrange(3)==0];R=[v for v in right if rng.randrange(3)==0]
    gs=[rng.choice([u for u in left if cat(u)==c]) for c in lgcats]
    hs=[rng.choice([v for v in right if cat(v)==c]) for c in rgcats]
    while len(gs)<rng.randint(2,4):gs.append(rng.choice(gs))
    while len(hs)<rng.randint(2,4):hs.append(rng.choice(hs))
    rng.shuffle(gs);rng.shuffle(hs);L=sorted(set(L+gs));R=sorted(set(R+hs))
    Buf,Suf=UF(12),UF(12);zero=set()
    for h in hs:
        idx=[typ(u,h) for u in L];zero.update(idx)
        for k in idx:Buf.join(idx[0],k)
    for g in gs:
        idx=[typ(g,v) for v in R];zero.update(idx)
        for k in idx:Suf.join(idx[0],k)
    bbase=[rng.randrange(m) for _ in TYPES];sbase=[rng.randrange(m) for _ in TYPES]
    B=[bbase[Buf.find(k)] for k in range(12)];S=[sbase[Suf.find(k)] for k in range(12)]
    lam=[0 if k in zero else rng.randrange(m) for k in range(12)]
    A=[(B[k]+lam[k])%m for k in range(12)];RR=[(S[k]-lam[k])%m for k in range(12)]
    lp=[];rp=[]
    for i,g in enumerate(gs):
        lp.append([[g]+rng.choices(L,k=rng.randrange(0,5))+[gs[(i+1)%len(gs)]] for _ in range(rng.randint(2,4))])
    for j,h in enumerate(hs):
        rp.append([[h]+rng.choices(R,k=rng.randrange(0,5))+[hs[(j+1)%len(hs)]] for _ in range(rng.randint(2,4))])
    return L,R,gs,hs,A,B,RR,S,lam,lp,rp

def construct(m,L,R,gs,hs,A,B,RR,S,lam,lp,rp):
    Lg=set(map(cat,gs));Rg=set(map(cat,hs));I=len(gs);J=len(hs)
    C=lambda u,up,v:(A[typ(u,v)]-B[typ(up,v)])%m
    D=lambda u,v,vp:(RR[typ(u,v)]-S[typ(u,vp)])%m
    def pair_raw(l,r):return sum(C(u,up,v)+D(u,v,vp) for u,up in edges(l) for v,vp in edges(r))
    raw={(i,j,x,y):pair_raw(l,r) for i,ls in enumerate(lp) for j,rs in enumerate(rp) for x,l in enumerate(ls) for y,r in enumerate(rs)}
    if len(Lg)==1 and Lg==Rg:
        ZL={u for u in L if all(lam[typ(u,v)]==0 for v in R)}
        ZR={v for v in R if all(lam[typ(u,v)]==0 for u in L)}
        table={};ul={};ur={}
        for i,ls in enumerate(lp):
            for j,rs in enumerate(rp):
                for x,l in enumerate(ls):
                    for y,r in enumerate(rs):
                        H=sum(C(u,up,v) for u,up in edges(l) for v,vp in edges(r) if v in ZR)
                        V=sum(D(u,v,vp) for u,up in edges(l) for v,vp in edges(r) if u in ZL)
                        rem=raw[i,j,x,y]-H-V
                        assert rem>=0 and rem%m==0
                        table[i,j,x,y]=rem//m+H//m+V//m
                        if (i,j,y) in ur:assert ur[i,j,y]==H%m
                        if (i,j,x) in ul:assert ul[i,j,x]==V%m
                        ur[i,j,y]=H%m;ul[i,j,x]=V%m
        for j,rs in enumerate(rp):
            for y in range(len(rs)):
                h=sum(ur[i,j,y] for i in range(I));assert h%m==0
                for x in range(len(lp[0])):table[0,j,x,y]+=h//m
        for i,ls in enumerate(lp):
            for x in range(len(ls)):
                v=sum(ul[i,j,x] for j in range(J));assert v%m==0
                for y in range(len(rp[0])):table[i,0,x,y]+=v//m
        return raw,table,'shared'
    lc={};rc={}
    for c in Lg:
        charge={typ(u,v) for u in L if cat(u)==c for v in R if lam[typ(u,v)]}
        assert len(charge)<=1
        lc[c]=S[next(iter(charge))] if charge else 0
    for c in Rg:
        charge={typ(u,v) for v in R if cat(v)==c for u in L if lam[typ(u,v)]}
        assert len(charge)<=1
        rc[c]=B[next(iter(charge))] if charge else 0
    keys=[('l',c) for c in range(3) if c not in lc]+[('r',c) for c in range(3) if c not in rc]
    cand={}
    for side,c in keys:
        base={0}
        if side=='l':
            for k,(i,j,s) in enumerate(TYPES):
                if i==c and lam[k]:base.update([S[k],RR[k],(RR[k]+1)%m])
        else:
            for k,(i,j,s) in enumerate(TYPES):
                if j==c and lam[k]:base.update([B[k],A[k],(A[k]+1)%m])
        cand[side,c]=sorted(base)
    pairs={typ(u,v) for u in L for v in R}
    def ok():
        return all(not(((A[k]-rc[j])%m < (B[k]-rc[j])%m) and ((RR[k]-lc[i])%m < (S[k]-lc[i])%m)) for k,(i,j,s) in enumerate(TYPES) if k in pairs)
    for cuts in product(*(cand[k] for k in keys)):
        for (side,c),t in zip(keys,cuts):(lc if side=='l' else rc)[c]=t
        if ok():break
    else:raise AssertionError(('cut failure',m,L,R,gs,hs,A,B,RR,S,lam))
    a=lambda u,v:(A[typ(u,v)]-rc[cat(v)])%m
    b=lambda u,v:(B[typ(u,v)]-rc[cat(v)])%m
    r=lambda u,v:(RR[typ(u,v)]-lc[cat(u)])%m
    s=lambda u,v:(S[typ(u,v)]-lc[cat(u)])%m
    table={}
    for i,ls in enumerate(lp):
        for j,rs in enumerate(rp):
            for x,l in enumerate(ls):
                for y,rp0 in enumerate(rs):
                    val=0
                    for u,up in edges(l):
                        for v,vp in edges(rp0):
                            z=a(u,v)-b(u,v)+r(u,v)-s(u,v)
                            kc=C(u,up,v)-a(u,v)+b(up,v)
                            kd=D(u,v,vp)-r(u,v)+s(u,vp)
                            assert z in (0,m) and kc in (0,m) and kd in (0,m)
                            val+=(z+kc+kd)//m
                    table[i,j,x,y]=val
    return raw,table,'cuts'

def main():
    rng=random.Random(int(sys.argv[1]) if len(sys.argv)>1 else 241206)
    trials=int(sys.argv[2]) if len(sys.argv)>2 else 1000
    cats=[tuple(c for c in range(3) if mask>>c&1) for mask in range(1,8)]
    counts={'shared':0,'cuts':0};assignments=0;cells=0
    for t in range(trials):
        lg,rg=cats[(t//7)%7],cats[t%7]
        m=rng.choice([2,3,4,5,7,11,19,97,997])
        args=random_case(rng,m,lg,rg)
        raw,T,case=construct(m,*args);counts[case]+=1
        lp,rp=args[-2:];I,J=len(lp),len(rp);cells+=len(T)
        assert all(isinstance(z,int) and z>=0 for z in T.values())
        sizes=[len(p) for p in lp+rp];n=1
        for d in sizes:n*=d
        choices=product(*(range(d) for d in sizes)) if n<=512 else (tuple(rng.randrange(d) for d in sizes) for _ in range(512))
        for z in choices:
            x,y=z[:I],z[I:];v=sum(raw[i,j,x[i],y[j]] for i in range(I) for j in range(J));w=sum(T[i,j,x[i],y[j]] for i in range(I) for j in range(J))
            assert v==m*w;assignments+=1
    print('PASS',trials,'fixtures',counts,cells,'pair cells',assignments,'assignments; exact integer units')
if __name__=='__main__':main()
