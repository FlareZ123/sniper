"""Exact fixed-width cusp orbit census via one-cap finite quotients.
Requires numpy, numba and roots51.py. No approximation or random sampling.
For m>=3, root-free iff genuine at sufficiently large level by A51 transfer.
The four reflections generate the full U(E8) (see cap_group51.py).
"""
from math import gcd
import sys
import numpy as np
from numba import njit
from roots51 import roots, q as q8, zeta as zmul

ZERO=(0,0);ONE=(1,0);Z=(0,1);DELTA=(1,-1);THETA=(1,1);TB=(2,-1)
UNITS=((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1))
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def mul(x,y):a,b=x;c,d=y;return (a*c-b*d,a*d+b*c+b*d)
def cj(x):return (x[0]+x[1],-x[1])
def norm(x):a,b=x;return a*a+a*b+b*b
def div(x,y):
    a,b=mul(x,cj(y));n=norm(y)
    assert a%n==b%n==0,(x,y,a,b,n)
    return (a//n,b//n)
def egcd(a,b):
    if not b:return (a,1,0)
    g,r,s=egcd(b,a%b);return(g,s,r-(a//b)*s)
def flatten(z):return tuple(x for e in z for x in e)
def pairs(z):return tuple((z[i],z[i+1]) for i in range(0,len(z),2))
def hpair(x,y):
    # positive block Hermitian matrix, diagonal 3, upper neighbor -conj(theta)
    out=ZERO
    for i in range(4):
        out=add(out,mul((3,0),mul(cj(x[i]),y[i])))
        if i<3:
            out=sub(out,mul(TB,mul(cj(x[i]),y[i+1])))
            out=sub(out,mul(THETA,mul(cj(x[i+1]),y[i])))
    return out

def line_reps():
    rr=set(roots);out=[]
    while rr:
        x=min(rr);out.append(pairs(x));orb={x}
        y=zmul(x)
        while y!=x:orb.add(y);y=zmul(y)
        assert len(orb)==6 and orb<=rr
        rr-=orb
    assert len(out)==40
    return out

ROOT_LINES=line_reps()
ROOT_COEFFS=[tuple(div(hpair(r,tuple(ONE if j==i else ZERO for j in range(4))),TB) for i in range(4)) for r in ROOT_LINES]

class Ring:
    def __init__(self,beta):
        self.beta=beta;c,d=beta;self.n=norm(beta);self.g=gcd(c,d);g=self.g
        # HNF basis (A,0),(v,g), with A=N/g.
        z,r,s=egcd(d,c+d);assert z==g
        self.A=self.n//g;self.v=(r*c-s*d)%self.A
        self.coords=[(a,b) for a in range(self.A) for b in range(g)]
        assert len(self.coords)==self.n and self.enc(beta)==0 and self.enc(mul(beta,Z))==0
        self.add=np.array([[self.enc(add(x,y)) for y in self.coords] for x in self.coords],dtype=np.int32)
        self.zmul=np.array([self.enc(mul(Z,x)) for x in self.coords],dtype=np.int32)
        self.nzm=np.array([self.enc(mul((0,-1),x)) for x in self.coords],dtype=np.int32)
        gg,r,s=egcd(c//g,(c+d)//g);assert gg==1
        self.r,self.s=r,s
    def enc(self,x):
        a,b=x;t,b=divmod(b,self.g);return ((a-t*self.v)%self.A)*self.g+b
    def tau(self,x):return -self.s*x[0]+self.r*x[1]
    def decode(self,idx):
        q=[]
        for _ in range(4):idx,v=divmod(int(idx),self.n);q.append(self.coords[v])
        assert idx==0;return tuple(q)
    def encvec(self,z):return sum(self.enc(x)*self.n**i for i,x in enumerate(z))
    def reduce(self,z):
        w=tuple(self.coords[self.enc(x)] for x in z)
        k=tuple(div(sub(x,y),self.beta) for x,y in zip(w,z))
        du=add(mul(self.beta,(q8(flatten(k)),0)),div(hpair(k,z),TB))
        c,d=self.beta
        ell=lambda u:c*u[0]+(c+d)*u[1]
        assert ell(du)==q8(flatten(w))-q8(flatten(z))
        return self.encvec(w),self.tau(du)%self.g
    def refl_tables(self):
        n,g=self.n,self.g
        # A generator changes coordinate b -> -zeta*b + c + zeta*a,
        # where a,c are its left and right neighbors (zero at boundaries).
        nxt=self.add[self.add[self.zmul[:,None,None],self.nzm[None,:,None]],np.arange(n)[None,None,:]]
        sh=np.zeros((n,n,n),np.int16)
        if g>1:
            for i,a in enumerate(self.coords):
                for j,b in enumerate(self.coords):
                    for l,c in enumerate(self.coords):
                        braw=add(add(mul((0,-1),b),c),mul(Z,a))
                        bb=self.coords[nxt[i,j,l]];k=div(sub(bb,braw),self.beta)
                        # h(k,zraw)/conj(theta) for one nonzero coordinate k.
                        lam=sub(sub(mul(THETA,braw),c),mul(Z,a))
                        du=add(mul(self.beta,(norm(k),0)),mul(cj(k),lam))
                        sh[i,j,l]=self.tau(du)%g
        # Root functional tables split into two halves.
        n2=n*n;L=np.empty((40,n2),np.int32);R=L.copy()
        for j,coeff in enumerate(ROOT_COEFFS):
            tab=[np.array([self.enc(mul(co,x)) for x in self.coords],np.int32) for co in coeff]
            L[j]=self.add[tab[0][:,None],tab[1][None,:]].T.ravel()
            neg=np.array([self.enc(mul((-1,0),x)) for x in self.coords],np.int32)
            R[j]=neg[self.add[tab[2][:,None],tab[3][None,:]]].T.ravel()
        return nxt,sh,L,R

@njit
def gcdj(a,b):
    while b:a,b=b,a%b
    return a

@njit
def orbit_census(n,g,nxt,sh,L,R):
    n2=n*n;n3=n2*n;n4=n2*n2
    labels=np.full(n4,-1,np.int32);potential=np.zeros(n4,np.int16)
    queue=np.empty(155520,np.int64)
    reps=[];sizes=[];ds=[];bad=0;bad_orbits=0
    for seed in range(n4):
        if labels[seed]!=-1:continue
        good=True
        for i in range(40):
            if L[i,seed%n2]==R[i,seed//n2]:good=False;break
        oid=len(reps) if good else -2
        labels[seed]=oid;queue[0]=seed;head=0;tail=1;d=g
        while head<tail:
            x=queue[head];head+=1
            a=x%n;b=x//n%n;c=x//n2%n;e=x//n3
            neighs=((0,a,b,1),(a,b,c,n),(b,c,e,n2),(c,e,0,n3))
            for left,mid,right,pow_ in neighs:
                y=x+(int(nxt[left,mid,right])-mid)*pow_
                if good:pj=(int(potential[x])+int(sh[left,mid,right]))%g
                else:pj=0
                if labels[y]==-1:
                    assert tail<155520
                    labels[y]=oid;potential[y]=pj;queue[tail]=y;tail+=1
                else:
                    assert labels[y]==oid
                    if good:d=gcdj(d,(pj-int(potential[y]))%g)
        assert 155520%tail==0
        if good:reps.append(seed);sizes.append(tail);ds.append(d)
        else:bad+=tail;bad_orbits+=1
    assert bad+sum(sizes)==n4
    return labels,potential,np.array(reps),np.array(sizes),np.array(ds),bad,bad_orbits


def census(beta):
    ring=Ring(beta);n,g=ring.n,ring.g
    nxt,sh,L,R=ring.refl_tables()
    ids,pot,reps,sizes,ds,bad,bad_orbits=orbit_census(n,g,nxt,sh,L,R)
    reps=[int(x) for x in reps];ds=[int(x) for x in ds]
    zv=[ring.decode(x) for x in reps];q=[q8(flatten(z)) for z in zv]
    print('beta',beta,'Norm',n,'g',g,'rootfree',sum(int(x) for x in sizes),'bad',int(bad),'cap orbits',len(reps),'sizes',[(s,int((sizes==s).sum())) for s in sorted(set(sizes))],flush=True)
    # For beta fixed by conjugation up to a unit, choose antiunitary
    # e -> alpha e, f -> alpha delta f, z_i -> zeta^i conj(z_i).
    fixed=any(mul(u,cj(beta))==beta for u in UNITS)
    period=2*g if fixed and g%2==0 else g
    oriented=[0]*period;achiral=[0]*period
    if fixed:
        alpha=div(beta,mul(DELTA,cj(beta)));assert alpha in UNITS
        h=ring.tau(mul(alpha,cj((ring.r,ring.s))))
        J=[];shift=[]
        for z in zv:
            raw=tuple(mul(UNITS[i],cj(x)) for i,x in enumerate(z))
            assert q8(flatten(raw))==q8(flatten(z))
            y,t=ring.reduce(raw);j=int(ids[y]);assert j>=0
            J.append(j);shift.append((t-int(pot[y]))%g)
        assert all(J[J[i]]==i and ds[J[i]]==ds[i] for i in range(len(J)))
    for i in range(len(reps)):
        for j in range(i,len(reps)):
            d=gcd(ds[i],ds[j]);Q=q[i]+q[j];r=(-Q)%g
            for lv in range(r,period,g):
                oriented[lv]+=d
                if fixed and (min(J[i],J[j]),max(J[i],J[j]))==(i,j):
                    t=(lv+Q)//g;v=h*t+shift[i]+shift[j];e=gcd(2,d)
                    if v%e==0:achiral[lv]+=e
    if fixed:
        assert all((o+a)%2==0 for o,a in zip(oriented,achiral))
        unoriented=[(o+a)//2 for o,a in zip(oriented,achiral)]
    else:unoriented=oriented[:]
    print('period',period,'oriented',oriented,'achiral',achiral if fixed else 'not self-conjugate','unoriented',unoriented,flush=True)
    return {'beta':beta,'norm':n,'g':g,'period':period,'rootfree':int(sum(sizes)),'cap_orbits':len(reps),'oriented':oriented,'achiral':achiral if fixed else None,'unoriented':unoriented}

if __name__=='__main__':
    import json
    mm=[int(x) for x in sys.argv[1:]] or list(range(3,9))
    result=[]
    for m in mm:
        for j in range(m//2+1):result.append(census((m-j,j)))
    print('JSON',json.dumps(result,sort_keys=True),flush=True)
