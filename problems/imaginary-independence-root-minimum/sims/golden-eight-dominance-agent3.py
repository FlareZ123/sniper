"""Exact duals for diminishing-return coupling, using the previous deletion model."""
from pathlib import Path
import importlib.util
import numpy as np
from scipy.optimize import linprog
spec=importlib.util.spec_from_file_location('deletion',Path(__file__).with_name('golden-eight-deletion-agent3.py'))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)

def solve(branch,n,fixed):
 groups,hi,forbid,order_cap,degree_cap=([8],[23],(),40,113) if branch==0 else ([2,6],[20,18],(0,),36,86)
 A,b,E,f,cols,atoms=m.v.make_lp(groups,hi,forbid,order_cap,degree_cap,N=n if fixed else None,Nmin=n)
 slack=A.shape[1]-1
 A,b,E,f,qgroups=m.extend(A,b,E,f,cols,atoms,groups,hi,True,True,True)
 c=np.zeros(A.shape[1],dtype=np.int64);c[slack]=1
 res=linprog(c,A_ub=A,b_ub=b,A_eq=E,b_eq=f,bounds=(0,None),method='highs')
 assert res.success,res.message
 y=[min(0,round(float(z)*10**12)) for z in res.ineqlin.marginals]
 w=[round(float(z)*10**12) for z in res.eqlin.marginals]
 val=m.certificate(A,b,E,f,c,cols,atoms,qgroups,y,w,n if fixed else order_cap)
 assert val>0,val
 print('exact positive margin',branch,n,fixed,val,flush=True)
 return val
if __name__=='__main__':
 for b,n,fixed in [(0,38,False),(0,14,True),(1,14,True)]:solve(b,n,fixed)
 print('PASS: independent N<=37 and both cover types excluded at N=14')
