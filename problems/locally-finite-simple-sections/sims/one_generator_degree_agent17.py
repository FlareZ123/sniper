import numpy as np
import sys

def calc(q):
    aa,bb=np.indices((q,q)); a=aa.ravel(); b=bb.ravel(); S=q*q
    rows=[]; bydeg={}; piv={}; hist=[]; count=0
    def insert(v,d):
        x=v.copy().reshape(-1)%q
        for k,r in piv.items():
            c=x[k]
            if c:x=(x-c*r)%q
        nz=np.flatnonzero(x)
        if not len(nz):return False
        k=int(nz[0]); x=x*pow(int(x[k]),-1,q)%q; piv[k]=x
        v=x.reshape(3,S); e=(v[0]*a+v[1]*b)%q
        bydeg.setdefault(d,[]).append(len(rows)); rows.append((v,e)); return True
    def prod(A,B):
        x,ex=A;y,ey=B
        return np.array([np.zeros(S,dtype=np.int64),(x[0]*y[2]+y[0]*x[2])%q,(x[2]*ey+y[2]*ex)%q])
    insert(np.array([np.ones(S,dtype=np.int64),np.zeros(S,dtype=np.int64),np.ones(S,dtype=np.int64)]),1)
    hist=[1]; d=2; upper=1+2*q*q-q
    while d<=2*max(bydeg) and len(rows)<upper:
        old=len(rows)
        for i in range(1,d//2+1):
            j=d-i
            for u in bydeg.get(i,[]):
                for v in bydeg.get(j,[]):
                    if i==j and u>v:continue
                    count+=1;insert(prod(rows[u],rows[v]),d)
        hist.append(len(rows)-old); d+=1
    print(q,max(bydeg),len(rows),upper,hist,'pairs',count,flush=True)
for q in map(int,sys.argv[1:] or [3,5,7,11]):calc(q)
