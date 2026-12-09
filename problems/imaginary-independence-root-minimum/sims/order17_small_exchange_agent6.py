import itertools,math,time,sys
from collections import defaultdict
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
from order17_exchange_agent6 import hull2,C

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s:break
        s=(s-1)&mask

def poly_masks(b,edges):
    adj=[0]*b
    for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
    clique=[False]*(1<<b);clique[0]=True
    for m in range(1,1<<b):
        x=m&-m;i=x.bit_length()-1;rest=m^x;clique[m]=clique[rest] and rest&~adj[i]==0
    return clique

class Model:
    def __init__(self,r,k,s,top,x=0):
        self.r,self.k,self.s,self.top,self.x=r,k,s,top,x
        if s==1:
            self.a=r-1;self.b=top;self.d=k+1-top;self.edges=[]
        else:
            assert s==2;self.a=r-2;self.b=4;self.d=k-2;self.edges=[(0,1),(2,3)]+[(j,j+2) for j in range(x)]
        a,b,d=self.a,self.b,self.d;self.full=(1<<b)-1;self.clique=clique=poly_masks(b,self.edges)
        edge_set={tuple(sorted(e)) for e in self.edges}
        perms=[p for p in itertools.permutations(range(b)) if {tuple(sorted((p[i],p[j]))) for i,j in self.edges}==edge_set and (s==1 or {frozenset(p[:2]),frozenset(p[2:])}=={frozenset((0,1)),frozenset((2,3))})]
        orb=[];seen=set()
        for w in range(1<<b):
            if w in seen:continue
            v={sum(1<<p[i] for i in range(b) if w>>i&1) for p in perms};seen|=v;orb.append(tuple(sorted(v)))
        self.orb=orb;self.reps=[v[0] for v in orb];self.q=len(orb)
        self.mult=[[sum(1 for v in o if v&~w==0) for w in self.reps] for o in orb]
        self.jp=[];self.omega=[]
        for w in self.reps:
            cnt=[0]*(b+1)
            for v in subsets(w):
                if clique[v]:cnt[v.bit_count()]+=1
            self.jp.append(cnt);self.omega.append(max(i for i,v in enumerate(cnt) if v))
        self.keys=[]
        for t in range(d+1):
            for u in range(a+1):
                for j,w in enumerate(self.reps):
                    if t==0 and (u!=a or w!=self.full):continue
                    if t==d and t and u:continue
                    if t+u+self.omega[j]>r:continue
                    if s==1 and t and t+u+self.omega[j]>=r:continue
                    if s==2 and t and t+u+self.omega[j]==r:
                        if any(clique[v] and t+u+v.bit_count()==r and max((v&3).bit_count(),(v&12).bit_count())+t>2 for w0 in self.orb[j] for v in subsets(w0)):continue
                    self.keys.append((t,u,j))
        self.N=len(self.keys);self.idx={x:i for i,x in enumerate(self.keys)};self.rows=[];self.bs=[];self.cforms=[{} for _ in range(r+1)]
        for i,(t,u,j) in enumerate(self.keys):
            for l,c in enumerate(self.jp[j]):
                if c:
                    for v in range(u+1):
                        m=t+l+v
                        if m<=r:self.cforms[m][i]=self.cforms[m].get(i,0)+c*C(u,v)
        self.cache={}
    def mix(self,*terms):
        z=defaultdict(int)
        for a,w in terms:
            for i,v in a.items():z[i]+=w*v
        return {i:v for i,v in z.items() if v}
    def le(self,a,b):
        if a or b<0:self.rows.append(a);self.bs.append(b)
    def eq(self,a,b):self.le(a,b);self.le(self.mix((a,-1)),-b)
    def form(self,t,i,v,tail=False):
        key=(t,i,v,tail)
        if key not in self.cache:
            self.cache[key]={j:(self.mult[v][w]*(int(u>=i) if tail else C(u,i))) for j,(tt,u,w) in enumerate(self.keys) if tt==t and u>=i and self.mult[v][w]}
        return self.cache[key]
    def build(self,V):
        a,b,d,r=self.a,self.b,self.d,self.r;n=r+self.k
        for t in range(d+1):self.le({i:1 for i,(tt,u,j) in enumerate(self.keys) if tt==t},C(d,t))
        self.eq({i:1 for i,(t,u,j) in enumerate(self.keys) if t==0},1);self.eq({i:1 for i,(t,u,j) in enumerate(self.keys) if t==1},d)
        for i in range(a+1):
            for v in range(self.q):
                T=[self.form(t,i,v,True) for t in range(d+1)]
                for t in range(1,d+1):self.le(self.mix((T[t],t),(T[t-1],-(d-t+1))),0)
                M=[self.form(t,i,v) for t in range(d+1)]
                D=d-(i>0);Q=max(0,min(D,r-i-self.omega[v]-(self.s==1)))
                self.le(self.mix((M[1],1),(M[0],-D)),0)
                for t in range(1,d+1):
                    if t>Q:self.eq(M[t],0)
                    elif t>=2:
                        self.le(self.mix((M[t],t),(M[t-1],-(D-t+1))),0)
                        self.le(self.mix((M[t],Q*t),(M[t-1],-D*(Q-t+1))),0)
                if d>=3:
                    for x in range(D+1):self.le(self.mix((M[2],4*x+2-D),(M[3],-3),(M[0],-D*x*(x+1))),0)
        self.eq(self.cforms[0],1);self.eq(self.cforms[1],n);self.eq(self.cforms[r],self.top);self.le(self.cforms[2],C(n,2)-(n-1))
        for x in range(n-1):self.le(self.mix((self.cforms[2],4*x+2-n),(self.cforms[3],-3)),n*x*(x+1)-(n-2))
        for p in (0,1):self.eq(self.mix(*[(self.cforms[j],(-1)**(j//2)*2**(r//2-j//2)) for j in range(p,r+1,2)]),0)
        for j in range(2,r+1):self.le(self.cforms[j],max(v[j] for v in V));self.le(self.mix((self.cforms[j],-1)),-min(v[j] for v in V))
        for i,j in itertools.combinations(range(2,r+1),2):
            for u,v,w in hull2([(a[i],a[j]) for a in V]):
                assert all(u*a[i]+v*a[j]<=w for a in V);self.le(self.mix((self.cforms[i],u),(self.cforms[j],v)),w)
        self.sumrow=len(self.rows);self.le({i:1 for i in range(self.N)},1<<d)
    def extend_profiles(self,P,profiles):
        a,b,d,r=self.a,self.b,self.d,self.r
        self.rows.pop();self.bs.pop()
        for t in range(d+1):self.eq({i:1 for i,(tt,u,j) in enumerate(self.keys) if tt==t},P[t])
        for i in range(a+1):
            for v,w in enumerate(self.reps):
                if i==0 and w==0:continue
                D=d-(i>0);Q=max(0,min(D,r-i-self.omega[v]-(self.s==1)))
                if self.s==2 and Q>0 and i+Q+self.omega[v]==r and any(self.clique[x] and x.bit_count()==self.omega[v] and Q+max((x&3).bit_count(),(x&12).bit_count())>2 for x in subsets(w)):Q-=1
                allowed=[p for p in profiles if p[1]<=D and all(p[t]==0 for t in range(Q+1,d+1))]
                assert allowed
                ids=list(range(self.N,self.N+len(allowed)));self.N+=len(allowed)
                for t in range(d+1):self.eq(self.mix((self.form(t,i,v),1),({j:p[t] for j,p in zip(ids,allowed) if p[t]},-1)),0)
        self.sumrow=len(self.rows);self.le({i:1 for i in range(self.N)},(1<<d)+(1<<(a+b)))
    def solve(self,extra=()):
        rows=self.rows+[a for a,b in extra];bs=self.bs+[b for a,b in extra];ptr=[0];ind=[];val=[]
        for row in rows:
            for i,v in row.items():ind.append(i);val.append(v)
            ptr.append(len(ind))
        A=csr_matrix((np.array(val,dtype=np.float64),ind,ptr),shape=(len(rows),self.N));b=np.array(bs,dtype=float)
        res=linprog(np.zeros(self.N),A_ub=A,b_ub=b,bounds=(0,None),method='highs')
        if res.status==0:return res,None
        z=linprog(b,A_ub=-A.T,b_ub=np.zeros(self.N),A_eq=np.ones((1,len(rows))),b_eq=[1],bounds=(0,None),method='highs')
        if not z.success:return res,None
        for scale in [10**6,10**9,10**12,10**15]:
            w=[max(0,round(float(x)*scale)) for x in z.x];col=[0]*self.N
            for wi,row in zip(w,rows):
                if wi:
                    for i,v in row.items():col[i]+=wi*v
            w[self.sumrow]+=max(0,-min(col));col=[0]*self.N
            for wi,row in zip(w,rows):
                if wi:
                    for i,v in row.items():col[i]+=wi*v
            rhs=sum(wi*x for wi,x in zip(w,bs))
            if min(col)>=0 and rhs<0:return res,(sum(x>0 for x in w),rhs)
        return res,None

def atlas(d):
    f=iter(open(f'/tmp/atlas6-{d}.txt'))
    out=[]
    for l in f:
        a=list(map(int,l.split()));assert len(a)==d+2
        P=a[:-1];qs=[list(map(int,next(f).split())) for _ in range(a[-1])];assert P in qs
        out.append((P,qs))
    assert len(out)=={6:54,7:152,8:471}[d]
    return out

def main():
    V=[list(map(int,l.split())) for l in open('/tmp/v8.txt') if l.startswith('1 ')];assert len(V)==3326
    cases=[(1,2,0),(1,4,0),(2,2,0),(2,4,0),(2,4,1),(2,4,2)]
    if len(sys.argv)>1:cases=[cases[int(sys.argv[1])]]
    for s,top,x in cases:
        t=time.time();m=Model(8,9,s,top,x);W=[v for v in V if v[8]==top];m.build(W);res,cert=m.solve()
        print(s,top,x,m.N,len(m.rows),res.status,cert,'time',round(time.time()-t,2),flush=True)
        if cert:continue
        n=0
        for ind,(P,qs) in enumerate(atlas(m.d)):
            mm=Model(8,9,s,top,x);mm.build(W);mm.extend_profiles(P,qs);res,cert=mm.solve()
            assert cert is not None,(s,top,x,ind,P,res.message)
            n+=1
        print('DONE',s,top,x,n,'time',round(time.time()-t,2),flush=True)
if __name__=='__main__':main()
