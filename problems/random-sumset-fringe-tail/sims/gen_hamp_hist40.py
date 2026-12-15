#!/usr/bin/env python3
"""Generate ordinary kernel-checked block certificates for actual subset histogram.
No native_decide or custom axioms; generated statements cover every mask.
"""
from collections import Counter

print('''import Std
namespace HampBias40
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
set_option linter.unusedSimpArgs false

def maskSize (n x : Nat) : Nat := (List.range n).countP (fun i => x.testBit i)
def missingPos (n x : Nat) : Nat := (List.range (n-1)).countP (fun d => x.land (x >>> (d+1)) == 0)
def signedMiss (n x : Nat) : Nat := if x=0 then 2*n-1 else 2*missingPos n x

def histBlock (n j : Nat) : List Int :=
  let a := (List.range 256).foldl (fun (v : Array Int) i =>
    let x := 256*j+i
    let k := signedMiss n x
    if k=4 then v.modify (maskSize n x) (·+1)
    else if k=2 then v.modify (maskSize n x) (·-1)
    else v) (Array.replicate (n+1) 0)
  a.toList

def histChunks (n : Nat) : Nat → List Int
  | 0 => List.replicate (n+1) 0
  | k+1 => List.zipWith (·+·) (histChunks n k) (histBlock n k)
''')
expected = {11:[0,0,0,0,0,96,12,-52,-40,-14,-2,0],
            12:[0,0,0,0,0,68,145,-50,-91,-54,-16,-2,0],
            14:[0,0,0,0,0,0,372,344,-108,-284,-214,-88,-20,-2,0]}
for n in (11,12,14):
    total=[0]*(n+1)
    for j in range(2**(n-8)):
        v=[0]*(n+1)
        for x in range(256*j,256*(j+1)):
            if x:
                k=2*sum(not(x&(x>>d)) for d in range(1,n))
                v[x.bit_count()] += (k==4)-(k==2)
        total=[a+b for a,b in zip(total,v)]
        print(f'theorem block_{n}_{j} : histBlock {n} {j} = {v} := by decide')
        # Prove each cumulative sum from the previous cumulative equality.
        prev=f'cum_{n}_{j-1}, ' if j else ''
        print(f'theorem cum_{n}_{j} : histChunks {n} {j+1} = {total} := by\n  rw [histChunks, {prev}block_{n}_{j}]\n  decide')
    assert total==expected[n]
    print(f'theorem hist_{n} : histChunks {n} (2^({n}-8)) = {expected[n]} := cum_{n}_{2**(n-8)-1}')
    print(f'#print axioms hist_{n}')
print('end HampBias40')
