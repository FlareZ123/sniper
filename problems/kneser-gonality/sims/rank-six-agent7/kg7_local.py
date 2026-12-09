"""Independent exact local Kneser certificates. SciPy only proposes dual vectors; Fraction certifies every claimed bound."""
from math import comb
from fractions import Fraction as Q
from itertools import product
from collections import defaultdict
from functools import lru_cache
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
import numpy as np
import sys
C=lambda n,k: comb(n,k) if 0<=k<=n else 0
N=C(15,6);nc=C(15,7)
BETA4=dict(enumerate([53166, 51444, 44333, 37733, 37406, 35956, 33874, 32469, 30533, 28787, 28571, 28137, 27517, 27037, 26394, 25743, 25276, 24657, 24068, 23747, 23475, 23204, 22933, 22664, 22408, 22160, 21906, 21643, 21353, 21104, 20857, 20619, 20374, 20113, 19868, 19622, 19380, 19147, 18978, 27743, 46641],2))
assert set(BETA4)==set(range(2,43)) and min(BETA4.values())>15000

@lru_cache(None)
def hk(v,k):
    weights=[C(k,j)*C(v-k,k-j) for j in range(k+1)]
    polys=[]
    for i in range(k+1):
        x=[Q(C(j,i)) for j in range(k+1)]
        for p in polys:
            h=sum(a*b*w for a,b,w in zip(x,p,weights))/sum(a*a*w for a,w in zip(p,weights))
            x=[a-h*b for a,b in zip(x,p)]
        polys.append([a/x[k] for a in x])
    return polys

@lru_cache(None)
def shadow(t,v,r,s):
    ans=0
    for j in range(r,0,-1):
        if not t:break
        while C(v,j)>t:v-=1
        t-=C(v,j);ans+=C(v,j-r+s);v-=1
    assert not t
    return ans

