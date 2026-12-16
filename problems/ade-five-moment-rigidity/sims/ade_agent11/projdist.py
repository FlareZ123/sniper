import os,pickle,math,time,ctypes,json,numpy as np
from functools import reduce
cols=pickle.load(open('cols.pkl','rb'));N=319;INF=639;KMAX=310;STEP=6
LA=5624532213300;LD=368609343130828800;M8=874053180
ar=[];dr=[]
for c in cols:
 z=int(c[3][-1]*LA)%LA;y=(int(c[3][-2]*M8)-18289489*z)%M8;assert y%20810790==0
 ar.append((z,y//20810790));dr.append((int(c[4][-1]*LD)%LD,int(c[4][3]*32)%32))
assert all(a==(0,0) for a,c in zip(ar,cols) if c[1]=='A')
assert all(d==(0,0) for d,c in zip(dr,cols) if c[1]=='D' or c[1]=='A' and c[2] in (1,3))
# Projection parameters: (family, modulus first residue, modulus second residue, include exceptions).
# Each modulus is checked to divide the exact coordinate's denominator/order.
P=[('A',539539,1,1),('A',1018710,1,1),('A',1000188,1,1),('A',27027,42,1),('A',70785,6,1),('D',262144,1,1),('D',250047,1,1),('D',224939,1,1),('D',1000188,1,1),('D',172032,1,1)]
lib=ctypes.CDLL('./libprojdist.so');fn=lib.update;fn.argtypes=[ctypes.c_void_p]+[ctypes.c_int]*5+[ctypes.c_int];vf=lib.verify;vf.argtypes=[ctypes.c_void_p,ctypes.c_void_p]+[ctypes.c_int]*5;vf.restype=ctypes.c_int
# actual sig update(d,M,q,a,b,r,INF) = ptr plus 6 ints, verify(d,old,M,q,a,b,r)=2ptr+5 ints

def build(spec):
 f,M,q,inc=spec;res=ar if f=='A' else dr
 assert (LA if f=='A' else LD)%M==0 and (42 if f=='A' else 32)%q==0
 name=f'proj-{f}-{M}-{q}-{inc}.npy';meta=name+'.json'
 if os.path.exists(name) and os.path.exists(meta):return
 # Keep ceilings by fixed global index; last cap covers KMAX (<=all 196 roots).
 n=(KMAX+STEP-1)//STEP+1;data=np.lib.format.open_memmap(name,mode='w+',dtype=np.uint16,shape=(n,M*q))
 d=np.full(M*q,INF,dtype=np.uint16);d[0]=0;data[0]=d;start=time.time();count=0
 for k in range(1,(n-1)*STEP+1):
  c=cols[k-1];a,b=res[k-1];a%=M;b%=q
  if (a or b) and (inc or c[1]!='E'):
   old=d.copy();fn(d.ctypes.data,M,q,a,b,c[2],INF);assert vf(d.ctypes.data,old.ctypes.data,M,q,a,b,c[2]);count+=1
  if k%STEP==0:data[k//STEP]=d
 data.flush();json.dump({'spec':spec,'step':STEP,'kmax':(n-1)*STEP,'updates':count},open(meta,'w'));print(name,'size',data.nbytes,'updates',count,'max',int(d.max()),'sec',round(time.time()-start,2),flush=True)
if __name__=='__main__':
 import sys
 for i in map(int,sys.argv[1:]):build(P[i])
