#!/usr/bin/env python3
"""Generate a Std-only Lean kernel replay of every exact weighted equality.
Run from sims directory: python3 heawood_lean.py > HeawoodReplay.lean
Then lean HeawoodReplay.lean. No native_decide or custom axioms.
The graph-space interpretation of the coefficients is checked separately by
heawood_check.py and justified in the proof."""
import json
from math import lcm
from pathlib import Path
from contextlib import redirect_stdout
import sys
from heawood_check import check_geometry,check_corner,check_arc,Q

def emit(name,details):
    weights,cols,target=details
    D=lcm(*(x.denominator for x in weights));W=[int(w*D) for w in weights]
    print(f'def {name}Weights : List Nat := [{", ".join(map(str,W))}]')
    print(f'def {name}Denom : Nat := {D}')
    print(f'theorem {name}Positive : 0 < {name}Denom ∧ {name}Weights.all (fun n => decide (0 < n)) = true := by decide +kernel')
    for i,b in enumerate(target):
        c=[Q(col[i]) for col in cols];L=lcm(*(x.denominator for x in [*c,Q(b)]));r=[int(x*L) for x in c];z=int(b*L)
        print(f'theorem {name}Row{i} : dotNatInt {name}Weights [{", ".join(map(str,r))}] = (Int.ofNat {name}Denom) * ({z} : Int) := by decide +kernel')
    print(f'#print axioms {name}Positive')
    # Every numeric row uses the same kernel proof route. Print last as a sample.
    print(f'#print axioms {name}Row{len(target)-1}')

def main():
    data=json.loads(Path(__file__).with_name('heawood_certificate.json').read_text())
    with redirect_stdout(sys.stderr):
        check_geometry();corner=check_corner(data['corner'],True);arcs=[check_arc(*r,details=True) for r in data['arcs']]
    print('import Std\nnamespace HeawoodReplay\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n')
    print('def dotNatInt : List Nat → List Int → Int\n  | n :: ns, z :: zs => (Int.ofNat n) * z + dotNatInt ns zs\n  | _, _ => 0\n')
    emit('corner',corner);emit('arc0',arcs[0]);emit('arc1',arcs[1]);print('end HeawoodReplay')
if __name__=='__main__':main()
