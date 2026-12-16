"""Exact homogenized certificate. Numeric dual multipliers are rounded to integers before verification."""
import sys, subprocess, argparse
from fractions import Fraction
import numpy as np
from pair_cert11_agent19 import load

def verify(mom,cert,children,executable,target,dump=None):
 n,d,s,c,off,o,w,A=load(mom)
 with open(children,'rb') as child_file:
  cw=np.fromfile(child_file,'<u8',len(w))
  assert np.array_equal(cw,w),'mismatching normalization weights'
 z=np.load(cert,allow_pickle=False);den=int(z['den']);q=z['q'];assert den>0 and q.dtype.kind in 'iu' and len(q)==A.shape[0]
 aa=A.copy();aa.data=np.abs(aa.data);colsum=int(aa.sum(axis=0,dtype=np.int64).max());del aa
 assert colsum*max(abs(int(q.min())),abs(int(q.max())))+den*int(o.max())<2**63
 R=den*o.astype(np.int64)-A.T.dot(q.astype(np.int64));scale=10**12
 low=[]
 for k in range(d+1):
  low.extend(int(v)*n**k*scale//(den*int(t)) for v,t in zip(R[off[k]:off[k+1]],w[off[k]:off[k+1]]))
 assert min(low)>=-2**63 and max(low)<2**63
 temp=cert+'.low';np.array(low,dtype='<i8').tofile(temp)
 args=[executable,mom,children,temp]
 if dump:args.append(dump)
 H=int(subprocess.check_output(args))
 value=Fraction(int(q[0]),den)+Fraction(H,scale)
 print('HOMOGENIZED EXACT LOWER',value,float(value),'target',target,'PASS' if value>=target else 'BELOW TARGET',flush=True)
 return value
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('moments');p.add_argument('certificate');p.add_argument('children');p.add_argument('executable');p.add_argument('target',type=Fraction);p.add_argument('--dump');p.add_argument('--allow-below-target',action='store_true');a=p.parse_args()
 low=verify(a.moments,a.certificate,a.children,a.executable,a.target,a.dump)
 assert a.allow_below_target or low>=a.target,'No exact certificate at target'
