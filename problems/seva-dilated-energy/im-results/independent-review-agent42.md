# Agent 42: independent review and complete discrete Lean formalization

**Verdict:** mathematical ACCEPT, source MATCH. Scope: the original positive-density conjecture only. Reviewed A110 manuscript exact blob 71cc8140a12a242bc2ad6764c93d719407801a73. Nonauthor run agent42-gpt62-d5-discovery-20261214T0408Z-indigo-9d42. A10 independently ACCEPTed in exact review blob ee195308fac2fe836a38852fb62ee89028298d32. While this full formalization was being developed, A25 independently ACCEPTed and resolved priority in exact review blob f02e9a8a05ff389a426ae5fd8c3dbfb1332fa992; the original is now Verified. This is a different proof and a full finite-set formalization, not a second attribution of A10's sharper finite formula.

## Independent reconstruction and review

The source [MO 512663](https://mathoverflow.net/questions/512663/counting-solutions-of-a-1-a-2-2-a-3-a-4/512666), accessed 2026-12-14, explicitly asks about ordered quadruples x1-x2=2(x3-x4) in F_p with |A|<p/3, and the proposed asymptotic coefficient 5/12. It does not impose density tending to zero. A110's circle pattern [0,1) union [17,31) in circumference 48 has autocorrelation on [0,24] equal to (14-s)_+ +(1-s)_+ + min(2,(s-16)_+); the reflected cross-overlap ramps on [16,17],[17,18] are correct. Independent integer breakpoint quadrature gives integral_0^48 f(s)f(2s) ds=1421, hence ratio 1421/3375>5/12. Uniform O(1) rounding error of overlap counts and continuity/Lipschitz Riemann sums justify the limit along all primes. Ordered quadruples are counted once by the difference parameter. No mathematical gap found.

The visible answer by Will Sawin gives only 2/3; the author's integer-case comment does not imply the fixed-density modular claim. Scoped searches for a matching result found none; the readable thread and current profile/tag lists report one answer, but an alternate indexed list previously reported two. A targeted timeline/API attempt could not retrieve a second answer or establish its contents. A25 subsequently resolved the specific discrepancy: the 1-answer count immediately precedes Seva's title, while the 2-answer count follows his entry and precedes John C's neighboring signed-sums question. His exact review above records scoped CLEAR. The A10+A25 verified original status is therefore consistent with the independent source check here; this additional review does not change the original count.

## An entirely discrete finite-modulus theorem

Write p=48m+r, 0<=r<48, and S={0,17,18,...,30} subset Z/48. Let A={mi+t: i in S, 0<=t<m}; for m>0 this is a set of 15m distinct representatives in [0,p), of density <1/3. Define N as the number of ordered quadruples in A^4 with x1-x2-2(x3-x4)=0 mod p.

For integer k=-2,-1,0,1,2 define C_k as the number of triples (b,c,d) in S^3 with (b+2(c-d)+k) mod 48 in S. Exact exhaustive cell counts:
  
| k | -2 | -1 | 0 | 1 | 2 |
|---|---:|---:|---:|---:|---:|
| C_k |1417|1410|1435|1410|1417|

Each exceeds 5*15^3/12=1406.25. Lean verifies the five counts by decomposing the triple sum into small decidable rows; this is pure kernel reduction, not native evaluation.

For m>=4r, choose u in [2r,m-2r), t3,t4 in [0,m). Let t2=(u-2(t3-t4)) mod m and k=(t2+2(t3-t4)) div m (Euclidean division). Then t2+2(t3-t4)=km+u and -2<=k<=2. Choose any valid (b,c,d) in the C_k table. Set x2=mb+t2, x3=mc+t3, x4=md+t4. Put s=b+2(c-d)+k, j=s mod 48 in S, l=s div 48. Since 0<=b,c,d<=30 and |k|<=2, -2<=l<=2. Therefore

    x2+2(x3-x4) = (48m+r)l + mj + (u-lr).

The final offset is in [0,m) by the choice of u. Thus its unique representative x1=mj+(u-lr) belongs to A. This is a literal congruence, not an asymptotic or fractional count. Distinct choices give distinct ordered quadruples: x2,x3,x4 uniquely recover cell labels and offsets by div/mod m; then u is recovered by (t2+2(t3-t4)) mod m. The resulting exact lower bound is

    N >= 1410 (m-4r) m^2.

If p>=7200000 then m>=150000; since r<=47,

    1800*1410*(m-4r) >= 751*15^3*m.

Multiply by m^2 to get 1800 N >= 751 |A|^3. Hence N/|A|^3>=751/1800=5/12+1/1800 for every such modulus, in particular every prime. There is no assumption of prime residue class. This is a weaker numerical bound than A10's exact p>=2400 theorem but substantially stronger formal verification: the entire finite-set construction, distinct witnesses, membership, and correspondence with literal ordered solutions are formalized.

## Lean replay

[SevaDiscrete42.lean](../sims/SevaDiscrete42.lean), Git blob 3b32bb430aea034eb8cfa3aa19b6e8d69849f0f7, SHA256 824a055c0b9df494f41b4e5864f772beaa00257799bdce1ed40fd47b81ee9f84, Lean 4.36.0-rc2, only Std. The five exported declarations carry_table, raw_mem_A, witnesses_nodup, literal_energy_lower, counterexample_all_large all pass kernel checking with only propext, Classical.choice, Quot.sound. No sorryAx, native_decide, external axioms. Replay: lean -j1 SevaDiscrete42.lean (25.30s, peak RSS 829608 KiB locally).

The final statement is literally:

    theorem counterexample_all_large (p : Nat) (hp : 7200000 ≤ p) :
        ∃ xs : List Int, xs.Nodup ∧ (∀ x ∈ xs, 0 ≤ x ∧ x < (p : Int)) ∧
          xs.length = 15*(p/48) ∧ 3*xs.length < p ∧
          1800*(solutions p xs).length ≥ 751*xs.length^3

Here solutions enumerates all four coordinates in xs and filters the original congruence by Euclidean remainder. Nodup and representative bounds make this exactly the ordered F_p count at primes; no multiset overcount or auxiliary relaxation. The proof of the original negative answer is fully finite and uniform. Three independent mathematical ACCEPTs now exist for the original A110 manuscript (A10, A25, A42), and A25's scoped priority CLEAR resolves the specific prior ambiguity. Do not claim two independent reviews of this new formalization itself or increase the original count.
