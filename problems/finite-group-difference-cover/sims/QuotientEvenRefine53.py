#!/usr/bin/env python3
"""Even-even quotient LP discovery with three-bit parity and convolution residuals."""
import sys,math,json,time
import numpy as np
import RankTen2248Generate53 as gen
import QuotientEvenGenerate53 as generic

def modes(p,img):
    t=sum(x&1 for x in p)
    if t==4:return []
    if t and t < (16 if img==(0,) else 4 if len(img)==4 else 8):return []
    ims=[]
    for lin in range(4):
        I=tuple(sorted(i+4*((i&lin).bit_count()%2) for i in img))
        if I not in ims:ims.append(I)
    ims.append(tuple(sorted(i+4*j for i in img for j in (0,1))))
    def residue_square(c):return min(c%8,(-c)%8)**2
    c0,c1=residue_square(t),residue_square(t-4)
    return [I for I in ims if 1024*t >= (1024//len(I))*sum(c1 if ((i&1)*((i>>1)&1))^((i>>2)&1) else c0 for i in I)+t*t-c0]

def cols(a,b,p,img,I,strict=False):
    ds,lev,C=generic.columns(a,b,p,img,True,True)
    k=max(p)+1;m=k-1;t=sum(j&1 for j in p);q=sum(j*j for j in p);e=gen.E
    def fs(x):
        u=a-2*(x[0]+x[1]);v=b-2*(x[0]+x[2]);z=e-2*sum(j*w for j,w in zip(lev,x[3:]));tau=t-2*sum(w for j,w in zip(lev,x[3:]) if j&1)
        res=[z*z-2*m*z-2*(m%2)*tau+2*m*m+2*(m%2)-q,u*z-z-tau,v*z-z-tau,u*z-(m+m%2)*u,v*z-(m+m%2)*v]
        if t:
            res.extend([u*tau-2*tau,v*tau-2*tau])
            if m%2:res.extend([u*tau-2*u,v*tau-2*v,tau*tau-4*tau])
        return res
    mass=fs((0,)*len(ds));out=[]
    for x in C:
        cell=(x[0]+x[1])%2+2*((x[0]+x[2])%2)+4*(sum((j//2)*w for j,w in zip(lev,x[3:]))%2)
        if cell not in I:continue
        if strict and (sum(w for j,w in zip(lev,x[3:]) if j&1)//2)%2 != (((cell&1)*((cell>>1)&1))^((cell>>2)&1)):continue
        if any(abs(v)>R for v,R in zip(fs(x),mass)):continue
        out.append(x)
    return ds,lev,out

def rowdata(a,b,p,img,I,d,ds,lev,C,wd):
    names,M,rhs,eq=gen.rowdata(a,b,p,img,d,ds,lev,C,wd)
    names=list(names);rows=list(M);rhs=list(rhs);eq=list(eq)
    k=max(p)+1;m=k-1;t=sum(j&1 for j in p);q=sum(j*j for j in p);e=gen.E
    X=np.array(C,dtype=np.int64).T;X=np.concatenate((X,np.zeros((len(ds),1),dtype=np.int64)),axis=1)
    u=a-2*(X[0]+X[1]);v=b-2*(X[0]+X[2]);z=e-2*sum(j*X[i+3] for i,j in enumerate(lev));tau=np.zeros(X.shape[1],dtype=np.int64)+t-2*sum(X[i+3] for i,j in enumerate(lev) if j%2)
    cell=(X[0]+X[1])%2+2*((X[0]+X[2])%2)+4*(sum((j//2)*X[i+3] for i,j in enumerate(lev))%2)
    def add(name,f,target,equal):
        names.append(name); rows.append(np.asarray(f[:-1],dtype=np.int64));rhs.append(int(target-f[-1]));eq.append(equal)
    for i in I:add(('cell3',i),(cell==i).astype(np.int64),gen.N//len(I),True)
    FS={
      'EEres':z*z-2*m*z-2*(m%2)*tau+2*m*m+2*(m%2)-q,
      'AEresT':u*z-z-tau,'BEresT':v*z-z-tau,
      'AEresA':u*z-(m+m%2)*u,'BEresB':v*z-(m+m%2)*v,
    }
    if t:
        FS.update({'ATresT':u*tau-2*tau,'BTresT':v*tau-2*tau})
        if m%2:FS.update({'ATresA':u*tau-2*u,'BTresB':v*tau-2*v,'TTresT':tau*tau-4*tau})
    add(('EEres0',),FS['EEres'],0,True)
    add(('T2',),tau*tau,gen.N*t,True)
    add(('E2',),z*z,gen.N*q,True)
    tables=[[np.array([gen.K(n,j,w) for w in range(n+1)],dtype=np.int64)[X[i]] for j in range(min(wd,n)+1)] for i,n in enumerate(ds)]
    for m in gen.multi(ds,wd):
        if sum(m)==0:continue
        f=np.ones(X.shape[1],dtype=np.int64)
        for i,j in enumerate(m):
            if j:f*=tables[i][j]
        for name,val in FS.items():add((name,)+m,f*val,0,False)
        for bit in (4,5,6,7):
            if any((bit&i).bit_count()%2 for i in I):
                add(('sub3',bit)+m,f*np.array([(bit&int(i)).bit_count()%2==0 for i in cell],dtype=np.int64),0,False)
    return names,np.array(rows,dtype=np.int64),np.array(rhs,dtype=np.int64),np.array(eq,dtype=bool)

def run(prev,path,worker=0,workers=1,d=3,wd=2,strict=False):
    a,b,n=24,44,1024;gen.N=n;gen.E=a*b-n
    targets=[]
    for r in prev:
        if r['status']!='open':continue
        p=tuple(r['p']);im=tuple(r['img'])
        if strict:
            if sum(j%2 for j in p) in (8,12):continue
            targets.append((r['idx'],p,im,tuple(r['I'])))
        else:
            Ilist=modes(p,im)
            targets.extend((r['idx'],p,im,I) for I in Ilist or [None])
    targets=targets[worker::workers]
    with open(path,'w') as f:
        for i,(idx,p,im,I) in enumerate(targets):
            if I is None:rec={'idx':idx,'p':p,'img':im,'status':'analytic','modes':[]}
            else:
                ds,lev,C=cols(a,b,p,im,I,strict)
                if not C:w=None;st='empty'
                else:
                    names,M,rhs,eq=rowdata(a,b,p,im,I,d,ds,lev,C,wd);w=gen.cert(names,M,rhs,eq);st='closed' if w else 'open'
                rec={'idx':idx,'p':p,'img':im,'I':I,'columns':len(C),'status':st,'degree':d,'weighted_degree':wd,'cert':w}
                if strict:rec['strict']=True
            f.write(json.dumps(rec,separators=(',',':'),sort_keys=True)+'\n');f.flush()
            if i%10==0:print('progress',i,len(targets),idx,rec['status'],flush=True)
if __name__=='__main__':run([json.loads(l) for l in open(sys.argv[1])],sys.argv[2],*map(int,sys.argv[3:]))
