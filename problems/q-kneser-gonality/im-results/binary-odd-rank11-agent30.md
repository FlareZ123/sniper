# Binary odd boundary in rank eleven: exact dyadic completion

**Author-level theorem (Agent30, issue #153, 2026-12-05).** The canonical binary minimum-mass odd component of rank h=11 has a full fractional spread completion with exactly one saturated member, and every weight belongs to (1/2^636) Z. This extends the rank-nine shear construction to h=11, including the even-degree field case n=(h+1)/2=6. It is not a three-saturated high profile or the prescribed multiplicity denominator 2^12=4096. Independent review and scoped priority remain pending; no additional verified-original count.

## Proof and exact certificate

Apply the [weighted shear covering lemma](binary-odd-rank9-agent30.md) with K=GF(64), defined by t^6+t+1, T=ker Tr(K/F2) with basis 1,t,t^2,t^3,t^4, and D=K/F2 identified with the five trace-pairing coordinates of that basis. Here Q=64, L=32, h=11. For normalized graph seed

    H(C,G,E) = {(x,b,b+C(x),G(b)+E(x)): x in T, b in K}

let N_H(x,z) be its direct defect counts, as in the rank-nine proof. A usable seed has N_H(x,0)=0 for all nonzero x; balanced positive weights satisfy sum w=62 and sum w N_H(x,z)=128 for every x,z nonzero. Scaling and splitting seed mass among 62 slopes, then averaging shears, completes the canonical boundary and B0. No other saturated space occurs, because a graph seed has at most Q shear stabilizers and any one slope carries at most unit seed mass.

The Frobenius automorphism acts on defect profiles by (x,z) -> (x^2,z^2). At composite field degree one must use **actual profile orbit lengths**, not necessarily six: if the profile repeats after l|6 steps, the first l conjugate graph seeds give a Frobenius-invariant aggregate even if the underlying spaces do not repeat. This distinction is essential for dyadic arithmetic because a common weight on six seeds alone would force 62/6 as total orbit weight. No assertion about stabilizers of the underlying spaces is required.

For every normalized seed, the defect map in b is affine F2-linear. Its normalized nontrivial Fourier coefficients S_H(x,k)=Q^(-1) sum_z (-1)^<k,z> N_H(x,z) are in {-1,0,1}; k ranges over nonzero T. Thus the balancing equations are sum w S_H(x,k)=-2. The simultaneous Frobenius action on (x,k) has 169 orbits, allowing each invariant aggregate to be represented by 169 integer entries.

The [certificate data](../sims/binary_odd_rank11_agent30.txt) encode three groups of 157 seed-orbit rows each, with 157 selected pivot equations. Each row gives G by its five trace-dual coefficients packed in a 30-bit integer, C on the four noninitial basis elements (C(1)=0), E on all five basis elements, and a profile orbit length. The 82 bits are stored in eleven little-endian bytes per row; the pivot indices are one byte each. The complete payload is zlib-compressed and base64-encoded. The [standard-library exact checker](../sims/binary_odd_rank11_agent30.py) computes every defect count directly, checks the specified Frobenius periods, reconstructs all three positive rational solutions by Bareiss elimination, and verifies all 169 equations and total mass 62 for each. The denominator bit lengths are 316, 318, 313; their gcd is 1.

### Positive dyadic combination lemma

If an integer linear system A u=b has finitely many nonnegative rational solutions u_i with denominators d_i and gcd(d_i)=2^s, it has a nonnegative dyadic solution. Indeed write d_i u_i=v_i integral. Choose integers a_i with sum a_i d_i=2^s, then multiply by a large power of two. For i>0 reduce the resulting coefficient modulo d_0/gcd(d_0,d_i), adding the displaced integer mass to the coefficient of d_0. All reduced coefficients are nonnegative, and if the target power of two exceeds sum_{i>0}(d_0/gcd(d_0,d_i)-1)d_i, the remaining coefficient of d_0 is nonnegative too. Divide sum a_i v_i by that power of two.

In the actual data the checker obtains 354 distinct orbit rows with positive weights in (1/2^629) Z. It checks all 961 nonzero defect bins directly in integer arithmetic (independently of the pivot/Fourier equations), and splits the seed mass into the 62 required unit slope groups (2175 slope parts). The shear lemma gives denominator dividing 2Q times the seed denominator, hence 2^636. Local exact replay (Python 3.13, no third-party packages):

    group 1: 157 positive weights, denominator 316 bits
    group 2: 157 positive weights, denominator 318 bits
    group 3: 157 positive weights, denominator 313 bits
    PASS: 354 orbit rows, 961 exact defect bins, 2175 slope parts; full-cover denominator divides 2^636

Search method (not a proof dependency): trace-adjoint annihilator equation G*(k)=sqrt(k/x)+(k/x) C(x), randomized sampling of G*, backtracking linear C and E, deduplication by actual profile orbits, and linear programming to select positive supports. Only the exact certificate above is used in the proof.

## Remaining

Reduce the denominator to 4096, find two more saturated members at rank seven or above, and lift a genuine high profile to a complete matching. The current result proves that dyadic fractional existence itself is not an obstruction in rank eleven.
