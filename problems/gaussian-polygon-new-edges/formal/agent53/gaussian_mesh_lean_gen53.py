#!/usr/bin/env python3
"""Generate proof-carrying exact tables and all finite mesh blocks for Lean.
Generated numbers are untrusted: every entry and every block is checked by
kernel reduction, and the generic join theorems certify full coverage.
"""
from pathlib import Path
from gaussian_two_sharp_agent53 import Q,R,arrays,mulup
from gaussian_two_sharp_simpson53 import S,interpolate,powerup
from math import isqrt
import argparse


def lookup(rows,start=0):
    if len(rows)==1:
        return '⟨'+','.join(map(str,rows[0]))+'⟩'
    m=len(rows)//2
    return f'if i < {start+m} then ({lookup(rows[:m],start)}) else ({lookup(rows[m:],start+m)})'


def blocks(total,step):
    return [(i,min(step,total-i)) for i in range(0,total,step)]


def gentable(out,tabsize=8):
    el,eh,fl,fh,_=arrays(S)
    sl=sh=0;rows=[]
    for i in range(len(el)):
        if i:
            sl+=el[i-1]+el[i];sh+=eh[i-1]+eh[i]
        rows.append((el[i],eh[i],fl[i],fh[i],sl,sh))
    lines=['import GaussianMesh53','namespace GaussianMesh53','set_option maxHeartbeats 0','set_option maxRecDepth 100000',
           'def data128 (i : Nat) : Entry := '+lookup(rows)]
    bs=blocks(len(rows),tabsize);names=[]
    for i,l in bs:
        name=f'table_{i}';names.append(name)
        lines.append(f'theorem {name} : allRange (checkEntry data128) {i} {l} = true := by decide +kernel')
    expr=names[-1]
    for name in reversed(names[:-1]): expr=f'allRange_join {name} ({expr})'
    lines.append(f'theorem table_all : allRange (checkEntry data128) 0 {len(rows)} = true := {expr}')
    lines.append('theorem all_entries_valid (i : Nat) (h : i < 897) : checkEntry data128 i = true := by\n  have t := (allRange_iff (checkEntry data128) 0 897).mp table_all i h\n  simpa using t')
    lines.append('theorem tail_exp_exact : (data128 896).eh = 26 := by decide +kernel')
    lines+=['end GaussianMesh53','#print axioms GaussianMesh53.table_all','#print axioms GaussianMesh53.all_entries_valid','#print axioms GaussianMesh53.tail_exp_exact']
    (out/'GaussianData53.lean').write_text('\n'.join(lines)+'\n')
    return el,eh,fl,fh


def genmesh(out,mesh,n,abs_only,der,arrays_,blocksize=4):
    el,eh,fl,fh=arrays_;N=mesh;p=n-1;rows=[]
    flag='true' if abs_only else 'false';name=f'Mesh{n}'
    def weight(i,lim): return 1 if i==0 or i==lim else 4 if i%2 else 2
    for i in range(R*N+1):
        _,e1=interpolate(el,eh,i,N,2)
        f1l,f1h=interpolate(fl,fh,i,N,1)
        x=powerup(f1h,p);xb=powerup(Q-f1l,p);z=0
        for j in range(N+1):
            _,e2=interpolate(el,eh,i*j,N*N,2)
            f2l,f2h=interpolate(fl,fh,i*j,N*N,1)
            y=powerup(f2h,p);yb=powerup(Q-f2l,p)
            den=min(Q,isqrt((Q*N)**2//(N*N+j*j))+1)
            w=mulup(mulup(e1,e2),den)
            v=mulup(x+xb,y+yb) if abs_only else mulup(x,y)+mulup(xb,yb)
            z+=weight(i,R*N)*weight(j,N)*mulup(w,v)
        rows.append(z)
    lines=['import GaussianData53','namespace GaussianMesh53','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    bs=blocks(len(rows),blocksize);fn=f'(rowEval data128 {N} {n} {flag})';names=[]
    for i,l in bs:
        nm=f'block{n}_{i}';names.append(nm)
        lines.append(f'theorem {nm} : sumRange {fn} {i} {l} = {sum(rows[i:i+l])} := by decide +kernel')
    lines.append("attribute [local irreducible] sumRange rowEval simpsonNode data128")
    # Combine using exact generic join; each calculation only references checked blocks.
    # Construct nested equalities using a generated recursive proof tree.
    for i in range(len(bs)-1,-1,-1):
        st,l=bs[i];rem=len(rows)-st;tot=sum(rows[st:])
        nm=f'total{n}_{st}'
        if i==len(bs)-1:
            lines.append(f'theorem {nm} : sumRange {fn} {st} {rem} = {tot} := {names[i]}')
        else:
            nextst=bs[i+1][0];rest=rem-l;subtot=sum(rows[st:nextst]);resttot=sum(rows[nextst:]);
            # Definitional arithmetic endpoints; only rewrite checked block and suffix.
            lines.append(f'theorem {nm} : sumRange {fn} {st} {rem} = {tot} := merge_checked {fn} {st} {l} {rest} {rem} {nextst} {subtot} {resttot} {tot} (by decide +kernel) (by decide +kernel) {names[i]} total{n}_{nextst} (by decide +kernel)')
    lines.append(f'theorem mesh{n}_exact : meshSum data128 {N} {n} {flag} = {sum(rows)} := total{n}_0')
    lines.append(f'theorem mesh{n}_upper : upper {N} {n} (meshSum data128 {N} {n} {flag}) {der} (data128 896).eh {flag} < 227/100 := by\n  rw [mesh{n}_exact, tail_exp_exact]\n  decide +kernel')
    lines+=['end GaussianMesh53',f'#print axioms GaussianMesh53.mesh{n}_exact',f'#print axioms GaussianMesh53.mesh{n}_upper']
    (out/f'Gaussian{name}53.lean').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,default=Path('.'));ap.add_argument('--table-block',type=int,default=8);ap.add_argument('--mesh-block',type=int,default=4);a=ap.parse_args();a.out.mkdir(parents=True,exist_ok=True)
    ar=gentable(a.out,a.table_block)
    for N,n,abs_only,der in [(24,3,False,5235),(24,4,False,8866),(32,5,True,28384)]:genmesh(a.out,N,n,abs_only,der,ar,a.mesh_block)
