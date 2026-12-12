#!/usr/bin/env python3
from fractions import Fraction as F
import json,sys,zlib,base64,time
from pathlib import Path
from itertools import product,combinations

# A106 explicit D. n_i dot p <= h_i; include opposite normals.
STRIPS=[(F(-1),F(1007,1000)),(F(-4,5),F(841,1000)),(F(-3,5),F(351,500)),(F(-2,5),F(589,1000)),(F(-1,3),F(11,20)),(F(-23,100),F(101,200)),(F(-17,100),F(107,200)),(F(0),F(313,500)),(F(8,25),F(81,100)),(F(4,5),F(111,100)),(F(1),F(127,100)),(F(8,5),F(93,50))]
P=[(F(1,2),F(0)),(F(-1,4),F(1,4)),(F(-1,2),F(0)),(F(1,4),F(-1,4))]

def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(k,a):return tuple(k*x for x in a)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def intersect(a,b,h,k):
    d=cross(a,b);assert d
    return ((h*b[1]-k*a[1])/d,(k*a[0]-h*b[0])/d)
def hull(ps):
    p=sorted(set(ps));L=[];U=[]
    for q in p:
        while len(L)>1 and cross(sub(L[-1],L[-2]),sub(q,L[-1]))<=0:L.pop()
        L.append(q)
    for q in p[::-1]:
        while len(U)>1 and cross(sub(U[-1],U[-2]),sub(q,U[-1]))<=0:U.pop()
        U.append(q)
    return L[:-1]+U[:-1]
def area(ps):return sum(cross(p,q) for p,q in zip(ps,ps[1:]+ps[:1]))/2

def data():
    N=[((F(1),F(0)),F(11,10))]+[((-m,F(1)),h) for m,h in STRIPS]
    N=N+[(mul(-1,n),h) for n,h in N]
    V=hull([p for (a,h),(b,k) in combinations(N,2) if cross(a,b) for p in (intersect(a,b,h,k),) if all(dot(n,p)<=r for n,r in N)])
    assert len(V)==24 and area(V)==F(111024131,63240000)
    normals=[];H=[]
    for p,q in zip(V,V[1:]+V[:1]):
        e=sub(q,p);n=(e[1],-e[0]);f=next((r,h) for r,h in N if cross(r,n)==0 and dot(r,n)>0);normals.append(f[0]);H.append(f[1]);assert dot(f[0],p)==f[1]==dot(f[0],q)
    m=len(V)//2;assert normals[m:]==[mul(-1,n) for n in normals[:m]] and H[:m]==H[m:]
    return normals,H

def vertices(N,h):return [intersect(a,b,r,s) for a,b,r,s in zip(N,N[1:]+N[:1],h,h[1:]+h[:1])]

def eval_area(N,H,u):
    m=len(N)//2;h=[H[i]/2+u[i] for i in range(m)]+[H[i]/2-u[i] for i in range(m)]
    return area(vertices(N,h))

def valid(N,H,u):
    m=len(N)//2;h=[H[i]/2+u[i] for i in range(m)]+[H[i]/2-u[i] for i in range(m)]
    v=vertices(N,h)
    return all(dot(n,p)<=k for n,k in zip(N,h) for p in v)

def lambdas(N,h):
    V=vertices(N,h)
    return [dot(sub(V[i],V[i-1]),(-n[1],n[0]))/dot(n,n) for i,n in enumerate(N)]

def coeffs(N,H):
    m=len(N)//2;D=lambdas(N,H);base=[x/2 for x in D[:m]]
    A=[]
    for i in range(m):
        u=[F(int(i==j)) for j in range(m)];l=lambdas(N,u+[-x for x in u]);A.append(l[:m])
    return D[:m],base,[list(r) for r in zip(*A)]

def minmax(a,B):
    return (sum(min(v*x,v*y) for v,(x,y) in zip(a,B)),sum(max(v*x,v*y) for v,(x,y) in zip(a,B)))

def roots(T):
    N,H=data();m=len(N)//2;L,base,A=coeffs(N,H);p=[max(dot(N[i],q) for q in P) for i in range(m)];d=[H[i]-2*p[i] for i in range(m)];V=sum(x*y for x,y in zip(p,L))/2;e=2*(T-V)
    assert e>=0
    choices=[]
    for i in range(m):
        w=d[i]/2;eps=e/L[i];b=[(-w,w)] if eps>=w else [(-w,-w+eps),(w-eps,w)]
        choices.append(b)
    return N,H,L,base,A,p,d,e,choices

