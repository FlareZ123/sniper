from math import comb
n=11; N=1024
rows=[(0,0)]+[(r,k) for r in range(2,n+1) for k in range(0,r+1,2) if r!=2 or k==2]
# variables R(r,k), Q(r,k) for Z and S respectively, and H odd, G odd (k >=3).
odd=list(range(3,n+1,2)); nr=len(rows); no=len(odd); nv=2*nr+2*no
R=0; Q=nr; H=2*nr; G=H+no

def system(D,m,a,p):
 z=D-a; q=p+5*(z-m); e=11*m-(N-D)-a-2*p
 eq=[]; eb=[]; ub=[]; ubb=[]
 def add(target,B,terms,b):
  v=[0]*nv
  for i,c in terms: v[i]+=c
  target.append(v); B.append(b)
 def E(terms,b):add(eq,eb,terms,b)
 def U(terms,b):add(ub,ubb,terms,b)
 def row(off,fn):return [(off+i,fn(r,k)) for i,(r,k) in enumerate(rows)]
 def od(off,fn):return [(off+i,fn(k)) for i,k in enumerate(odd)]
 E(row(R,lambda r,k:1),z); E(row(Q,lambda r,k:1),m)
 E(row(R,lambda r,k:k),e); E(row(Q,lambda r,k:k),e)
 E(od(H,lambda k:1),a); E(od(H,lambda k:(k-1)//2),p); E(od(G,lambda k:(k-1)//2),q)
 E(row(R,lambda r,k:r)+od(G,lambda k:-1),11*z-N+m)
 E(row(Q,lambda r,k:r),11*m-N+D)
 # Shared anomaly budget; g counts possible bad type-3 vertices.
 for off,other,an,anum,pp in [(R,Q,H,a,p),(Q,R,G,None,q)]:
  cost=lambda r,k:3*(r==0)+2*(r==3 and k==0)-2*(3*((r-k)//3)+((r-k)%3)//2 if k>0 else 0)
  if anum is None: U(row(off,cost)+od(an,lambda k:-3*((11-k)//2)),0)
  else: U(row(off,cost),3*(5*anum-pp))
  # Original charge
  U(row(off,lambda r,k:int(r==0))+od(an,lambda k:-(11-k)//2),0)
  # capacities
  for j in range(2,12):
   if j%2==0:
    U(row(other,lambda r,k:k if k>=j else 0)+row(off,lambda r,k:-k if r>=j else 0),0)
   else:
    # anomalies opposite to off: for R use G, for Q use H
    opposite=G if off==R else H
    U(od(opposite,lambda k:k if k>=j else 0)+row(off,lambda r,k:-(r-k) if r>=j else 0),0)
 # new tighter Fourier inequality using actual internal degree distributions
 M=m+z
 U(row(R,lambda r,k:-128*(comb(r,2)+comb(k,2))),640*M-256*e+128*a*(a-1)-3*M*M)
 # actual distance-2 counts, exact both sides:
 U(row(R,lambda r,k:-128*comb(k,2))+row(Q,lambda r,k:-128*comb(k,2))+od(H,lambda k:-128*comb(k,2))+od(G,lambda k:-128*comb(k,2)),640*M-256*e-3*M*M)
 # cancellation inequality with actual opposite degrees
 U(row(Q,lambda r,k:comb(k,2))+od(G,lambda k:comb(k,2))+od(H,lambda k:comb(k,2))+row(R,lambda r,k:-comb(r,2)),a*(a-1))
 return eq,eb,ub,ubb

def profiles(D):
 F=[0]*1000
 for s in range(1,len(F)):
  F[s]=max([F[s-1]]+[F[s-(2*r+k-6)]+comb(r,2)+comb(k,2)-r for r,k in rows[1:] if 0<2*r+k-6<=s])
 for m in range(0,D+1):
  for a in range(D+1):
   z=D-a
   if (m-z)%2:continue
   for p in range(a,5*a+1):
    q=p+5*(z-m); e=11*m-(N-D)-a-2*p;delta=3*(9*D+m+a-2*p-N)
    if q<0 or e<0 or e%2 or delta<0 or 18*p>10*(10*D-N):continue
    M=m+z;T=11*z-N+m+q+F[delta]+a*(a-1)
    if 3*M*M<=640*M-256*e+128*T:yield m,a,p

def certificate(eq, eb, ub, ubb, given=None):
    # Convert Ax<=b to Ax+s=b. All original counts are <=N.
    U=[N]*nv
    nr=len(ub)
    mat=[v+[0]*nr for v in eq]
    for i,(v,b) in enumerate(zip(ub,ubb)):
        U.append(max(0,b+N*sum(-c for c in v if c<0)))
        mat.append(v+[int(i==j) for j in range(nr)])
    B=eb+ubb
    def gap(y):
        assert len(y)==len(B) and all(type(v) is int for v in y)
        return sum(a*b for a,b in zip(y,B))-sum(u*max(0,sum(a*c for a,c in zip(y,col))) for u,col in zip(U,zip(*mat)))
    if given is None:
        import numpy as np
        from scipy.optimize import linprog
        nr=len(B); nc=len(U)
        M=np.array(mat,dtype=np.int64)
        res=linprog(np.r_[np.zeros(nc),np.ones(2*nr)],A_eq=np.c_[M,np.eye(nr),-np.eye(nr)],b_eq=B,bounds=(0,None),method='highs')
        assert res.success
        if res.fun<=1e-8:return None
        for scale in [10**7,10**8,10**9,10**10]:
            y=[round(float(t)*scale) for t in res.eqlin.marginals]
            if gap(y)>0:break
        else:raise AssertionError('no exact separation recovered')
    else:y=given
    g=gap(y);assert g>0,g
    return y,g

if __name__=='__main__':
    import argparse,json
    ap=argparse.ArgumentParser();ap.add_argument('--read');ap.add_argument('--write');args=ap.parse_args()
    known=json.load(open(args.read)) if args.read else None
    certs={}; mingap=None
    for D,expected in [(103,1),(104,77)]:
        count=0
        for m,a,p in profiles(D):
            key=','.join(map(str,(D,m,a,p)));count+=1
            ans=certificate(*system(D,m,a,p),given=None if known is None else known[key])
            assert ans is not None,('not excluded',key)
            y,g=ans;certs[key]=y;mingap=g if mingap is None else min(mingap,g)
        assert count==expected,(D,count)
        print(D,count,'exact exclusions')
    if known is not None:assert set(known)==set(certs)
    if args.write:
        with open(args.write,'w') as f:json.dump(certs,f,separators=(',',':'),sort_keys=True)
    print('PASS',len(certs),'minimum integer gap',mingap)
