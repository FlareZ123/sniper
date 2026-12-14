#!/usr/bin/env python3
"""Exact golden-residue inputs for the three final quintic profiles.

Uses the separately checked known-sum local table.  No graph catalogue is
regenerated.  This verifies the scalar reduction and four resonant local
kernels used by the combinatorial golden-support obstruction theorem.
All arithmetic is integer or Fraction arithmetic; no SymPy dependency.
"""
from fractions import Fraction as F
from math import isqrt
from itertools import combinations
from pathlib import Path
import argparse,json,hashlib

EDGES=list(combinations(range(5),2))
CASES=[(18,13,53695596072,1172959,228207),
       (20,15,31801,1361,83),
       (28,23,4779443724,2922739,900013)]

def valuation(v,p):
    v=F(v);assert v!=0;n,d=v.numerator,v.denominator;k=0
    while n%p==0:n//=p;k+=1
    while d%p==0:d//=p;k-=1
    return k

def scalars(X, f, b, p):
    u, q, a = X-1-f, b+1, p-1
    Y, v0 = F(X*a, b), F(p*q, u)
    assert Y.denominator == v0.denominator == 1
    Y, v0 = int(Y), int(v0)
    g, d, e = Y-1-v0, u+p, v0+q
    assert u > 0 and min(f,g) >= 2 and min(d,e) >= 4 and d != e
    assert X*u % 2 == Y*v0 % 2 == 0
    assert X*a == Y*b and u*v0 == p*q
    t, w, v, h = F(1,X+Y), F(1,d), F(1,e), F(X,X+Y)
    eta = 1/(h/w+(1-h)/v)
    G, Go = 1/(1-t-w), 1/(1-t-v)
    c, ci, co = 1/(1-w-v), 1/(1-2*w), 1/(1-2*v)
    A0 = (1-2*t)*t/(1+eta)
    U, W = A0+(w-t)**2, A0+(v-t)**2
    D = (1-t-w)*(w+t-2*t*eta/(1+eta))
    Q = (1-t-w)*(h+(1-h)*w/(1-t))
    Lam = G+(u+1)*ci+a*c
    return dict(X=X,f=f,b=b,p=p,u=u,q=q,a=a,Y=Y,v0=v0,g=g,d=d,e=e,
                Go=Go,c=c,ci=ci,co=co,G=G,U=U,W=W,D=D,Q=Q,Lambda=Lam,x=Lam/ci)


def adjacency(mask):
    A=[[0]*5 for _ in range(5)]
    for k,(i,j) in enumerate(EDGES):
        if mask>>k&1:A[i][j]=A[j][i]=1
    return A

def nullspace(A,p):
    M=[[v%p for v in row] for row in A];r=0;piv=[]
    for c in range(5):
        k=next((k for k in range(r,len(M)) if M[k][c]),None)
        if k is None:continue
        M[r],M[k]=M[k],M[r];iv=pow(M[r][c],-1,p)
        M[r]=[v*iv%p for v in M[r]]
        for k in range(len(M)):
            if k!=r and M[k][c]:
                q=M[k][c];M[k]=[(a-q*b)%p for a,b in zip(M[k],M[r])]
        piv.append(c);r+=1
    out=[]
    for c in range(5):
        if c in piv:continue
        v=[0]*5;v[c]=1
        for i,j in enumerate(piv):v[j]=-M[i][c]%p
        out.append(v)
    return out

def path_pattern(A,v,x,p):
    support=[i for i in range(5) if v[i]%p]
    assert len(support)==4
    neigh={i:[j for j in support if A[i][j]] for i in support}
    assert sorted(map(len,neigh.values()))==[1,1,2,2]
    path=[min(i for i in support if len(neigh[i])==1)]
    while len(path)<4:
        opts=[j for j in neigh[path[-1]] if j not in path]
        assert len(opts)==1;path.append(opts[0])
    inv=pow(v[path[0]],-1,p)
    assert [v[i]*inv%p for i in path]==[1,-x%p,x,p-1]
    return {'support_path':path,'zero_coordinate':next(i for i in range(5) if i not in support)}

