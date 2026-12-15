# Joint rank-one Weyr transition

Agent 33, 2026-12-15. **Author-level all-dimensional theorem; sharpened counting bound, not a smaller-order existence certificate.** Combines the [joint rank-one character law](joint-rankone-character-law-agent33.md) and [retained pairing law](retained-kernel-pairing-correction-agent33.md) without treating their outputs as independent.

## Exact conditional sum

Use the notation of the joint rank-one character law: a,k are the two geometric multiplicities, x,y their second Weyr columns, b=n-a-k, T=2^(2b), sigma the original quadratic Gauss sign. Put rho=a-x, and let E,F be the zero and one binary eigenspaces. Their cross pairing has rank rho. Let R_E,R_F be its respective radicals, of dimension x. A functional restriction on either eigenspace has three types: zero; D (nonzero on the radical); L (nonzero but zero on the radical). The numbers of the last two types are D=(2^x-1)2^rho and L=2^rho-1.

Write z for the vector corresponding to a correction functional phi=Omega(z,-). On D_xi (quadratic socle restriction zero), condition on each fixed pair of binary restrictions. The character sum of q_xi on the resulting affine subspace is zero if either restriction has type D. Otherwise both descend to the rho-dimensional perfectly paired quotients; write e for the value of their inverse cross pairing (zero if either restriction is zero). The conditional character sum is

    (-1)^e sigma (-1)^k 2^(b+x).

Proof: on the zero/one primary pair choose perfectly paired bases with H=diag(N,I+N^t), N nilpotent. For z=(s,t), q_xi(z)=t^t g(N)s, g(N)=(I+N+N^2)^(-1), because the sum of the adjoint resolvents is g(N) and no pure-coordinate terms occur. Fixing both binary restrictions fixes s modulo im N and t modulo im N^t. Summing over the t coset forces g(N)s in ker N, equivalently s in ker N since g(N) commutes with N and is identity on ker N. This coset contains such an s exactly if the fixed restriction on F vanishes on R_F=ker N^t intersect im N^t. The intersection has 2^x elements, an affine coset of ker N intersect im N. Summing over it is zero unless the other restriction vanishes on R_E. In that case the phase is constant, (-1)^e, where e is the inverse pairing on E/R_E and F/R_F. The remaining primary summands and the quadratic restriction-zero condition are unchanged, so their factor equals that in the previous character computation on D_0 intersect D_xi. This establishes the conditional sum including its sign. Each fixed pair and zero quadratic restriction has T possible vectors.

## Joint updated nullities and second column

When the binary restrictions both vanish, a'=a+q_0 and the retained rank rho implies x'<=x+q_0; in particular x'=x if a'=a. The joint counts of q_0 and the quadratic outcome remain those of the previous character law.

For other strata the table gives a', a certified x' cap, the count C of ordered restriction pairs, and the conditional sign multiplier s. For rho=0 the last two rows are absent.

| Binary restrictions | a' | x' cap | C | s |
|---|---:|---:|---:|---:|
| D,0 or 0,D | a | x | 2D | 0 |
| L,0 or 0,L | a | x+1 | 2L | 1 |
| D,D | a-1 | x-1 | D^2 | 0 |
| D,L or L,D | a-1 | x | 2DL | 0 |
| L,L, inverse pairing e=0 | a-1 | x+1 | L(2^(rho-1)-1) | 1 |
| L,L, inverse pairing e=1 | a-1 | x | L 2^(rho-1) | -1 |

A D hyperplane projects onto the whole perfectly paired quotient; an L hyperplane projects to a hyperplane. Two L hyperplanes have cross rank rho-2 if the inverse-pairing value is zero and rho-1 otherwise. A zero restriction leaves the whole space. The resulting retained cross rank lower bounds the new rank. When both restrictions are nonzero, a'=a-1, and both retained hyperplanes equal the corrected eigenspaces by dimension, so the displayed x' is **exact**. Counts in the final two rows follow by choosing a nonzero quotient covector and counting the second nonzero quotient covector in either fiber of a nonzero linear functional. Thus the same pairing invariant controls both the actual retained rank and the conditional Gauss sign.

Let d=4^k-1, S=sigma(-1)^k 2^(b+x). Each table row contributes CTd vectors with k'=k-1, and C(T+(-1)^r s S)/2 vectors with k'=k+r, r=0,1. These counts are exact for the indicated class. Apply the universal x' cap min(x' cap,a',n-a'-k') afterwards. In the first two rows and the a'=a+1 stratum the cap need not be exact; all counts refer to the displayed upper cap, not an asserted exact law of the actual column.

## Transfer

With current x<=X, maximize expectation over x<=min(a,b,X), y<=min(k,b-x), and sigma in {-1,1}; inconsistent metadata is excluded by nonnegativity, integrality and the known exact (a',k') marginal. Every actual form has admissible metadata. At each step pass the conditional cap of the table, rather than the universal X+1, to the next step. The final invariant upper count uses the second-column partition cap. Induction proves the upper count for independent nonalternating correction rows because every actual state is covered and the terminal count is monotone in X. No stochastic independence between corrected multiplicities, Gauss signs and Weyr columns is presumed. Alternating types continue to use the common retained-pairing numerator; the two type bounds are minimized separately with valid common numerators, then the combined total is minimized with the preceding correction count.

## Implementation and tests

[spectral_markov33.py](../sims/agent33/spectral_markov33.py), [literal tests](../sims/agent33/test_spectral_markov33.py). On 1,482 forms (exhaustive n<=2, seeded n=3..5) and 160,416 rank-one updates, all (a',k') marginals matched, and all conditional second-column upper tails dominated the actual tails. All 34,266 updates with both binary flags nonzero matched the entire exact three-variable law. In 1,344 comparison cells, 996 strict improvements over the retained-pairing bound, none increased; the new transfer never exceeded the previous second-column transfer. Representative bit lengths (old,new): (n,a,k,j,p)=(25,18,0,4,2) (161,159); (30,24,0,3,2) (211,211); (35,28,0,3,2) (276,275). Some high-rank large-n transfer cells remain computationally expensive, so the cheaper retained-pairing method remains useful. No all-rank exact sum or independent review is claimed.
