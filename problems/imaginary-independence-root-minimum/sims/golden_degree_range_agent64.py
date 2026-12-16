#!/usr/bin/env python3
"""Exact bounded degree-range certificate generator/replayer for bipartite golden roots.

Generate: python3 golden_degree_range_agent64.py 26 2 1 7 cert.jsonl
Verify (stdlib only): append --verify. Resume generation from the same file.
Each certificate is a sparse signed integer combination of equality rows.
No LP status or floating arithmetic is accepted as evidence.
"""
import argparse
import json
from math import comb
from collections import Counter


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def mulx(v):
    a,b,c,d=v
    return (-d,a,b-3*d,c)


def residue(s,t):
    p=(1,0,0,0)
    for _ in range(t):
        p=tuple(a+b for a,b in zip(p,mulx(p)))
    for _ in range(s):
        p=mulx(p)
    return p


class Model:
    def __init__(self):
        self.U=[]; self.keys={}; self.rows=[]; self.rhs=[]
    def var(self,k,u):
        assert k not in self.keys and u>=0
        self.keys[k]=len(self.U); self.U.append(u)
    def eq(self,row,rhs=0):
        d={self.keys[k]:int(c) for k,c in row.items() if c}
        if d or rhs:
            self.rows.append(d); self.rhs.append(int(rhs))
    def margin(self,y):
        z=[0]*len(self.U)
        seen=set(); rhs=0
        for i,k in y:
            assert type(i)==type(k)==int and 0<=i<len(self.rows) and i not in seen and k!=0
            seen.add(i); rhs+=k*self.rhs[i]
            for j,v in self.rows[i].items(): z[j]+=k*v
        return sum(min(0,v)*u for v,u in zip(z,self.U))-rhs
    def solve(self):
        # Numerical search only. Verification below uses arbitrary-precision integers.
        import numpy as np
        import scipy.sparse as sp
        from scipy.optimize import linprog
        rr=[];cc=[];dd=[];bb=[];sc=[]
        for i,(r,b) in enumerate(zip(self.rows,self.rhs)):
            mx=max([1,abs(b)]+[abs(v)*self.U[j] for j,v in r.items()])
            sc.append(mx); bb.append(b/mx)
            for j,v in r.items():
                rr.append(i);cc.append(j);dd.append(v*self.U[j]/mx)
        A=sp.coo_matrix((dd,(rr,cc)),shape=(len(bb),len(self.U))).tocsr()
        B=sp.hstack([A,sp.eye(len(bb)),-sp.eye(len(bb))],format='csr')
        obj=np.r_[np.zeros(len(self.U)),np.ones(2*len(bb))]
        res=linprog(obj,A_eq=B,b_eq=bb,bounds=[(0,1)]*len(self.U)+[(0,None)]*(2*len(bb)),method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
        if not res.success or res.fun<1e-8: return None
        y=np.asarray(res.eqlin.marginals)/np.asarray(sc)
        if max(abs(y))==0:return None
        for sign in (-1,1):
            for exp in [6,9,12,15,18,21,24,27,30]:
                scale=10**exp/max(abs(y))
                z=[(i,k) for i,v in enumerate(y) if (k:=int(round(sign*v*scale)))]
                if self.margin(z)>0: return z
        return None


def build(a,b,m,d,D,e,E,transport=False):
    M=Model(); AA={}; BB={}
    specs=[('A',a,b,d,D,e,E,AA),('B',b,a,e,E,d,D,BB)]
    for X,n,o,mi,ma,omi,oma,MAP in specs:
        for s in range(1,n+1):
            el=max(s*mi,m-(n-s)*ma)
            eh=min(s*ma,m-(n-s)*mi)
            ts=[t for t in range(o+1)
                if t>=o-eh and el<=min((o-t)*min(oma,s),m-t*omi)
                and t<=o-mi and (t==0 or s<=n-omi)]
            if s==1: ts=[t for t in ts if mi<=o-t<=ma]
            if s==n: ts=[t for t in ts if t==0]
            MAP[s]=ts
            for t in ts: M.var((X,s,t),C(n,s))
            M.eq({(X,s,t):1 for t in ts},C(n,s))
        M.eq({(X,1,t):o-t for t in MAP[1]},m)
    for s in range(1,a+1):
        for j in range(1,b+1):
            row={('A',s,t):C(t,j) for t in AA[s]}
            row.update({('B',j,u):-C(u,s) for u in BB[j]})
            M.eq(row)
    R={(s,t):residue(s,t) for s,ts in AA.items() for t in ts}
    for i in range(4):
        M.eq({('A',s,t):R[s,t][i] for s,ts in AA.items() for t in ts},-residue(0,b)[i])
    if transport:
        for X,n,o,mi,ma,omi,oma,MAP in specs:
            for s in range(1,n-omi+1):
                for t in MAP[s]:
                    for u in MAP[s+1]:
                        if 0<=t-u<=ma: M.var(('Z',X,s,t,u),C(n,s)*(n-s))
                for t in MAP[s]:
                    us=[u for u in MAP[s+1] if 0<=t-u<=ma]
                    row={('Z',X,s,t,u):1 for u in us}
                    row[(X,s,t)]=-(n-s); M.eq(row)
                    l=(n-s-min(oma,n-s))*t; r=(n-s-omi)*t
                    key=('SL',X,s,t); M.var(key,(r-l)*C(n,s))
                    row={('Z',X,s,t,u):u for u in us}
                    row[(X,s,t)]=-l; row[key]=-1; M.eq(row)
                    key=('SU',X,s,t); M.var(key,(r-l)*C(n,s))
                    row={('Z',X,s,t,u):u for u in us}
                    row[(X,s,t)]=-r; row[key]=1; M.eq(row)
                for u in MAP[s+1]:
                    row={('Z',X,s,t,u):1 for t in MAP[s] if 0<=t-u<=ma}
                    row[(X,s+1,u)]=-(s+1); M.eq(row)
    return M


def cases(n,w,lo,hi):
    assert 1<=lo<=hi<=n//2 and w>=0
    for a in range(lo,hi+1):
        b=n-a
        for m in range(b,a*b):
            for d in range(max(1,(m+a-1)//a-w),min(m//a,b)+1):
                D=min(d+w,b)
                for e in range(max(1,(m+b-1)//b-w),min(m//b,a)+1):
                    E=min(e+w,a)
                    yield a,b,m,d,D,e,E


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',type=int);p.add_argument('width',type=int)
    p.add_argument('lo',type=int);p.add_argument('hi',type=int)
    p.add_argument('output');p.add_argument('--verify',action='store_true')
    args=p.parse_args(); domain=list(cases(args.n,args.width,args.lo,args.hi)); wanted=set(domain)
    seen={}; counts=Counter(); minmargin=None
    try:
        with open(args.output) as f:
            for line in f:
                params,mode,y=json.loads(line); key=tuple(params)
                assert key in wanted and key not in seen and mode in (0,1)
                margin=build(*key,bool(mode)).margin(y)
                assert margin>0,(key,margin)
                seen[key]=mode; counts[mode]+=1
                minmargin=margin if minmargin is None else min(minmargin,margin)
    except FileNotFoundError:
        assert not args.verify
    if not args.verify:
        with open(args.output,'a') as f:
            for key in domain:
                if key in seen:continue
                for mode in (0,1):
                    M=build(*key,bool(mode)); y=M.solve()
                    if y is not None:
                        margin=M.margin(y);assert margin>0
                        f.write(json.dumps([key,mode,y],separators=(',',':'))+'\n');f.flush()
                        seen[key]=mode;counts[mode]+=1
                        minmargin=margin if minmargin is None else min(minmargin,margin)
                        break
                else: print('OPEN',key,flush=True)
    missing=wanted-set(seen)
    print('EXACT',args.n,args.width,args.lo,args.hi,'covered',len(seen),'of',len(domain),'base',counts[0],'transport',counts[1],'minmargin',minmargin,flush=True)
    if missing:
        print('UNCLOSED',len(missing),'first',sorted(missing)[:20],flush=True)
        raise SystemExit(1)

if __name__=='__main__':main()
