import itertools as it
from math import comb,gcd
import json,sys,zlib,base64
from collections import defaultdict

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def hull2(pts):
    p=sorted(set(map(tuple,pts)))
    if len(p)<2:return []
    def cross(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    L=[];U=[]
    for x in p:
        while len(L)>1 and cross(L[-2],L[-1],x)<=0:L.pop()
        L.append(x)
    for x in p[::-1]:
        while len(U)>1 and cross(U[-2],U[-1],x)<=0:U.pop()
        U.append(x)
    h=L[:-1]+U[:-1];ans=[]
    for a,b in zip(h,h[1:]+h[:1]):
        u=b[1]-a[1];v=a[0]-b[0];g=gcd(u,v);u//=g;v//=g;w=u*a[0]+v*a[1]
        assert all(u*x+v*y<=w for x,y in p);ans.append((u,v,w))
    return ans
class LP:
    def __init__(self):self.keys=[];self.rows=[];self.rhs=[]
    def var(self,k):i=len(self.keys);self.keys.append(k);return i
    def le(self,terms,b):
        d=defaultdict(int)
        for k,v in terms:
            if v:d[k]+=int(v)
        d={k:v for k,v in d.items() if v}
        if not d:
            if b<0:self.rows.append({});self.rhs.append(int(b))
            return
        self.rows.append(d);self.rhs.append(int(b))
    def eq(self,terms,b):terms=list(terms);self.le(terms,b);self.le(((k,-v) for k,v in terms),-b)
    def combine(self,*exprs):return [(k,a*v) for a,terms in exprs for k,v in terms]
    def mat(self):
        import numpy as np
        from scipy.sparse import csr_matrix
        data=[];ii=[];jj=[]
        for i,row in enumerate(self.rows):
            for k,v in row.items():data.append(v);ii.append(i);jj.append(k)
        return csr_matrix((data,(ii,jj)),shape=(len(self.rows),len(self.keys)),dtype=np.float64)
    def solve(self,cap,seconds=30):
        import numpy as np
        from scipy.optimize import linprog
        from scipy.sparse import csr_matrix
        self.le([(i,1) for i in range(len(self.keys))],cap);A=self.mat();b=np.array(self.rhs,dtype=float)
        p=linprog(np.zeros(len(self.keys)),A_ub=A,b_ub=b,bounds=(0,None),method='highs',options={'time_limit':seconds})
        if p.status==0:return False,p.x
        if p.status!=2:print('STATUS',p.status,p.message,flush=True)
        # Feasibility dual, normalize total weight <=1.
        from scipy.sparse import vstack
        M=vstack([-A.T,csr_matrix(np.ones((1,A.shape[0])))],format='csr')
        q=linprog(b,A_ub=M,b_ub=np.r_[np.zeros(A.shape[1]),1.],bounds=(0,None),method='highs',options={'time_limit':seconds})
        if q.status!=0 or q.fun>=0:return None,(p.status,q.status,q.fun)
        for scale in [10,100,1000,10000,100000,10**6,10**7,10**8,10**9,10**12,10**15]:
            w=[max(0,int(round(x*scale))) for x in q.x];cols=[0]*A.shape[1]
            for i,z in enumerate(w):
                if z:
                    for j,v in self.rows[i].items():cols[j]+=z*v
            deficit=max(0,-min(cols));w[-1]+=deficit
            assert all(x+deficit>=0 for x in cols)
            if sum(z*v for z,v in zip(w,self.rhs))<0:
                g=0
                for z in w:g=gcd(g,z)
                return True,{i:z//g for i,z in enumerate(w) if z}
        return None,(p.status,q.status,q.fun)

def coefficient_hull(vecs):
    n=len(vecs[0]);rows=[]
    for j in range(n):
        rows.append(([(j,1)],max(v[j] for v in vecs)))
        rows.append(([(j,-1)],-min(v[j] for v in vecs)))
    for i,j in it.combinations(range(2,n-1),2):
        for a,b,c in hull2([(v[i],v[j]) for v in vecs]):rows.append(([(i,a),(j,b)],c))
    return rows

def poly_hull(lp,coef,rows):
    for terms,b in rows:lp.le(lp.combine(*[(a,coef[j]) for j,a in terms]),b)

def core_model(n,r,top,vecs):
    m=n-r;lp=LP();H={}
    q=m
    for s in range(q+1):
        for d in range(r-s+1):
            if s==0 and d!=r or s==m and d>0:continue
            H[s,d]=lp.var((s,d))
    def ex(s,j=0,threshold=False):return [(i,int(d>=j) if threshold else C(d,j)) for (t,d),i in H.items() if t==s]
    lp.eq(ex(0),1);lp.eq(ex(1),m)
    # threshold shadow, and local induced clique counts.
    for j in range(r+1):
        for s in range(1,q+1):
            lp.le(lp.combine((s,ex(s,j,True)),(-(m-s+1),ex(s-1,j,True))),0)
        M=m-(j>0);Q=min(q,r-j)
        for s in range(1,q+1):
            if s>Q:lp.eq(ex(s,j),0);continue
            lp.le(lp.combine((s,ex(s,j)),(-(M-s+1),ex(s-1,j))),0)
            if s>=2 and Q>0:lp.le(lp.combine((Q*s,ex(s,j)),(-M*(Q-s+1),ex(s-1,j))),0)
        for d in range(M):
            lp.le(lp.combine((4*d+2-M,ex(2,j)),(-3,ex(3,j))),C(r,j)*M*d*(d+1))
    coef=[[(i,C(d,j-s)) for (s,d),i in H.items() if 0<=j-s<=d] for j in range(r+1)]
    lp.eq(coef[r],top);poly_hull(lp,coef,vecs)
    # exact two root coordinates in Q[x]/(1+2x^2), integer scaled.
    for p in (0,1):lp.eq(lp.combine(*[((-1)**(j//2)*2**(r//2-j//2),coef[j]) for j in range(p,r+1,2)]),0)
    return lp

def exchange_model(n,r,s,vecs):
    a=r-s;d=n-r-s;lp=LP();F={}
    for i,j,l,t in it.product(range(a+1),range(s+1),range(s+1),range(d+1)):
        if j and l and j+l>=s:continue
        k=i+j+l+t
        if k>r or k==r and t>0 or t==d and i>0:continue
        F[i,j,l,t]=lp.var((i,j,l,t))
    def ff(i,j,l,t):return [(F[i,j,l,t],1)] if (i,j,l,t) in F else []
    def summ(fn,wt=lambda i,j,l,t:1):return [(v,wt(i,j,l,t)) for (i,j,l,t),v in F.items() if fn(i,j,l,t)]
    for (i,j,l,t),v in F.items():
        cap=C(a,i)*C(s,j)*C(s,l)*C(d,t)
        if j and l:cap=min(cap,C(a,i)*C(s,j)*C(s-j-1,l)*C(d,t),C(a,i)*C(s,l)*C(s-l-1,j)*C(d,t))
        lp.le([(v,1)],cap)
        if t==0:
            lp.eq(lp.combine((1,ff(i,j,l,t)),(-C(a,i),ff(0,j,l,t))),0)
            if j==0 or l==0:lp.eq([(v,1)],C(a,i)*C(s,j)*C(s,l))
    lp.eq(ff(0,0,0,1),d)
    # The A vertices have a missing neighbor in D, separately for each A vertex.
    lp.le(ff(1,0,0,1),a*(d-1))
    # Inversion into the exact common-neighbor histogram in two complete axes.
    for swap in (False,True):
        def f(i,j,l,t):return ff(i,l,j,t) if swap else ff(i,j,l,t)
        def hist(u,v,l,t):
            return lp.combine(*[((-1)**(i-u+j-v)*C(i,u)*C(j,v),f(i,j,l,t)) for i in range(u,a+1) for j in range(v,s+1)])
        cache={(u,v,l,t):hist(u,v,l,t) for u,v,l,t in it.product(range(a+1),range(s+1),range(s+1),range(d+1))}
        def thr(u,v,l,t):return [z for i in range(u,a+1) for j in range(v,s+1) for z in cache[i,j,l,t]]
        for (u,v,l,t),h in cache.items():
            lp.le([(k,-v0) for k,v0 in h],0)
            # At least u A and v B neighbors is a downward-closed property.
            if l:lp.le(lp.combine((l,thr(u,v,l,t)),(-(s-l+1),thr(u,v,l-1,t))),0)
            if t:lp.le(lp.combine((t,thr(u,v,l,t)),(-(d-t+1),thr(u,v,l,t-1))),0)
        # For fixed A,B subsets, sum clique-profile bounds on common C,D neighborhoods.
        for i,j in it.product(range(a+1),range(s+1)):
            MC=s if j==0 else max(0,s-j-1)
            MD=d-(i>0);M=MC+MD
            Q=r-i-j-(j>0 and i+j<r)
            Q=min(Q,M)
            def mom(k):return [z for l in range(s+1) for t in range(d+1) if l+t==k for z in f(i,j,l,t)]
            for k in range(1,s+d+1):
                if k>Q:lp.eq(mom(k),0);continue
                lp.le(lp.combine((k,mom(k)),(-(M-k+1),mom(k-1))),0)
                if k>=2 and Q:lp.le(lp.combine((Q*k,mom(k)),(-M*(Q-k+1),mom(k-1))),0)
            for z in range(M):lp.le(lp.combine((4*z+2-M,mom(2)),(-3,mom(3))),C(a,i)*C(s,j)*M*z*(z+1))
    # A-neighbor exact marginal depends only on D, since A is complete to B,C.
    def ah(u,j,l,t):return lp.combine(*[((-1)**(i-u)*C(i,u),ff(i,j,l,t)) for i in range(u,a+1)])
    for u,j,l,t in it.product(range(a+1),range(s+1),range(s+1),range(d+1)):
        h=ah(u,j,l,t);lp.le([(k,-v) for k,v in h],0)
        cap=C(s,j)*C(s,l)
        if j and l:cap=min(cap,C(s,j)*C(s-j-1,l),C(s,l)*C(s-l-1,j))
        lp.le(lp.combine((1,h),(-cap,ah(u,0,0,t))),0)
        if j:lp.le(lp.combine((j,h),(-(s-j+1),ah(u,j-1,l,t))),0)
        if l:lp.le(lp.combine((l,h),(-(s-l+1),ah(u,j,l-1,t))),0)
        if t:
            h1=[z for v in range(u,a+1) for z in ah(v,j,l,t)];h0=[z for v in range(u,a+1) for z in ah(v,j,l,t-1)]
            lp.le(lp.combine((t,h1),(-(d-t+1),h0)),0)
    coef=[summ(lambda i,j,l,t:i+j+l+t==k) for k in range(r+1)]
    lp.eq(coef[r],2);poly_hull(lp,coef,vecs)
    for p in (0,1):lp.eq(lp.combine(*[((-1)**(j//2)*2**(r//2-j//2),coef[j]) for j in range(p,r+1,2)]),0)
    return lp

def atlas(d):
    # All labelled graphs, no isomorphism generator or external atlas.
    edges=list(it.combinations(range(d),2));out=defaultdict(set)
    for mask in range(1<<len(edges)):
        adj=[0]*d
        for i,(u,v) in enumerate(edges):
            if mask>>i&1:adj[u]|=1<<v;adj[v]|=1<<u
        polys=[(1,)+(0,)*d]
        for S in range(1,1<<d):
            bit=S&-S;v=bit.bit_length()-1;T=S^bit;p=polys[T];q=polys[T&adj[v]]
            polys.append((1,)+tuple(p[i]+q[i-1] for i in range(1,d+1)))
        out[polys[-1]].update(polys)
    return out

def star_model(n,r,vecs,P,profiles):
    a=r-1;d=n-r-1;q=max(j for j,x in enumerate(P) if x);lp=LP();H={}
    for t,u,w in it.product(range(q+1),range(a+1),range(3)):
        if t==0 and (u,w)!=(a,2):continue
        if t and t+u+(w>0)>=r or t==d and u>0:continue
        H[t,u,w]=lp.var((t,u,w))
    def moment(t,i=0,v=0,th=False):return [(z,(int(u>=i and w>=v) if th else C(u,i)*C(w,v))) for (s,u,w),z in H.items() if s==t]
    for t in range(q+1):lp.eq(moment(t),P[t])
    for i,v in it.product(range(a+1),range(3)):
        for t in range(1,q+1):lp.le(lp.combine((t,moment(t,i,v,True)),(-(d-t+1),moment(t-1,i,v,True))),0)
        M=d-(i>0);Q=max(0,r-1-i-(v>0));poss=sorted(p for p in profiles if p[1]<=M and not any(p[Q+1:]))
        # Every pair of core subset and special subset contributes one profile.
        lam=[(lp.var(('profile',i,v,p)),p) for p in poss]
        for t in range(q+1):lp.eq(lp.combine((1,moment(t,i,v)),(-1,[(z,p[t]) for z,p in lam])),0)
    coef=[[(z,C(u,k-t)+w*C(u,k-t-1)) for (t,u,w),z in H.items()] for k in range(r+1)]
    poly_hull(lp,coef,vecs)
    for p in (0,1):lp.eq(lp.combine(*[((-1)**(j//2)*2**(r//2-j//2),coef[j]) for j in range(p,r+1,2)]),0)
    return lp


def check(lp,cap,w):
    lp.le([(i,1) for i in range(len(lp.keys))],cap)
    cols=[0]*len(lp.keys);rhs=0
    for i,z in w:
        assert 0<=i<len(lp.rows) and isinstance(z,int) and z>0
        for j,v in lp.rows[i].items():cols[j]+=z*v
        rhs+=z*lp.rhs[i]
    assert all(x>=0 for x in cols) and rhs<0,(min(cols),rhs)

def models(v8,v9):
    assert len(v8)==437 and len(set(v8))==437 and len(v9)==20979 and len(set(v9))==20979
    assert all(len(v)==9 and v[:2]==(1,16) for v in v8) and all(len(v)==10 and v[:2]==(1,16) for v in v9)
    assert {v[-1] for v in v8}=={2,4} and {v[-1] for v in v9}=={2,4}
    for r,V,top in [(8,v8,2),(8,v8,4),(9,v9,4)]:
        hull=coefficient_hull([v for v in V if v[-1]==top]);yield f'core-{r}-{top}',core_model(16,r,top,hull),2**(16-r)
    hull=coefficient_hull([v for v in v9 if v[-1]==2])
    for s in range(2,7):yield f'exchange-{s}',exchange_model(16,9,s,hull),2**16
    A=atlas(6);assert len(A)==54
    for i,(P,S) in enumerate(sorted(A.items())):yield f'star-{i}',star_model(16,9,hull,P,S),2**6+2**10

def main():
    assert len(sys.argv)==5 and sys.argv[1] in ('generate','replay')
    mode,vec8,vec9,journal=sys.argv[1:]
    read=lambda p:[tuple(map(int,l.split())) for l in open(p) if l.strip()]
    v8,v9=read(vec8),read(vec9)
    if mode=='replay':records=json.loads(zlib.decompress(base64.b64decode(open(journal,'rb').read())))
    else:records={}
    done=[]
    for name,p,cap in models(v8,v9):
        if mode=='generate':
            good,w=p.solve(cap);assert good is True,(name,good,w)
            records[name]=[[i,z] for i,z in sorted(w.items())]
            # solve() already checked this multiplier against every exact column.
        else:check(p,cap,records[name])
        done.append(name);print(name,'PASS',flush=True)
    assert len(done)==62 and set(done)==set(records)
    if mode=='generate':open(journal,'wb').write(base64.b64encode(zlib.compress(json.dumps(records,separators=(',',':')).encode(),9))+b'\n')
    print('All 62 exact Farkas certificates PASS')
if __name__=='__main__':main()
