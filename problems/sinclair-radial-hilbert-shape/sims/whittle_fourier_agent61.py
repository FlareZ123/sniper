#!/usr/bin/env python3
"""Fourier-block radial Hilbert profiles of prime-field Whittle lifts.
Exact Fraction backend is the default in replay; modular mode is heuristic only.
"""
from fractions import Fraction as Q
import numpy as np
import argparse,random,time
P=1000003

def bits(a):
    while a:
        l=a&-a;yield l.bit_length()-1;a^=l

class Field:
    def __init__(self,q,r):
        assert q>=2 and all(q%i for i in range(2,int(q**0.5)+1))
        self.q=q;self.r=r;self.N=q**r
        if q==2:self.add=lambda a,b:a^b;self.mul=lambda a,c:a if c else 0
        else:
            ds=np.array([[(v//q**i)%q for i in range(r)] for v in range(self.N)],dtype=np.int16)
            pw=np.array([q**i for i in range(r)],dtype=np.int32)
            self.M=np.array([((ds*c)%q)@pw for c in range(q)])
            self.T={}
            def add(a,b):
                if b not in self.T:self.T[b]=((ds+ds[b])%q)@pw
                return int(self.T[b][a])
            self.add=add;self.mul=lambda a,c:int(self.M[c,a])
    def canonical(self,a):
        if a==0:return 0
        return min(self.mul(a,c) for c in range(1,self.q))

def flat_data(q,r,vs):
    F=Field(q,r);n=len(vs);assert 0 not in vs and len(set(F.canonical(v) for v in vs))==n
    ws=[1];lv=[0];hs=[0];idx={1:0};cover=[]
    trans=[[F.mul(v,c) for c in range(q)] for v in vs]
    for i,W in enumerate(ws):
        H=hs[i];m=[];vv=list(bits(W))
        for e,v in enumerate(vs):
            if H>>e&1:m.append(-1);continue
            U=W
            for u in vv:
                for z in trans[e][1:]:U|=1<<F.add(u,z)
            if U not in idx:
                idx[U]=len(ws);ws.append(U);lv.append(lv[i]+1)
                hs.append(sum(1<<j for j,w in enumerate(vs) if U>>w&1))
            m.append(idx[U])
        cover.append(m)
    assert lv[-1]==r and ws[-1].bit_count()==F.N,(lv[-1],r)
    return F,ws,lv,hs,cover,trans

class ModBasis:
    def __init__(self,n):self.n=n;self.v=[];self.p=[]
    def __len__(self):return len(self.v)
    def addmat(self,X):
        if X.size==0 or len(self.v)==self.n:return
        X=X.copy()%P
        for i,v in zip(self.p,self.v):
            c=X[:,i]
            if np.any(c):X=(X-c[:,None]*v[None,:])%P
        for j in range(self.n):
            if len(X)==0:break
            ids=np.flatnonzero(X[:,j])
            if not len(ids):continue
            i=ids[0];v=X[i]*pow(int(X[i,j]),-1,P)%P;self.p.append(j);self.v.append(v)
            X=np.delete(X,i,axis=0)
            if len(X):X=(X-X[:,j,None]*v[None,:])%P
            if len(self.v)==self.n:break
    def array(self):return np.array(self.v,dtype=np.int64).reshape((len(self.v),self.n))

class ExactBasis:
    def __init__(self,n):self.n=n;self.v=[];self.p=[]
    def __len__(self):return len(self.v)
    def addmat(self,X):
        for x in X:
            if len(self.v)==self.n:break
            x=list(map(Q,x))
            for i,v in zip(self.p,self.v):
                c=x[i]
                if c:x=[a-c*b for a,b in zip(x,v)]
            ii=next((i for i,a in enumerate(x) if a),None)
            if ii is not None:
                c=x[ii];self.p.append(ii);self.v.append([a/c for a in x])
    def array(self):return np.array(self.v,dtype=object).reshape((len(self.v),self.n))

def profiles(q,r,vs,mod=False,details=False):
    F,ws,lv,hs,cover,trans=flat_data(q,r,vs);n=len(vs);N=F.N
    rows=[[[] for w in range(N)] for k in range(r+2)]
    for h,(W,t) in enumerate(zip(ws,lv)):
        rows[r-t][0].append((0,h))
        for w in bits(W):rows[r+1-t][w].append((1,h))
    loc=[[{v:i for i,v in enumerate(rr)} for rr in layer] for layer in rows]
    Basis=ModBasis if mod else ExactBasis;dtype=np.int64 if mod else object
    def run(radial):
        old=[np.empty((0,len(rr)),dtype=dtype) for rr in rows[0]]
        old[0]=np.array([[1]],dtype=dtype);h=[1];dets=[[(0,1,1)]]
        for k in range(1,r+2):
            nxt=[];dets1=[];s=0
            for w,rr in enumerate(rows[k]):
                B=Basis(len(rr))
                if not rr:nxt.append(B.array());continue
                if w==0 and len(old[0]):
                    X=np.zeros((len(old[0]),len(rr)),dtype=dtype)
                    for i,(typ,H) in enumerate(rr):
                        if typ==1:X[:,i]=old[0][:,loc[k-1][0][(0,H)]]
                    B.addmat(X)
                for e,v in enumerate(vs):
                    if len(B)==len(rr):break
                    for mu in range(q):
                        w0=F.add(w,trans[e][mu]);V=old[w0]
                        if not len(V):continue
                        X=np.zeros((len(V),len(rr)),dtype=dtype);sl=loc[k-1][w0]
                        for i,(typ,H) in enumerate(rr):
                            h1=cover[H][e]
                            if typ==0:
                                if mu==0 and h1>=0:X[:,i]=q*V[:,sl[(0,h1)]]
                            elif h1<0:
                                if w0==0:X[:,i]=(q-1 if mu==0 else -1)*V[:,sl[(0,H)]]
                            else:X[:,i]=q*V[:,sl[(1,h1)]]
                        B.addmat(X)
                        if len(B)==len(rr):break
                if radial and len(B)<len(rr) and len(old[w]):
                    V=old[w];sl=loc[k-1][w];X=np.zeros((len(V),len(rr)),dtype=dtype)
                    for i,(typ,H) in enumerate(rr):
                        if typ==0:
                            z=sum(V[:,sl[(0,h1)]] for h1 in cover[H] if h1>=0);den=n-hs[H].bit_count()
                        else:
                            size=hs[H].bit_count();z=sum(q*V[:,sl[(1,h1)]] for h1 in cover[H] if h1>=0);den=1+q*n-size
                            if w==0:z=z+(1+(q-1)*size)*V[:,sl[(0,H)]]
                        X[:,i]=z*(pow(den,-1,P) if mod else Q(1,den))
                    B.addmat(X)
                nxt.append(B.array());s+=len(B);dets1.append((w,len(B),len(rr)))
            old=nxt;h.append(s);dets.append(dets1)
        return h,dets
    a,ad=run(False);b,bd=run(True)
    return (a,b,ad,bd) if details else (a,b)

def shapes(a,b):
    d=[y-x for x,y in zip(a,b)];lc=all(b[i]**2>=b[i-1]*b[i+1] for i in range(1,len(b)-1));down=False;uni=True
    for x,y in zip(d,d[1:]):
        if y<x:down=True
        if y>x and down:uni=False
    return lc,uni,d

def randomv(q,r,n,rng):
    F=Field(q,r);vs=[q**i for i in range(r)]
    more=sorted(set(F.canonical(i) for i in range(1,F.N))-set(vs));return vs+rng.sample(more,n-r)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--q',type=int,default=2);ap.add_argument('--r',type=int,default=5);ap.add_argument('--n',type=int,default=10)
    ap.add_argument('--trials',type=int,default=1);ap.add_argument('--seed',type=int,default=61);ap.add_argument('--mod',action='store_true')
    ap.add_argument('--vectors',type=int,nargs='*');args=ap.parse_args();rng=random.Random(args.seed);tm=time.monotonic()
    for i in range(args.trials if args.vectors is None else 1):
        vs=args.vectors or randomv(args.q,args.r,args.n,rng);a,b=profiles(args.q,args.r,vs,args.mod);lc,uni,d=shapes(a,b)
        if i%10==0 or not lc or not uni or args.vectors:print(i,vs,a,b,d,lc,uni,'sec',round(time.monotonic()-tm,2),flush=True)
        if not lc or not uni:
            if args.mod:
                aa,bb=profiles(args.q,args.r,vs,False);print('EXACT',aa,bb,shapes(aa,bb),flush=True)
                if not all(shapes(aa,bb)[:2]):break
            else:break
