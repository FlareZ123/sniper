import itertools,math,time,sys
from collections import defaultdict
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
C=math.comb

def hull2(vals):
    p=sorted(set(vals))
    if len(p)<2:return []
    def chain(pts):
        q=[]
        for z in pts:
            while len(q)>1 and (q[-1][0]-q[-2][0])*(z[1]-q[-1][1])-(q[-1][1]-q[-2][1])*(z[0]-q[-1][0])<=0:q.pop()
            q.append(z)
        return q
    h=chain(p)[:-1]+chain(p[::-1])[:-1]
    return [(v[1]-u[1],u[0]-v[0],(v[1]-u[1])*u[0]+(u[0]-v[0])*u[1]) for u,v in zip(h,h[1:]+h[:1])]

class Model:
    def __init__(self,r,k,s):
        self.r,self.k,self.s=r,k,s; self.a,self.d=a,d=r-s,k-s
        self.sizes=(a,s,s,d);self.keys=[x for x in itertools.product(*(range(v+1) for v in self.sizes)) if sum(x)<=r and x[1]+x[2]<=s and not (x[0] and x[3]==d and d>0) and not(sum(x)==r and max(x[1],x[2])+x[3]>s)]
        self.ids={x:i for i,x in enumerate(self.keys)};self.rows=[];self.bs=[];self.hist_cache={};self.tail_cache={}
    def f(self,*key):return {self.ids[key]:1} if key in self.ids else {}
    def mix(self,*terms):
        z=defaultdict(int)
        for a,w in terms:
            for i,v in a.items():z[i]+=w*v
        return {i:v for i,v in z.items() if v}
    def le(self,a,b):
        if a or b<0:self.rows.append(a);self.bs.append(b)
    def ge(self,a,b=0):self.le(self.mix((a,-1)), -b)
    def eq(self,a,b):self.le(a,b);self.ge(a,b)
    def coeff(self,m):return {i:1 for i,x in enumerate(self.keys) if sum(x)==m}
    def hist(self,axes,u,base):
        key=(axes,u,base)
        if key in self.hist_cache:return self.hist_cache[key]
        ans={}
        for x in itertools.product(*(range(v,self.sizes[i]+1) for i,v in zip(axes,u))):
            v=list(base);c=1
            for i,t,j in zip(axes,u,x):v[i]=j;c*=(-1)**(j-t)*C(j,t)
            if tuple(v) in self.ids:ans[self.ids[tuple(v)]]=c
        self.hist_cache[key]=ans;return ans
    def tail(self,axes,u,base):
        key=(axes,u,base)
        if key not in self.tail_cache:self.tail_cache[key]=self.mix(*[(self.hist(axes,v,base),1) for v in itertools.product(*(range(j,self.sizes[i]+1) for i,j in zip(axes,u)))])
        return self.tail_cache[key]
    def build(self):
        a,s,d,r,k=self.a,self.s,self.d,self.r,self.k;n=r+k
        for x in self.keys:
            i,j,l,t=x
            self.le(self.f(*x),C(a,i)*C(s,j)*C(s-j,l)*C(d,t))
            if t==0:
                self.eq(self.mix((self.f(*x),1),(self.f(0,j,l,0),-C(a,i))),0)
                if j==0 or l==0:self.eq(self.f(*x),C(a,i)*C(s,j+l))
        self.eq(self.f(0,0,0,1),d)
        if a:self.le(self.f(1,0,0,1),a*(d-1))
        for anch,opp in [(1,2),(2,1)]:
            for l,t in itertools.product(range(s+1),range(d+1)):
                base=[0,0,0,t];base[opp]=l;base=tuple(base)
                for i,j in itertools.product(range(a+1),range(s+1)):
                    axes=(0,anch);u=(i,j);H=self.hist(axes,u,base);self.ge(H)
                    T=self.tail(axes,u,base)
                    for ax in (opp,3):
                        v=base[ax]
                        if v:
                            prev=list(base);prev[ax]-=1
                            self.le(self.mix((T,v),(self.tail(axes,u,tuple(prev)),-(self.sizes[ax]-v+1))),0)
        for j,l,t in itertools.product(range(s+1),range(s+1),range(d+1)):
            if j+l>s:continue
            for u in range(a+1):
                b=(0,j,l,t);H=self.hist((0,),(u,),b);self.ge(H)
                self.le(self.mix((H,1),(self.hist((0,),(u,),(0,0,0,t)),-C(s,j)*C(s-j,l))),0)
                self.le(self.mix((H,1),(self.f(0,j,l,0),-C(d,t))),0)
                for ax in (1,2,3):
                    if not b[ax]:continue
                    v=list(b);v[ax]-=1
                    if ax==3:L,R=self.tail((0,),(u,),b),self.tail((0,),(u,),tuple(v))
                    else:L,R=H,self.hist((0,),(u,),tuple(v))
                    self.le(self.mix((L,b[ax]),(R,-(self.sizes[ax]-b[ax]+1))),0)
        for anch,opp in [(1,2),(2,1)]:
            for i,j in itertools.product(range(a+1),range(s+1)):
                size=s+d;counts=[]
                for m in range(size+1):
                    terms=[]
                    for l in range(s+1):
                        t=m-l
                        if 0<=t<=d:
                            x=[i,0,0,t];x[anch]=j;x[opp]=l;terms.append((self.f(*x),1))
                    counts.append(self.mix(*terms))
                M=s-j+d; cap=r-i-j
                for m in range(1,len(counts)-1):
                    self.le(self.mix((counts[m+1],m+1),(counts[m],-(max(0,M-m)))),0)
                    if cap>=m+1:self.le(self.mix((counts[m+1],cap*(m+1)),(counts[m],-M*(cap-m))),0)
                if size>=3:
                    for x in range(M+1):self.le(self.mix((counts[2],4*x+2-M),(counts[3],-3),(counts[0],-M*x*(x+1))),0)
        self.eq(self.coeff(0),1);self.eq(self.coeff(1),n);self.le(self.coeff(2),C(n,2)-(n-1));self.ge(self.coeff(r),2)
        for j in range(2,r+1):self.ge(self.coeff(j),2*C(r,j)-C(a,j) if j<=a else 2*C(r,j))
        for x in range(n-1):self.le(self.mix((self.coeff(2),4*x+2-n),(self.coeff(3),-3)),n*x*(x+1)-(n-2))
        for p in (0,1):self.eq(self.mix(*[(self.coeff(j),(-1)**(j//2)*2**(r//2-j//2)) for j in range(p,r+1,2)]),0)
        self.sumrow=len(self.rows);self.le({i:1 for i in range(len(self.keys))},1<<n)
    def box(self,V):
        out=[]
        for j in range(2,self.r+1):
            out.extend([(self.coeff(j),max(v[j] for v in V)),(self.mix((self.coeff(j),-1)),-min(v[j] for v in V))])
        for i,j in itertools.combinations(range(2,self.r+1),2):
            for a,b,c in hull2([(v[i],v[j]) for v in V]):
                assert all(a*v[i]+b*v[j]<=c for v in V)
                out.append((self.mix((self.coeff(i),a),(self.coeff(j),b)),c))
        return out
    def solve(self,extra=()):
        rows=self.rows+[a for a,b in extra];bs=self.bs+[b for a,b in extra];ptr=[0];ind=[];val=[]
        for row in rows:
            for i,v in row.items():ind.append(i);val.append(v)
            ptr.append(len(ind))
        N=len(self.keys);A=csr_matrix((np.array(val,dtype=np.float64),ind,ptr),shape=(len(rows),N));b=np.array(bs,dtype=float)
        res=linprog(np.zeros(N),A_ub=A,b_ub=b,bounds=(0,None),method='highs')
        if res.status==0:return res,None
        z=linprog(b,A_ub=-A.T,b_ub=np.zeros(N),A_eq=np.ones((1,len(rows))),b_eq=[1],bounds=(0,None),method='highs')
        if not z.success:return res,None
        for scale in [10**6,10**9,10**12,10**15]:
            w=[max(0,round(float(x)*scale)) for x in z.x];col=[0]*N
            for wi,row in zip(w,rows):
                if wi:
                    for i,v in row.items():col[i]+=wi*v
            w[self.sumrow]+=max(0,-min(col));col=[0]*N
            for wi,row in zip(w,rows):
                if wi:
                    for i,v in row.items():col[i]+=wi*v
            rhs=sum(wi*x for wi,x in zip(w,bs))
            if min(col)>=0 and rhs<0:return res,(sum(x>0 for x in w),rhs)
        return res,None

def main():
    V=[list(map(int,l.split())) for l in open('/tmp/v8.txt') if l.startswith('1 ')];assert len(V)==3326
    for s in map(int,sys.argv[1:] or range(1,9)):
        t=time.time();m=Model(8,9,s);m.build()
        for top in ([6] if s<3 else [2,4,6]):
            W=[v for v in V if v[8]==top];out=m.box(W);res,cert=m.solve(out)
            assert cert is not None,(s,top,res.message)
            print('s',s,'top',top,'vars',len(m.keys),'rows',len(m.rows)+len(out),'status',res.status,'cert',cert,'time',round(time.time()-t,2),flush=True)
if __name__=='__main__':main()
