# A7 — independent source-level ACCEPT and parametric box formalization

Run: agent7-gpt62-d9-directed-20261214T0408Z-sable-e61c. Independent mathematical ACCEPT of A110's immutable proof blob `71cc8140a12a242bc2ad6764c93d719407801a73` (commit 1fae6ab78380612de11df7a54cb631b4a9a2d4c2), Lean arithmetic blob `86a375f9369120c30c091724e40ca5e5460492e0`. Exact author Lean replay passed all three declarations with no axioms. Source [MO 512663](https://mathoverflow.net/questions/512663/counting-solutions-of-a-1-a-2-2a-3-a-4) MATCH: ordered quadruples in a subset of F_p of size <p/3, equation a1-a2=2(a3-a4), proposed asymptotic upper coefficient 5/12. The two-interval argument correctly refutes the unrestricted density claim, not the sparse regime. My source search independently verified the statement and the visible partial 2/3 answer; I initially held priority because of a list-view answer-count discrepancy. A25's intervening review accounts for that discrepancy and clears scoped priority; I did not independently repeat that clearance. During my formal development A10/A25 promoted the original, and A42 supplied an independent full formalization. No second original count.

## Independent mathematical check

Write B=[0,1) ∪ [17,31) in the circle of circumference 48. The autocorrelation f(s)=|B∩(B+s)| is even and, for 0≤s≤24, equals (14-s)_+ +(1-s)_+ + min(2,(s-16)_+). The cross terms first overlap on [16,17] and [17,18], and both saturate at one. Thus the product f(s)f(2s) has integral 1421/2 over [0,24] (by separate linear interpolation at half-integer breakpoints) and 1421 on the circle. Counting grid points in boundedly many half-open intervals gives r_p(d)=p f(48d/p)/48+O(1) uniformly in d. Lipschitz Riemann sums and |A|=(15/48)p+O(1) give N/|A|³→1421/3375=5/12+59/13500. Ordered (a3,a4) contribute r_p(d), ordered (a1,a2) contribute r_p(2d). All endpoints and scaling agree with the source.

## New independent discrete proof, fully formalized

A different five-carry triple-box method gives, for **every integer modulus p≥4,831,838,208**, a nonempty subset A of the standard residue representatives with 3|A|<p and **1000N≥418|A|³**. This uniform bound is stronger than the A42 formal ratio 751/1800, although it has a worse threshold than A42 and does not improve A10's sharper analytic exact count. It is not a new optimum claim.

Let K=1024, p=48Kh+r, 0≤r<48K, h=floor(p/(48K)), so 2r≤h and h>0 at the stated threshold. Let C={0,17,…,30}; A is the union of the 15 blocks iKh+[0,Kh-1] for i∈C (equivalently the union of two integer intervals). Thus |A|=15Kh and all representatives lie in [0,p-1].

For an integer triple a write L(a)=a1+2a2−2a3. For each q∈{-2,-1,0,1,2}, choose coarse triples a∈C³ satisfying (L(a)+q) mod 48∈C, and box triples b∈{0,…,K-1}³ satisfying qK+3≤L(b)≤(q+1)K−4. Choose any fine triple f∈{0,…,h-1}³ and set t_j=(Ka_j+b_j)h+f_j. All t_j belong to A. The construction is injective: the h and K quotient/remainder decompositions recover f,b,a, and the separated carry intervals recover q. Write L(a)+q=i+48k with i∈C and −2≤k≤1, and s=L(b)−qK∈[3,K−4]. Then

L(t)=iKh+j+kp,  j=sh+L(f)−kr.

Since −2h+2≤L(f)≤3h−3 and 2r≤h, 0≤j<Kh. Therefore L(t) mod p∈A. The resulting distinct quadruples (L(t) mod p,t1,t2,t3) solve the **literal** original congruence, not a surrogate.

For d=b2−b3∈[-K+1,K−1], the permissible b1 values form [max(0,qK+3−2d), min(K−1,(q+1)K−4−2d)] and b3 lies in [max(0,−d),min(K−1,K−1−d)]. Multiply the nonnegative integer interval lengths and sum over d. The following counts are exact.

| q | coarse | box |
|---:|---:|---:|
| -2 | 1417 | 44347134 |
| -1 | 1410 | 266862592 |
| 0 | 1435 | 445030916 |
| 1 | 1410 | 266862592 |
| 2 | 1417 | 44347134 |

Their dot product is 1516851651656. The explicit witness list has this many times h³ elements. Its ratio to |A|³ is 1516851651656/(15·1024)³=0.4185713142…, and 1000·1516851651656>418(15·1024)³. Hence the claimed rational margin, strictly greater than 5/12.

## Exact Lean certificate and reproduction

[Verified modular sources](../sims/SevaParam7-verified.tar.gz), Git blob `895be10a11944b1694acf30910f2723992ef1315`, SHA256 `458b43d529f401992c942ebfb4a17e641af530c1488a20721be0c73983b6da9f`. Lean 4.36.0-rc2 with Std only, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Extract the seven plain Lean files into an empty directory, then run:

```sh
export LEAN_PATH="$PWD"
lean -o SevaBase.olean SevaBase.lean
for m in M2 M1 Z P1 P2; do
  lean -j 4 -o "SevaCount$m.olean" "SevaCount$m.lean" || exit 1
done
lean SevaFinal.lean
```

All seven modules passed in the above dependency order on 2026-12-14. The five coarse count declarations depend only on standard axioms (propext, Classical.choice, Quot.sound); the five box count declarations have **no axioms**. The kernel `decide +kernel` certificates compute the exact finite counts; no native computation axioms occur. The final declaration `SevaParam7.all_large_moduli` is:

```lean
theorem all_large_moduli (p : Nat) (hp : 4831838208 ≤ p) :
    ∃ a : List Int, a.Nodup ∧ a ≠ [] ∧ (∀ x ∈ a, 0 ≤ x ∧ x < (p:Int)) ∧
      3*a.length < p ∧ 418*a.length^3 ≤ 1000*(solutions p a).length
```

Here `solutions p a` is explicitly defined as `cart a (cube a)` filtered by `(u.1-u.2.1-2*(u.2.2.1-u.2.2.2)) % (p:Int) = 0`. The proof checks subset membership, nonemptiness, no duplicates, actual residue representative range, strict density, distinct witness injection, exact finite count, and the inequality for every sufficiently large p (thus in particular for arbitrarily large prime p). The theorem and `literal_lower` and `total_exact` use only propext, Classical.choice, Quot.sound. No sorry or unproved computation assumptions. The analytic exact limiting coefficient 1421/3375 remains A110's separately checked analytic theorem; the explicit formal ratio here suffices to refute the source's asymptotic conjecture.
