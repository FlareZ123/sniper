#!/usr/bin/env python3
"""Generate LP branch certificates; floating point only proposes integer weights.
Usage: python3 generate.py OUTDIR [CASE ...]; then python3 verify.py OUTDIR."""
import itertools,collections,numpy as np,sys,json,time,math,os
from scipy.optimize import linprog
from scipy.sparse import coo_matrix,hstack
from verify import model,canonical,all_cases,SCALE
CASES=[[31,47,79,143],[31,55,79,87],[31,47,103,167],[31,103,167,295],[31,103,107,115],[31,103,167,199],[31,47,55,59],[31,47,103,107],[31,103,107,109],[31,47,87,103],[31,103,143,167],[31,167,327,391],[31,47,103,171],[31,55,107,115],[31,107,167,171],[31,107,117,121],[31,103,167,271],[31,103,391,647],[31,103,107,143],[31,103,171,299],[31,103,171,179],[31,47,115,117],[31,103,171,173],[31,107,117,122],[31,167,327,395],[31,103,171,211],[31,103,171,301],[31,103,121,171]]
def solve(ds,case,outdir):
    A,R,rows,fixed,G=model(ds);N=len(A)+len(R);G=np.array(G,dtype=np.int32)
    ii=[];jj=[];vv=[];bb=[]
    for i,(coeff,rhs) in enumerate(rows):
        bb.append(rhs)
        for j,x in coeff:ii.append(i);jj.append(j);vv.append(x)
    M=coo_matrix((np.array(vv,dtype=np.int64),(ii,jj)),shape=(len(bb),N)).tocsc()
    b=np.array(bb,dtype=np.int64);obj=np.r_[np.ones(len(A),dtype=np.int64),-np.ones(len(R),dtype=np.int64)]
    bounds=np.array([(1,1) if i in fixed else (0,1) for i in range(N)],dtype=np.int64)
    P=hstack((M,-np.ones((len(b),1))),format='csc');phase=np.r_[np.zeros(N),1.]
    nodes=leaves=0;start=time.time();fn=os.path.join(outdir,f'{case}.jsonl')
    with open(fn,'w') as fout:
        fout.write(json.dumps({'ds':ds,'scale':SCALE,'A':len(A),'R':len(R),'group':len(G)})+'\n')
        def emit(x):fout.write(json.dumps(x,separators=(',',':'))+'\n')
        def cert(y,bd,c,threshold):
            w=np.maximum(0,np.rint(-y*SCALE)).astype(np.int64)
            nz=np.flatnonzero(w);ww=[[int(i),int(w[i])] for i in nz]
            # Python integers: no overflow or floating-point comparison is used for the proof.
            rem=[SCALE*int(x) for x in c];ub=0
            for i,z in ww:
                coeff,rhs=rows[i];ub+=z*rhs
                for j,a in coeff:rem[j]-=z*a
            ub+=sum(max(q*int(lo),q*int(hi)) for q,(lo,hi) in zip(rem,bd))
            if ub>=threshold*SCALE:return False
            emit(['L',threshold,ww,ub]);return True
        def rec(bd,gg,dep):
            nonlocal nodes,leaves
            nodes+=1
            if nodes%1000==0:print(case,'nodes',nodes,'leaves',leaves,'depth',dep,'elapsed',round(time.time()-start,1),flush=True)
            sol=linprog(-obj,A_ub=M,b_ub=b,bounds=bd,method='highs')
            if sol.status==2:
                s=linprog(phase,A_ub=P,b_ub=b,bounds=list(map(tuple,bd))+[(0,None)],method='highs')
                if not s.success or not cert(s.ineqlin.marginals,bd,np.zeros(N,dtype=np.int64),0):raise RuntimeError(('phase',s))
                leaves+=1;return
            if not sol.success:raise RuntimeError(sol)
            if -sol.fun<1-1e-6 and cert(sol.ineqlin.marginals,bd,obj,1):leaves+=1;return
            x=sol.x;frac=np.where((x>1e-6)&(x<1-1e-6))[0]
            if not len(frac):raise ValueError(('UNRESOLVED integral LP',-sol.fun))
            scores=[]
            for j in frac:
                orbit=np.unique(gg[:,j]);sz=len(orbit)
                scores.append((math.log2(sz+1)+0.4*min(x[j],1-x[j])+0.003*(M.indptr[j+1]-M.indptr[j]),int(j),orbit))
            _,j,orbit=max(scores,key=lambda a:a[0]);assert all(bd[z,0]==0 and bd[z,1]==1 for z in orbit)
            emit(['B',j,[int(z) for z in orbit]])
            b0=bd.copy();b0[orbit,1]=0;rec(b0,gg,dep+1)
            b1=bd.copy();b1[j,0]=1;rec(b1,gg[gg[:,j]==j],dep+1)
        rec(bounds,G,0);emit(['END',nodes,leaves])
    print('PROVED',case,'nodes',nodes,'leaves',leaves,'seconds',round(time.time()-start,2),flush=True)
if __name__=='__main__':
    out=sys.argv[1];os.makedirs(out,exist_ok=True)
    assert len(CASES)==28 and {canonical(ds) for ds in CASES}==set(all_cases())
    for i in (map(int,sys.argv[2:]) if len(sys.argv)>2 else range(28)):
        print('START',i,CASES[i],flush=True);solve(CASES[i],i,out)
