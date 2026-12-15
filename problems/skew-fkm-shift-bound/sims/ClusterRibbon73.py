"""Exact short-cluster matching/debt and formal cut certificate diagnostics.
Finite tests complement, not replace, the proof. Standard library only.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
from itertools import accumulate
from collections import defaultdict
from functools import lru_cache

C=(0,F(1,2),F(3,8),F(5,16),F(9,32),F(1,4))
SHORT={(1,1):F(9,10),(1,2):F(9,10),(1,3):F(9,10),(1,4):F(9,10),
       (2,1):F(5,8),(2,2):F(11,20),(2,3):F(13,25),
       (3,1):F(23,50),(3,2):F(7,20),(4,1):F(1,4)}
@lru_cache(None)
def lam(u,v):return F(comb(u+v-1,u)*u**u*v**v,(u+v)**(u+v))
def central(u,v):return F(v,u+v)*F(comb(2*u,u)*comb(2*v,v),comb(2*(u+v),u+v))
def rise(s,k):return prod(range(s+1,s+k+1))
def S(r):return (3**r-(-1)**r)//2
def intervals(mask,m):
    p=[0]+[j for j in range(1,m) if mask>>(j-1)&1]+[m]
    return list(zip(p,p[1:]))
def subsets(D):
    C=D
    while True:
        yield C
        if not C:return
        C=(C-1)&D
def cube_masks(C,sel):
    for bits in range(1<<len(sel)):
        yield C|sum(b for i,b in enumerate(sel) if bits>>i&1),(-1)**(len(sel)-bits.bit_count())
def adddiff(cubes,C,D,v):
    for b in sorted(1<<i for i in range(D.bit_length()) if (D^C)>>i&1):
        cubes[C,(b,)]+=v;C|=b
    assert C==D
def endpoints(C,m,B):
    def multiply(p,a,b):
        z=[F(0)]*(len(p)+1)
        for i,v in enumerate(p):z[i]+=a*v;z[i+1]+=b*v
        return z
    r=C.bit_count();p=[F(0)]*r+[F(1)]
    for i,j in intervals(C,m):
        for h in range(1,j-i):p=multiply(p,h,-1-F(h,B))
    d=[F(0)]*m
    if r%2:
        d=[F(0)]*r+[F(2**r)]
        for h in range(1,m):
            if not C>>(h-1)&1:d=multiply(d,h,1-F(h,B))
    return p,d

def params(a,short):
    m=len(a);assert m>=4 and 0 not in short and m-1 not in short
    assert min(a)>=0;loc={};pos={};group=0;last=None;p=0;h=0;i=0
    while i<m:
        if i not in short:
            if last is None or max(last,a[i])>=2*min(last,a[i]):group+=1;p=0
            last=a[i];p+=1;pos[i]=(group,p);h=max(h,p);i+=1
        else:
            j=i
            while j<m and j in short:j+=1
            assert j-i<=4 and (j-i<=2 or min(a[i:j])>=1)
            for k in range(i,j):loc[k]=(k-i+1,j-i)
            i=j
    H=max(8,h);s=max([a[i] for i in short]+[0]);L=max(720*H*H,67500*(s+1),100*m)
    assert all(a[i]>=L for i in pos)
    B=((m+4)//5)*L;alpha=1+F(1,20*H*H);beta=F(270*(s+1),L)
    assert alpha<=F(401,400) and beta<=F(1,250) and B<=sum(a)
    def reserve(i,j):
        if any(k not in short for k in range(i,j)):
            return C[min(j-i,5)]-(F(pos[i][1],20*H*H) if j==i+1 else 0)
        p,n=loc[i]
        if n==1:return F(1,2)
        if n==2:return F(1,2) if j-i==2 else (F(3,4) if p==1 else F(1,4))
        return SHORT[p,j-i]
    def regular(i,j):return any(k not in short for k in range(i,j))
    def compressed(i,j,k,l):
        u=j-i;v=l-k
        if u==v==1 and pos[i][0]!=pos[k][0]:return F(79,320)
        return alpha*lam(u,v)
    return L,B,H,alpha,beta,reserve,regular,compressed

def matching(edges):
    p=z=F(1)
    for e in edges:p,z=z,z-e*p
    return z

def scalars():
    n=0
    for (i,u),c in SHORT.items():
        for v in range(1,6-i-u):
            assert F(401,400)*central(u,v)<=c*(1-SHORT[i+u,v]);n+=1
    assert F(401,400)*F(983,1000)<F(79,80)
    assert F(2,9)*F(101,100)**3<F(79,320)
    assert F(401,400)*F(1,2)<F(9,16)
    assert 4*F(48,250)<F(4,5) and 1-40*F(1,250)>F(1,2)
    for b in range(1,5):assert b**b<=3**b*factorial(b)
    print('PASS short reserve table',n,'edges and mixed debt constants',flush=True)

def label(D,a,par,w):
    L,B,H,alpha,beta,reserve,regular,compressed=par
    m=len(a);r=D.bit_count();ell=r+1;groups=intervals(D,m);sizes=[j-i for i,j in groups]
    cuts=[1<<(j-1) for i,j in groups[:-1]];om={}
    for i in range(ell):
        for j in range(i+1,ell+1):
            pref=list(accumulate(sizes[i:j]));k=pref[-1];s=sum(a[groups[i][0]:groups[j-1][1]])
            om[i,j]=F(factorial(k-1)*L**k,rise(s,k)*prod(pref[:-1]))*prod(1+F(p,B) for p in pref[:-1])
    om0=om[0,ell];omf=prod(om[i,i+1] for i in range(ell))
    assert om0==w[0]*prod(j for j in range(1,m) if not D>>(j-1)&1)*prod(1+F(j,B) for j in range(1,m) if D>>(j-1)&1)
    for i in range(ell):
        for k in range(i+1,ell):
            for j in range(k+1,ell+1):
                x,y,z=groups[i][0],groups[k][0],groups[j-1][1]
                l=om[i,j]/(om[i,k]*om[k,j]);assert l<=1
                t1,t2=regular(x,y),regular(y,z)
                if t1 and t2:assert l<=alpha*lam(y-x,z-y)
                if t1!=t2:assert l<=beta**(z-y if t1 else y-x)
    reg=[i for i,g in enumerate(groups) if regular(*g)];R=len(reg)
    K=sum(sizes[i] for i in range(ell) if i not in reg)
    Z=matching([om[i,i+2]/(om[i,i+1]*om[i+1,i+2]) for i in range(ell-1)]) if r>1 else F(1)
    rho=om0/omf
    if K:
        ZU=matching([compressed(*groups[i],*groups[j]) for i,j in zip(reg,reg[1:])]);rhoU=F(1);u=sizes[reg[0]]
        for i in reg[1:]:rhoU*=alpha*lam(u,sizes[i]);u+=sizes[i]
        assert R>=2 and ZU>0 and Z>=ZU/16**K and rho<=beta**K*rhoU
        assert rhoU*S(R-1)<(F(4,5) if R>=3 else F(2))*ZU
    assert rho*S(r)<F(4,5)*Z
    cubes=defaultdict(F);single=defaultdict(F)
    for sub in range(1,1<<r):
        atoms=intervals(sub,ell);Cmask=sum(cuts[j] for j in range(r) if sub>>j&1)
        sel=tuple(cuts[j-2] for i,j in atoms if (j-i)%2==0)
        v=prod(om[i,j] for i,j in atoms);z0=z1=F(1)
        for (i,j),(i2,j2) in zip(atoms,atoms[1:]):
            assert j==i2;e=F(0)
            if (j-i)%2 and j2-i2==1:e=om[i,j2]/(om[i,j]*om[j,j2])
            cu=reserve(groups[i][0],groups[j-1][1]);cv=reserve(groups[j][0],groups[j2-1][1])
            assert e<=cu*(1-cv)
            z0,z1=z1,z1-e*z0;assert z1>=cv*z0>0
        v*=z1
        if ell%2==0 and atoms==[(0,ell-1),(ell-1,ell)]:v+=om0
        (cubes if sel else single)[(Cmask,sel) if sel else Cmask]+=v
    for Cmask in subsets(D):
        if Cmask.bit_count()%2:
            d=w[0]*2**Cmask.bit_count()*prod(j for j in range(1,m) if not D>>(j-1)&1)*prod(1-F(j,B) for j in range(1,m) if (D^Cmask)>>(j-1)&1)
            assert d<=om0*2**Cmask.bit_count();adddiff(cubes,Cmask,D,d);single[D]-=d
    assert single[D]>omf*F(1,5*4**r)
    share=single[D]/(2**r-1);single[D]=F(0)
    for Cmask in subsets(D):
        if Cmask:single[Cmask]+=share;adddiff(cubes,Cmask,D,share)
    return cubes,single

def certificate(a,short):
    m=len(a);q=m-1;par=params(a,short);L,B=par[:2]
    eps=F(1,8*8**q);gamma=eps/2**(q+2)
    w={mask:F(L**m,prod(rise(sum(a[i:j]),j-i) for i,j in intervals(mask,m))) for mask in range(1<<q)}
    cubes=[defaultdict(F) for _ in range(m)];res=[defaultdict(F) for _ in range(m)]
    for D in range(1,1<<q):
        r=D.bit_count();cc,ss=label(D,a,par,w)
        for k,v in cc.items():cubes[r][k]+=v
        for k,v in ss.items():res[r][k]+=v
    K=0
    for r in range(1,m):
        v={Cmask:w[Cmask]*endpoints(Cmask,m,B)[0][r]-w[0]*endpoints(Cmask,m,B)[1][r] for Cmask in range(1,1<<q) if Cmask.bit_count()<=r}
        for (Cmask,sel),z in cubes[r].items():
            assert z>=0 and Cmask and sel and (Cmask|sum(sel)).bit_count()<=r
            blocks=[((1<<(j-i-1))-1)<<i for i,j in intervals(Cmask,m)]
            ids=[next(i for i,b in enumerate(blocks) if d&~b==0) for d in sel];assert len(set(ids))==len(ids)
            for D,s in cube_masks(Cmask,sel):v[D]-=s*z
        assert v==res[r]
        for Cmask,z in v.items():
            assert z>eps*w[Cmask]
            cost=gamma*w[Cmask]*sum(comb(q-s,r-s)*F(B-1,B)**(r-s) for s in range(Cmask.bit_count(),r+1))
            res[r][Cmask]-=cost;assert res[r][Cmask]>0
        K+=len(cubes[r])+len(v)
    assert K<=16*m*8**q and K*(2*B)**q<gamma*max(2,(m+4)//5)**L
    print('PASS exact formal certificate',a,'records',K,flush=True)

def literal(a):
    m=len(a)
    for t in (1,2,3,4):
        v=[1]*t
        for i,k in enumerate(a):
            for _ in range(k):v=list(accumulate(v))
            if i+1<m:v=list(reversed(list(accumulate(reversed(v)))))
        total=sum((-1)**(m-1-mask.bit_count())*prod(comb(t+sum(a[i:j]),sum(a[i:j])+j-i) for i,j in intervals(mask,m)) for mask in range(1<<(m-1)))
        assert sum(v)==total

def main():
    scalars();L=135000
    for a in ([L,0,0,L],[L,1,1,1,L],[L,1,1,1,1,L],[L,0,1,4*L,1,1,1,L],
              [L,L,0,0,2*L,1,1,L],[L,3*L,1,1,1,1,L,0,0,L]):
        short={i for i,x in enumerate(a) if x<L};certificate(a,short)
        literal([x if x<L else 1+x//L for x in a])
    print('PASS all cluster diagnostics',flush=True)
if __name__=='__main__':main()
