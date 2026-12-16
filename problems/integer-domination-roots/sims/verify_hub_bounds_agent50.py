"""Solver-free proof replay. Python 3 and C++17 compiler only.
Run next to hub_catalog_agent50.cpp and hub_certificates_agent50.b64.
"""
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from pathlib import Path
import base64, gzip, hashlib, json, math, subprocess, tempfile

HERE=Path(__file__).resolve().parent
raw=gzip.decompress(base64.b64decode((HERE/'hub_certificates_agent50.b64').read_text()))
assert hashlib.sha256(raw).hexdigest()=='2b92de73ebd4f9079f302bf15603b9100f19b7ca02fdb6743c1ac4ad3ede3b21'
certs=json.loads(raw)
@lru_cache(None)
def fac(a):
    assert a!=0
    a=abs(a);z={};p=2
    while p*p<=a:
        k=0
        while a%p==0:a//=p;k+=1
        if k:z[p]=k
        p=3 if p==2 else p+2
    if a>1:z[a]=1
    return z

def valuation(a,b):
    v=Counter(fac(a));v.subtract(fac(b))
    return {p:k for p,k in v.items() if k}

def check(cat,z,m,N,single,expected_count,expected_objective):
    assert z['m']==m
    rows=[]
    for line in cat.splitlines():
        a,b,n=map(int,line.split());assert 1<=n<=N and a>0 and b>0 and a!=b
        v=valuation(a,b);assert v
        rows.append((a,b,n,v))
    assert len(rows)==expected_count and len({(a,b) for a,b,n,v in rows})==len(rows)
    target=fac(m-1)
    for eliminated in z['elimination_rounds']:
        signs={}
        for a,b,n,v in rows:
            for p,k in v.items():signs[p]=signs.get(p,0)|(1 if k>0 else 2)
        assert all(p not in target and signs.get(p,0) in (1,2) for p in eliminated)
        elim=set(eliminated);rows=[r for r in rows if not elim.intersection(r[3])]
    assert len(rows)==z['remaining']
    Y={int(p):w for p,w in z['weights'].items()};D=z['denominator'];assert D>0
    score=lambda v:sum(Y.get(p,0)*k for p,k in v.items())
    assert all(score(v)<= (D*n if z['mode']=='bound' else 0) for a,b,n,v in rows)
    obj=Fraction(score(target),D)
    assert obj==Fraction(z['objective'])==Fraction(expected_objective)>0
    if z['mode']=='bound': print(m,N,single,'rows',len(rows),'bound',2+math.ceil(obj),'dual',obj,flush=True)
    else: print(m,N,single,'rows',len(rows),'infeasible cone',obj,flush=True)
    return rows,Y,D

def bnb(rows,Y,D,z):
    ps=z['primes'];assert ps==sorted(Y) and D==10 and z['cap']==417
    assert all(set(v)<=set(ps) for a,b,n,v in rows)
    target=[fac(5).get(p,0) for p in ps];cap=z['cap']
    budget=D*cap-sum(Y[p]*k for p,k in zip(ps,target));assert budget==28
    columns=[];actual=[];hi=[]
    for a,b,n,v in sorted(rows,key=lambda r:(r[2],r[0],r[1])):
        slack=D*n-sum(Y.get(p,0)*k for p,k in v.items());assert slack>=0
        if slack<=budget:
            actual.append([a,b,n,slack]);columns.append([v.get(p,0) for p in ps]+[n]);hi.append(min(cap//n,budget//slack) if slack else cap//n)
    assert actual==z['rows'] and len(actual)==73
    columns.append([0]*len(ps)+[1]);hi.append(cap);target.append(cap)
    def visit(t,l,u):
        assert all(0<=a<=b for a,b in zip(l,u))
        if t[0]=='F':
            y=t[1];assert len(y)==len(target)
            coeff=[sum(a*b for a,b in zip(y,c)) for c in columns]
            assert sum(a*b for a,b in zip(y,target))>sum(max(a*b,a*c) for a,b,c in zip(coeff,l,u))
            return 1,1
        tag,i,k,left,right=t;assert tag=='B' and 0<=i<len(columns) and l[i]<=k<u[i]
        lu=u.copy();lu[i]=k;rl=l.copy();rl[i]=k+1
        a,b=visit(left,l,lu);c,d=visit(right,rl,u)
        return 1+a+c,b+d
    assert visit(z['tree'],[0]*len(hi),hi)==(73,37)
    print('Exact B&B: 73 nodes, 37 strict integer separating certificates; residual cost <=417 impossible; total >=420.',flush=True)

with tempfile.TemporaryDirectory() as td:
    exe=Path(td)/'catalog'
    subprocess.run(['g++','-O3','-std=c++17',str(HERE/'hub_catalog_agent50.cpp'),'-o',str(exe)],check=True)
    settings=[(6,6,0,936,'2071/5'),(6,6,1,181,'1'),(8,8,0,142550,'68417/446'),(8,8,1,12748,'7018/27')]
    for z,setting in zip(certs[:4],settings):
        m,N,single,*rest=setting
        cat=subprocess.check_output([str(exe),str(m),str(N),str(single)],text=True)
        rows,Y,D=check(cat,z,*setting)
        if m==6 and single==0:bnb(rows,Y,D,certs[4])
print('All exact bound certificates verified.')
