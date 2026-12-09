#!/usr/bin/env python3
"""Exact certificate for normalized local Frobenius valuations.
Build: g++ -O3 -std=c++17 corner_eval106.cpp -lgmpxx -lgmp -o corner_eval106
Run: python3 certify_periodic106.py [ranks...] [--reuse]
All conclusions use the analytic convergence theorem, not extrapolation.
"""
from fractions import Fraction as F
from math import ceil
from pathlib import Path
from subprocess import run
from argparse import ArgumentParser
import csv,json
from edge106 import parameters,edge_bounds

# Each formal certificate uses the final full period t. Numeric exceptions
# use enough periods to beat the proven error bound. K is truncation precision.
CONFIG={
    3:(9,430,{(2,1):(9,430),(3,1):(9,430),(2,2):(9,430)}),
    4:(6,450,{(2,1):(6,450),(3,1):(6,450)}),
    5:(6,690,{(2,1):(12,2130),(3,1):(6,690)}),
    6:(5,890,{(2,1):(12,3000),(3,1):(5,890)}),
}

def prime_power_divisors(c):
    c=abs(c);out=[];p=2
    while p*p<=c:
        v=0
        while c%p==0:c//=p;v+=1;out.append((p,v))
        p+=1
    if c>1:out.append((c,1))
    return out

def vp(c,p):
    c=abs(c);assert c>0;v=0
    while c%p==0:c//=p;v+=1
    return v

def evaluate(r,t,K,p,v,reuse=False):
    d,L,*_=parameters(r);N=(t+1)*L-1
    path=Path(f'eval-r{r}-t{t}-K{K}-p{p}-v{v}.csv')
    if not reuse or not path.is_file():
        with path.open('w') as fout:
            run(['./corner_eval106',str(r),str(N),str(K),str(p),str(v)],stdout=fout,check=True)
    rows=list(csv.reader(path.open()))
    assert len(rows)==N+1
    den=2*d*L;data=[]
    for n,row in enumerate(rows):
        nn,e,num,c=row;assert int(nn)==n
        # All entries used as exact values must be nonzero at this precision.
        assert e!='zero',(r,p,v,n,K)
        e,num,c=map(int,(e,num,c));s=n%d
        target=r*n*n+((2-r)*d-r)*n-2*L*s*(s-1)+2*d*d*L
        assert num==e*den-v*target
        assert 0<=e<v*K
        if p==0:assert c!=0
        else:assert c==0
        data.append((F(num,v*den),abs(c),e))
    return data

def certify(r,reuse=False):
    d,L,M,D,*_=parameters(r);den=2*d*L
    T,C,paths=edge_bounds(r)
    assert all(delta>=F(1,L) for delta,*_ in paths)
    assert all(delta*max(T,-k)+G>=1 for delta,G,k,*_ in paths)
    assert all((delta-F(1,L))*max(T,-k)+G>=C for delta,G,k,*_ in paths)
    tf,Kf,config=CONFIG[r]
    f=evaluate(r,tf,Kf,0,1,reuse)
    assert T<=len(f)
    B=min(x[0] for x in f[:T]);assert B==0
    def bound(ell,t):
        t0=max(0,ceil(F(T-ell,L)))
        K=max(t0-1-B,-B-F(ell,L)-C)
        return t+1-K
    base=[]
    for ell in range(L):
        resid,c,e=f[tf*L+ell]
        # For v>v_p(c), the leading term wins and the extra valuation is <1.
        assert resid+1<bound(ell,tf),(r,ell,resid,c,bound(ell,tf))
        base.append((resid,c))
    early={n:(res,c) for n,(res,c,e) in enumerate(f) if (res,c)!=base[n%L]}
    exceptional=set(x for _,c,_ in f for x in prime_power_divisors(c))
    assert exceptional==set(config),(r,exceptional,config)
    def formal(n):return early.get(n,base[n%L])
    corrections={}
    for (p,v),(tn,Kn) in sorted(config.items()):
        data=evaluate(r,tn,Kn,p,v,reuse)
        assert tn>=tf
        vals=[]
        for n,(resid,_,e) in enumerate(data):
            fr,c=formal(n)
            # Delta relative to the generic leading-coefficient answer.
            delta=v*(resid-fr)-vp(c,p);assert delta.denominator==1
            if v>vp(c,p):assert delta==0,(r,p,v,n,delta)
            vals.append(int(delta))
        tail=vals[tn*L:(tn+1)*L]
        for ell in range(L):
            resid=data[tn*L+ell][0]
            assert resid<bound(ell,tn),(r,p,v,ell,resid,bound(ell,tn))
        changes={n:val for n,val in enumerate(vals) if val!=tail[n%L]}
        corrections[f'{p}^{v}']={'tail':{ell:c for ell,c in enumerate(tail) if c},'early':changes,'certificate_t':tn}
    # Multiply all rational offsets by a shared denominator for a compact table.
    def pack(rc):
        res,c=rc;z=res*den;assert z.denominator==1;return [int(z),c]
    result={'r':r,'d':d,'period':L,'H':M-1,'denominator':den,'T':T,'B':str(B),'C':str(C),'formal_certificate_t':tf,
            'base':[pack(rc) for rc in base],'early':{n:pack(rc) for n,rc in early.items()},'corrections':corrections}
    print('PASS rank',r,'period',L,'all fields, all dimensions; early formal exceptions',len(early),'numeric fields',len(config),flush=True)
    return result

def main():
    parser=ArgumentParser();parser.add_argument('ranks',nargs='*',type=int);parser.add_argument('--reuse',action='store_true');args=parser.parse_args()
    results=[certify(r,args.reuse) for r in args.ranks or sorted(CONFIG)]
    expected=json.loads(Path('periodic106-table.json').read_text())
    for result in results:
        match=next(row for row in expected if row['r']==result['r'])
        assert json.loads(json.dumps(result))==match, ('stored table mismatch',result['r'])
    print('PASS: exact stored tables verified for ranks', [row['r'] for row in results])
if __name__=='__main__':main()