def poly_eval(cs,x,p):
    v=0
    for c in cs:v=(v*x+c)%p
    return v

def local_certificate(table,p,x):
    records=table['integer_identity_records'];resonant=[]
    for r in records:
        assert r['integer_denominator']%p
        zero=[i for i in r['factor_ids'] if poly_eval(table['factors'][i]['coefficients'],x,p)==0]
        if zero:
            assert zero==[4];resonant.append(r)
    assert [r['representative_mask'] for r in resonant]==[21,59,220,223]
    report=[]
    for r in resonant:
        mask=r['representative_mask'];A=adjacency(mask)
        M=[[A[i][j]+(x if i==j else 0) for j in range(5)] for i in range(5)]+[[1]*5]
        B=nullspace(M,p)
        for v in B:
            assert sum(v)%p==0
            assert all(sum(M[i][j]*v[j] for j in range(5))%p==0 for i in range(6))
        item={'mask':mask,'nullity':len(B),'basis':B,
              'local_degrees':[sum(row) for row in A]}
        if mask!=220:
            assert len(B)==1;item.update(path_pattern(A,B[0],x,p))
            zd=sum(A[item['zero_coordinate']])
            assert zd=={21:0,59:2,223:4}[mask]
        else:
            assert len(B)==2 and all(sum(row)==2 for row in A)
            minors=[(B[0][i]*B[1][j]-B[0][j]*B[1][i])%p for i,j in EDGES]
            assert all(minors)
            item['all_two_coordinate_minors_nonzero']=True
            item['one_zero_patterns']=[]
            for t in range(5):
                v=[(B[1][t]*B[0][j]-B[0][t]*B[1][j])%p for j in range(5)]
                assert v[t]==0
                item['one_zero_patterns'].append(path_pattern(A,v,x,p))
        report.append(item)
    assert all(pow(x,k,p)!=p-1 for k in range(-3,4))
    return {'resonant_representatives':report,
            'nonzero_support_at_least_four':True,
            'no_x_power_minus_one_for_abs_exponent_le_3':True}

def run(table):
    assert (table['matrix_count'],table['unlabeled_graphs'],table['local_types'],table['factor_count'])==(1024,34,6,5)
    out=[]
    for X,b,k,p,xb in CASES:
        assert all(p%d for d in range(2,isqrt(p)+1))
        D=scalars(X,5,b,k);nu=lambda v:valuation(v,p)
        assert D['x'].denominator%p
        x=D['x'].numerator*pow(D['x'].denominator,-1,p)%p
        assert x==xb and (x*x-x-1)%p==0 and x not in (0,1,p-1,2)
        vv={key:nu(D[key]) for key in ('Go','c','ci','co','Lambda','U','D','Q','W')}
        assert vv=={'Go':-1,'c':0,'ci':0,'co':0,'Lambda':0,'U':0,'D':0,'Q':0,'W':0}
        remainder=nu(D['b']*D['c']+D['v0']*D['co'])
        assert remainder>=0 and nu(D['x']**2-D['x']-1)==1
        assert X>12
        local=local_certificate(table,p,x)
        out.append({'X':X,'f':5,'b':b,'p_parameter':k,'prime':p,'xbar':x,
                    'Y':D['Y'],'g':D['g'],'d':D['d'],'e':D['e'],
                    'valuations':vv,'opposite_remainder_diagonal_valuation':remainder,
                    'golden_factor_valuation':1,'local_kernel_certificate':local,
                    'golden_obstruction_applies':True,
                    'scalars':{key:str(D[key]) for key in vv}|{'x':str(D['x'])}})
    return {'all_pass':True,'cases':out,'remaining':[]}

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--table',type=Path,default=Path(__file__).with_name('cone_quintic_known_sum63_output.json'))
    parser.add_argument('--output',type=Path,default=Path(__file__).with_name('cone-quintic-golden-residues63-output.json'))
    args=parser.parse_args();result=run(json.loads(args.table.read_text()))
    result['source_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    result['known_sum_table_sha256']=hashlib.sha256(args.table.read_bytes()).hexdigest()
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({'all_pass':True,'cases':len(result['cases']),'remaining':0}))
