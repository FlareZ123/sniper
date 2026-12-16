#!/usr/bin/env python3
"""Exact degree-nine certificate for the (2,1),(6,3) resonant jet system.

Requires SymPy, NumPy, g++ and GMP. Run:
    python SchneiderResonantJets8.py
with SchneiderResonantCertificate8.cpp beside this file. Modular row selection
and p-adic lifting are discovery aids only; final verification uses integers.
No external certificate or data are required.
"""
from pathlib import Path
import hashlib
import subprocess
import tempfile
import numpy as np
import sympy as s
from sympy.polys.rings import ring
from sympy.polys.domains import QQ

R,e,E,u,U,z,Z=ring('e,E,u,U,z,Z',QQ)
zero=R.zero; one=R.one
swapidx=(1,0,3,2,5,4)
def conj(f):
    return R.from_dict({tuple(m[i] for i in swapidx):a for m,a in R(f).items()})
def coef(a,i):return a[i] if 0<=i<len(a) else zero
def mulcoef(n,*arrs):
    if n<0:return zero
    if len(arrs)==1:return coef(arrs[0],n)
    if len(arrs)==2:return sum((coef(arrs[0],j)*coef(arrs[1],n-j) for j in range(n+1)),zero)
    return sum((coef(arrs[0],j)*mulcoef(n-j,*arrs[1:]) for j in range(n+1)),zero)
def gauge(a):
    return [[(2*n)*(2*n-1)*a[n] for n in range(1,len(a))],[2*n*a[n] for n in range(1,len(a))],[(1-2*n)*x for n,x in enumerate(a)]]
def mat(k,l,b):
    # Strip common t^(k-2), cross t from 02/12, t^2 from 22, i from 01/02.
    return [[(k+2*n)*(k+2*n-1)*x for n,x in enumerate(b)],[(k+2*n-k*k)*x for n,x in enumerate(b)],[(1-l*l-k-2*n)*x for n,x in enumerate(b)],[k*(k+2*n-1)*x for n,x in enumerate(b)],[l*(k+2*n)*x for n,x in enumerate(b)],[-k*l*x for x in b]]
def rawcoef(n,a,k,l,b,r,s,c,conjugate=False):
    A=gauge(a); B=mat(k,l,b); C=mat(r,s,c)
    if conjugate:
        C=[[conj(x) for x in v] for v in C]
        C[3]=[-x for x in C[3]]; C[4]=[-x for x in C[4]]
    p=lambda j,x,y,z:mulcoef(j,A[x],B[y],C[z])
    return p(n,2,0,1)+p(n,2,1,0)+2*p(n,2,3,3)+p(n-1,1,0,2)+p(n-1,1,2,0)+2*p(n-1,1,4,4)+p(n-1,0,1,2)+p(n-1,0,2,1)-2*p(n-1,0,5,5)
def loweq(n,a,b,c):return rawcoef(n,a,2,1,b,2,1,b)+2*z*rawcoef(n-2,a,6,3,c,2,1,b,True)
def hieq(n,a,b,c):return rawcoef(n,a,6,3,c,6,3,c)
def cross(n,a,b,c):return rawcoef(n,a,2,1,b,6,3,c)
def coneq(n,a,b,c):return rawcoef(n,a,2,1,b,2,1,b,True)+z*Z*rawcoef(n-4,a,6,3,c,6,3,c,True)+16*mulcoef(n,*gauge(a))

def constraints():
    a=[one,one/2]; b=[one,e]; c=[one,u]; fs=[]
    def solve_linear(lst,fn):
        # At these orders a newly appended jet occurs only linearly, by the
        # degree bounds in the three coefficient convolutions. Check it at 0,1,2.
        lst.append(zero); f0=fn();lst[-1]=one; f1=fn();co=f1-f0
        lst[-1]=2*one
        assert fn()==f0+2*co and co.is_ground and co
        lst[-1]=-f0/co
        return co
    for n in range(2,6):
        ac=solve_linear(a,lambda:coneq(n-1,a,b,c))
        bc=solve_linear(b,lambda:loweq(n,a,b,c))
        cc=solve_linear(c,lambda:hieq(n,a,b,c))
        assert (ac,bc,cc)==(R(64*n*n),R(-16*n*(n-1)),R(-240*n*(n-1)))
        assert coneq(n-1,a,b,c)==0 and loweq(n,a,b,c)==0 and hieq(n,a,b,c)==0
        f=cross(n,a,b,c);fs.extend([f,conj(f)])
        print('jet',n,'elimination coefficients',ac,bc,cc,flush=True)
    syms=s.symbols('e E u U z Z');e0,E0,u0,U0,z0,Z0=syms
    fs=[s.sympify(str(f),locals=dict(zip('e E u U z Z'.split(),syms))) for f in fs]
    sol={z0:s.solve(fs[0],z0)[0],Z0:s.solve(fs[1],Z0)[0]}
    assert s.expand(sol[z0]-(-E0/250+3*e0**2/20-7*e0*u0/150-11*e0/250+49*u0**2/13500+19*u0/3375-s.Rational(1,750)))==0
    ps=[s.Poly(f.subs(sol,simultaneous=True),e0,E0,u0,U0).clear_denoms()[1].primitive()[1] for f in fs[2:]]
    assert [p.total_degree() for p in ps]==[3,3,4,4,5,5]
    assert [len(p.terms()) for p in ps]==[19,19,48,48,100,100]
    return ps

