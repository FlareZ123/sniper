#!/usr/bin/env python3
"""Independent exact subset DP and quotient-weight identities for mixed middle designs.
Run Python 3; no dependencies. All arithmetic is integer or Fraction.
"""
from itertools import product
from math import comb, prod
from fractions import Fraction as F

class Group:
    def __init__(self, mods):
        self.mods=tuple(mods)
        self.v=list(product(*(range(n) for n in self.mods)))
        self.idx={x:i for i,x in enumerate(self.v)}
        self.m=len(self.v)
        self.add=[[self.idx[tuple((a+b)%n for a,b,n in zip(x,y,self.mods))] for y in self.v] for x in self.v]
        self.neg=[self.idx[tuple((-a)%n for a,n in zip(x,self.mods))] for x in self.v]
        self.cyc=[]
        for a in range(self.m):
            c=[0]; z=a
            while z:
                c.append(z); z=self.add[a][z]
            self.cyc.append(c)
    def project(self, target, x):
        return target.idx[tuple(a%n for a,n in zip(self.v[x],target.mods))]
    def plus(self,x,y): return self.add[x][y]
    def minus(self,x,y): return self.add[x][self.neg[y]]
    def ord(self,x): return len(self.cyc[x])
    def double(self,x): return self.plus(x,x)
    def half(self,x): return self.cyc[x][(self.ord(x)+1)//2 % self.ord(x)]
    def double_group(self):
        m=self.m
        return [[2*self.add[y//2][x//2]+((y^x)&1) for x in range(2*m)] for y in range(2*m)]

def subset_dp(g,b,kmax):
    n=2*g.m; add=g.double_group(); deleted=2*b+1
    dp=[[0]*n for _ in range(kmax+1)]; dp[0][0]=1
    count=0
    for y in range(n):
        if y in (0,deleted): continue
        count+=1
        shift=add[y]
        for k in range(min(count,kmax),0,-1):
            src=dp[k-1]; dst=dp[k]
            for i,j in enumerate(shift): dst[j]+=src[i]
    return dp,add

def forced(dp,add,y,k,neg):
    """Independent forced coefficient via division by 1+z[y]."""
    n=len(add); r=[0]*n; yy=y
    for j in range(1,k+1):
        src=dp[k-j]; shift=add[yy]
        if j&1:
            for i,x in enumerate(shift): r[x]+=src[i]
        else:
            for i,x in enumerate(shift): r[x]-=src[i]
        yy=add[y][yy]
    return r

def endpoint_sum(B,b,t):
    try: T=B.cyc[b].index(t)
    except ValueError: return 0
    d=B.ord(b)
    return B.m//d*((d-1)//2-T)

def cross(B,b,u):
    """P_B(b,u) = (|B|/4) times an exact alternating intersection count."""
    bi={x:i for i,x in enumerate(B.cyc[b])}
    s=0
    for j,x in enumerate(B.cyc[u]):
        i=bi.get(B.neg[x])
        if i is not None: s+=(-1)**(i+j)
    return F(B.m*s,4)

def outside_aggregates(B,b,t):
    assert t not in B.cyc[b]
    u=B.neg[t]; v=B.minus(u,b)
    d,e,c=map(B.ord,(b,u,v))
    O=F(B.m,2)*(F(1,d)-F(1,e)-F(1,c))
    E=-F(B.m,2)+cross(B,b,u)-cross(B,b,v)
    return O,E

def quotient_layers(A,p):
    q=1
    while True:
        B=Group([min(q,a) for a in A.mods]); M=A.m//q
        assert M>=3, (A.mods,q)
        W=q*comb(2*M-2,M-1)
        S=(-1)**((M-1)//2)*comb(M-1,(M-1)//2)
        yield q,B,W,S
        if q==max(A.mods): break
        q*=p

def verify_middle(mods,p,bvecs):
    A=Group(mods); m=A.m; k=m-1
    layers=list(quotient_layers(A,p)); endpoint_cells=contrast_cells=positives=0
    for bvec in bvecs:
        b=A.idx[bvec]; assert b
        dp,add=subset_dp(A,b,k)
        r0=forced(dp,add,1,k,None); r1=forced(dp,add,2*b,k,None)
        for t in range(m):
            Es=[]; projected=[]
            for q,B,W,S in layers:
                bb=A.project(B,b); tt=A.project(B,t)
                Es.append(endpoint_sum(B,bb,tt)); projected.append((B,bb,tt))
            expected=0
            for i,(_,B,W,S) in enumerate(layers):
                Wnext=layers[i+1][2] if i+1<len(layers) else 0
                expected-=(W-Wnext)*Es[i]
            for s in (0,1):
                assert m*(r0[2*t+s]-r1[2*t+s])==expected,(mods,bvec,A.v[t],s,expected,m*(r0[2*t+s]-r1[2*t+s]))
                endpoint_cells+=1
            if expected: continue
            if t in A.cyc[b]:
                assert A.double(t)==A.neg[b]
                # Explicit all-allowed-point replication and positivity, both parities.
                for y in range(2*m):
                    if y in (0,2*b+1): continue
                    ry=forced(dp,add,y,k,None)
                    for s in (0,1): assert ry[2*t+s]==r0[2*t+s]>0
                positives+=2
                continue
            # t outside line; first outside quotient, with all earlier quotients centered.
            jj=next(i for i,(B,bb,tt) in enumerate(projected) if tt not in B.cyc[bb])
            for B,bb,tt in projected[:jj]: assert B.double(tt)==B.neg[bb]
            O=F(0); E=F(0)
            for i in range(jj,len(layers)):
                q,B,W,S=layers[i]; _,bb,tt=projected[i]
                oo,ee=outside_aggregates(B,bb,tt)
                Wnext,Snext=(layers[i+1][2],layers[i+1][3]) if i+1<len(layers) else (0,0)
                O+=(W-Wnext)*oo; E+=(S-Snext)*ee
            assert abs(O)>abs(E),(mods,bvec,A.v[t],O,E)
            u=A.neg[t]; assert u not in (0,b)
            ru0=forced(dp,add,2*u,k,None); ru1=forced(dp,add,2*u+1,k,None)
            for s in (0,1):
                lhs=m*(ru0[2*t+s]+ru1[2*t+s]-2*r0[2*t+s]); rhs=O+(-1)**s*E
                assert lhs==rhs!=0,(mods,bvec,A.v[t],s,lhs,rhs,O,E)
                contrast_cells+=1
    print('middle',mods,'directions',len(bvecs),'endpoint',endpoint_cells,'outside contrasts',contrast_cells,'positives',positives,flush=True)
    return endpoint_cells,contrast_cells,positives

def verify_elementary(p,r):
    A=Group((p,)*r); m=A.m; b=A.idx[(1,)+(0,)*(r-1)]
    dp,add=subset_dp(A,b,m-1); positives=profiles=0
    for k in range(4,m,2):
        ref=forced(dp,add,1,k,None); live=[x>0 for x in ref]
        for y in range(2*m):
            if y in (0,2*b+1): continue
            ry=forced(dp,add,y,k,None)
            for x in range(2*m): live[x]&=(ry[x]==ref[x])
        for x in range(2*m):
            want=k==m-1 and A.double(x//2)==A.neg[b]
            assert live[x]==want,(p,r,k,x,live[x],want)
            positives+=live[x]; profiles+=1
    print('elementary',(p,r),'profiles',profiles,'positives',positives,flush=True)
    return profiles,positives

if __name__=='__main__':
    a=[verify_elementary(p,r) for p,r in [(3,1),(3,2),(3,3),(5,1),(5,2),(7,1),(7,2),(11,1),(13,1),(17,1),(19,1)]]
    print('elementary totals',tuple(map(sum,zip(*a))),flush=True)
    z=[verify_middle(mods,p,bs) for mods,p,bs in [
        ((3,3),3,[(1,0)]),((3,3,3),3,[(1,0,0)]),((9,3),3,[(1,0),(3,0),(0,1),(3,1)]),
        ((9,9),3,[(1,0),(3,0),(3,3)]),((27,3),3,[(1,0),(3,0),(9,0),(0,1),(9,1)]),
        ((5,5),5,[(1,0)]),((25,5),5,[(1,0),(5,0),(0,1),(5,1)]),
    ]]
    print('middle totals',tuple(map(sum,zip(*z))),flush=True)
