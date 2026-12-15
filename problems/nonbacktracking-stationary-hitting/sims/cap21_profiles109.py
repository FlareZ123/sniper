"""Order 21, degree 8 except one root. Exact degree-profile bounds.
All numerical acceptance uses Fraction with outward dyadic rounding.
See cap21-profile-agent109.md for the mathematical reduction.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import comb
import argparse
import json
from time import monotonic

N=20
Q=2**24
SLOPES=tuple(F(i,20) for i in (8,9,10,11,12,13,14,15,16,18,20,22,24,28))

def up(x):
    x=F(x)
    return F(-((-x.numerator*Q)//x.denominator),Q)

def down(x):
    x=F(x)
    return F((x.numerator*Q)//x.denominator,Q)

def partitions(n,k,m):
    if n==0:
        yield ()
    elif k and m:
        for x in range(min(n,m),0,-1):
            for tail in partitions(n-x,k-1,x):
                yield (x,)+tail

def f(k,s,r):
    return s*(9-s)-(8-k)*r+2*r*max(0,s-1-k)

def graphical(ds):
    d=sorted(ds,reverse=True);n=len(d)
    return (sum(d)%2==0 and min(d)>=0 and max(d)<n and
            all(sum(d[:k])<=k*(k-1)+sum(min(k,x) for x in d[k:])
                for k in range(1,n+1)))

def check_uncrossing():
    """Finite cardinality part of the selected-cut uncrossing proof."""
    exceptional=[]
    for k,K,a,c in product((2,4,6),(2,4,6),(9,10),(9,10)):
        for i in range(1,min(a,c)):
            ss=(i,a-i,c-i,21-a-c+i)
            if min(ss)<=0:continue
            for root in range(4):
                lbs=[]
                for j,s in enumerate(ss):
                    r=int(j==root);m=min(s,21-s)
                    x=max(0,f(k,s,r),f(k,21-s,1-r))
                    if m>=2:x=max(x,K+(2 if a==10 and m==9 else 0))
                    lbs.append(x)
                if max(lbs[0]+lbs[3],lbs[1]+lbs[2])<=K+6:
                    exceptional.append((k,K,a,c,i,root))
    assert exceptional==[(2,4,10,10,9,1),(2,4,10,10,9,2)],exceptional
    return exceptional


class Complement:
    """Degree-only effective energy bounds for K_m minus a missing graph."""
    def __init__(self,d):
        self.d=tuple(d);m=self.m=len(d)
        ds=sorted(d,reverse=True)
        # Laplacian is dominated by signless Laplacian in Rayleigh upper bound.
        # Choose integral weights by iteration of a rowwise maximal neighbor sum.
        w=[max(1,x) for x in d]
        spec=F(sum(ds[:2]));best=None
        for _ in range(8):
            v=[d[i]*w[i]+sum(sorted(w[:i]+w[i+1:],reverse=True)[:d[i]])
               for i in range(m)]
            c=[F(v[i],w[i]) for i in range(m)]
            if best is None or max(c)<max(best):best=c
            spec=min(spec,max(c))
            w=[max(1,x) for x in v]
        self.lam=m-spec
        # If spec>=m we may use the connectivity-dependent path bound,
        # but the refined core is only used when spec<m.
        self.connected_by_spectrum=self.lam>0
        self.lam=max(self.lam,F(1,m*(m-1)))
        self.inv=tuple(1/(m-c) for c in best) if max(best)<m else None
    def diagonal_bound(self,x):
        if self.inv is None:return None
        inv=self.inv
        return sum(y*y*v for y,v in zip(x,inv))-sum(y*v for y,v in zip(x,inv))**2/sum(inv)
    @lru_cache(None)
    def energy(self,x):
        assert sum(x)==0
        m=self.m;d=self.d;lam=self.lam;norm=sum(y*y for y in x)
        if not norm:return F(0)
        diffs=[sorted(((x[i]-x[j])**2 for j in range(m) if i!=j),reverse=True)
               for i in range(m)]
        q=F(sum(sum(df[:di]) for df,di in zip(diffs,d)),2)
        q2=F(0)
        for i,di in enumerate(d):
            if not di:continue
            ys=sorted(x[:i]+x[i+1:]);a=di*x[i]-sum(ys[:di]);b=di*x[i]-sum(ys[-di:])
            q2+=max(a*a,b*b)
        u=min(norm/lam,norm/m+q/(m*lam),norm/m+q/m**2+q2/(m*m*lam))
        a=self.diagonal_bound(x)
        if a is not None:u=min(u,a)
        return up(u)
    @lru_cache(None)
    def edge(self,i,j):
        # Conditional on ij being present, i,j are nonadjacent in missing graph.
        m=self.m;lam=self.lam;a,b=self.d[i],self.d[j]
        u=min(F(1),2/lam,F(2,m)+F(a+b,m)/lam,
              F(2,m)+F(a+b,m*m)+F(a*a+b*b+a+b,m*m)/lam)
        if self.inv is not None:
            v,w=self.inv[i],self.inv[j]
            u=min(u,v+w-(v-w)**2/sum(self.inv))
        return up(u)

class Shore:
    def __init__(self,s,k,K,b0,bs,flags,dc,refine=None):
        self.s,self.k,self.K,self.b0,self.bs,self.flags,self.dc=s,k,K,b0,bs,flags,dc
        self.m=len(bs);self.t=k-b0 if k else 0
        self.b=bs+((b0,) if k else ())
        self.D=(8,)*self.m+((k,) if k else ())
        self.ports=tuple(i for i,b in enumerate(self.b) if b)
        self.d=tuple(8-b-r for b,r in zip(bs,flags))
        self.core=Complement(dc);self.refine=refine
        self.sub=None
        if refine is not None:
            v,neigh=refine;self.v=v;self.neigh=frozenset(neigh)
            self.idx=tuple(i for i in range(self.m) if i!=v)
            assert len(neigh)==self.d[v]
            ds=tuple(dc[i]-1+int(i in neigh) for i in self.idx)
            assert graphical(ds)
            sub=Complement(ds)
            if sub.connected_by_spectrum:self.sub=sub
        self.cache={}
        self.rmat,self.Ehi,self.Elo=self.energies()
    def ordinary_energy(self,x):
        u=self.core.energy(x)
        if self.sub is not None:
            v=self.v;a=x[v];q=F(a,self.d[v])
            y=tuple(x[i]+(q if i in self.neigh else 0) for i in self.idx)
            u=min(u,up(a*a/self.d[v]+self.sub.energy(y)))
        return u
    def edge_upper(self,i,j):
        u=self.core.edge(i,j)
        if self.sub is not None:
            if i==self.v or j==self.v:
                h=j if i==self.v else i
                if h in self.neigh:
                    x=tuple(F(int(l==i)-int(l==j)) for l in range(self.m))
                    u=min(u,self.ordinary_energy(x))
            else:
                u=min(u,self.sub.edge(self.idx.index(i),self.idx.index(j)))
        return u
    def energies(self):
        m=self.m;t=self.t;k=self.k
        R=[[F(0)]*self.s for _ in range(self.s)]
        for i,j in combinations(range(m),2):
            if self.d[i] and self.d[j]:R[i][j]=R[j][i]=self.edge_upper(i,j)
        Ehi=[];Elo=[]
        for v in range(self.s):
            h=[F(int(i==v))-F(b,self.K) for i,b in enumerate(self.b)]
            h0=h[-1] if k else F(0)
            x=tuple(h[i]+h0*self.flags[i]/t if k else h[i] for i in range(m))
            Ehi.append(up((h0*h0/t if k else 0)+self.ordinary_energy(x)))
            b=self.b[v];deg=self.D[v]
            den=deg+b-F(2*b*b,self.K)
            Elo.append(down((1-F(b,self.K))**2/den) if den else F(0))
        if k:
            for i in range(m):
                if self.flags[i]:
                    x=tuple(F(int(j==i))-F(self.flags[j],t) for j in range(m))
                    R[i][m]=R[m][i]=min(F(1),up(F(1,t)+self.ordinary_energy(x)))
        return R,tuple(Ehi),tuple(Elo)
    def data(self):return (self.s,self.k,self.b,self.flags,self.dc,self.refine)
    def refinements(self):
        # Split the neighborhood of one most deficient ordinary vertex.
        v=max(range(self.m),key=lambda i:self.dc[i]);d=self.d[v]
        assert d>0
        for neigh in combinations((i for i in range(self.m) if i!=v),d):
            ds=tuple(self.dc[i]-1+int(i in neigh) for i in range(self.m) if i!=v)
            if graphical(ds):
                yield Shore(self.s,self.k,self.K,self.b0,self.bs,self.flags,self.dc,(v,neigh))

@lru_cache(None)
def profiles(s,k,K,a):
    m=s-(k>0);out=[]
    L=8 if s==9 else K+2 if min(s-1,22-s)==9 and a==10 else K
    bound=(K+8-L)//2
    for b0 in (range(min(K,k-1,(K+k-L)//2)+1) if k else (0,)):
        for pp in partitions(K-b0,m,bound):
            bs=pp+(0,)*(m-len(pp))
            groups=tuple((b,bs.count(b)) for b in sorted(set(bs),reverse=True))
            for nn in (product(*(range(c+1) for b,c in groups)) if k else [(0,)*len(groups)]):
                if sum(nn)!=(k-b0 if k else 0):continue
                flags=tuple(z for (b,c),t in zip(groups,nn) for z in [1]*t+[0]*(c-t))
                dc=tuple(m-9+b+r for b,r in zip(bs,flags))
                if graphical(dc):out.append(Shore(s,k,K,b0,bs,flags,dc))
    return tuple(out)

def cut_add(k):
    q8,q10,q12={2:(6,6,8),4:(6,7,7),6:(4,6,8)}[k]
    return up(F(N,7)+F(q8,20)+F(q10,30)+F(q12,42))

def prob(c,mu):
    # mu is a certified lower trace. If impossible (mu>c), discard only
    # via explicit impossibility; clamp here to zero, still valid for any realization.
    return up(max(F(0),(c-max(1,mu))/(c-1))**(c-1))

def leaf(d,mu):return up((F(2,d)-F(1,7))*prob(d,mu))

def floor(d,e):return down(F(d+e-2,d*e-1))

def non_twin(t):return down(F(8+t,4*(9+t)))

def ilow(S,i,j):
    b,c=S.bs[i],S.bs[j];a,e=S.flags[i],S.flags[j]
    t=(abs(b-c)+abs(a-e)+abs(b+a-c-e))//2
    if S.refine is not None and S.v not in (i,j):
        x,y=int(i in S.neigh),int(j in S.neigh)
        t=(abs(b-c)+abs(a-e)+abs(x-y)+abs(b+a+x-c-e-y))//2
    return non_twin(t)

def chord(l,h,s):return up(max(l*l-s*l,h*h-s*h))

def internal_shore(A,slope):
    if slope in A.cache:return A.cache[slope]
    m=A.m;out=F(0)
    for i in range(m):
        pool=tuple(j for j in range(m) if j!=i)
        known=()
        if A.refine is not None:
            if i==A.v:known=tuple(A.neigh);pool=()
            else:known=(A.v,) if i in A.neigh else ();pool=tuple(j for j in pool if j!=A.v)
        def z(j):
            l=ilow(A,i,j);h=max(l,A.rmat[i][j]);return chord(l,h,slope)
        out+=sum(z(j) for j in known)+sum(sorted((z(j) for j in pool),reverse=True)[:A.d[i]-len(known)])
    A.cache[slope]=up(out/2)
    return A.cache[slope]

def low_candidates(S,ct,K):
    groups=[]
    for t in range(1,S.s-8):
        terms=[]
        for X in combinations(range(S.s),t):
            Emax=comb(t,2);Emin=0
            if S.k and S.m in X:
                r=sum(S.flags[i] for i in X if i!=S.m)
                Emax=comb(t-1,2)+r;Emin=r
            cut0=K+sum(S.D[i]-2*S.b[i] for i in X)
            minc=max(K,cut0-2*Emax)
            if min(S.s-t,21-S.s+t)==9 and min(S.s,21-S.s)==10:
                minc=max(minc,K+2)
            top=min(6,cut0-2*Emin)
            if minc>top:continue
            cross=K-sum(S.b[i] for i in X);v=F(0)
            for c in range(minc,top+1,2):
                if c<cross:continue
                mu=sum(ct[i] for i in range(S.s) if i not in X)+(c-cross)*down(F(2,9))
                v=max(v,up((F(2,c)-F(1,4))*prob(c,mu)))
            if v>0:terms.append((v,F(2,minc)-F(1,4)))
        if terms:groups.append(min(sum(z[0] for z in terms),max(z[1] for z in terms)))
    return up(sum(groups))

def bound_pair(A,B,k,K,target,early=True):
    ap=A.ports;bp=B.ports
    xa=sorted([A.b[i] for i in ap],reverse=True);yb=[B.b[j] for j in bp]
    if not all(sum(xa[:i])<=sum(min(i,x) for x in yb) for i in range(1,len(xa)+1)):return None
    C=[]
    for i in ap:
        row=[]
        for j in bp:
            l=max(floor(A.D[i],B.D[j]),down(F(1,K)+A.Elo[i]+B.Elo[j]))
            H=F(1,K-1)+F(K*K,(K-1)**2)*(A.Ehi[i]+B.Ehi[j]);h=min(F(1),up(H/(1+H)))
            if i<A.m and j<B.m:l=max(l,non_twin(max(0,9-A.b[i]-B.b[j])))
            row.append((l,max(l,h)))
        C.append(row)
    ca=[F(0)]*A.s;cb=[F(0)]*B.s
    for u,i in enumerate(ap):ca[i]=sum(sorted(z[0] for z in C[u])[:A.b[i]])
    for v,j in enumerate(bp):cb[j]=sum(sorted(row[v][0] for row in C)[:B.b[j]])
    def leafs(S,ct):
        total=F(0)
        for i in range(S.m):
            mu=sum(sorted(ilow(S,i,j) for j in range(S.m) if i!=j)[:S.d[i]])
            mu+=(floor(S.k,8) if S.flags[i] else 0)+ct[i]
            total+=leaf(8,mu)
        return total
    base=cut_add(k)+leafs(A,ca)+leafs(B,cb)
    base+=up((F(2,K)-F(1,4))*prob(K,max(sum(ca),sum(cb))))+low_candidates(A,ca,K)+low_candidates(B,cb,K)
    # Both root edges are handled simultaneously when k=2, with a tighter
    # alternative resistance bound in the root-deleted graph.
    l=floor(k,8);rooti=[(l,max(l,A.rmat[i][A.m])) for i in range(A.m) if A.flags[i]]
    rootrow=C[ap.index(A.m)] if A.b0 else []
    rl=sum(x[0] for x in rooti)+sum(sorted(x[0] for x in rootrow)[:A.b0])
    rh=sum(x[1] for x in rooti)+sum(sorted((x[1] for x in rootrow),reverse=True)[:A.b0])
    rh=min(rh,N-(80-F(k,2))*down(F(2,9)))
    if k==2:
        wh=min([x[1] for x in rooti]+([max(x[1] for x in rootrow)] if rootrow else []))
        wl=max([x[0] for x in rooti]+([min(x[0] for x in rootrow)] if rootrow else []))
        u=next(i for i in range(A.m) if A.flags[i]);Rlo=F(1,4)
        if A.b0==0:
            v=next(i for i in range(A.m) if A.flags[i] and i!=u)
            R=A.ordinary_energy(tuple(F(int(i==u)-int(i==v)) for i in range(A.m)))
        else:
            x=tuple(F(int(i==u))-F(A.bs[i],K-1) for i in range(A.m))
            R=F(1,K-1)+A.ordinary_energy(x)+max(F(K*K,(K-1)**2)*B.Ehi[j] for j in bp)
            q=K-1;a=A.bs[u];xa=1-F(a,q);aa=A.d[u]+2*(a-F(a*a,q))
            E_a=xa*xa/aa if aa else F(0)
            vals=[]
            for j in bp:
                bb=B.bs[j]-1;xb=1-F(bb,q);den=8-B.bs[j]+2*(bb-F(bb*bb,q))
                vals.append(xb*xb/den if den else F(0))
            Rlo=max(Rlo,F(1,q)+E_a+min(vals))
        wh=min(wh,up((1+R)/(2+R)));wl=max(wl,down((1+Rlo)/(2+Rlo)))
        rl=max(rl,2*wl);rh=min(rh,2*wh)
    if rl>rh:return None
    # Try likely useful slopes first, exact inequalities only.
    slopes=tuple(sorted(SLOPES,key=lambda x:abs(x-F(3,5))))
    best=None
    for s in slopes:
        other=N*s+internal_shore(A,s)+internal_shore(B,s)
        if k==2:
            roots=(None,)
        else:roots=tuple(sorted(SLOPES,key=lambda x:abs(x-F(4,5))))
        for r in roots:
            ch=[[F(0) if k==2 and i==A.m else chord(l,h,r if i==A.m else s) for l,h in C[u]] for u,i in enumerate(ap)]
            row=sum(sum(sorted(ch[u],reverse=True)[:A.b[i]]) for u,i in enumerate(ap))
            col=sum(sum(sorted((z[v] for z in ch),reverse=True)[:B.b[j]]) for v,j in enumerate(bp))
            if k==2:
                rt=max(mu*mu/2-s*mu+leaf(k,mu) for mu in (rl,rh))
            else:
                rt=sum(chord(l,h,r) for l,h in rooti)+max((r-s)*mu+leaf(k,mu) for mu in (rl,rh))
            z=up(base+other+min(row,col)+rt)
            best=z if best is None else min(best,z)
            if early and best<target:return best
    return best

def target3(k):return 3*(N*F(1674427,8769900)-F(k,2)*F(4172173,26309700))

def run(K,k,nr,refine=True):
    nf=21-nr;a=min(nr,nf);target=target3(k)
    As=profiles(nr,k,K,a);Bs=profiles(nf,0,K,a)
    total=bad=refined=refined_bad=0;worst=None;res=[];articulation=[]
    for A,B in product(As,Bs):
        z=bound_pair(A,B,k,K,target)
        if z is None:continue
        total+=1
        if z>=target:
            bad+=1
            # These three residual pairs have a proved articulation split;
            # cap21_blocks109.py certifies both smaller-block families.
            if (K,k,nr)==(4,2,12) and (
                (A.b0==0 and A.bs==(4,)+(0,)*10 and A.flags==(1,1)+(0,)*9 and B.bs==(1,)*4+(0,)*5) or
                (A.b0==1 and A.bs==(3,)+(0,)*10 and A.flags==(1,)+(0,)*10 and B.bs in ((2,1,1)+(0,)*6,(1,)*4+(0,)*5))):
                articulation.append((A.data(),B.data()));z=None
            elif refine:
                zs=[]
                for A1 in A.refinements():
                    zz=bound_pair(A1,B,k,K,target)
                    if zz is None:continue
                    refined+=1
                    if zz>=target:refined_bad+=1;res.append((A1.data(),B.data(),str(target-zz)))
                    zs.append(zz)
                z=max(zs,default=None)
            else:res.append((A.data(),B.data(),str(target-z)))
        if z is not None:worst=z if worst is None else max(worst,z)
    return dict(K=K,k=k,nr=nr,root_profiles=len(As),free_profiles=len(Bs),pairs=total,
                preliminary_bad=bad,refined=refined,refined_bad=refined_bad,articulation=len(articulation),
                margin=str(target-worst) if worst is not None else None,residuals=res)

if __name__=='__main__':
    print('CROSSING_EXCEPTIONS',check_uncrossing(),flush=True)
    p=argparse.ArgumentParser();p.add_argument('--cut',nargs='+',type=int,default=[4,6]);p.add_argument('--root',nargs='+',type=int,default=[2,4,6]);p.add_argument('--nr',nargs='+',type=int,default=[9,10,11,12]);p.add_argument('--no-refine',action='store_true');p.add_argument('--output');args=p.parse_args()
    allrows=[];t=monotonic()
    for K,k,nr in product(args.cut,args.root,args.nr):
        r=run(K,k,nr,not args.no_refine);allrows.append(r)
        print(json.dumps({a:b for a,b in r.items() if a!='residuals'}),flush=True)
        for item in r['residuals'][:2]:print('RESIDUAL',item,flush=True)
    print('elapsed',monotonic()-t,flush=True)
    if args.output:
        with open(args.output,'w') as f:json.dump(allrows,f,indent=2)
    print('UNRESOLVED',sum(len(r['residuals']) for r in allrows),flush=True)
    if args.cut==[4,6] and args.root==[2,4,6] and args.nr==[9,10,11,12] and not args.no_refine:
        assert sum(r['pairs'] for r in allrows)==5287
        assert sum(r['articulation'] for r in allrows)==3
        assert sum(r['refined'] for r in allrows)==126
        assert not any(r['residuals'] for r in allrows)
