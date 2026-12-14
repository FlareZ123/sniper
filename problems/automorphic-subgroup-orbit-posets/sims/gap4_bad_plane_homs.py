#!/usr/bin/env python3
"""All-prime local algebras and dominance of the five exceptional planes."""
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
from universal_padic15 import Series,kernel_certificate

BAD_PLANES={'S3_6_36':[0,1],'S3_6_42':[1,2],
            'S3_6_48':[1,2],'S3_6_49':[2,3],'S3_6_51':[0,1]}
DOMINANCE=['S3_6_49','S3_6_42','S3_6_48','S3_6_51','S3_6_36']


def hom_system(source,target,t):
    ss,tt=source['exps'],target['exps'];sg,tg=source['generators'],target['generators']
    so,to=source['orders'],target['orders'];ns,nt,ks,kt=len(ss),len(tt),len(so),len(to)
    nv=ns*nt+ks*kt;L=max(ss+tt);rows=[]
    for i,ei in enumerate(tt):
        for b in range(ks):
            row=[0]*nv
            for j,ej in enumerate(ss):row[i*ns+j]+=t**(L-ei+max(ei-ej,0))*sg[b][j]
            for a in range(kt):row[nt*ns+a*ks+b]-=t**(L-ei+max(to[a]-so[b],0))*tg[a][i]
            rows.append(row)
    return rows,nv,L


def integral_rref(rows,ncols):
    a=[list(r) for r in rows];k=0;piv=[]
    for j in range(ncols):
        if not any(r[j] for r in a[k:]):continue
        q=next((i for i in range(k,len(a)) if abs(a[i][j])==1),None)
        assert q is not None,('nonunit integral pivot',j,a)
        a[k],a[q]=a[q],a[k]
        if a[k][j]==-1:a[k]=[-x for x in a[k]]
        for i in range(len(a)):
            if i!=k and a[i][j]:
                z=a[i][j];a[i]=[x-z*y for x,y in zip(a[i],a[k])]
        piv.append(j);k+=1
    assert not any(any(r) for r in a[k:])
    return a[:k],piv


def contains(basis,pivots,vector):
    v=list(vector)
    for row,j in zip(basis,pivots):
        z=v[j];v=[x-z*y for x,y in zip(v,row)]
    return not any(v)


def projected_hom(source,target,source_columns):
    t=Series.variable(7);ns,nt=len(source['exps']),len(target['exps'])
    rows,nv,L=hom_system(source,target,t)
    selected=[i*ns+j for i in range(nt) for j in source_columns]
    cert=kernel_certificate(rows,nv,L,selected)
    width=len(source_columns)
    images=[[z if target['exps'][k//width]>=source['exps'][source_columns[k%width]] else 0
             for k,z in enumerate(v)] for v in cert['residue_basis']]
    basis,pivots=integral_rref(images,nt*width)
    return basis,pivots,cert['valuations']


def run():
    ps=json.loads((HERE/'low_cube_gap4_pairs15.json').read_text());t=Series.variable(7)
    for o in ps:o['generators']=[[0 if a is None else t**a for a in g] for g in o['monomial_generators']]
    byname={o['name']:o for o in ps};local=[];cross=[]
    for name,(a,b) in BAD_PLANES.items():
        o=byname[name];n=len(o['exps']);basis,piv,vals=projected_hom(o,o,list(range(n)))
        expected=[[int(i==j) for i in range(n) for j in range(n)]]
        expected += [[int((i,j)==(r,c)) for i in range(n) for j in range(n)]
                     for r in range(n) for c in range(r+1,n) if (r,c)!=(a,b)]
        eb,ep=integral_rref(expected,n*n)
        assert len(basis)==len(eb)
        assert all(contains(basis,piv,v) for v in expected)
        assert all(contains(eb,ep,v) for v in basis)
        local.append(dict(name=name,exps=o['exps'],plane=[a,b],basis=basis,pivots=piv,
                          exact_image='scalar I plus every upper matrix unit except the indicated adjacent one',
                          hom_pivot_valuations=vals))
    for source_name in BAD_PLANES:
        for target_name in BAD_PLANES:
            source=byname[source_name];target=byname[target_name]
            sc,tc=BAD_PLANES[source_name],BAD_PLANES[target_name]
            basis,piv,vals=projected_hom(source,target,sc);n=len(target['exps'])
            units=[contains(basis,piv,[int(k==i*2+j) for k in range(n*2)]) for i in tc for j in range(2)]
            forward=DOMINANCE.index(source_name)<DOMINANCE.index(target_name)
            assert all(units)==forward
            plane_basis,plane_piv=integral_rref([[v[i*2+j] for i in tc for j in range(2)] for v in basis],4)
            expected_plane=([[int(i==j) for j in range(4)] for i in range(4)] if forward else
                            [[1,0,0,1]] if source_name==target_name else [])
            assert plane_basis==expected_plane
            cross.append(dict(source=source_name,target=target_name,source_plane=sc,target_plane=tc,
                              full_plane_matrix_units=all(units),coordinate_units=units,
                              plane_projection_basis=plane_basis,
                              basis=basis,pivots=piv,hom_pivot_valuations=vals))
    out=dict(dominance=DOMINANCE,local=local,cross=cross,
             universal_kernel_systems=len(local)+len(cross),
             result='all integer unit-pivot identities passed')
    (HERE/'gap4_bad_plane_homs.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k not in ('local','cross')},indent=2))


if __name__=='__main__':run()
