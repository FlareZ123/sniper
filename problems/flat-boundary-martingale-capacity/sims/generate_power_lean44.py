"""Generate ordinary kernel-decide checks of all rational certificates.
Run from any directory: python generate_power_lean44.py > PowerStress44.lean
Then lean PowerStress44.lean (Lean 4.36.0-rc2 tested).
The analytic chart, integration and Bernstein arguments are in the manuscript;
this generates the exact denominator-cleared finite linear equalities/signs.
"""
from fractions import Fraction as F
from math import lcm
from contextlib import redirect_stdout
import sys
from verify_power_stress44 import verify

def emit(name,cols,target,coeffs,strict):
    den=lcm(*(F(c).denominator for c in [*coeffs,*target]))
    assert den>0
    vals=[int(F(c)*den) for c in coeffs]
    rhs=[int(F(c)*den) for c in target]
    assert all(F(x,den)==c for x,c in zip(vals,coeffs,strict=True))
    print('namespace '+name)
    for i,x in enumerate(vals):print(f'def x{i} : Int := {x}')
    for i in range(0,len(vals),24):
        names=', '.join(f'x{j}' for j in range(i,min(i+24,len(vals))))
        rel='>' if strict else '≥'
        print(f'theorem signs{i} : ([{names}] : List Int).all (fun x => decide (x {rel} 0)) = true := by decide')
    rows=[[] for _ in rhs]
    for j,col in enumerate(cols):
        for i,k in col.items():rows[i].append(f'({k} : Int) * x{j}')
    for i,row in enumerate(rows):
        left=' + '.join(row) if row else '(0 : Int)'
        print(f'theorem row{i} : {left} = ({rhs[i]} : Int) := by decide')
    print('#print axioms signs0\n#print axioms row0')
    print('end '+name)

def main():
    with redirect_stdout(sys.stderr):data=verify()
    print('import Lean\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\nnamespace PowerStress44')
    for i,(_,cols,r,high,_,cc,B,low,parts,rho) in enumerate(data):
        emit(f'High{i}',cols,r,high,True)
        for k,(R,s) in enumerate(zip(B,low,strict=True)):
            emit(f'Low{i}_{k}',cc,R,s,all(x>0 for x in s))
        d=lcm(*(x.denominator for x in parts));expr=' + '.join(f'({int(x*d)} : Int)' for x in parts)
        print(f'theorem separator{i} : {expr} < 0 := by decide')
        print(f'theorem gram{i} : 3 * ({rho.numerator} : Int) > -{rho.denominator} ∧ ({rho.numerator} : Int) < {rho.denominator} := by decide')
        print(f'#print axioms separator{i}\n#print axioms gram{i}')
    print('end PowerStress44')
if __name__=='__main__':main()
