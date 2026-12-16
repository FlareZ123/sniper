"""Fractional local chain frontier via polynomial pivot-level LP.
Numerical experiments only; each LP is equivalent to fractional covers by
layer-cake construction at every pivot. scipy.optimize.linprog (HiGHS).
"""
import argparse
import math
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import linprog


def solve(n, d):
    pairs=[(i,j) for i in range(n) for j in range(i,n)]
    a={ij:k for k,ij in enumerate(pairs)}
    b={ij:k+len(pairs) for k,ij in enumerate(pairs)}
    triples=[(i,t,j) for i in range(n) for t in range(i,n) for j in range(t,n)]
    x={itj:k+2*len(pairs) for k,itj in enumerate(triples)}
    vi=2*len(pairs)+len(triples)
    rr=[];cc=[];vv=[];rhs=[]
    def add(entries,r):
        rid=len(rhs);rhs.append(r)
        for c,v in entries:rr.append(rid);cc.append(c);vv.append(v)
    for i in range(n):add([(a[i,t],1) for t in range(i,n)],d)
    for j in range(n):add([(b[t,j],1) for t in range(j+1)]+[(vi,-1)],0)
    for i,t,j in triples:
        k=x[i,t,j]
        add([(k,1),(a[i,t],-1)],0)
        add([(k,1),(b[t,j],-1)],0)
    for i,j in pairs:add([(x[i,t,j],-1) for t in range(i,j+1)],-1)
    A=coo_matrix((vv,(rr,cc)),shape=(len(rhs),vi+1)).tocsr()
    c=np.zeros(vi+1);c[vi]=1
    r=linprog(c,A_ub=A,b_ub=np.asarray(rhs),bounds=(0,None),method='highs')
    if not r.success: raise RuntimeError(r.message)
    maxviol=max(0.,float(np.max(A@r.x-rhs)))
    # Numerical reconstruction check: actual layer-cake overlaps equal min.
    coverage=min(sum(min(r.x[a[i,t]],r.x[b[t,j]]) for t in range(i,j+1)) for i,j in pairs)
    return r.fun,maxviol,coverage


def integral(n,k):
    b=1
    while math.comb(k+b,k)<n+1:b+=1
    return b


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--sizes',default='3,5,8,12,16,24,32')
    ap.add_argument('--budgets',default='1,1.25,1.5,1.75,2,2.25,2.5,3,4')
    args=ap.parse_args()
    print('n,d,fractional_lp,integral_floor,mixture_upper,max_violation,min_coverage',flush=True)
    for n in map(int,args.sizes.split(',')):
        for d in map(float,args.budgets.split(',')):
            if d>n:continue
            v,viol,cov=solve(n,d);k=int(d);rho=k+1-d
            m=rho*integral(n,k)+(1-rho)*integral(n,k+1)
            print(f'{n},{d:g},{v:.10g},{integral(n,k)},{m:.10g},{viol:.3g},{cov:.10g}',flush=True)

if __name__=='__main__':main()
