import itertools,time
from collections import defaultdict
import math
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
C=math.comb

class LP:
    def __init__(self,r,k,s,h):
        self.r=r;self.k=k;self.s=s;self.h=h;self.a=a=r-s;self.d=d=k-s;self.n=r+k
        self.keys=[]
        for i,j,l,t in itertools.product(range(a+1),range(s+1),range(s+1),range(d+1)):
            if j+l>s or i+j+l+t>r:continue
            if t==d and i and d:continue
            if i+j+l+t==r and (j+t>s or l+t>s):continue
            self.keys.append((i,j,l,t))
        self.idx={x:i for i,x in enumerate(self.keys)}
        self.N=len(self.keys);self.rows=[];self.b=[];self.names=[];self.cache={}
    def term(self,x,m=1):return {self.idx[x]:m} if x in self.idx else {}
    def add(self,*terms):
        z=defaultdict(int)
        for x,m in terms:
            for i,a in x.items():z[i]+=m*a
        return {i:a for i,a in z.items() if a}
    def le(self,x,b,name=''):
        x={i:a for i,a in x.items() if a}
        if not x and b>=0:return
        self.rows.append(x);self.b.append(b);self.names.append(name)
    def ge(self,x,b=0,name=''):self.le({i:-a for i,a in x.items()},-b,name)
    def eq(self,x,b,name=''):self.le(x,b,name);self.ge(x,b,name)
    def c(self,k):return {i:1 for i,x in enumerate(self.keys) if sum(x)==k}
    def hist(self,axes,counts,other):
        z={};maxs=(self.a,self.s,self.s,self.d)
        for vals in itertools.product(*(range(c,maxs[ax]+1) for c,ax in zip(counts,axes))):
            x=list(other);m=1
            for ax,c,v in zip(axes,counts,vals):x[ax]=v;m*=(-1)**(v-c)*C(v,c)
            if tuple(x) in self.idx:z[self.idx[tuple(x)]]=m
        return z
    def tail(self,axes,counts,other):
        key=(axes,counts,other)
        if key in self.cache:return self.cache[key]
        maxs=(self.a,self.s,self.s,self.d)
        z=self.add(*[(self.hist(axes,c,other),1) for c in itertools.product(*(range(c,maxs[ax]+1) for c,ax in zip(counts,axes)))])
        self.cache[key]=z;return z
    def build(self):
        a,s,d,r,k,n=self.a,self.s,self.d,self.r,self.k,self.n
        for x in self.keys:
            i,j,l,t=x
            self.le(self.term(x),C(a,i)*C(s,j)*C(s-j,l)*C(d,t),'matching cap')
            if not t:
                self.eq(self.add((self.term(x),1),(self.term((0,j,l,0)),-C(a,i))),0,'common A factor')
                if not l:self.eq(self.term(x),C(a,i)*C(s,j),'core AB')
                if not j:self.eq(self.term(x),C(a,i)*C(s,l),'core AC')
        if d:self.eq(self.term((0,0,0,1)),d,'D vertices')
        self.le(self.term((1,0,0,1)),a*(d-1),'no isolated A vertex')
        for axes,otheraxis in [((0,1),2),((0,2),1)]:
            for v,t in itertools.product(range(s+1),range(d+1)):
                oth=[0,0,0,t];oth[otheraxis]=v;oth=tuple(oth)
                for c0,c1 in itertools.product(range(a+1),range(s+1)):
                    cs=(c0,c1);H=self.hist(axes,cs,oth);self.ge(H,0,'joint histogram')
                    T=self.tail(axes,cs,oth)
                    for ax,size in ((otheraxis,s),(3,d)):
                        if oth[ax]==0:continue
                        prev=list(oth);prev[ax]-=1
                        self.le(self.add((T,oth[ax]),(self.tail(axes,cs,tuple(prev)),-(size-oth[ax]+1))),0,'joint tail shadow')
        for j,l,t in itertools.product(range(s+1),range(s+1),range(d+1)):
            if j+l>s:continue
            for u in range(a+1):
                H=self.hist((0,),(u,),(0,j,l,t));self.ge(H,0,'A histogram')
                base=self.hist((0,),(u,),(0,0,0,t))
                self.le(self.add((H,1),(base,-C(s,j)*C(s-j,l))),0,'A histogram cap')
                self.le(self.add((H,1),(self.term((0,j,l,0)),-C(d,t))),0,'A histogram global cap')
                for ax,size in ((1,s),(2,s),(3,d)):
                    oth=(0,j,l,t);v=oth[ax]
                    if v:
                        prev=list(oth);prev[ax]-=1
                        if ax!=3:self.le(self.add((H,v),(self.hist((0,),(u,),tuple(prev)),-(size-v+1))),0,'A exact B/C shadow')
                        else:self.le(self.add((self.tail((0,),(u,),oth),v),(self.tail((0,),(u,),tuple(prev)),-(size-v+1))),0,'A tail D shadow')
        for axes,otheraxis in [((0,1),2),((0,2),1)]:
            for i,j in itertools.product(range(a+1),range(s+1)):
                p=[]
                for m in range(0,s+d+1):
                    z={}
                    for v in range(s+1):
                        t=m-v
                        if t<0 or t>d:continue
                        x=[0,0,0,t];x[0]=i;x[axes[1]]=j;x[otheraxis]=v
                        z.update(self.term(tuple(x)))
                    p.append(z)
                for x in range(s+d):
                    if len(p)<4:continue
                    self.le(self.add((p[2],4*x+2-(s+d)),(p[3],-3)),C(a,i)*C(s,j)*(s+d)*x*(x+1),'local Goodman')
        self.eq(self.c(0),1,'empty');self.eq(self.c(1),n,'vertices')
        self.le(self.c(2),C(n,2)-(n-1),'connected edge cap')
        self.ge(self.c(r),2,'two maximum cliques')
        for m in range(2,r+1):
            self.ge(self.c(m),2*C(r,m)-C(a,m) if m<=a else 2*C(r,m),'two core lower')
        for x in range(n-1):
            self.le(self.add((self.c(2),4*x+2-n),(self.c(3),-3)),n*x*(x+1)-(n-2),'connected Goodman')
        for parity in (0,1):
            z={}
            for m in range(parity,r+1,2):
                for i in self.c(m):z[i]=(-1)**(m//2)*self.h**(r//2-m//2)
            self.eq(z,0,'exact root')
        self.le({i:1 for i in range(self.N)},1<<n,'sum cap')
    def solve(self,extra=()):
        rows=self.rows+[x for x,b in extra];bs=self.b+[b for x,b in extra]
        ind=[];data=[];ptr=[0]
        for row in rows:
            for i,x in row.items():ind.append(i);data.append(x)
            ptr.append(len(ind))
        A=csr_matrix((np.array(data,dtype=np.float64),ind,ptr),shape=(len(rows),self.N))
        b=np.array(bs,dtype=np.float64)
        res=linprog(np.zeros(self.N),A_ub=A,b_ub=b,bounds=(0,None),method='highs')
        if res.status!=2:return res,None
        dual=linprog(b,A_ub=-A.T,b_ub=np.zeros(self.N),A_eq=np.ones((1,len(rows))),b_eq=[1],bounds=(0,None),method='highs')
        if not dual.success or dual.fun>=-1e-10:return res,None
        for scale in (10**6,10**9,10**12,10**15):
            w=[max(0,round(float(x)*scale)) for x in dual.x];col=[0]*self.N
            for wi,row in zip(w,rows):
                if wi:
                    for j,v in row.items():col[j]+=wi*v
            deficit=max(0,-min(col));w[len(self.rows)-1]+=deficit
            assert all(x+deficit>=0 for x in col)
            rhs=sum(wi*b for wi,b in zip(w,bs))
            if rhs<0:return res,(sum(x>0 for x in w),rhs,w)
        return res,None

def main():
    r,k,h=9,8,2
    for s in range(3,8):
        st=time.time();p=LP(r,k,s,h);p.build();res,cert=p.solve()
        assert res.status==2 and cert is not None, (s,res.message)
        w=cert[2];assert len(w)==len(p.rows) and all(x>=0 for x in w)
        col=[0]*p.N
        for wi,row in zip(w,p.rows):
            for i,x in row.items():col[i]+=wi*x
        rhs=sum(wi*b for wi,b in zip(w,p.b))
        assert min(col)>=0 and rhs<0
        print('s',s,'vars',p.N,'rows',len(p.rows),'support',sum(x>0 for x in w),'rhs',rhs,'seconds',round(time.time()-st,3),flush=True)
if __name__=='__main__':main()
