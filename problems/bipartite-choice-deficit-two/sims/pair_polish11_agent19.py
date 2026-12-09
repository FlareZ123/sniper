"""Local numerical dual correction on homogenized top-degree equations; exact verifier is separate."""
import numpy as np
import sys,time
from scipy.sparse import coo_matrix,csr_matrix
from scipy.optimize import linprog
from pair_cert11_agent19 import load
mom,cert,children,hom,out=sys.argv[1:6]
target=float(sys.argv[6]) if len(sys.argv)>6 else .103
n,d,s,c,off,o,w,A=load(mom);z=np.load(cert);den=int(z['den']);q=z['q'].copy();r=np.fromfile(hom,dtype='<i8')/1e12+q[0]/den
base=off[n-1];top=off[n];nt=c[n];np_=c[n-1];m=len(s)
weights=w[base:top].astype(float);wt=w[top:off[n+1]].astype(float)
childoff=int(off[-1])*8+int(sum(c[:n-1]))*m*4
ch=np.memmap(children,mode='r',dtype='<i4',offset=childoff,shape=(np_,m))
print('building top deletion map',np_,nt,flush=True)
pops=np.array([int(a).bit_count() for a in s]);ii=np.repeat(np.arange(np_,dtype=np.int32),m);jj=np.array(ch).ravel();vals=(np.repeat(weights,m)*np.tile(pops,np_))/wt[jj];P=coo_matrix((vals,(ii,jj)),shape=(np_,nt)).tocsr();del ii,jj,vals
assert np.max(np.abs(np.asarray(P.sum(axis=0)).ravel()-1))<1e-12
Pc=P.tocsc();parents=A.indices[A.indptr[:-1]];r0=np.searchsorted(parents,base);pr=parents[r0:]-base;assert np.min(pr)==0 and np.max(pr)==np_-1
starts=np.searchsorted(pr,np.arange(np_+1));print('P nnz',P.nnz,'top rows',len(pr),'initial min',r.min(),flush=True)
for round in range(10):
 bad=np.flatnonzero(r<target+1e-7)
 print('round',round,'bad',len(bad),'min',r.min(),flush=True)
 if not len(bad):break
 if len(bad)>1500:bad=bad[np.argsort(r[bad])[:1500]]
 par=np.unique(np.concatenate([Pc.indices[Pc.indptr[j]:Pc.indptr[j+1]] for j in bad]));
 # Expand parent set once if needed, by all top columns adjacent to original parents, then parents of those low columns.
 if round>=2:
  near=np.unique(P[par].indices);near=near[r[near]<target+.005];par=np.unique(np.r_[par,np.concatenate([Pc.indices[Pc.indptr[j]:Pc.indptr[j+1]] for j in near])])
 rows=np.concatenate([np.arange(starts[i],starts[i+1],dtype=np.int32) for i in par]);rp=pr[rows]
 R=A[rows+r0].tocoo();keep=R.col>=top
 val=R.data[keep].astype(float)*n*weights[rp[R.row[keep]]]/wt[R.col[keep]-top]
 C=coo_matrix((val,(R.row[keep],R.col[keep]-top)),shape=(len(rows),nt)).tocsr()-P[rp];C.eliminate_zeros();cols=np.unique(C.indices);D=C[:,cols].T.tocsr();
 print('local',len(par),'parents',len(rows),'rows',len(cols),'columns',D.nnz,'nnz',flush=True)
 # Minimize correction L1 using positive and negative variables; keep all affected columns >= target.
 from scipy.sparse import hstack
 D2=hstack([D,-D],format='csr');res=linprog(np.ones(2*len(rows)),A_ub=D2,b_ub=r[cols]-(target+1e-6),bounds=(0,.2),method='highs',options={'time_limit':90,'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
 print('LP',res.status,res.message,'objective',res.fun,flush=True)
 if res.x is None:continue
 delta=res.x[:len(rows)]-res.x[len(rows):];r[cols]-=D@delta
 # Convert normalized row dual into original units, preserving integer rounding.
 incr=np.rint(delta*weights[rp]/n**(n-1)*den).astype(np.int64);q[rows+r0]+=incr
 np.savez_compressed(out,den=np.int64(den),q=q);print('after',r.min(),flush=True)
np.savez_compressed(out,den=np.int64(den),q=q)
print('final numeric min',r.min(),flush=True)
