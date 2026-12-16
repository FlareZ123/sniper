#!/usr/bin/env python3
"""Export universal Hom diagonalizations and integral image traces to Lean."""
from pathlib import Path
import json
import sys
from time import perf_counter

HERE = Path(__file__).resolve().parent
SIMS = HERE
sys.path.insert(0,str(SIMS))
from universal_padic15 import Series, kernel_certificate
from low_cube_socle15 import hom_system, pairs


def integral_trace(rows,ncols):
    a=[list(r) for r in rows];ops=[];k=0
    for j in range(ncols):
        if not any(row[j] for row in a[k:]): continue
        i=next((i for i in range(k,len(a)) if abs(a[i][j])==1),None)
        assert i is not None
        a[k],a[i]=a[i],a[k];ops.append(('rswap',k,i))
        if a[k][j]==-1:
            a[k]=[-x for x in a[k]];ops.append(('rscale',k,(-1,)))
        for i in range(len(a)):
            if i!=k and a[i][j]:
                z=-a[i][j]
                a[i]=[x+z*y for x,y in zip(a[i],a[k])]
                ops.append(('radd',i,k,(z,)))
        assert j==k
        k+=1
    assert a[:k]==[[int(i==j) for j in range(ncols)] for i in range(k)]
    assert not any(any(r) for r in a[k:])
    return k,ops


def li(xs): return '['+','.join(str(x) for x in xs)+']'
def op(o):
    if o[0] in ('rswap','cswap'): return f'.{o[0]} {o[1]} {o[2]}'
    if o[0]=='rscale': return f'.rscale {o[1]} {li(o[2])}'
    return f'.{o[0]} {o[1]} {o[2]} {li(o[3])}'
def ops(os): return '['+','.join(op(o) for o in os)+']'
def mat(rows,L):
    return '['+','.join('['+','.join(li(Series(x,L).c) for x in row)+']' for row in rows)+']'


def main(limit):
    started=perf_counter();ps=pairs(Series.variable(6));records=[]
    preamble=(HERE/'UniversalTrace15.lean').read_text()
    out=[preamble,'\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\n',
         'namespace UniversalHomCertificates15\nopen UniversalTrace15\n']
    for si,s in enumerate(ps):
        for ti,t in enumerate(ps):
            q=27*si+ti
            if q>=limit:break
            rows,nvars,L=hom_system(s,t,Series.variable(6))
            cert=kernel_certificate(rows,nvars,L,record=True)
            ns,nt=len(s['exps']),len(t['exps']);pcs=[];ranks=[]
            for j,ej in enumerate(s['exps']):
                images=[[col[i*ns+j] if t['exps'][i]>=ej else 0 for i in range(nt)]
                        for col in cert['residue_basis']]
                image_rank,image_ops=integral_trace(images,nt)
                ranks.append(image_rank)
                pcs.append('{imageRank := '+str(image_rank)+', operations := '+ops(image_ops)+'}')
            name=f'cert_{q:03d}'
            out.append(f'def {name} : Certificate := {{\n'
                f' sourceExps := {li(s["exps"])}, targetExps := {li(t["exps"])},\n'
                f' exponent := {L}, variables := {nvars},\n'
                f' input := {mat(rows,L)},\n'
                f' operations := {ops(cert["operations"])},\n'
                f' valuations := {li(cert["valuations"])},\n'
                f' projections := [{",".join(pcs)}] }}\n'
                f'theorem checked_{q:03d} : check {name} = true := by decide +kernel\n')
            records.append(dict(index=q,source=s['name'],target=t['name'],ranks=ranks,
                                operations=len(cert['operations'])))
    if limit==729:
        out.append('def allCertificates : List Certificate := ['+
                   ','.join(f'cert_{q:03d}' for q in range(729))+']\n')
        out.append('theorem all_certificates_checked : allCertificates.all check = true := by\n'
                   '  simp only [allCertificates, List.all_cons, List.all_nil, Bool.and_true,\n    '+
                   ', '.join(f'checked_{q:03d}' for q in range(729))+']\n')
        out.append('#print axioms all_certificates_checked\n')
    else:
        out.append('#print axioms checked_000\n')
    out.append('end UniversalHomCertificates15\n')
    target=HERE/('UniversalHomCertificates15.lean' if limit==729 else 'UniversalHomTest15.lean')
    target.write_text(''.join(out))
    (HERE/'universal_trace15_manifest.json').write_text(json.dumps(records,indent=2)+'\n')
    print(json.dumps({'systems':len(records),'bytes':target.stat().st_size,
                     'seconds':round(perf_counter()-started,3),'file':str(target)}))

if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 729)
