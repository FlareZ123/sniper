#!/usr/bin/env python3
"""Universal full-socle image shapes controlling every (7,3) line quotient."""
import json
from pathlib import Path
from time import perf_counter
import sys
from math import gcd

HERE=Path(__file__).resolve().parent
SIMS=HERE if (HERE/'low_cube_gap4_pairs15.json').exists() else HERE.parent/'research/automorphic/sims'
sys.path.insert(0,str(SIMS))
from universal_padic15 import Series,kernel_certificate
from low_cube_socle15 import hom_system
from low_cube_gap4_hom15 import pairs

BAD={'S3_6_36':(0,1),'S3_6_42':(1,2),'S3_6_48':(1,2),
     'S3_6_49':(2,3),'S3_6_51':(0,1)}
DOMINANCE=['S3_6_49','S3_6_42','S3_6_48','S3_6_51','S3_6_36']
EPSILON={'S3_6_36':-1,'S3_6_42':1,'S3_6_48':1,'S3_6_49':-1,'S3_6_51':-1}
CRITICAL={name:{(1,0),(0,1),(1,e)} for name,e in EPSILON.items()}


def span2(rows):
    rows=[tuple(row) for row in rows if any(row)]
    if not rows:return dict(dimension=0)
    divisor=0
    for a,b in rows:
        for c,d in rows:divisor=gcd(divisor,abs(a*d-b*c))
    if divisor:
        assert divisor==1,('nonprimitive rank-two lattice',rows,divisor)
        return dict(dimension=2,determinant_gcd=1)
    a,b=rows[0];divisor=gcd(abs(a),abs(b));v=(a//divisor,b//divisor)
    if next(x for x in v if x)<0:v=tuple(-x for x in v)
    pivot=next(i for i,x in enumerate(v) if x);multiple_gcd=0
    for row in rows:
        assert row[pivot]%v[pivot]==0
        coefficient=row[pivot]//v[pivot]
        assert tuple(coefficient*x for x in v)==row
        multiple_gcd=gcd(multiple_gcd,abs(coefficient))
    assert multiple_gcd==1,('nonprimitive rank-one lattice',rows,multiple_gcd)
    return dict(dimension=1,generator=v,coefficient_gcd=1)


def unit_rref(rows,ncols):
    a=[list(row) for row in rows if any(row)];k=0;pivots=[]
    for j in range(ncols):
        if not any(row[j] for row in a[k:]):continue
        pivot=next((i for i in range(k,len(a)) if abs(a[i][j])==1),None)
        assert pivot is not None,('nonunit integral pivot',j,a)
        a[k],a[pivot]=a[pivot],a[k]
        if a[k][j]==-1:a[k]=[-x for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                c=a[i][j];a[i]=[x-c*y for x,y in zip(a[i],a[k])]
        pivots.append(j);k+=1
    assert not any(any(row) for row in a[k:])
    return a[:k],pivots


def member(vector,basis,pivots):
    v=list(vector)
    for row,j in zip(basis,pivots):
        c=v[j];v=[x-c*y for x,y in zip(v,row)]
    return not any(v)


def unit(n,j):return [int(i==j) for i in range(n)]


def fixed_shape(rows,target):
    n=len(target['exps']);basis,pivots=unit_rref(rows,n)
    if target['name'] not in BAD:
        assert basis==[unit(n,j) for j in range(len(basis))]
        return dict(kind='prefix',dimension=len(basis))
    a,b=BAD[target['name']]
    plane=span2([(row[a],row[b]) for row in rows])
    if plane['dimension']==1:
        v=tuple(plane['generator']);assert v in CRITICAL[target['name']],(target['name'],v)
        last=[0]*n;last[a],last[b]=v
        expected=[unit(n,j) for j in range(a)]+[last]
        assert basis==expected,(target['name'],basis,expected)
        return dict(kind='critical_plane_line',lower_dimension=a,line=v)
    assert basis==[unit(n,j) for j in range(len(basis))],(target['name'],basis)
    assert len(basis)<=a if plane['dimension']==0 else len(basis)>=b+1
    return dict(kind='prefix',dimension=len(basis))


def main():
    start=perf_counter();ps=pairs(Series.variable(7));q=Series.variable(7)
    ordinary=[];cross=[];covectors=[];pivots=[]
    slopes={name:set() for name in BAD}
    for si,s in enumerate(ps):
        ns=len(s['exps'])
        for ti,t in enumerate(ps):
            nt=len(t['exps']);rows,nvars,L=hom_system(s,t,q)
            cert=kernel_certificate(rows,nvars,L,list(range(ns*nt)));pivots.append(cert['valuations'])
            mats=[[[v[i*ns+j] if t['exps'][i]>=s['exps'][j] else 0 for j in range(ns)]
                    for i in range(nt)] for v in cert['residue_basis']]
            for j in range(ns):
                if s['name'] in BAD and j in BAD[s['name']]:continue
                shape=fixed_shape([[a[i][j] for i in range(nt)] for a in mats],t)
                ordinary.append(dict(source=si,coordinate=j,target=ti,shape=shape))
                if shape['kind']=='critical_plane_line':slopes[t['name']].add(tuple(shape['line']))
            if s['name'] in BAD:
                a,b=BAD[s['name']]
                for j in range(nt):
                    if t['name'] in BAD and j in BAD[t['name']]:continue
                    space=span2([(m[j][a],m[j][b]) for m in mats])
                    if space['dimension']==1:
                        x,y=space['generator'];ker=(y,-x)
                        if next(v for v in ker if v)<0:ker=tuple(-v for v in ker)
                        assert ker in CRITICAL[s['name']],(s['name'],t['name'],j,ker)
                        slopes[s['name']].add(ker)
                    covectors.append(dict(source=si,target=ti,coordinate=j,space=space))
                if t['name'] in BAD:
                    c,d=BAD[t['name']]
                    projected=[[m[c][a],m[c][b],m[d][a],m[d][b]] for m in mats]
                    projected_basis,_=unit_rref(projected,4)
                    full=[[x for row in [[m[i][a],m[i][b]] for i in range(nt)] for x in row] for m in mats]
                    full_basis,full_pivots=unit_rref(full,2*nt)
                    if s['name']==t['name']:
                        assert projected_basis==[[1,0,0,1]]
                        kind='scalar_identity'
                    elif DOMINANCE.index(s['name'])<DOMINANCE.index(t['name']):
                        assert projected_basis==[unit(4,j) for j in range(4)]
                        for out in (c,d):
                            for inp in (0,1):
                                assert member(unit(2*nt,2*out+inp),full_basis,full_pivots)
                        kind='full_matrix_with_pure_plane_units'
                    else:
                        assert projected_basis==[]
                        kind='zero'
                    cross.append(dict(source=s['name'],target=t['name'],kind=kind,
                                      projected_basis=projected_basis,
                                      full_restriction_basis=full_basis,full_pivots=full_pivots))
    assert all(slopes[name]==CRITICAL[name] for name in BAD)
    out=dict(result='ALL_PRIME_FULL_SOCLE_IMAGE_SHAPES_PASS',
             primitive_names=[x['name'] for x in ps],hom_systems=len(pivots),
             ordinary_coordinate_images=len(ordinary),bad_covector_spaces=len(covectors),
             bad_plane_pairs=len(cross),dominance=DOMINANCE,
             critical_slopes={name:sorted(value) for name,value in slopes.items()},
             ordinary_images=ordinary,bad_covectors=covectors,bad_plane_maps=cross,
             hom_pivot_valuations=pivots,seconds=round(perf_counter()-start,3))
    (HERE/'gap4_full_image_certificate.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in
        ('primitive_names','ordinary_images','bad_covectors','bad_plane_maps','hom_pivot_valuations')},indent=2))


if __name__=='__main__':main()
