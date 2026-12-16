# Independent 4-dimensional joint-kernel and single-origin Newton certificate.
from itertools import product
from collections import Counter
import math
import numpy as np
p=11
reps=([0,1,2,11,12,121,131],[0,1,2,12,22,24,121],[0,1,11,12,22,121,131])
bases=[
[[5,6,1,10,2,1,0,0,0,0,0,0,0,0],[2,2,0,0,0,0,5,5,0,0,1,1,0,0],[0,9,7,0,3,0,6,0,5,0,10,0,1,0],[10,0,0,9,4,0,3,0,0,8,5,0,0,1]],
[[7,4,10,1,10,1,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,8,3,10,1,0,0],[0,6,4,0,4,0,0,5,0,7,5,0,1,0],[0,6,0,7,4,0,6,0,0,7,5,0,0,1]],
[[5,6,10,1,0,0,0,0,0,0,0,0,0,0],[6,6,0,0,8,8,0,0,7,7,1,1,0,0],[0,9,4,0,0,1,6,0,0,5,7,0,1,0],[0,10,2,0,0,6,0,3,8,0,9,0,0,1]]]
types=[((4,1),(9,6)),((4,5),(4,5)),((4,4),(2,2))]
expected=[[10,4,6,5,6,5,10,4],[4,9,4,2,4,1,9,10],[8,4,2,3,9,5,8,9]]
def rref(A):
    A=np.asarray(A,dtype='int64').copy()%p;i=0;piv=[]
    for j in range(A.shape[1]):
        row=next((k for k in range(i,len(A)) if A[k,j]),None)
        if row is None:continue
        A[[i,row]]=A[[row,i]];A[i]=A[i]*pow(int(A[i,j]),-1,p)%p
        for k in range(len(A)):
            if k!=i:A[k]=(A[k]-A[k,j]*A[i])%p
        piv.append(j);i+=1
        if i==len(A):break
    return A,piv
def null(A):
    A,piv=rref(A);N=[]
    for j in range(A.shape[1]):
        if j not in piv:
            a=np.zeros(A.shape[1],dtype='int64');a[j]=1
            for k,i in enumerate(piv):a[i]=-A[k,j]%p
            N.append(a)
    return np.array(N,dtype='int64').reshape(-1,A.shape[1])
def mon(d,sites):
    return np.array([[pow(x,a,p)*pow(y,b,p)%p for x,y in sites] for a in range(d+1) for b in range(d+1-a)],dtype='int64')
def local(roots):
    c=len(roots);xs=np.array([x for x in range(p) if x not in roots]);q=np.array([math.prod(pow((int(x)-r)%p,m,p) for r,m in roots.items())%p for x in xs])
    F=np.array([(int(x)-int(xs[0]))*(int(x)-int(xs[1]))*math.prod(int(x)-r for r in roots)*pow(int(v),-1,p)%p for x,v in zip(xs,q)])
    out=[]
    for i in range(6-c):
        for cs in product(range(p),repeat=5-c-i):
            co=(0,)*i+(1,)+cs;ys=F*sum(a*xs**j for j,a in enumerate(co))%p
            if any(int(np.dot(q*xs**a,ys**j))%p for j in (2,3) for a in range(4-j)):continue
            if any(max(Counter((ys-m*xs)%p).values())>7 for m in range(p)):continue
            out.append(ys)
    assert len(out)==2
    return xs,out
for idx,ids in enumerate(reps):
    L=[(1,l//11,l%11) if l<121 else (0,1,l-121) for l in ids]
    base={(x,y):[i for i,(a,b,c) in enumerate(L) if (a*x+b*y-c)%p==0] for x in range(p) for y in range(p)}
    cross=[xy for xy,v in base.items() if len(v)>1];wings=[]
    for i,(a,b,c) in enumerate(L):
        ex=sorted(((xy[1] if a else xy[0]),xy) for xy,v in base.items() if v==[i])
        roots={xy[1] if a else xy[0]:len(base[xy])-1 for xy in cross if i in base[xy]}
        xs,profs=local(roots);assert list(xs)==[x for x,xy in ex]
        wings.append((xs,[xy for x,xy in ex],profs))
    K=null(mon(8,cross).T);M=[K@mon(8,w[1])%p for w in wings]
    C=np.array([m@z%p for m,w in zip(M,wings) for z in w[2]]).T
    N=null(C);assert N.tolist()==bases[idx]
    K2=null(mon(7,cross).T);M2=[K2@mon(7,w[1])%p for w in wings]
    residuals=[]
    for branch,(a,b) in enumerate(types[idx]):
        for A,B in product((0,a),(0,b)):
            par=(A,B,1,0) if branch==0 else (A,B,0,1)
            v=np.array(par)@N%p
            assert all((u==0)!=(w==0) for u,w in v.reshape(7,2))
            v=v*pow(int(sum(v[:2])),-1,p)%p
            z0=[(a*w[2][0]+b*w[2][1])%p for (a,b),w in zip(v.reshape(7,2),wings)]
            A=np.array([M2[i]@(2*z*t)%p for i,z in enumerate(z0) for t in (1,wings[i][0])]).T
            bb=-sum(m@(z*z) for m,z in zip(M2,z0))%p
            rr,pv=rref(np.column_stack((A[:,3:],bb)));assert pv==list(range(11))
            aa=np.concatenate((np.zeros(3,dtype='int64'),rr[:11,-1]))
            zs=[(z+aa[2*i]+aa[2*i+1]*w[0])%p for i,(z,w) in enumerate(zip(z0,wings))]
            allh={xy:int(z) for w,Z in zip(wings,zs) for xy,z in zip(w[1],Z)}
            xy=(0,0);inc=base[xy];m=len(inc);q=[l for j,l in enumerate(L) if j not in inc]
            at=lambda xy:math.prod((a*xy[0]+b*xy[1]-c)%p for a,b,c in q)%p
            sig=[-pow(at(xy),-1,p)*sum(at(x)*h**j for x,h in allh.items())%p for j in range(1,m+2)]
            el=[1]
            for k in range(1,m+1):
                el.append(sum((-1)**(j-1)*el[k-j]*sig[j-1] for j in range(1,k+1))*pow(k,-1,p)%p)
            delta=sum((-1)**j*el[j]*sig[m-j] for j in range(m+1))%p
            assert delta!=0
            residuals.append(delta)
    assert residuals==expected[idx]
    print('R',idx+1,residuals)
print('PASS: all 24 first-extra Newton residuals nonzero at the origin')
