#!/usr/bin/env python3
"""Generate ordinary kernel-checked Lean proofs from the exact DPLL certificates.
Run in this directory; import Check.lean (compiled via lean -o Check.olean).
Each generated batch proves every encoded formula has no Boolean model.
"""
from pathlib import Path
import sys
from topology import cases
from certify import formula,search,replay

def as_lean(t):
    if t[0]=='c':return f'(.clash {t[1]})'
    if t[0]=='u':
        _,j,v,s,ch=t;return f'(.unit {j} {v} {str(s).lower()} {as_lean(ch)})'
    _,v,l,r=t;return f'(.split {v} {as_lean(l)} {as_lean(r)})'

def formula_lean(C,n):
    return '#['+','.join(f'({p},{q})' for p,q in C)+']'

def main():
    root=Path(sys.argv[1] if len(sys.argv)>1 else 'generated');root.mkdir(exist_ok=True)
    batch=int(sys.argv[2]) if len(sys.argv)>2 else 4
    limit=int(sys.argv[3]) if len(sys.argv)>3 else 606
    k=0;lines=[]
    for q in (1,2,3):
        for c in cases(q):
            if k>=limit:break
            if k%batch==0:lines=['import Check','open Shell11','set_option maxRecDepth 100000','set_option maxHeartbeats 0']
            C,n=formula(c);p=search(C);assert p is not None;replay(C,n,p)
            lines += [f'def f{k} : Formula := {formula_lean(C,n)}',f'def p{k} : Cert := {as_lean(p)}',f'theorem noModel{k} : ¬ ∃ v, Model v f{k} := unsat f{k} p{k} (by decide)',f'#print axioms noModel{k}']
            k+=1
            if k%batch==0 or k==limit:
                (root/f'Batch{(k-1)//batch:03}.lean').write_text('\n'.join(lines)+'\n')
        if k>=limit:break
    if k%batch and k<limit:(root/f'Batch{(k-1)//batch:03}.lean').write_text('\n'.join(lines)+'\n')
    print('generated',k,'proofs')

if __name__=='__main__':main()
