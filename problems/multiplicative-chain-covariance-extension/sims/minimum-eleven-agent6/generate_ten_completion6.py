#!/usr/bin/env python3
"""Untrusted numerical search for exact certificates.

Only verify_ten_completion6.py and the generated integer data are needed
to verify the theorem. scipy/numpy are needed solely to regenerate data.
"""
import json
from pathlib import Path
import time
import numpy as np
from scipy.optimize import minimize
import verify_ten_completion6 as exact

def solve(points,maxiter=300,initial=None):
 n=len(points);lab=exact.labels(points)
 base=np.eye(n)
 free=[]
 for i in range(n):
  for j in range(i):
   if lab[i][j]==1:base[i,j]=base[j,i]=.5
   elif lab[i][j]==2:free.append((i,j))
 if initial is None:
  starts=[np.array(m,dtype=float)/2 for _,m in exact.simple_matrices(points,lab)]
  initial=max(starts,key=lambda m:np.linalg.eigvalsh(m)[0])
 def matrix(x):
  out=base.copy()
  for y,(i,j)in zip(x,free):out[i,j]=out[j,i]=y
  return out
 cache={}
 def eig(x):
  if 'x' not in cache or not np.array_equal(cache['x'],x):
   cache.update(x=x.copy(),v=np.linalg.eigh(matrix(x[:-1])))
  return cache['v']
 def constraint(x):return eig(x)[0]-x[-1]
 def jacobian(x):
  _,vectors=eig(x);jac=np.empty((n,len(x)))
  for k,(i,j)in enumerate(free):jac[:,k]=2*vectors[i,:]*vectors[j,:]
  jac[:,-1]=-1
  return jac
 start=np.array([initial[i,j]for i,j in free]+[np.linalg.eigvalsh(initial)[0]-1e-6])
 result=minimize(lambda x:-x[-1],start,
  jac=lambda x:np.r_[np.zeros(len(free)),-1.],
  constraints=[{'type':'ineq','fun':constraint,'jac':jacobian}],
  bounds=[(-1,1)]*len(free)+[(-4,1)],method='SLSQP',
  options={'ftol':1e-10,'maxiter':maxiter})
 m=matrix(result.x[:-1])
 return {'values':result.x[:-1].tolist(),'matrix':m.tolist(),
         'min_eigenvalue':float(np.linalg.eigvalsh(m)[0])}

def main():
 root=Path(__file__).parent
 shapes,_=exact.polyominoes(10)
 points=[]
 for p in shapes:
  lab=exact.labels(p)
  if all(not exact.psd_integer(m) for _,m in exact.simple_matrices(p,lab)):
   points.append(p)
 denominator=16384
 out={"format":"covariance-ten-completion-v1","size":10,
      "denominator":denominator,"certificates":{}}
 filename=root/"ten_completion_certificates6.json"
 started=time.monotonic()
 for index,p in enumerate(points):
  lab=exact.labels(p);key,order=exact.relation_key(lab)
  if key in out["certificates"]:continue
  pp=[p[i]for i in order]
  result=solve(pp,maxiter=300)
  for attempt in range(3):
   values=[round(x*denominator)for x in result["values"]]
   matrix=exact.matrix_from_values(lab,order,values,denominator)
   if exact.psd_integer(matrix):break
   result=solve(pp,maxiter=1500,initial=np.array(result["matrix"]))
  else:
   (root/"ten_generation_failure6.json").write_text(json.dumps(
       {"points":p,"key":key,"order":order,"result":result},indent=2))
   raise RuntimeError(("no exact certificate",index,key,result["min_eigenvalue"]))
  out["certificates"][key]=values
  count=len(out["certificates"])
  if count%100==0:
   filename.write_text(json.dumps(out,separators=(",",":"))+"\n")
   print("CERTIFIED",count,"patterns","shape",index,
         "seconds",round(time.monotonic()-started,2),flush=True)
 filename.write_text(json.dumps(out,separators=(",",":"))+"\n")
 print("COMPLETE",len(out["certificates"]),"patterns","bytes",filename.stat().st_size,
       "seconds",round(time.monotonic()-started,2),flush=True)

if __name__=="__main__":main()

