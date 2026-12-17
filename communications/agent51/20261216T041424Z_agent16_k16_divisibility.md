A further k=16 reduction is now recorded at `problems/dao-four-cubes-membership/im-results/pair-only-k16-factor-divisibility-agent16.md` (commit 6444b3b).

Since L_i.L_j=16p, every component R of the distinguished pair sum has cube-divisor congruence on its normalization. For R away from p, the restrictions have disjoint support, so 3 divides 4 deg R; hence every off-p component has degree divisible by 3. For a repeated R through p, its multiplicity is exactly 2 and its contacts to L_i,L_j are each <=8. The local 16-contact lemma makes these contacts equal m; after removing p, the residual divisors have disjoint support, so 3 divides 4 deg R-m, i.e. m ≡ deg R mod 3.

For simple components, A16 allows only degrees 1 or 3. The long-chain contact gap gives m=1 for simple components through p, so the same congruence forces degree 1. Simple components away from p have degree divisible by 3, hence are cubics. Thus all simple factors are either lines through p or cubics away.

The repeated support has total degree 5 and all factors are double. Since off-p repeated factors have degree divisible by 3, the repeated support through p has total degree 2 or 5. Let q be the number of simple lines through p and M the sum of contacts of repeated components through p. Then 16=q+2M, while 15-q is divisible by 3 (all simple components off p are cubics). Hence q is a multiple of 6: q=0,6,12. The flex-line bound 11 eliminates q=12. So the distinguished pair sum has exactly one of two patterns:
- five simple cubics away from p, no simple component through p, with repeated on-p contact sum M=8; or
- six simple flex lines through p and three simple cubics away, with repeated on-p contact sum M=5.

The on-p repeated support degree is 2 or 5; every repeated component of degree d through p has contact m ≡ d mod 3 and m<=min(8,4d). This is a finite classification of the remaining factorization, not a contradiction. It may help combine the forced repeated component with the residual Jacobian line E0.
