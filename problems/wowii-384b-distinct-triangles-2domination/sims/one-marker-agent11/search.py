"""Numerical certificate proposal only. Every returned cert has passed exact_gap."""
import os
for k in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):os.environ[k]='1'
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csc_matrix,eye,hstack,vstack
from numba import njit
import strong_relax,split_relax,leaf_relax
MODULES=(strong_relax,split_relax,leaf_relax)
BIN=np.zeros((25,25),dtype=np.int64)
for n in range(25):
 for k in range(n+1):BIN[n,k]=strong_relax.C(n,k)
@njit(cache=True)
def bc(n,k,bin):
 if 0<=k<=n:return bin[n,k]
 return 0
@njit(cache=True)
def sample_matrix(N,roles,ns,es,fs,ds,bin,gr,pfirst,union,anchor,arole):
 out=np.zeros((len(fs),len(roles)),np.float64)
 for j in range(len(roles)):
  role=roles[j];e=es[j]
  for k in range(len(fs)):
   p=fs[k,0]
   if pfirst<=role<=union and (p==0 or (pfirst<=anchor<union and (role==anchor or role==union))):continue
   lim=0;g=-1
   if role<pfirst or role==arole:
    g=len(N)-1 if role==arole else gr[role];lim=1-int(role==arole)-e*(1-p)
    if lim<0:continue
   r=1
   for l in range(len(N)):
    n=N[l]-int(l==g);a=ns[j,l];x=fs[k,l+1]-int(l==g)
    r*=bc(n-a,x-a,bin)
   if lim>0:
    for l in range(len(N)):
     a=ns[j,l]
     if a==0:continue
     t=a
     for m in range(len(N)):
      n=N[m]-int(m==g);b=ns[j,m];x=fs[k,m+1]-int(m==g)
      t*=bc(n-b,x-b+int(m==l),bin)
     r+=t
   if role==union:r=-r
   out[k,j]=r/ds[k]
 return out
def solve(stage,r):
 M=MODULES[stage];h,prof,br,*sub=r;anchor=sub[-1] if stage==2 else -1
 slots,N,rows=M.options(*r)
 if rows is None:return 'struct',None
 if not M.capok(h,slots,rows):return 'cap',None
 R=[v for row in rows for v in row];n=len(R)
 caps=np.array([v[0] for v in R]);roles=np.array([v[1] for v in R],dtype=np.int64);ns=np.array([v[2] for v in R],dtype=np.int64);es=np.array([v[3] for v in R],dtype=np.int64)
 E=np.array([v[4] for v in R],dtype=np.float64).T;I=np.array([v[5] for v in R],dtype=np.float64).T
 rk=np.array([(caps>=k) for k in range(3,h+2)],dtype=np.float64)
 extra=M.rhs_extra(prof,br,*([slots] if stage>=1 else []),*([anchor] if stage==2 else []))
 ineq=np.vstack((rk,I));rhs=np.r_[np.arange(h-1,0,-1),extra].astype(float)
 count=np.array([(roles==j) for j in range(len(slots))],dtype=np.float64)
 exists=np.nonzero(slots)[0];count=count[exists];s=np.array(slots,dtype=float)[exists]
 eb=np.nonzero(np.any(E!=0,axis=1))[0];E=E[eb];nb=len(eb)
 eq=np.vstack((count,E));eq_rhs=np.r_[s,np.zeros(nb)]
 n0=len(rhs);i0=len(s);eqsl=np.vstack((np.zeros((i0,nb)),np.eye(nb)))
 fs=np.array(M.families(N),dtype=np.int64);ds=np.array([M.family_den(N,f) for f in fs],dtype=np.int64);N1=np.array(N,dtype=np.int64)
 gr=np.array(M.GROUP,dtype=np.int64);pfirst=8 if stage==0 else 9;union=pfirst+2;arole=12 if stage==2 else -2
 def mat(ids,fi):return sample_matrix(N1,roles[ids],ns[ids],es[ids],fs[fi],ds[fi],BIN,gr,pfirst,union,anchor,arole)
 base_ineq=csc_matrix(ineq);base_eq=csc_matrix(eq)
 active=[];inactive=set(range(len(fs)));sample_rows=[]
 for it in range((20,25,30)[stage]):
  ni=n0+len(active);rhs1=np.r_[rhs,np.ones(len(active))]
  F=vstack([base_ineq]+sample_rows,format='csc') if sample_rows else base_ineq
  A_ub=hstack((-F,-eye(ni,format='csc'),csc_matrix((ni,2*nb))),format='csc')
  A_eq=hstack((base_eq,csc_matrix((i0+nb,ni)),csc_matrix(eqsl),csc_matrix(-eqsl)),format='csc')
  sol=linprog(np.r_[np.zeros(n),np.ones(ni+2*nb)],A_ub=A_ub,b_ub=-rhs1,A_eq=A_eq,b_eq=eq_rhs,bounds=(0,None),method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8,'time_limit':30.0})
  if sol.status!=0:return 'lp_error',str(sol.message)
  if sol.fun>1e-8:
   weights=-sol.ineqlin.marginals;bw=np.zeros(M.NBAL);bw[eb]=sol.eqlin.marginals[i0:]
   for scale in (10**4,10**6,10**8,10**10):
    w=np.maximum(0,np.rint(weights*scale)).astype(np.int64).tolist();b=np.rint(bw*scale).astype(np.int64).tolist()
    cert=[w[:h-1],[[int(j),int(v)] for j,v in zip(active,w[n0:]) if v>0],w[h-1:n0],b]
    if M.exact_gap(h,prof,br,slots,N,rows,cert,*([anchor] if stage==2 else []))<0:return 'cert',cert
   return 'rounding',sol.fun
  if not inactive:return 'remain',None
  ids=np.flatnonzero(sol.x[:n]>1e-10);idsf=np.array(sorted(inactive),dtype=np.int64)
  vals=mat(ids,idsf)@sol.x[ids];order=np.argsort(vals);viol=[int(idsf[j]) for j in order[:20] if vals[j]<1-1e-7]
  if not viol:return 'remain',None
  M1=mat(slice(None),viol);active+=viol;inactive.difference_update(viol);sample_rows.append(csc_matrix(M1))
 return 'iter_limit',None
