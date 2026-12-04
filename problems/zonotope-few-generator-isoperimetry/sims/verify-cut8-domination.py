#!/usr/bin/env python3
"""Check exact radial-domination certificates for CUT_8 facet representatives.

Numerical optimization proposes a_i^2; all acceptance tests use Fraction.
The complete representative list is Christof--Reinelt (SMAPO), with
completeness proved by Dutour Sikirić, Enumeration of the facets of cut
polytopes over some highly symmetric graphs, arXiv:1501.05407.
"""
from fractions import Fraction as F
import hashlib, itertools, math, re, sys, pathlib
import numpy as np
from scipy.optimize import minimize

def parse(text,n=8):
    # PORTA x1+... inequalities, with optional (number) row labels.
    d=n*(n-1)//2
    rows=[]
    for line in text.splitlines():
        if '<=' not in line and '>=' not in line and '≤' not in line and '≥' not in line:
            continue
        line=line.replace('≤','<=').replace('≥','>=')
        line=re.sub(r'^\s*\(\s*\d+\s*\)\s*','',line)
        left,rel,right=re.split(r'(<=|>=)',line,maxsplit=1)
        rhs=F(right.strip().rstrip(';'))
        h=[F(0)]*d
        left=left.replace(' ','').replace('*','')
        matches=list(re.finditer(r'([+-]?)(\d+(?:/\d+)?)?[xX](\d+)',left))
        if not matches or ''.join(m.group(0) for m in matches)!=left:
            raise ValueError(f'Cannot parse row: {line!r}')
        for m in matches:
            sign=-1 if m.group(1)=='-' else 1
            j=int(m.group(3))-1
            if not 0<=j<d: raise ValueError(line)
            h[j]+=sign*F(m.group(2) or 1)
        if rel=='>=': h=[-x for x in h];rhs=-rhs
        rows.append((h,rhs))
    # Alternative: plain integral rows (with RHS first or last, recognized
    # by validity/max equality across the complete cut vertex set).
    if not rows:
        integer_rows=[]
        for line in text.splitlines():
            tok=line.split()
            if len(tok)==d+1 and all(re.fullmatch(r'[+-]?\d+(?:/\d+)?',x) for x in tok):
                integer_rows.append(list(map(F,tok)))
        edges=list(itertools.combinations(range(n),2))
        cuts=[[int(s[i]!=s[j]) for i,j in edges] for s in itertools.product((0,1),repeat=n)]
        for row in integer_rows:
            opts=[]
            for h,rhs in [(row[:-1],row[-1]),(row[1:],row[0])]:
                for sign in [1,-1]:
                    g=[sign*x for x in h];b=sign*rhs
                    if max(sum(x*y for x,y in zip(g,s)) for s in cuts)==b:
                        opts.append((g,b))
            if len(opts)!=1: raise ValueError(f'ambiguous plain row {row}: {len(opts)} possibilities')
            rows.append(opts[0])
    return rows

def certificate(h,c,n):
    edges=list(itertools.combinations(range(n),2))
    active=[(i,j,abs(w)) for (i,j),w in zip(edges,h) if w]
    used=sorted({i for i,j,w in active}|{j for i,j,w in active})
    # triangle class is allowed separately.
    if len(used)==3 and len(active)==3 and len({w for i,j,w in active})==1:
        return 'triangle',None
    # certificate variables x=a^2. First try row maxima.
    x=[max((w for i,j,w in active if k in (i,j)),default=F(0)) for k in range(n)]
    def valid(x):
        return all(x[i]*x[j]>=w*w for i,j,w in active) and 2*sum(x)<=5*c
    if valid(x): return 'exact',x
    # Optimize in log x. Integer and rational approximations from above
    # are certified; failure of a numerical search makes no assertion.
    idx={v:i for i,v in enumerate(used)}
    pairs=[(idx[i],idx[j],2*math.log(float(w))) for i,j,w in active]
    init=np.log(np.array([float(x[i]) for i in used]))
    con=[{'type':'ineq','fun':lambda z,i=i,j=j,w=w:z[i]+z[j]-w} for i,j,w in pairs]
    res=minimize(lambda z:float(np.exp(z).sum()),init,jac=lambda z:np.exp(z),
                 constraints=con,method='SLSQP',options={'ftol':1e-12,'maxiter':1000})
    vals=np.exp(res.x)
    for den in (1,10,100,1000,10000,100000,1000000):
        q=[F(0)]*n
        for k,v in zip(used,vals):q[k]=F(math.ceil((v+1e-9)*den),den)
        if valid(q):return 'exact',q
    # Recover near-rational exact boundary certificates as well.
    for den in (10,100,1000,10000):
        q=[F(0)]*n
        for k,v in zip(used,vals):q[k]=F(float(v)).limit_denominator(den)
        if valid(q):return 'exact',q
    return 'unresolved',(float(sum(vals)),float(F(5,2)*c),str(res.message))

def main():
    path=pathlib.Path(sys.argv[1])
    raw=path.read_bytes()
    print('sha256',hashlib.sha256(raw).hexdigest(),'bytes',len(raw))
    s=raw.decode('utf-8-sig')
    print('first 500 characters:',repr(s[:500]))
    n=8
    rows=parse(s,n)
    print('parsed',len(rows))
    if len(rows)!=147: raise SystemExit('expected 147 orbits')
    edges=list(itertools.combinations(range(n),2))
    cuts=[[int(s[i]!=s[j]) for i,j in edges] for s in itertools.product((0,1),repeat=n)]
    failures=[]; triangles=0
    for k,(h,rhs) in enumerate(rows):
        if max(sum(x*y for x,y in zip(h,s)) for s in cuts)!=rhs:
            raise SystemExit(f'row {k+1} is not valid/tight in assumed coordinates')
        c=2*rhs-sum(h)  # sign inequality sum h_ij epsilon_i epsilon_j >= -c
        assert c>0
        result,data=certificate(h,c,n)
        if result=='triangle':triangles+=1
        elif result=='unresolved': failures.append(k+1);print('UNRESOLVED',k+1,data)
        else: print('CERT',k+1,'c',c,'x',','.join(str(v) for v in data))
    print('triangles',triangles,'unresolved',failures,'certified',147-len(failures)-triangles)
    if failures: raise SystemExit(1)

if __name__=='__main__':main()
