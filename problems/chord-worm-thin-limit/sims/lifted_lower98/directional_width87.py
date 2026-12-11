"""Directional difference-body LP and exact branch certificates (Agent 87).

Only Python's standard library is required for verification. SciPy/NumPy are
used solely to propose multipliers during optional certificate generation.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt
import json
import sys

ROOT_SCALE=10**10
DUAL_SCALE=10**8

def root_lower(q):
    assert q>=0
    return Q(isqrt(q.numerator*ROOT_SCALE**2//q.denominator),ROOT_SCALE)

def rs(a,b):
    u=min(Q(1,2),1-a); v=min(Q(1,2),1-b)
    R=(a+b-2*max(0,a+b-1))/(a*b)
    S=u/(2*a*a)+v/(2*b*b)+min(u,v)/(a*b)
    return root_lower(R),root_lower(S)

def system(W,T,n):
    assert Q(1)<W<Q(3,2) and Q(1,3)<T<=Q(3,8) and n>=2
    x=[Q(i,n) for i in range(n+1)]+[W]; N=len(x); ai=2*N; bi=ai+1
    lo=[]; d=W-1; tail=root_lower(1/(2*d))
    for t in x:
        g=min(1,root_lower(max(Q(0),2*(1-t))))
        if t>=1-d: g=max(g,(W-t)*tail)
        lo.append(g)
    bounds=list(zip(lo,[Q(2)]*N))+[(Q(-1),Q(1))]*N+[(Q(1),Q(3)),(Q(3,2),Q(3))]
    bounds[N]=(Q(0),Q(0))
    rows=[]; rhs=[]; tags=[]
    def add(d,b,tag):
        rows.append({j:Q(v) for j,v in d.items() if v});rhs.append(Q(b));tags.append(tag)
    add({0:1,1:-1},0,('dec',))
    for i in range(1,N-1):
        left=(x[i+1]-x[i])/(x[i+1]-x[i-1]); right=1-left
        for s in (-1,1):
            add({i:1,i-1:-left,i+1:-right,i+N:2*s,i-1+N:-2*s*left,i+1+N:-2*s*right},0,('conc',i,s))
    pairlist=[]
    for i,j in combinations(range(1,n+1),2):
        a,b=x[i],x[j]; R,S=rs(a,b)
        for s in (-1,1):
            add({i:1/(2*a),j:1/(2*b),i+N:s/a,j+N:-s/b},S,('sym',i,j,s))
        if lo[i]/a+lo[j]/b<R+S:
            add({i:1/a,j:1/b},R+S,('pair',i,j))
        if (lo[i]/a+lo[j]/b)/2<R:
            pairlist.append((i,j,R))
    for i,t in enumerate(x):
        if t<=1:
            add({i:Q(1,2),i+N:1},min(t+1,(1-t)/3),('Pupper',i))
            add({i:Q(1,2),i+N:-1},-max(t-1,(-1-t)/3),('Plower',i))
        add({ai:1,i:-Q(1,2),i+N:1},t,('rectA',i,1))
        add({ai:1,i:-Q(1,2),i+N:-1},-t,('rectA',i,-1))
        add({bi:1,i:-Q(3,2),i+N:-3},t,('rectB',i,1))
        add({bi:1,i:-Q(3,2),i+N:3},-t,('rectB',i,-1))
    add({ai:-1,bi:-1},-8*T,('mixed',))
    objective=[x[1]-x[0]]+[x[i+1]-x[i-1] for i in range(1,N-1)]+[x[-1]-x[-2]]+[Q(0)]*N+[Q(0),Q(3,2)-4*T]
    target=2*T+Q(9,8)
    return x,N,bounds,rows,rhs,tags,pairlist,objective,target

def branch_row(x,N,i,j,s):
    assert 0<i<j<len(x)-1 and s in (-1,1)
    a,b=x[i],x[j];R,S=rs(a,b)
    return {i:1/(2*a),j:1/(2*b),i+N:s/a,j+N:-s/b},R

def dual_value(weights,rows,rhs,bounds,objective):
    residual=list(objective); ans=Q(0); prev=-1
    for k,m in weights:
        assert isinstance(k,int) and isinstance(m,int) and m>0 and prev<k<len(rows)
        prev=k; y=Q(m,DUAL_SCALE); ans+=y*rhs[k]
        for j,c in rows[k].items():residual[j]-=y*c
    return ans+sum(min(r*a,r*b) for r,(a,b) in zip(residual,bounds))

def verify(data,verbose=True):
    W,T,n=Q(data['W']),Q(data['T']),data['n']
    x,N,bounds,rows,rhs,tags,plist,obj,target=system(W,T,n)
    count=[0,0]; minimum=None
    def visit(node):
        nonlocal minimum
        count[0]+=1
        if 'dual' in node:
            assert set(node)=={'dual'}
            v=dual_value(node['dual'],rows,rhs,bounds,obj)
            assert v>target,(v,target,float(v-target))
            count[1]+=1; minimum=v if minimum is None else min(minimum,v)
            return
        assert set(node)=={'pair','children'} and len(node['children'])==2
        i,j=node['pair']
        for s,ch in zip((-1,1),node['children']):
            a,b=branch_row(x,N,i,j,s); rows.append(a);rhs.append(b)
            visit(ch); rows.pop();rhs.pop()
    visit(data['tree'])
    if verbose: print('PASS W',str(W),'T',str(T),'grid',n,'nodes/leaves',*count,'minimum',minimum,'margin',float(minimum-target),flush=True)
    return minimum

def generate(W,T,n,maxnodes=300,verbose=True):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    x,N,bounds,rows,rhs,tags,pairs,obj,target=system(W,T,n)
    nvar=len(obj); counter=0; active=set()
    # Add a common nonnegative slack (penalty 1000) to get a dual even in
    # infeasible sign branches. Exact replay evaluates only original vars.
    def solve():
        rr=[];cc=[];dd=[]
        for i,row in enumerate(rows):
            for j,c in row.items(): rr.append(i);cc.append(j);dd.append(-float(c))
            rr.append(i);cc.append(nvar);dd.append(-1.)
        A=coo_matrix((dd,(rr,cc)),shape=(len(rows),nvar+1)).tocsr()
        return linprog([float(c) for c in obj]+[1000.],A_ub=A,b_ub=-np.array(rhs,dtype=float),bounds=[(float(a),float(b)) for a,b in bounds]+[(0,None)],method='highs')
    def visit(depth=0):
        nonlocal counter
        counter+=1
        if counter>maxnodes: raise RuntimeError('node cap')
        sol=solve();assert sol.success,sol.message
        weights=[[i,int(round(-m*DUAL_SCALE))] for i,m in enumerate(sol.ineqlin.marginals) if round(-m*DUAL_SCALE)>0]
        v=dual_value(weights,rows,rhs,bounds,obj)
        if v>target:
            if verbose: print('  '*depth,'leaf',counter,'margin',float(v-target),'dual',len(weights),flush=True)
            return {'dual':weights}
        # Branch on the most violated actual orientation condition.
        vv=sol.x[:N]; cc=sol.x[N:2*N]
        best=(-1,None)
        for i,j,R in pairs:
            if (i,j) in active: continue
            a,b=float(x[i]),float(x[j]);X=vv[i]/(2*a)+vv[j]/(2*b);delta=cc[i]/a-cc[j]/b
            viol=float(R)-X-abs(delta)
            if viol>best[0]:best=(viol,(i,j))
        if best[0]<1e-8:
            if verbose: print('unclosed feasible relaxed point',sol.fun,'bound',float(target),'b',sol.x[2*N+1],flush=True)
            raise RuntimeError('unclosed orientation-feasible point')
        i,j=best[1]
        if verbose: print('  '*depth,'branch',i,j,'viol',best[0],'objective',sol.fun,flush=True)
        children=[]; active.add((i,j))
        for s in (-1,1):
            a,b=branch_row(x,N,i,j,s);rows.append(a);rhs.append(b)
            children.append(visit(depth+1));rows.pop();rhs.pop()
        active.remove((i,j))
        return {'pair':[i,j],'children':children}
    data={'W':str(W),'T':str(T),'n':n,'tree':visit()}
    verify(data)
    return data

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='generate':
        d=generate(Q(sys.argv[2]),Q(sys.argv[3]),int(sys.argv[4]));open(sys.argv[5],'w').write(json.dumps(d,separators=(',',':'))+'\n')
    else:
        for f in sys.argv[1:]:verify(json.load(open(f)))