@lru_cache(None)
def hist(b):
    out=[]
    def rec(ds,left,hi):
        r=8-len(ds)
        if r==0:
            if left==0 and all(sum(ds[:i])<=i*(i-1)+sum(min(i,x)for x in ds[i:]) for i in range(1,9)):
                out.append(tuple(ds.count(i)for i in range(8)))
            return
        for x in range(min(hi,left),max(0,(left+r-1)//r)-1,-1):rec(ds+[x],left-x,x)
    rec([],2*b,7)
    return out

class LP:
    def __init__(self):self.c=[];self.bounds=[];self.eq=[];self.le=[]
    def var(self,lo=0,hi=1000000,c=0):
        i=len(self.c);self.c.append(Q(c));self.bounds.append((Q(lo),Q(hi)));return i
    def row(self,t,b=0,eq=False):
        r=defaultdict(Q)
        for i,v in t:r[i]+=Q(v)
        r={i:v for i,v in r.items() if v}
        (self.eq if eq else self.le).append((r,Q(b)))
    def solve(self,phase=False):
        n=len(self.c)
        def mat(rs,phase=False):
            X=[];Y=[];Z=[];B=[];sc=[]
            for k,(r,b) in enumerate(rs):
                scale=max(1.,abs(float(b)),max((abs(float(v))for v in r.values()),default=0.)) if phase else 1.
                B.append(float(b)/scale);sc.append(scale)
                for i,v in r.items():X.append(k);Y.append(i);Z.append(float(v)/scale)
                if phase:X.append(k);Y.append(n);Z.append(-1.)
            return coo_matrix((Z,(X,Y)),shape=(len(rs),n+int(phase))).tocsc(),np.array(B),sc
        if phase:
            A,b,sc=mat(self.le+self.eq+[({i:-v for i,v in row.items()},-t)for row,t in self.eq],True)
            S=t=None;c=np.r_[np.zeros(n),1.];bounds=[(float(l),float(h))for l,h in self.bounds]+[(0,None)]
        else:
            A,b,_=mat(self.le);S,t,_=mat(self.eq);c=np.array(self.c,dtype=float);bounds=np.array(self.bounds,dtype=float)
        res=linprog(c,A_ub=A,b_ub=b,A_eq=S,b_eq=t,bounds=bounds,method='highs',options={'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
        if res.success:
            rational=lambda x: Q(round(float(x)*10**17),10**17)
            if phase:
                ys=[min(Q(0),rational(x/s))for x,s in zip(res.ineqlin.marginals,sc)]
                a=len(self.le);b=len(self.eq)
                y=ys[:a];z=[u-v for u,v in zip(ys[a:a+b],ys[a+b:])]
                return res,self.cert(y,z,zero=True)
            z=[rational(x)for x in res.eqlin.marginals];y=[min(Q(0),rational(x)) for x in res.ineqlin.marginals]
            return res,self.cert(y,z)
        return res,None
    def cert(self,y,z,zero=False):
        r=[Q(0)]*len(self.c) if zero else self.c.copy();b=Q(0)
        for q,(v,t) in zip(y,self.le):
            assert q<=0
            b+=q*t
            if q:
                for i,a in v.items():r[i]-=q*a
        for q,(v,t) in zip(z,self.eq):
            b+=q*t
            if q:
                for i,a in v.items():r[i]-=q*a
        return b+sum(min(a*lo,a*hi)for a,(lo,hi)in zip(r,self.bounds))

@lru_cache(None)
def sparse(m,v=15):
    P=LP(); J=[P.var(0,C(6,j)*C(v-6,6-j),c=-int(j==0)) for j in range(7)]
    P.bounds[J[6]]=(Q(1),Q(1));P.row([(i,1) for i in J],m)
    for p in hk(v,6)[1:]:P.row([(i,-a)for i,a in zip(J,p)])
    r,b=P.solve();assert r.success;return -b

def minpairs(total,r):
    if r==0:return 0 if total==0 else 10**9
    q,b=divmod(total,r)
    return r*C(q,2)+b*q

@lru_cache(None)
def block_table(z):
    from math import isqrt
    r=z-3;v=2*z-3;n=C(v,r);d=C(z,3);lam=C(z-1,3)
    g=[shadow(i,v,z,r) for i in range(n+1)]
    # Exact spectral upper bound for cross edges in the bipartite Kneser block.
    E=[[min(a*b,d*min(a,b),(d*a*b+isqrt(lam**2*a*b*(n-a)*(n-b)))//n)
        for b in range(n+1)]for a in range(n+1)]
    return n,d,g,E

@lru_cache(None)
def block_profiles(m,z):
    n,d,g,E=block_table(z);common=C(z-1,2)
    ans={0:(0,[0]*36)}
    for p in range(1,m+1):
        r=m-p
        iso=[i for i in range(p+1) if i==0 or (r>=d and minpairs(d*i,r)<=common*C(i,2))]
        if not iso:continue
        maxiso=max(iso)
        types=[]
        for a in range(1,n+1):
            for b in range(a,n+1):
                k=a+b
                if k>p or (k==2*n and m!=2*n):continue
                if E[a][b]<k-1:continue
                ba=max(0,g[b]-a);bb=max(0,g[a]-b)
                if ba+bb>r:continue
                cost=d*k-2*E[a][b]
                if cost>35*r:continue
                hj=[(ba if max(1,b-(n-d))>=j else 0)+(bb if max(1,a-(n-d))>=j else 0)for j in range(36)]
                types.append((k,cost,hj))
        # Unbounded partition over nonsingleton perfect clusters. Each one
        # contributes its cross-boundary edges; boundary vertices may overlap.
        inf=10**9;D=[inf]*(p+1);D[0]=0
        H=[[inf]*36 for _ in range(p+1)];H[0]=[0]*36
        for k in range(1,p+1):
            for u,c,h in types:
                if u>k:continue
                D[k]=min(D[k],D[k-u]+c)
                for j in range(2,36):H[k][j]=min(H[k][j],max(H[k-u][j],h[j]))
        val=min(D[p-i]+d*i for i in iso)
        if val>35*r:continue
        hh=[0]*36
        for j in range(2,36):
            v=min(H[p-i][j] for i in iso)
            # Cross-edge count alone also forces this many high-degree nonperfect vertices.
            q=max(0,(val-(j-1)*r+35-j)//(36-j))
            hh[j]=max(v,q)
            assert hh[j]<=r
        ans[p]=(val,hh)
    return ans

@lru_cache(None)
def matching_profiles(m,d,common):
    ans={0:0}
    for p in range(1,m+1):
        r=m-p
        # A class edge forces 2(d-1) distinct nonclass neighbors.
        emax=p//2 if r>=2*(d-1) else 0
        # Max cross incidence consistent with the common-neighbor budget.
        l=0;h=r*min(p,35)
        while l<h:
            mid=(l+h+1)//2
            if minpairs(mid,r)<=common*C(p,2):l=mid
            else:h=mid-1
        cap=l+2*emax
        if d*p<=cap:ans[p]=cap
    return ans

@lru_cache(None)
def outside_edge_cap(q,L,R,lmin,rmin):
    # Each external vertex can see only one shore; the vertices capable of
    # seeing a fixed shore form an independent set (>=4 opposite points).
    return max((L*l+R*r+min(q*q//4,l*r+(l+r)*(q-l-r)+(q-l-r)**2//4)
                for l in range(lmin,q+1) for r in range(rmin,q-l+1)),default=-1)

def local(m):
    E=sparse(m);emax=int(Q(m,2)*E)
    P=LP();J=[P.var(0,min(m-1,C(6,j)*C(9,6-j)),c=-(Q(1,84)+Q(1,10)) if j==0 else 0)for j in range(6)]
    P.bounds[J[0]]=(Q(2*max(m-1,(84*m-3003)//2+1),m),Q(2*emax,m))
    if P.bounds[J[0]][0]>P.bounds[J[0]][1]:return 'impossible E',float(E)
    P.row([(i,1) for i in J],m-1,True)
    for p in hk(15,6)[1:]:P.row([(i,-a)for i,a in zip(J,p)],1)
    types=[]
    rows=defaultdict(list)
    def add(key,i,val):
        if val:rows[key].append((i,val))
    for a,d in product(range(8),repeat=2):
        for b in range(d,min(d+21,m-a,28)+1):
            for c in range(a,min(a+21,m-b,28)+1):
                rev=(d,c,b,a);q=(a,b,c,d)
                if q>rev:continue
                if a and d:
                    if a*b+(c-a)*d+m-b-c>emax:continue
                elif a and b and a*b+m-a-b>emax:continue
                elif c and d and c*d+m-c-d>emax:continue
                # Every outside six-set uses both seven-point shores. A vertex
                # capable of a left neighbor has >=4 points on the right, and
                # sees <=1 old left vertex and <=6 new left vertices.
                qout=m-b-c;u=c-a;v=b-d
                Lcap=min(1,a)+min(6,u);Rcap=min(1,d)+min(6,v)
                lmin=max(a if b==0 else 0,(u+5)//6 if d==0 else 0)
                rmin=max(d if c==0 else 0,(v+5)//6 if a==0 else 0)
                ex=outside_edge_cap(qout,Lcap,Rcap,lmin,rmin)
                if ex<0:continue
                e0=a*b+u*d
                if e0+ex<max(m-1,(84*m-3003)//2+1):continue
                k=1 if q==rev else 2
                coef=Q(N,8*nc)*(1-Q(a,7))*(1-Q(d,7))*int(a*b>0 or c*d>0)*k
                i=P.var(0,Q(nc*8,m),coef);types.append((q,i))
                for A,B,C1,D in [q] if k==1 else [q,rev]:
                    add('N',i,1);add('a',i,A);add('b',i,B)
                    add('aa',i,A*(A-1));add('bb',i,B*(B-1));add('ab',i,A*B)
                    add('ad',i,A*D);add('bc',i,(C1-A)*(B-D));add('ac',i,A*(C1-A))
                    add(('marginal',A,B,D),i,1)
                    add('dd',i,D*(D-1));add('db',i,D*(B-D))
                    add('left_wedge',i,A*(A-1)*B)
                    add('right_wedge',i,A*B*(B-1))
                    add('adj_wedge',i,A*D*(D-1))
                    add('both_wedge',i,A*(A-1)*D)
                    add('wedge_d1',i,A*(A-1)*(B-D))
                    add('wedge_d2',i,(C1-A)*D*(D-1))
                    add('rect',i,A*(A-1)*B*(B-1))
                    add('rect55',i,A*(A-1)*D*(D-1))
                    add('rect_new2',i,(C1-A)*(C1-A-1)*D*(D-1))
                    add('rect_split',i,A*(C1-A)*D*(D-1))
                    if A*B:
                        add('support1',i,A)
                        add('support2',i,B)
                        add('earliest',i,Q(7-A,72)+Q(7,72)*int(D==0))
                        for q0 in range(1,28):
                            add(('tail1',q0),i,A*max(0,B-q0))
                            add(('count1',q0),i,A*int(B>q0))
                        for q0 in range(1,7):
                            add(('tail2',q0),i,B*max(0,A-q0))
                            add(('count2',q0),i,B*int(A>q0))
    def eq(key,t=(),b=0):P.row(rows[key]+list(t),b,True)
    eq('N',b=Q(nc*8,m));eq('a',b=72);eq('b',b=288)
    eq('aa',[(J[5],-8)]);eq('bb',[(J[5],-64),(J[4],-8)])
    eq('ab',[(J[0],-24)]);eq('ad',[(J[0],-6)])
    eq('bc',[(J[1],-6)]);eq('ac',[(J[5],-8),(J[4],-2)])
    # Simple graph of omitted pairs in the eight-point shore. Every pivot sees degree d.
    for a in range(8):
        for b in range(29):
            if not any(('marginal',a,b,d)in rows for d in range(8)):continue
            hs=[]
            for h in hist(b):
                if any(h[d] and ('marginal',a,b,d)not in rows for d in range(8)):continue
                hs.append((h,P.var(0,Q(nc,m))))
            for d in range(8):
                eq(('marginal',a,b,d),[(i,-h[d])for h,i in hs if h[d]])
    V5=P.var(0,35*34);V4=P.var(0,35*34);V3=P.var(0,35*34)
    eq('left_wedge',[(V5,-8)])
    eq('right_wedge',[(V5,-16),(V4,-8)])
    eq('adj_wedge',[(V5,-2)]);eq('both_wedge',[(V5,-2)])
    eq('wedge_d1',[(V5,-6)]);eq('wedge_d2',[(V5,-6)])
    P.row([(V5,1),(J[5],-28)])
    P.row([(V4,1),(J[4],-7)])
    P.row([(V3,1),(J[3],-1)])
    P.row([(V5,1),(V4,1),(V3,1),(J[0],-34)])
    P.row([(V5,1),(V4,1),(V3,1),(J[0],1-Q(m,2))])
    for k in range(36):P.row([(V5,-1),(V4,-1),(V3,-1),(J[0],2*k)],k*(k+1))
    eq('dd',[(J[5],-8)])
    # Degree and omission support distribution; exact pair-shadow incidence and tails.
    Dct={}
    for deg in range(1,min(35,m-1)+1):
        for z in range(3,10):
            if C(z,3)>=deg and z<=3*deg:
                Dct[deg,z]=P.var(0,1)
    P.row([(i,1)for i in Dct.values()],1,True)
    # Cluster and matching-class structural relaxations.
    for z in (4,5):
        deg=C(z,3)
        if (deg,z) not in Dct:continue
        profiles=block_profiles(m,z)
        T={p:P.var(0,1)for p in profiles}
        P.row([(i,1)for i in T.values()],1,True)
        P.row([(Dct[deg,z],1)]+[(i,-Q(p,m))for p,i in T.items()],0,True)
        P.row([(i,-d)for (d,s),i in Dct.items()if(d,s)!=(deg,z)]+[(i,Q(max(m-p,profiles[p][0]),m))for p,i in T.items()])
        for j in range(2,min(35,m-1)+1):
            P.row([(i,-1)for (d,s),i in Dct.items()if(d,s)!=(deg,z)and d>=j]+[(i,Q(profiles[p][1][j],m))for p,i in T.items()])
    for z in range(4,10):
        common=C(z-1,2)
        lo=max(1,(m+common)//3+1);hi=min(35,m-1,C(z,3))
        for d0 in range(lo,hi+1):
            cls={i:d for (d,s),i in Dct.items()if s<=z and d>=d0}
            if not cls:continue
            cap=matching_profiles(m,d0,common)
            T={p:P.var(0,1)for p in cap}
            P.row([(i,1)for i in T.values()],1,True)
            P.row([(i,1)for i in cls]+[(i,-Q(p,m))for p,i in T.items()],0,True)
            P.row([(i,d)for i,d in cls.items()]+[(i,-Q(cap[p],m))for p,i in T.items()])
    P.row([(i,deg)for (deg,z),i in Dct.items()]+[(J[0],-1)],0,True)
    P.row([(i,deg*(deg-1))for (deg,z),i in Dct.items()]+[(V5,-1),(V4,-1),(V3,-1)],0,True)
    for d0 in range(1,min(35,m-1)+1):
        P.row([(i,deg*(int(deg>=d0)-int(deg<=m-d0)))for (deg,z),i in Dct.items()])
    Vs={3:V3,4:V4,5:V5}
    for j in Vs:
        q0=j-3
        P.row([(Vs[j],1)]+[(i,-deg*min(deg-1,C(3,q0)*C(z-3,3-q0)))for(deg,z),i in Dct.items()])
        P.row([(Vs[j],-1)]+[(i,deg*max(0,deg-C(z,3)+C(3,q0)*C(z-3,3-q0)))for(deg,z),i in Dct.items()])
    for p0 in hk(9,3)[1:]:P.row([(Vs[j],-p0[j-3])for j in Vs]+[(J[0],-1)])
    eq('support1',[(i,-8*z)for(deg,z),i in Dct.items()])
    P.row([(i,-v)for i,v in rows['support2']]+[(i,8*shadow(deg,z,3,2))for(deg,z),i in Dct.items()])
    P.row(rows['support2']+[(i,-8*min(3*deg,C(z,2)))for(deg,z),i in Dct.items()])
    for lev in (1,2):
        for q0 in range(1,28 if lev==1 else 7):
            terms=[];cnt=[]
            for (deg,z),i in Dct.items():
                bmax=min(deg,C(z-lev,3-lev));s=z if lev==1 else shadow(deg,z,3,lev);total=3*deg
                mx=max(0,Q(bmax-q0,max(1,bmax-1))*(total-s));ct=min(C(z,lev),total//(q0+1),(total-s)//q0)if bmax>q0 else 0
                terms.append((i,-8*mx));cnt.append((i,-8*ct))
            P.row(rows[('tail'+str(lev),q0)]+terms)
            P.row(rows[('count'+str(lev),q0)]+cnt)
    # Earliest-good packing identity. Objective is 2 + sum Y cost - J0/84 - J0/10.
    # Thus sum Y cost - J0/84 = -sum z/9 + earliest.
    P.row([(i,a)for i,a in enumerate(P.c)if i!=J[0] and a]+[(J[0],-Q(1,84))]+[(i,Q(z,9))for(deg,z),i in Dct.items()]+[(i,-v)for i,v in rows['earliest']],0,True)
    # Joint rectangle moments.
    Z={(i,j):P.var(0,35*34*C(6,j)*C(3+i-6,6-j))for i in Vs for j in Vs if i+j>=9}
    for(i,j),z in Z.items():
        if i<j:P.row([(z,1),(Z[j,i],-1)],0,True)
        P.row([(z,1),(Vs[i],-C(6,j)*C(3+i-6,6-j))])
    for i,wi in Vs.items():
        zz=[(z,1)for(ii,j),z in Z.items()if ii==i];cap=C(3+i,6)
        P.row(zz+[(wi,-max(0,cap-1))])
        for q0 in range(1,cap):P.row([(z,-c)for z,c in zz]+[(wi,2*q0),(J[i],-q0*(q0+1))])
        rr=3+i-6
        if rr>0:
            for p0 in hk(3+i,rr)[1:]:P.row([(z,-p0[j-(9-i)])for(ii,j),z in Z.items()if ii==i]+[(wi,-1)])
    eq('rect',[(z,-8*C(i+j-9,i-5))for(i,j),z in Z.items()])
    eq('rect55',[(Z[5,5],-1)])
    eq('rect_new2',[(Z[5,5],-5),(Z[4,5],-4)])
    eq('rect_split',[(Z[5,5],-1),(Z[4,5],-2)])
    if m>=43:
        res,cert=P.solve(phase=True)
        assert res.success and cert is not None and cert>0,(m,res.message,cert)
        return ('IMPOSSIBLE', len(P.c),len(P.eq),len(P.le),Q(int(cert*10**12),10**12))
    res,cert=P.solve()
    assert res.success and cert is not None,(m,res.message)
    assert 2+cert>Q(BETA4[m],10000),(m,cert)
    return (len(P.c),len(P.eq),len(P.le),Q(int((2+cert)*10**8),10**8))

def structural():
    from math import ceil
    x=ceil(Q(3003*5005,49*2002));assert x==154
    for expected in [52,46]:
        x=ceil(Q(3003)/(84-sparse(x-1)));assert x<=expected;x=expected
    for m in range(1,46):
        for a in range(36,m):
            r=m-a-1
            e=min(m*a//2,m*m//4,a+min(a,28)*r+r*r//4)
            if a>=r-1:e=min(e,a*(m-a))
            assert 84*m-2*e>=3003,(m,a,e)
    print('PASS structural: bad shore order <=45, max degree <=35',flush=True)

if __name__=='__main__':
    structural()
    for m in map(int,sys.argv[1:] or range(2,46)):
        print(m,local(m),flush=True)