def prop(B,L,base,A,d,e,steps=6):
    m=len(B);B=list(B);Lam=None
    for _ in range(steps):
        old=B[:];Lam=[];mins=[]
        for i in range(m):
            v,w=minmax(A[i],B);v=max(F(0),v+base[i]);w=min(L[i],w+base[i]);
            if w<v:return None
            g0,g1=B[i];g0+=d[i]/2;g1+=d[i]/2
            mn=min(g*l+(d[i]-g)*(L[i]-l) for g,l in product((g0,g1),(v,w)))
            assert mn>=0
            Lam.append((v,w));mins.append(mn)
        total=sum(mins)
        if total>e:return None
        for i in range(m):
            ee=e-total+mins[i];g0,g1=B[i];g0+=d[i]/2;g1+=d[i]/2
            v,w=Lam[i]
            lo=max(v,L[i]-ee/(d[i]-g1)) if d[i]>g1 else v
            hi=min(w,ee/g0) if g0>0 else w
            if lo>hi:return None
            # derive new g bounds by nonnegative pair summands
            l=max(g0,d[i]-ee/(L[i]-hi)) if L[i]>hi else g0
            u=min(g1,ee/lo) if lo>0 else g1
            if l>u:return None
            B[i]=(l-d[i]/2,u-d[i]/2)
            # linear bounds on lambda
            for j,a in enumerate(A[i]):
                if not a:continue
                lj,uj=B[j];othermin=base[i]+sum(min(t*x,t*y) for k,(t,(x,y)) in enumerate(zip(A[i],B)) if k!=j)
                othermax=base[i]+sum(max(t*x,t*y) for k,(t,(x,y)) in enumerate(zip(A[i],B)) if k!=j)
                if a>0:lj=max(lj,(lo-othermax)/a);uj=min(uj,(hi-othermin)/a)
                else:lj=max(lj,(hi-othermin)/a);uj=min(uj,(lo-othermax)/a)
                if lj>uj:return None
                # bound denominator growth by rounding outwards
                Q=10**8;lj=max(B[j][0],F((lj*Q)//1,Q));uj=min(B[j][1],F(-((-uj*Q)//1),Q))
                B[j]=(lj,uj)
        if B==old:break
    return B,total

class LP:
    def __init__(self,B,L,base,A,d):
        self.B=B;self.m=m=len(B);self.bounds=list(B);self.rows=[];self.c=[F(0)]*m
        def row(terms,rhs):
            v={}
            for i,a in terms:v[i]=v.get(i,F(0))+a
            self.rows.append((tuple(sorted((i,x) for i,x in v.items() if x)),rhs))
        self.row=row
        for i in range(m):
            r=tuple((j,v) for j,v in enumerate(A[i]) if v)
            row(r,L[i]-base[i]);row([(j,-v) for j,v in r],base[i])
        # Quadratic area increment u^T A u. Diagonal secant lower and
        # adjacent product envelopes. Keep pair penalties for additional RLT.
        for i in range(m):
            a,b=B[i];v=A[i][i];assert v<=0
            self.c[i]+=v*(a+b)
            self.constant=-v*a*b if i==0 else self.constant-v*a*b
        for i in range(m):
            for j in range(i+1,m):
                v=2*A[i][j]
                if not v:continue
                a,b=B[i];c,d0=B[j];z=len(self.bounds)
                corners=[x*y for x,y in product((a,b),(c,d0))];self.bounds.append((min(corners),max(corners)));self.c.append(v)
                row([(i,c),(j,a),(z,-1)],a*c);row([(i,d0),(j,b),(z,-1)],b*d0)
                row([(i,-d0),(j,-a),(z,1)],-a*d0);row([(i,-c),(j,-b),(z,1)],-b*c)
        # independent pair-product envelope on u_i*(lambda_i-L_i/2)
        # objective min z_i >= each summand, separately sum lower bound
        # use another variable w to maximize the two area lower relaxations.
        w=len(self.bounds);self.bounds.append((F(-1),F(1)));old=self.c[:];self.c=[F(0)]*w+[F(1)]
        row([(i,v) for i,v in enumerate(old) if v]+[(w,F(-1))],-self.constant)
        prs=[]
        for i in range(m):
            a,b=B[i];c,d0=minmax(A[i],B);c=max(c,-base[i]);d0=min(d0,L[i]-base[i]);assert c<=d0
            z=len(self.bounds);corners=[x*y for x,y in product((a,b),(c,d0))];self.bounds.append((max(-d[i]*L[i]/4,min(corners)),max(corners)));self.c.append(F(0));prs.append(z)
            r=[(j,v) for j,v in enumerate(A[i]) if v]
            row([(i,c)]+[(j,a*v) for j,v in r]+[(z,-1)],a*c);row([(i,d0)]+[(j,b*v) for j,v in r]+[(z,-1)],b*d0)
            row([(i,-d0)]+[(j,-a*v) for j,v in r]+[(z,1)],-a*d0);row([(i,-c)]+[(j,-b*v) for j,v in r]+[(z,1)],-b*c)
        row([(i,F(1)) for i in prs]+[(w,F(-1))],F(0))
        # w is actual quadratic increment. D/4<1, physical area>=0.
        self.constant=F(111024131,252960000)
    def solve(self):
        import numpy as np
        from scipy.optimize import linprog
        n=len(self.bounds);A=np.zeros((len(self.rows),n));rhs=np.zeros(len(self.rows))
        for i,(r,b) in enumerate(self.rows):
            for j,v in r:A[i,j]=float(v)
            rhs[i]=float(b)
        R=linprog(np.array(self.c,float),A_ub=A,b_ub=rhs,bounds=[tuple(map(float,b)) for b in self.bounds],method='highs')
        if R.success:
            Q=10**10;ws=[(i,F(round(-v*Q),Q)) for i,v in enumerate(R.ineqlin.marginals) if v<0];ws=[(i,v) for i,v in ws if v>0]
            b=self.dual(ws,self.c)+self.constant
            return b,R,ws
        if R.status==2:
            # phase I: an actual feasible original point has slack zero.
            n0=len(self.bounds);A=np.column_stack((A,-np.ones(len(self.rows))));c=[F(0)]*n0+[F(1)];
            bounds=self.bounds+[(F(0),F(100000))];R=linprog(np.array(c,float),A_ub=A,b_ub=rhs,bounds=[tuple(map(float,b)) for b in bounds],method='highs')
            if R.success:
                Q=10**10;ws=[(i,F(round(-v*Q),Q)) for i,v in enumerate(R.ineqlin.marginals) if v<0];ws=[(i,v) for i,v in ws if v>0]
                # For phase I t=0 only, bound original row weights with c=0.
                b=self.dual(ws,[F(0)]*n0)
                if b>0:return F(100),R,ws
        return None,R,None
    def exact_weights(self,R):
        import sympy as sp
        n=len(self.bounds);cols=[];names=[];approx=[]
        for i,v in enumerate(R.ineqlin.marginals):
            if v < -1e-10:
                c=[F(0)]*n
                for j,a in self.rows[i][0]:c[j]=a
                cols.append(c);names.append(i);approx.append(-v)
        for i,v in enumerate(R.lower.marginals):
            if v > 1e-10:
                c=[F(0)]*n;c[i]=-1;cols.append(c);names.append(None);approx.append(v)
        for i,v in enumerate(R.upper.marginals):
            if v < -1e-10:
                c=[F(0)]*n;c[i]=1;cols.append(c);names.append(None);approx.append(-v)
        if not cols:return None
        X=sp.Matrix(cols).T;Y=sp.Matrix([-v for v in self.c]);sol=sp.linsolve((X,Y))
        if not sol:return None
        x=list(next(iter(sol)));free=set().union(*(v.free_symbols for v in x));sub={}
        for t in free:
            j=next((i for i,v in enumerate(x) if v==t),None)
            if j is None:return None
            sub[t]=sp.Rational(round(approx[j]*10**12),10**12)
        w=[F(v.subs(sub)) for v in x]
        if min(w)<0:return None
        return [(i,v) for i,v in zip(names,w) if i is not None and v>0]
    def dual(self,ws,c):
        r=c[:];b=F(0)
        for i,v in ws:
            assert v>0
            a,q=self.rows[i];b-=v*q
            for j,w in a:r[j]+=v*w
        return b+sum(min(v*x,v*y) for v,(x,y) in zip(r,self.bounds))


OPT=F(11006413747331,27084047760000)
U0=tuple(map(F,('-7/2000','-741/154000','71/9625','2327/57750','3/50','123/2575','1659/103000','-153/4120','-21/200','-403/3375','-1453/13500','-209/5400')))

def split(B,L,A):
    j=max(range(len(B)),key=lambda i:(B[i][1]-B[i][0])**2*(-A[i][i])+(B[i][1]-B[i][0])*min(L[i],minmax(A[i],B)[1]-minmax(A[i],B)[0]))
    a,b=B[j];assert a<b;mid=(a+b)/2
    for lo,hi in ((a,mid),(mid,b)):
        C=B[:];C[j]=(lo,hi);yield C

def geometric_checks():
    N,H,L,b,A,p,d,e,choices=roots(OPT);m=len(L)
    assert all(x>0 for x in L+d) and all(A[i][j]==A[j][i] for i in range(m) for j in range(m))
    assert all(abs(u)<=g/2 for u,g in zip(U0,d)) and valid(N,H,U0)
    assert eval_area(N,H,U0)==OPT
    h=[H[i]/2+U0[i] for i in range(m)]+[H[i]/2-U0[i] for i in range(m)]
    V=vertices(N,h);assert all(max(dot(n,q) for q in V)==k for n,k in zip(N,h))
    assert area(V)==OPT and all(dot(n,q)<=k for n,k in zip(N,h) for q in P)
    ll=lambdas(N,h);assert all(x>=0 for x in ll) and all(ll[i]+ll[i+m]==L[i] for i in range(m))
    # Exact area identity on the closed odd-support subspace.
    assert F(111024131,252960000)+sum(U0[i]*A[i][j]*U0[j] for i in range(m) for j in range(m))==OPT
    G=sum(cross(N[i],N[i+1])*L[i]*L[(i+1)%m]/2 for i in range(m))
    assert OPT-G>F(377,1000)
    return G

def robust_support_bound(delta):
    N,H,L,b,A,p,d,e,choices=roots(OPT);m=len(L);areaD=F(111024131,63240000)
    assert 0<=delta<min(H)
    C=[]
    for j in range(m):
        h=[F(int(i==j)) for i in range(m)]*2
        C.append(lambdas(N,h)[:m])
    U=[l+delta*sum(map(abs,r)) for l,r in zip(L,zip(*C))]
    t=min([F(1)]+[l/u for l,u in zip(L,U)]+[g/(g+delta) for g in d]);eps=delta/min(H)
    G=sum(cross(N[i],N[i+1])*U[i]*U[(i+1)%m]/2 for i in range(m))
    return (1-eps)**2*areaD/4+(OPT-areaD/4)/t**2-G

def tree(mode,records=None):
    N,H,L,b,A,p,d,e,choices=roots(OPT);stack=[(B,0) for B in product(*choices)];out=[];r=iter(records or []);n=leaves=depth=0;minbound=F(10)
    while stack:
        B,k=stack.pop();n+=1;depth=max(depth,k);res=prop(B,L,b,A,d,e,steps=4)
        if res is None:
            # Interval-only leaf; exact reconstruction suffices.
            if mode=='verify':assert next(r)==['empty']
            else:out.append(['empty'])
            leaves+=1;continue
        B,lb=res;lp=LP(B,L,b,A,d)
        if mode=='generate':
            v,R,w=lp.solve()
            if v is not None and v<OPT and float(OPT-v)<1e-7 and R.success and R.status==0:
                ws=lp.exact_weights(R)
                if ws is not None:
                    vv=lp.dual(ws,lp.c)+lp.constant
                    if vv>v:v,w=vv,ws
            if v is not None and v>=OPT:
                phase=(v==100)
                rec=['leaf',int(phase),[[i,str(q)] for i,q in w]];out.append(rec)
            else:rec=['split'];out.append(rec)
        else:rec=next(r)
        if rec[0]=='leaf':
            assert len(rec)==3 and type(rec[1]) is int and rec[1] in (0,1)
            w=[(i,F(q)) for i,q in rec[2]];assert all(type(i) is int and 0<=i<len(lp.rows) for i,q in w)
            assert all(q>0 for i,q in w) and len({i for i,q in w})==len(w)
            if rec[1]:assert lp.dual(w,[F(0)]*len(lp.bounds))>0
            else:
                v=lp.dual(w,lp.c)+lp.constant;assert v>=OPT;minbound=min(minbound,v)
            leaves+=1
        elif rec==['split']:
            for C in split(B,L,A):stack.append((C,k+1))
        else:raise AssertionError(rec)
    if mode=='verify':assert next(r,None) is None
    print('PASS',mode,'nodes',n,'leaves',leaves,'depth',depth,'minimum dual',minbound,flush=True)
    return out

def main():
    G=geometric_checks();print('OPT',OPT,float(OPT),'fan deficit',G,float(G),'finite support lower',OPT-G,float(OPT-G))
    R=robust_support_bound(F(1,20000));assert R>F(373,1000);print('robust support radius 1/20000 lower',R,float(R))
    path=Path(__file__).with_name('difference_lift14_certificate.b64')
    if len(sys.argv)>2:path=Path(sys.argv[2])
    if len(sys.argv)>1 and sys.argv[1]=='generate':
        records=tree('generate');raw=json.dumps(records,separators=(',',':')).encode();path.write_text(base64.b64encode(zlib.compress(raw,9)).decode()+'\n');print('literal JSON bytes',len(raw),'compressed bytes',path.stat().st_size)
    else:
        records=json.loads(zlib.decompress(base64.b64decode(path.read_text())));tree('verify',records)
if __name__=='__main__':main()
