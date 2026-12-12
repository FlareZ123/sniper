#!/usr/bin/env python3
import struct,numpy as np
from parity_gate67 import matrices
D=32;W=33**4
def load():
    forms=[];names=[]
    with open('moment_polys67.bin','rb') as f:
        while h:=f.read(16):
            n,k,nz,_=struct.unpack('iiii',h);a=np.fromfile(f,dtype=[('i','<i4'),('c','<i8')],count=nz);row=np.zeros(W,dtype=np.int64);row[a['i']]=a['c'];forms.append(row);names.append(f'n{n}k{k}')
    _,Q,B=matrices()
    for i,(q,b) in enumerate(zip(Q,B)):
        row=np.zeros(W,dtype=np.int64)
        for j in range(D):row[j+1]=2*b[j];row[(j+1)*34]=q[j,j]
        for j in range(D):
            for k in range(j+1,D):row[(j+1)*33+k+1]=2*q[j,k]
        g=np.gcd.reduce(np.abs(row));forms.append(row//g);names.append(f'variance{i}')
    A=np.array(forms);cols=np.flatnonzero(np.any(A!=0,axis=0));return A[:,cols],cols,names
def independent_mod(A,p=1009):
    B={};ind=[]
    for i,r in enumerate(A):
        x=r%p
        for j,v in B.items():x=(x-x[j]*v)%p
        z=np.flatnonzero(x)
        if len(z):j=int(z[0]);B[j]=x*pow(int(x[j]),-1,p)%p;ind.append(i)
    return ind
def saturate(A):
    A=A.copy();rounds=0
    while True:
        B={};bad=None
        for i,row in enumerate(A):
            v=int.from_bytes(np.packbits(row%2,bitorder='little').tobytes(),'little');c=1<<i
            while v:
                k=v.bit_length()-1
                if k in B:v^=B[k][0];c^=B[k][1]
                else:B[k]=(v,c);break
            if not v:bad=(i,c);break
        if bad is None:return A,rounds
        i,c=bad;s=A[[j for j in range(len(A)) if c>>j&1]].sum(axis=0);assert np.all(s%2==0)
        A[i]=s//2;rounds+=1;assert rounds<200
def main():
    A,cols,names=load();ind=independent_mod(A);S,r=saturate(A[ind]);print('rows',len(A),'rank mod1009',len(ind),'saturation steps',r,flush=True)
    forms=np.vstack([A,S]);names+=['sat'+str(i) for i in range(len(S))]
    forms=forms%8;keep=[];seen=set()
    for i,row in enumerate(forms):
        k=row.astype(np.uint8).tobytes()
        if k not in seen and np.any(row):seen.add(k);keep.append(i)
    keep.sort(key=lambda i:np.count_nonzero(forms[i]%4))
    with open('moment_gate_data67.bin','wb') as f:
        f.write(struct.pack('<I',len(keep)))
        for i in keep:
            row=forms[i];js=np.flatnonzero(row);name=names[i].encode();f.write(struct.pack('<II',len(name),len(js)));f.write(name)
            for j in js:
                idx=int(cols[j]);ex=[]
                for _ in range(4):
                    q=idx%33;idx//=33
                    if q:ex.append(q-1)
                assert idx==0 and ex
                support=sum(1<<k for k in set(ex));odd=0
                for k in ex:odd^=1<<k
                f.write(struct.pack('<II5B',support,odd,int(row[j]),*([x+1 for x in ex]+[0]*(4-len(ex)))))
    print('forms',len(keep),'terms',sum(np.count_nonzero(forms[i]) for i in keep),flush=True)
if __name__=='__main__':main()