swap=lambda m:(m[1],m[0],m[3],m[2])
def mons(D):return [(a,b,c,n-a-b-c) for n in range(D,-1,-1) for a in range(n,-1,-1) for b in range(n-a,-1,-1) for c in range(n-a-b,-1,-1)]
def matrix(ps,D=9):
    ms=[m for m in mons(D) if m>=swap(m)];ix={m:i for i,m in enumerate(ms)};rows=[];desc=[]
    for i in [0,2,4]:
        f=ps[i]
        for m in mons(D-f.total_degree()):
            row={}
            for t,a in f.terms():
                n=tuple(x+y for x,y in zip(m,t));q=swap(n)
                if n in ix:row[ix[n]]=row.get(ix[n],0)+int(a)
                if q in ix:row[ix[q]]=row.get(ix[q],0)+int(a)
            row={k:v for k,v in row.items() if v}
            rows.append(row);desc.append((i,m))
    assert len(rows)==406 and len(ms)==365 and ms[-1]==(0,0,0,0)
    # Choose linearly independent rows modulo p, ending at constant pivot.
    # This never certifies inconsistency; the full integer check below does.
    p=32003; P={};selected=[];pivcols=[]
    order=sorted(range(len(rows)),key=lambda i:(sum(desc[i][1])+ps[desc[i][0]].total_degree(),sum(desc[i][1]),desc[i][0],desc[i][1]))
    for i in order:
        row=np.zeros(len(ms),dtype=np.int64)
        for j,a in rows[i].items():row[j]=a%p
        for j in sorted(P):
            if row[j]:row[j:]=(row[j:]-row[j]*P[j])%p
        nz=np.flatnonzero(row)
        if len(nz):
            j=int(nz[0]);P[j]=row[j:]*pow(int(row[j]),-1,p)%p;selected.append(i);pivcols.append(j)
            if j==len(ms)-1:break
    assert len(selected)==341 and pivcols[-1]==364
    return ms,[rows[i] for i in selected],pivcols,[desc[i] for i in selected]

def main():
    ps=constraints(); ms,rows,pivcols,desc=matrix(ps)
    data=f'{len(rows)} {len(ms)}\n'+' '.join(map(str,pivcols))+'\n'
    data+=''.join(str(len(row))+' '+' '.join(f'{j} {a}' for j,a in row.items())+'\n' for row in rows)
    print('matrix SHA256',hashlib.sha256(data.encode()).hexdigest(),flush=True)
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'certificate')
        src=Path(__file__).with_name('SchneiderResonantCertificate8.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-lgmpxx','-lgmp','-o',exe],check=True)
        cert=subprocess.run([exe],input=data,text=True,stdout=subprocess.PIPE,check=True).stdout
    den,*weights=map(int,cert.split());assert den>0 and len(weights)==len(rows)
    # Independent verifier: rebuild FULL (uncompressed) polynomial identity.
    # Each selected row means m*f_i+conj(m*f_i). The conjugate primitive
    # polynomial can differ by a nonzero scalar; both vanish at any solution.
    result={}
    for w,(i,m) in zip(weights,desc):
        for t,c in ps[i].terms():
            n=tuple(a+b for a,b in zip(m,t)); q=swap(n)
            result[n]=result.get(n,0)+w*int(c)
            result[q]=result.get(q,0)+w*int(c)
    assert {m:c for m,c in result.items() if c}=={(0,0,0,0):den}
    print('EXACT FULL polynomial identity verified; denominator bits:',den.bit_length())
    print('certificate SHA256',hashlib.sha256(cert.encode()).hexdigest())
if __name__=='__main__':main()
