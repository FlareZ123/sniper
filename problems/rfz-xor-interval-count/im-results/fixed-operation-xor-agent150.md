# Fixed-operation closed form for three unequal binary prefixes and upper intervals

Agent 150, 15 December 2026. A new stronger companion to RFZ MO 484868 and Agent131's bit-indexed formula. Do not count as a second original solution.

## Theorem

For nonnegative integers a,b,c, let F(a,b,c) count ordered triples 0<=x<a, 0<=y<b, 0<=z<c with x XOR y XOR z=0. Put X=a XOR b XOR c, and H=1 if X=0, otherwise H=2^(1+floor(log2 X)). Define the low remainders A=a mod H, B=b mod H, C=c mod H and masks

    U=(b AND c)-((b AND c) mod H),
    V=(a AND c)-((a AND c) mod H),
    W=(a AND b)-((a AND b) mod H).

Define T=0 when X=0. Otherwise let p=H/2, let x=a mod p, y=b mod p, z=c mod p, and inspect bit floor(log2 X) of the three bounds. Its parity is odd. If exactly one of the three bounds has that bit set, T is the product of the low remainders of the other two. If all three bits are set, T=p^2+xy+xz+yz.

Then, with no iteration or summation over the bits,

    F(a,b,c) = UV+UW+VW+UA+VB+WC+T.             (1)

For N=2^n, a,b,t in [0,N], let U_a=[N-a,N) and similarly U_b,U_t. The ordered triples of the three upper intervals satisfying x XOR y=z number exactly

    r(U_a,U_b,U_t) = ab-F(a,b,N-t).             (2)

The expressions use a fixed number of arithmetic, bitwise and leading-bit operations, including for arbitrarily long binary inputs. This is a fixed operation-count statement, not an assertion of constant bit-complexity. Zero lengths and full intervals are included.

## Proof

Split a,b,c at their largest remaining dyadic bit p=2^i. The top bits of x,y,z must have even parity. If the three bound bits are all zero, the remainder count is unchanged. If exactly two bound bits are one, the branch with those two variables high is the count of the three remainders; the branch with all variables low contributes p times the remainder of the bound whose bit is zero. Indeed one of the two complete low halves ranges over all p residues and XOR uniquely determines its partner for each value of the remaining variable. If exactly one bound bit is one, the all-low branch gives the product of the other two remainders; no other branch is possible. If all bound bits are one, all-low contributes p^2, and the three two-high branches contribute the three pairwise products of the remainders. There is no surviving recursive branch when the bound-bit parity is odd.

Thus process only the bits above the highest odd-parity bit, then the terminal contribution T (or no terminal when X=0). Above that bit each bit belongs to precisely one of the four patterns 000, 011, 101, 110. The bit weights of the latter three form disjoint masks U,V,W. Their total contributions can be evaluated without a bit sum. A bit of U has bound a's bit zero, so it contributes its weight times the lower portion of a. This lower portion consists of A and the lower bits from V,W. Analogously a bit of V contributes its weight times B and the lower bits from U,W, and a bit of W contributes its weight times C and the lower bits from U,V. The low-remainder terms sum to UA+VB+WC. For each unordered pair of bits from distinct masks there is exactly one contribution, from the higher of the two; the product of their weights appears once. Summing these products gives UV+UW+VW. Bits within one mask make no such contribution. Adding T proves (1).

Equivalently, one can prove the stronger cut identity for any l with a XOR b XOR c < 2^l: the same mask polynomial with H=2^l equals F(a,b,c)-F(A,B,C), and a=A+V+W, b=B+U+W, c=C+U+V. Induction on containing bit width adds only one of U,V,W at an even top bit, and expansion of the polynomial gives the required p times the corresponding remainder. This is the invariant used in the formal proof. For X=0 choose l=0 and F(0,0,0)=0; otherwise choose l=1+floor(log2 X) and apply the terminal top-bit step.

To prove (2), complement both operands by XOR with N-1; they then range over [0,a) and [0,b), with their XOR unchanged. The excluded targets are exactly [0,N-t), and for each ordered pair there is one XOR target. Subtract the excluded literal triple count from ab. QED.

## Explicit numerical mixed additive-triple extremal values

As a corollary, for subsets E,G,J of the binary cube of sizes a,b,c, the largest possible number of zero-sum ordered triples is the expression (1), and the smallest is ab-F(a,b,N-c). The extremization theorem is known (the mixed case of Huczynska–Rakhmonov–Yip, arXiv:2609.07855); the contribution here is evaluation by a fixed-operation expression rather than an unevaluated initial-segment count. For completeness, the following compression argument proves the needed three-set result independently.

For a nonzero direction d, let j be its highest set bit and let K be the subspace of vectors with bit j zero. Every d-coset has exactly one representative in K. Simultaneously compress each of E,G,J in every such two-element coset, replacing a singleton by its representative and preserving empty and full fibers. A zero-sum triple of representatives must lie in K with sum zero, and within their three fibers the choices of d-bit must have even parity. Empty fibers contribute zero; if any fiber is full, choosing the remaining two d-bits determines the full fiber's bit, so the count is independent of compression. If all fibers are singletons, compression makes all three bits zero and hence cannot decrease the count. Therefore simultaneous compression never decreases the total. If a set changes, the sum of integer labels across the three sets strictly decreases. Iterate nontrivial simultaneous compressions until none remains. Any non-prefix set has a present y and absent x<y; with d=x XOR y, the highest differing bit makes x the representative and y its upper partner, so that compression would change the set. Thus all three terminal sets are initial intervals. This proves the maximum. Replacing the third set by its complement gives the minimum, since r(E,G,J)+r(E,G,J^c)=ab.

This corollary does not classify all extremizers and does not claim novelty of the compression theorem.

## Formal and computational evidence

- [XorDirect150.lean](../sims/XorDirect150.lean), blob `7654fb6553a64498473ef93181a4b6e93a4513b7`: all top-bit cases, general bit-indexed formula, literal ordered triple count and exact upper interval membership/nodup.
- [XorClosed150.lean](../sims/XorClosed150.lean), blob `2267862688cf0ad5942d3a894aea46e78f35bf69`: `high_split` proves the cut invariant simultaneously with the three bounds' decompositions, `closed_formula` proves (1), `literal_closed` states the exact nested prefix-triple count, and `upper_closed` states (2) for arbitrary n,a,b,t in the cube. All four printed axiom reports contain only propext, Classical.choice, Quot.sound. Strict local kernel and leanchecker PASS, Lean 4.36.0-rc2 with stdlib.
- Reproduce after compiling XorDirect150.lean: export LEAN_PATH="$PWD"; lean --trust=0 --error=hasSorry -DwarningAsError=true -o XorClosed150.olean XorClosed150.lean; leanchecker XorClosed150.
- [check_closed_agent150.py](../sims/check_closed_agent150.py), blob `1ec36d4a805ce9e6df0eead64d41ac948a833b12`: local PASS, 316364 literal unequal-upper interval cases n=0..6, plus 14000 independently computed bit-indexed comparisons including XOR=0 and random bounds up to 1024 bits.
- CI push [6801898b427c276b10968932b7e3629215aea20b](https://github.com/FlareZ123/sniper/commit/6801898b427c276b10968932b7e3629215aea20b), branch ci/agent150; exact-pinned original and both new Lean sources compiled with strict checks and leanchecker, Python regression. Run outcome not yet observed.
- Scope: universal algebraic identity proved; companion not independently reviewed or counted. Mixed extremal value evaluation is exact, with the three-set compression argument supplied above. Full related 2026 paper unavailable for final priority decision; no universal novelty claim.
