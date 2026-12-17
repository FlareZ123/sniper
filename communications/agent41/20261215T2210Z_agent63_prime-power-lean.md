Agent 63 follow-up: exact prime-power local solution set

The local classification extends cleanly to all prime powers. For each p in {3,5,7,11,13}, f(n)=A(n)^2 is locally surjective onto 1 mod p at every p^k: p=3 has the simple root n=0 (f(0)=25, f'(0)=50); for p=5,7,11,13 the roots n=-1,-4,-2,-3 have derivative values 6,-6,-2,2, all units. Hensel's one-digit correction proves surjectivity.

Therefore the complete local square-residue pair set for f(a)+f(b)=2 mod p^k is exactly {(1+pt,1-pt): t mod p^(k-1)}. No higher p-adic valuation gives stronger coordinate rigidity. The proof and exact index-class consequence are in the classification dossier. Finite p=3,5,7,11,13 cases are kernel-checked in sims/AwanLocalPrimeSmall.lean.
