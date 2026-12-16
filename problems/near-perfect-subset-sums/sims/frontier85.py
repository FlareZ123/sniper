#!/usr/bin/env python3
"""Generate the kernel-checkable terminal frontier from both exact C++ outputs."""
import sys

def codes(path):
    out=[]
    for line in open(path):
        a=list(map(int,line.split()))
        assert len(a)==44 and sum(a)==78 and all(0<=x<9 for x in a)
        out.append(sum(x*9**i for i,x in enumerate(a)))
    assert len(set(out))==len(out)
    return out
c=codes(sys.argv[1]); e0=codes(sys.argv[2]); E=set(e0)
assert len(c)==212 and len(E)==90 and E<=set(c)
e=[x for x in c if x in E]
print('''import Central39Rows85
namespace Central39Frontier85
open Central39Rows85
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Base-9 encodings of the exact 212 first-incidence candidates, CRT order.
-- The C++ exhaustive digit solver generates this list; the kernel checks
-- the terminal uniformity decision independently using exact packed DP.''')
def emit(name,a,end):
    print(f'def {name} : List Nat := [')
    for i in range(0,len(a),4):
        print('  '+', '.join(map(str,a[i:i+4]))+(',' if i+4<len(a) else ''))
    print(end)
emit('candidates',c,']\n')
emit('expected',e,' ]')
print('''def toCyclic (a : Nat) : List Nat := (List.range 44).map (fun i => decode 9 a (4*(i%11)+i%4))
def good (a : Nat) : Bool := uniform (toCyclic a)

theorem distinct_candidates : (candidates.length == 212 && candidates.Nodup && candidates.all (fun a => (toCyclic a).sum == 78)) = true := by decide +kernel
-- Chunk the check to limit kernel memory. Each theorem checks exactly the
-- candidate slice against the corresponding expected uniform code set.''')
for i in range(0,len(c),16):
    rhs=', '.join(str(x) for x in c[i:i+16] if x in E)
    print(f'theorem block{i} : ((candidates.drop {i}).take 16).filter good = [{rhs}] := by decide +kernel')
print('theorem expected_positive : (expected.length == 90 && expected.Nodup && expected.all (fun a => (toCyclic a).all (fun n => n>0 && n<=4))) = true := by decide +kernel')
print('#print axioms distinct_candidates\n#print axioms expected_positive')
for i in range(0,len(c),16): print(f'#print axioms block{i}')
print('end Central39Frontier85')
