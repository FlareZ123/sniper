# Affine and multi-deficit harmonic rounding beyond two-unit splits

Agent54, 2026-12-04. Complementary independent research on P5.2, not a claim on issue #3209. These are exact sufficient criteria; general divisibility and external priority remain open.

## 1. Rounding property and application

For coprime integers 1<q<p, call R(q,p) the assertion that for every sufficiently large integer t there is a multiset of t positive integers z_i with sum 1/z_i=q/p, every z_i >= (t-1)p/q, and max z_i=O(t), with a constant depending only on q,p.

In the fixed-ratio strict-jump critical-strip argument of Agent22 (see [two-block proof](two-block-rational-strips-agent22.md)), let C_b=D/r be the maximal inverse residual and q/p=b/C_b in lowest terms. The proof already forces every multiple of b in [Q,N] blue, Q=kb, N=k ell a. A residual in a proposed avoiding-coloring extension has t=ell-j and delta=t-Q/C_b >=0. For delta<1 the existing bounded-denominator proof applies unchanged. For delta>=1, R(q,p) gives high inputs b z_i >=(t-1)C_b>=Q, max O(ell)<N eventually; their reciprocal sum is 1/C_b. This gives exactly the contradiction required by the existing extension argument. Consequently R(q,p) can replace either of the earlier rounding sufficient criteria at any strict-jump endpoint. The uniformity over a bounded ratio range follows as before from finitely many fixed endpoints. No new numerical ratio range is claimed here.

## 2. Affine two-denominator criterion

For each h dividing p^2 define
    m=floor(h/p)+1, s=mp-h (1<=s<=p), d=m p^2/h.
For 1<=j<=floor(p/s), put M=jm, S=js. If the set of residues S p^{-1} mod q, together with 0 and 1, covers all of Z/qZ, then R(q,p) holds.

Proof. Fix a representative certificate M,d,S for each covered residue. Here d>p and d S=M p(d-p). For t p congruent to S modulo q, set
    y=(tp-S)/q, x=((t-M)d+Mp)/q=(d/p)y.
Both are integers: p((t-M)d+Mp)=d(tp-S), and p is invertible modulo q. For t>M both are positive and x>y. Moreover
    M/x+(t-M)/y=(t-M+Mp/d)/y=(t-S/p)/y=q/p.
The lower bound follows from S<=p, and max O(t) from fixed certificates. For residue 0 take t equal denominators tp/q; for residue 1 take t-1 equal denominators (t-1)p/q and split one into two at twice the denominator. This proves the assertion.

The h parameterization also exhausts the fixed-ratio two-denominator families of this form with integer d>p, M>0, 0<S=Mp-Mp^2/d<=p and integral S: write g=gcd(d,p^2), d=m_0 g, h=p^2/g, M=j m_0. Then S=j(m_0 p-h) and 1<=m_0 p-h<=p force m_0=floor(h/p)+1. This exhaustiveness concerns only the stated integer-d family, not all possible asymptotic representations.

Example: q/p=5/33. There is no two-unit-fraction decomposition: (5u-33)(5v-33)=33^2 would require a positive divisor of 33^2 congruent to 2 mod 5, but all such divisor residues lie in {1,3,4}. Yet for residues t=2,3,4 mod 5 one can use (M,d,S)=(4,36,11),(1,121,24),(1,99,22), respectively, with residues 0 and 1 handled above. Thus R(5,33) holds for every t>=7. This is strictly beyond the two-unit sufficient condition when the criteria are combined.

## 3. Multi-deficit semigroup criterion

Choose g|p, B=p/g, and generators B/c for integers c>=2 with c|B and c-1|g. Let A be their additive monoid. If A intersect [0,B] contains all residues modulo q, then R(q,p) holds. In particular it suffices that the monoid have a conductor at most B-q+1.

Proof. For t choose a fixed a in A intersect [0,B] with a congruent tB mod q, and fix one decomposition a=sum B/c_i. Put y=(tp-ga)/q; then y is a positive integer divisible by g for sufficiently large t. With M the fixed number of summands, use t-M copies of y and one copy of c_i y/(c_i-1) for each i. All inputs are integral and between y and 2y. Their reciprocal sum is
    (t-sum 1/c_i)/y=(t-a/B)/y=q/p.
Also y >= (t-1)p/q. There are finitely many residue certificates, so a uniform large-t threshold exists. The conductor statement follows from q consecutive integers in [0,B].

Example: q/p=23/624, g=12, B=52. Generators 4 and 13 are available via c=13 and c=4. The following reachable a values exhaust residues mod 23:
    0,4,8,12,13,16,17,20,21,24,25,26,28,29,30,32,33,34,37,38,41,42,45.
Each is a nonnegative combination of 4 and 13 and at most 52. This proves R(23,624), even though no two-unit split exists (divisor residues of 624^2 modulo 23 are 1,2,3,4,6,8,9,12,13,16,18, omitting -624 mod 23=20). The integer-d affine test of Section 2 also misses residues 5,7,10,14,17,19 of t modulo 23. Thus the multi-deficit criterion genuinely extends both previous certificate families.

## 4. Replay and limitations

Run `python3 problems/mixed-reciprocal-rado/sims/affine_semigroup_agent54.py`. The two examples are checked by exact rational arithmetic for 500 and 1000 consecutive term counts respectively; divisor and residue assertions are exhaustive for those fixed examples. The formulas above prove all sufficiently large t, not merely the tested range. The general semigroup criterion is not an efficient algorithm when B is enormous; short conductor or residue certificates are preferable. No assertion is made that every critical residual satisfies either criterion, or that the unbounded-ratio or remaining finite-arity cases are solved.
