"""Exact local-incidence certificate replay for odd strict-cut profiles.
No optimizer needed for certificate verification. Full profile coverage also
invokes the earlier exact assignment-dual checker (NumPy/SciPy).
"""
from itertools import product,combinations
from functools import lru_cache
from math import comb,lcm,prod
from fractions import Fraction
import json,sys,gzip,base64
from pathlib import Path

def C(n,r):return comb(n,r) if 0<=r<=n else 0

def sizes(h,a,b,s,t,z,q):
    K=(h+1)//2;J=h//2
    return (a-z,z,s,K-a-s,b,q,t-q,J-b-t)

@lru_cache(None)
def vectors(ns):return tuple((v,sum(v)) for v in product(*(range(n+1) for n in ns)))

@lru_cache(None)
def edgeA(v,own=False):
    u,z,s,w=v;n=sum(v)
    if own:return min(C(n,2),C(s,2)+(z+min(s,1)*z)//2)
    return min(C(n,2),C(s,2)+(2*z+u+w+min(s,2)*z+min(s,1)*(u+w))//2)

@lru_cache(None)
def edgeB(v,own=False):
    u,q,t,w=v;s=q+t;n=sum(v)
    if own:return C(s,2)
    return min(C(n,2),C(s,2)+((u+w) if s else (u+w)//2))


def mixed(j,A,B,sat):
    # A and B are actual numbers of A/B neighbors of the center.
    a,z,s,w=A;b,q,t,v=B
    nonA=s+w;nonB=q+t+v
    if j<4:
        base=nonA*nonB+b*min(1,nonA if sat else nonA+a)
        if sat:
            base+=min(a*min(2,t),0 if j==0 else t)+min(z*min(2,q),0 if j==1 else q)
        else:base+=a*min(2,nonB)+z*min(2,q+v)
    else:
        base=nonA*nonB+b*min(2,nonA)
        if sat:base+=a*min(1,t)+z*min(1,q)
        else:base+=a*min(1,sum(B))+z*min(1,q+v)
    return min(sum(A)*sum(B),base)

@lru_cache(None)
def options(h,a,b,s,t,z,q,aug=False):
    N=sizes(h,a,b,s,t,z,q);sat=t==2*a and a>0;allops=[]
    for j,nj in enumerate(N):
        if not nj:continue
        nn=list(N);nn[j]-=1
        own=nn[:4] if j<4 else nn[4:];cross=nn[4:] if j<4 else nn[:4]
        if j in (0,4):IV=[(v,i) for v,i in vectors(tuple(own)) if i==1]
        elif j==1:IV=[(v,i) for v,i in vectors(tuple(own)) if i==2 and v[1]==z-1]
        elif j in (3,7):IV=[(v,i) for v,i in vectors(tuple(own)) if i<=1]
        else:IV=vectors(tuple(own))
        CV=vectors(tuple(cross))
        if j in (0,1,4):CV=[(v,c) for v,c in CV if c==2 or (aug and j==0 and c==1)]
        if j==0 and sat:CV=[(v,c) for v,c in CV if v[2]==c]
        if j==1:CV=[(v,c) for v,c in CV if v[0]==v[2]==0 and (not sat or v[3]==0)]
        if j>=4:
            if j==5:CV=[(v,c) for v,c in CV if v[1]>=1 and (not sat or v[0]+v[1]==1)]
            elif j==6:CV=[(v,c) for v,c in CV if v[1]==0 and v[0]>=1 and (not sat or v[0]==1)]
            elif sat:CV=[(v,c) for v,c in CV if v[0]+v[1]==0]
        for iv,i in IV:
            for cv,c in CV:
                if c<i+(j>=4):continue
                if j<4 and i==c and (iv[1]!=z-(j==1) or cv[0]):continue
                if j>=4 and c-i==1 and cv[1]:continue
                if j==1 and not aug and iv[0]+iv[1]>cv[3]:continue # minimum-tight flip
                if j in (0,1,4):
                    ls=(2-c,)
                else:ls=range(3)
                A,B=(iv,cv) if j<4 else (cv,iv)
                E= edgeA(iv,True)+edgeB(cv) if j<4 else edgeB(iv,True)+edgeA(cv)
                U0=min(C(i+c,2),E+mixed(j,A,B,sat))
                for l in ls:
                    if j not in (0,1,4):
                        if l<2 and (c+l<3 or i+c+l<3):continue
                        if (i+l>=2)!=(j in (2,5,6)):continue
                    elif i+c+l<3:continue
                    cap=(2 if j<4 else 1) if aug else 1
                    margin=0 if aug else 1+(j>=4)
                    U=U0+(min(l,cap) if c-i>=margin else 0)
                    if j==1:U=min(U,6 if z<=1 else 5 if z==2 else 4)
                    if U>=2:allops.append((j,A+B,l,min(h+1,U)))
    return tuple(allops)


def count(N,d,q,l):
    base=1;zero=1;one=0
    for n,r,k in zip(N,d,q):
        base*=C(n,k);zz=C(n-r,k);oo=r*C(n-r,k-1);zero,one=zero*zz,one*zz+zero*oo
    return base-(zero if l<2 else 0)-(one if l==0 else 0)


def max_adj(p):
    return max(min(p,C(p,2)),3*(p-1)//2 if p>=2 else 0,2*p-4 if p>=2 else 0)


@lru_cache(None)
def pair_feasible(p,a,b,t,z):
    """Necessary pair-coverage inequality for p unblocked A-heavy vertices."""
    d=a+b-z
    if not 0<=d<=2:return False
    tied_max=6 if z<=1 else 5 if z==2 else 4
    for D in combinations(range(2,4),d):
        for Z in combinations([L for L in range(2,tied_max+1) if L not in D],z):
            available=[L for L in range(2,7) if L not in D+Z]
            high=min(t,2,2*(a-z))
            for r in range(p+1):
                f=p-r
                e=f if r==0 else 3*f//2 if r==1 else 2*f
                e=min(e,C(p,2))
                cap=high+sum(max(1,min(3,6-L+C(min(r,3),2))) for L in available)
                if r==2 and e==2*f:
                    # At equality each fragile vertex has both nonfragile vertices
                    # as its two own-side neighbors; high-label triple guards cover <=1 useful pair.
                    eqcap=high+sum(3 if L<=3 else 1 for L in available)
                    if C(p,2)<=max(e-1+cap,e+eqcap):return True
                elif C(p,2)<=e+cap:return True
    return False


def lowbonus(N,q,aug):
    K=sum(N[:4]);J=sum(N[4:])
    if len(q)==2:
        if q==(K,J):return Fraction(0) # permitted conservative dummy sample for Farkas certificates
        return Fraction(q[0]*(q[0]-1),K*(K-1)) if aug else Fraction(q[0]*q[1],K*J)
    if aug:
        L=[]
        for i in range(4):
            for j in range(i,4):
                if i==j and N[i]>=2:L.append(Fraction(q[i]*(q[i]-1),N[i]*(N[i]-1)))
                elif i!=j and N[i] and N[j]:L.append(Fraction(q[i]*q[j],N[i]*N[j]))
        return min(L)
    return min(Fraction(q[j],N[j]) for j in (2,3) if N[j])*min(Fraction(q[j],N[j]) for j in (5,6,7) if N[j])


def guard_rhs(h,profile,aug):
    a,b,s,t,z,q=profile;slack=2*a-t
    ps=[p for p in range(max(0,s-2*b),min(s,2 if aug else s)+1) if pair_feasible(p,a,b,t,z)]
    assert ps
    return (0 if aug else 1,0 if aug else 1,max(0,a-2*slack),max(0,z-2*slack),max(0,a-z-2*slack),min(ps),-max(ps),min(C(p,2)-max_adj(p) for p in ps))


def guard_values(j,d,l,a,z):
    i,c=(sum(d[:4]),sum(d[4:])) if j<4 else (sum(d[4:]),sum(d[:4]))
    A=j in (2,3);B=j>=5;gA=A and c+l==3;P=j==2 and d[4]==0
    return (int(A and l>=1 and c-i>=1),int(B and l>=1 and c-i>=2),int(gA and d[5]+d[6]>=2),int(gA and d[5]>=2 and c>i and d[1]<z),int(gA and d[6]>=2 and d[0]<a-z),int(P),-int(P),C(d[2],2) if B and c+l==3 else 0)


def verify(row):
    assert len(row) in (6,7)
    h,profile,samples,beta,eta,reported=row[:6];aug=bool(row[6]) if len(row)==7 else False
    profile=tuple(profile);a,b,s,t,z,q=profile;N=sizes(h,*profile);K=sum(N[:4]);J=sum(N[4:]);active=[j for j,n in enumerate(N) if n]
    pairs=list(combinations(range(8),2));assert len(beta)==len(active)+len(pairs) and len(eta)==8
    assert all(isinstance(v,int) for v in beta+eta) and all(v>=0 for v in eta)
    B=dict(zip(active,beta));G=[[0]*8 for _ in range(8)]
    for (u,v),x in zip(pairs,beta[len(active):]):G[u][v]=x;G[v][u]=-x
    rhs=guard_rhs(h,profile,aug)
    samples=[(tuple(q),p) for q,p in samples];den=[];bonus=[]
    assert samples
    for q,p in samples:
        cap=(K,J) if len(q)==2 else N
        assert isinstance(p,int) and p>0 and len(q)==len(cap) and all(isinstance(m,int) and 0<=m<=n for m,n in zip(q,cap))
        den.append(prod(C(n,m) for n,m in zip(cap,q)));bonus.append(lowbonus(N,q,aug))
    M=lcm(*den,*(x.denominator for x in bonus));P=sum(p for q,p in samples);bs=sum(p*int(M*x) for (q,p),x in zip(samples,bonus))
    alpha=[None]*h;num=0
    @lru_cache(None)
    def side_count(j,da,db,l,q):return count((K-(j<4),J-(j>=4)),(da,db),q,l)
    for j,d,l,U in options(h,*profile,aug):
        num+=1;NN=list(N);NN[j]-=1
        assert all(0<=v<=n for v,n in zip(d,NN))
        val=-B[j]-sum(g*v for g,v in zip(G[j],d))-sum(g*v for g,v in zip(eta,guard_values(j,d,l,a,z)))
        for (q,p),Q in zip(samples,den):
            c=side_count(j,sum(d[:4]),sum(d[4:]),l,q) if len(q)==2 else count(NN,d,q,l)
            assert 0<=c<=Q
            val+=p*(M//Q)*c
        if alpha[U-2] is None or val<alpha[U-2]:alpha[U-2]=val
    for k in range(h-2,-1,-1):
        if alpha[k+1] is not None and (alpha[k] is None or alpha[k+1]<alpha[k]):alpha[k]=alpha[k+1]
    if any(v is None for v in alpha):return None,num
    lower=Fraction(sum(alpha)+sum(N[j]*B[j] for j in active)+sum(g*v for g,v in zip(eta,rhs))+bs,M*P)
    assert lower==Fraction(reported),(h,profile,aug,lower,reported)
    assert lower>K,(h,profile,aug,lower)
    return lower,num


def main(path,full=False,orders=()):
    rows=json.loads(gzip.decompress(base64.b64decode(Path(path).read_text())))
    checked={};stats={}
    for row in rows:
        h=row[0];profile=tuple(row[1]);aug=bool(row[6]) if len(row)==7 else False
        key=(h,aug,profile);assert key not in checked
        F,n=verify(row);checked[key]=F;stats.setdefault((h,aug),[]).append((F,n))
        # Release the large cached local options before advancing to the next profile.
        options.cache_clear();vectors.cache_clear();edgeA.cache_clear();edgeB.cache_clear()
    for (h,aug),vals in sorted(stats.items(),reverse=True):
        print('h=',h,'D=',aug,'profiles=',len(vals),'options=',sum(n for v,n in vals),'min finite=',min((v for v,n in vals if v is not None),default=None),flush=True)
    print('PASS exact certificate replay:',len(checked),'profiles',sum(n for vals in stats.values() for _,n in vals),'local options',flush=True)
    if full:
        from strict_cut_odd_augmentation_agent18 import prove
        for h in orders or sorted({k[0] for k in checked},reverse=True):
            for aug in (True,False):
                fail=prove(h,int(aug));keys=set()
                for a,b,s,t,z,q,double,marks,types,_,_ in fail:
                    assert double==0
                    keys.add((h,aug,(a,b,s,t,z,q)))
                assert keys=={k for k in checked if k[:2]==(h,aug)},(h,aug,keys-{k for k in checked if k[:2]==(h,aug)})
            print('PASS full profile coverage h=',h,flush=True)

if __name__=='__main__':
    default=Path(__file__).resolve().parent.parent/'im-results'/'strict-cut-odd-incidence-certs-agent18.json.gz.b64'
    args=sys.argv[1:];full='--full' in args;args=[a for a in args if a!='--full']
    path=args[0] if args else default;orders=tuple(map(int,args[1:]))
    main(path,full,orders)
