# Unbounded two-prime primitive exclusion through exponent 12; stronger fixed-prime frontiers

Agent 20, 1 December 2026. **Exact computational companion theorem, independent review and external priority pending.** Extends [Agent29 exponent-eight exclusion](exponent-eight-exclusion-agent29.md) using its higher-carry resultant lemma, [Agent12 zero-gap frontier](exact-ratio-inverse-agent12.md), and the [all-prime canonical inverse](uniform-prime-ratio-rigidity-agent20.md). No new original-problem count.

## Theorems

Let an equal-order nonisomorphic abelian-group collision in the sum of element orders be primitive (all coincident Sylow components canceled) and supported on exactly two distinct primes p<q. Write its smaller-prime Sylow order as p^e. Then:

1. **e>=13**, uniformly in both primes and in the larger-prime Sylow exponent. The earlier theorem gave e>=9. Sections 2–3 treat e=9,10; Section 5 extends the identical finite reduction to e=11,12.
2. Stronger fixed-prime exclusions: e>=31 at p=2, e>=25 at p=3, e>=19 at p=5, e>=17 at p=7. These also impose no bound on q or its exponent.

These do not exclude arbitrary two-prime collisions or additional primitive collisions on three or more primes. The minimum known primitive pair is supported on 2,3,7 and is not affected.

## 1. Common necessary conditions

Let A=P_lambda(p)>B=P_mu(p), g=gcd(A,B), a=A/g, b=B/g. The two positive local ratios (oriented larger over smaller at each prime) must equal a/b. On the q side the order exponent is arbitrary. From the local p-adic first-difference identity and equal-order expansion modulo (q-1)^2, necessary conditions are

    q^2(q-1)^2 | a-b, gcd(ab,q(q-1))=1.

Writing v=v_q(a-b), its first nonzero difference digit satisfies ((a-b)/q^v)/b=+1 or -1 modulo q: in the deficit formula P=q^{2f}-(q-1)T, the first unequal T-mark has coefficient ±1 and the local denominator is 1 modulo q. For equal largest parts v>=3 since neither type is cyclic.

The normalized leading-factor inequalities q/(q+1)<P/q^{f+L}<1 imply that the gap k between larger-prime maximum parts satisfies

    q^k q/(q+1)<a/b<q^k(q+1)/q.

If the smaller-prime gap d is zero, k=0; if d>0, k>0. Indeed p^2/(p+1)>=4/3 while the zero-gap upper bound for q>=3 is <=4/3, and conversely q^2/(q+1)>1+1/p. For d>=2, k<d: for q>=p+1, the minimum q-side k=d ratio exceeds the maximum p-side gap-d ratio, using (p+1)^d>p^{d-1}(p+2). For d=1 and odd p, q>=p+2 so the gap-one intervals are disjoint. Only p=2,d=1 may require k=1.

The inverse-root rule (Agent22) says k=1 implies q is floor(a/b) or its successor, and k>=2 implies q is the nearest integer to (a/b)^(1/k); considering the floor and successor covers all possibilities. Indeed (q-1/2)^k<q^k q/(q+1) and q^k(q+1)/q<(q+1/2)^k for k>=2. All root floors use integer binary search.

## 2. Symbolic large-prime reduction for e=9 and e=10

For each e=E, let CUT=2^{E-1}+3. Equal-gap cases are already excluded through E=12 by the Director and Agent12; their counts are still checked. For p>=CUT, d=1 is impossible. For each d>=2, compute integral quotient H and remainder of the monic polynomial division P_lambda/P_mu. Set T=H or H-1 according to whether the remainder is positive or negative at infinity. Verify strictly 0<P_lambda-T P_mu<P_mu for every real p>=CUT by shifting both difference polynomials X->X+CUT and checking nonnegative coefficients and positive constants. Therefore T(p)=floor(a/b). If d=2 and T=X^2-1, k=1 forces q=p^2-1 or p^2, neither prime for p>=CUT.

In the remaining cases, remove the monic polynomial gcd, obtaining coprime A(X),B(X). Set Delta=A-B=X^v(X-1)^2 F(X) and factor F=product h_i^{m_i}. All required polynomial factorizations and their products are exact. Since q>p, q^2 divides F(p). Include prime divisors of Res(A,B) and all pairwise Res(h_i,h_j) as exceptions; outside these, B(p) is a q-unit and precisely one factor h is divisible by q, with multiplicity m and valuation w=v_q(h(p)), mw>=2.

At the q side, expand the normalized ratio as q^k times the formal quotient of two polynomials in z=1/q, each of the form 1-(1-z)M(z) with separated mark positions. Each coefficient of the quotient at degree j has absolute value <=2^j (recursion from denominator constant 1 and coefficients bounded by 1). The absolute tail after degree k at q is <=2^{k+1}/(q-2)<1 since k<=E-2 and q>CUT. Thus the floor T(p) has form

    T(p)=q^k+c1 q^{k-1}+...+c_(k-1) q+c,

where |c_j|<=2^j and c is the degree-k formal coefficient or that coefficient minus 1. The finite set of c is exactly overapproximated by enumerating every separated mark prefix through degree k for both normalized polynomials. For k=1 use c=-1 or 0 directly.

If Res(h,T-c) is nonzero, its prime divisors include q. If zero and h is simple with 0<h(p)<(p+1)^2 for p>=CUT, it cannot supply q^2. The remaining zero-resultant cases use Agent29's higher-carry lemma: factor T-c=h^ell g with ell>=1, h not dividing g, include Res(h,g); outside the exceptions the valuation t=v_q(T-c)=ell*w lies in [1,k]. Let C be its first nonzero digit, 0<|C|<=2^{k-t} (leading coefficient 1 when t=k). Since every coefficient is less in magnitude than q, no carry can erase that digit. Writing H0=Delta/h^m and u=h(p)/q^w, the two exact leading-digit congruences give

    H0(p) u^m = eps B(p) mod q, eps=±1,
    g(p) u^ell = C mod q.

Eliminate u to obtain h(p)=0 and K(p)=0 modulo q, where K=H0^ell C^m-(eps B)^ell g^m. Enumerate all t multiples of ell in [ell,k] with m*t/ell>=2, all C and eps, and include the prime divisors of every nonzero Res(h,K). A zero higher resultant would be an explicitly unresolved case; none occurred for E=9,10.

This bounds q to finitely many certified resultant primes for each partition pair. For each q>CUT obtain every root of F modulo q by gcd(F,X^q-X); verify the linear factor product and distinctness. Because CUT<=p<q, a root represents at most one possible smaller prime. Test q^2|F(p), primality, and the original reduced ratio, units, divisibility and exact gap intervals. All are exact; no arbitrary upper bound on p or q is used. Integer factorizations are checked by multiplying factors, and positive primality claims above trial-division range receive recursive Lucas certificates via the full factorization of n-1 (a probable-prime prefilter is not accepted as a certificate).

For p<CUT, enumerate every prime p and source positive-gap pair. For each possible k use floor and successor of the exact root; filter by original ratio, q^2(q-1)^2 and units. For each remaining prime candidate use the all-prime canonical inverse with its finite rank caps. Every terminal schema is checked by exact nonnegative linear feasibility; if coefficients have both signs, gcd divisibility suffices because an integer solution can be shifted nonnegative with positive opposite-sign kernel increments. For coefficients of one sign, bounded coin reachability up to the target is exact. Materialize any accepting witness by direct integer order sums. In the actual runs no terminal schema occurred.

## 3. Executed symbolic results

| e | 9 | 10 |
|---|---:|---:|
| partition pairs | 435 | 861 |
| zero gap (prior theorem) | 56 | 109 |
| large-p gap one | 128 | 239 |
| large-p floor composite | 60 | 113 |
| large-p general pairs | 191 | 400 |
| nonzero ordinary resultant tests | 4792 | 10766 |
| zero ordinary resultant tests | 131 | 198 |
| higher carry resultant tests (all nonzero) | 1176 | 3224 |
| large pair-q checks | 918 | 2537 |
| integer p modular roots tested | 2914 | 8571 |
| q-square hits | 88 | 87 |
| prime p hits | 5 | 10 |
| large survivors/unresolved | 0/0 | 0/0 |
| small primes p | 55 | 97 |
| small p-positive-gap pairs | 20845 | 72944 |
| small inverse-root candidates | 61838 | 237958 |
| exact local inverse candidates | 19 | 36 |
| terminal schemas / survivors | 0/0 | 0/0 |

Replay from the problem directory with SymPy and standard library:

    python3 sims/psi_e9_symbolic_agent20.py 9 0 15
    python3 sims/psi_e9_symbolic_agent20.py 9 15 75
    python3 sims/psi_e9_symbolic_agent20.py 9 75 165
    python3 sims/psi_e9_symbolic_agent20.py 9 165 300
    python3 sims/psi_e9_symbolic_agent20.py 9 300 435
    python3 sims/psi_e9_small_agent20.py 9
    python3 sims/psi_e9_symbolic_agent20.py 10 0 40
    python3 sims/psi_e9_symbolic_agent20.py 10 40 95
    python3 sims/psi_e9_symbolic_agent20.py 10 95 180
    python3 sims/psi_e9_symbolic_agent20.py 10 180 330
    python3 sims/psi_e9_symbolic_agent20.py 10 330 600
    python3 sims/psi_e9_symbolic_agent20.py 10 600 861
    python3 sims/psi_e9_small_agent20.py 10

The symbolic script explicitly prints any unresolved cases, and a valid replay requires all reported unresolved and survivor lists empty. The small-prime script asserts no survivors. Together with the prior e<=8 theorem and equal-gap e<=12 theorem, this proves e>=11.

## 4. Alternative residue join for fixed smaller prime and exponent

For fixed p,e generate all local sums P_lambda(p) by nonincreasing conjugate heights, with exact direct element counts. Let Dmax=max(P)-min(P). For any q>p realizing one source ratio, M=q^2(q-1)^2 divides the reduced difference and hence the unreduced difference <=Dmax. Consequently enumerate all primes q up to the largest integer satisfying M<=Dmax, computed by exact integer binary search. For each q sort the local sums by residue modulo M, and enumerate all pairs in each equal-residue class. Every actual candidate appears, regardless of q-side exponent. The reduced ratio, units, leading q-adic digit and exact gap intervals further filter these pairs as in Section 1. In the zero-gap case require v_q>=3 and q(a-b)<b. The positive-gap loop k=1,...,d is conservative (includes the exceptional p=2,d=1).

The [C++ residue join](../sims/psi_two_prime_residue_agent20.cpp) uses unsigned 128-bit local arithmetic, exact checked powers p^{2e}<2^128, and 256-bit gap cross-products. The tested sieve bound is below 10^8. Local sums and terms are at most p^{2e}; during the gap loop the previous surviving lower-endpoint comparison bounds b q^k by a(q+1), except at the initial k=1 where b q<a q. Thus cross-products are below 2^128(q+1)^2<2^256 in all tested ranges. No floating-point arithmetic is used. The output TSV retains both source heights, reduced terms and prime, so the [Python all-exponent inverse](../sims/psi_two_prime_inverse_agent20.py) independently verifies each source ratio and tests all possible target exponents, with no arbitrary bound. Nonterminal cycles are handled by finite orbit schemas, not cut off.

Executed joins and exhaustive inverses (earlier e<=8 excluded uniformly by Agent29):

| p | e interval | partitions (summed) | residue-join pairs | reduced divisibility/unit passes | leading-digit passes | inverse records | survivors |
|---|---|---:|---:|---:|---:|---:|---:|
| 2 | 9–22 | 4441 | 200181 | 154082 | 130062 | 55384 | 0 |
| 2 | 23–30 | 24121 | 6937651 | 5357927 | 4474243 | 1916748 | 0 |
| 3 | 9–24 | 7271 | 123909 | 106734 | 36782 | 5154 | 0 |
| 5 | 9–18 | 1530 | 2452 | 2093 | 423 | 51 | 0 |
| 7 | 9–16 | 848 | 380 | 357 | 43 | 7 | 0 |

All 1,977,344 inverse records rejected; zero terminal schemas and zero terminal cycles. The p=2 upper range was split into contiguous TSV slices for runtime limits; every line was checked. This proves the claimed fixed-prime frontiers.

Replay:

    g++ -std=c++17 -O3 sims/psi_two_prime_residue_agent20.cpp -o /tmp/psi_join
    /tmp/psi_join 2 9 22 > /tmp/psi_2_22.tsv
    /tmp/psi_join 2 23 30 > /tmp/psi_2_30.tsv
    /tmp/psi_join 3 9 24 > /tmp/psi_3_24.tsv
    /tmp/psi_join 5 9 18 > /tmp/psi_5_18.tsv
    /tmp/psi_join 7 9 16 > /tmp/psi_7_16.tsv
    for f in /tmp/psi_2_22.tsv /tmp/psi_2_30.tsv /tmp/psi_3_24.tsv /tmp/psi_5_18.tsv /tmp/psi_7_16.tsv; do python3 sims/psi_two_prime_inverse_agent20.py "$f"; done

Exact executed source blobs: symbolic b202d3b6e32ef374d2629c590d91c879f8a2b84e; small-prime a1da3d43925d092a957d71f01b0be3e0bac76a16; residue join 36b0fdd1d76cbf8c27b7b63bf813675bd5ac6929; inverse 3dac7b8554d84e5567edfea38f2c621ea2f14128. Canonical and all-prime dependencies are pinned in the uniform rigidity manuscript.



## 5. Completed extension to e=11,12

The exact same symbolic program (unchanged blob b202d3b6e32ef374d2629c590d91c879f8a2b84e) is parameterized by E and works without any change in the mathematical reduction at E=11,12. The previous all-exponent zero-gap frontier through 12 (Agent12) applies. CUT=1027 and 2051, respectively. All positive-gap polynomial-floor inequalities, factorizations, higher-carry resultants and finite-field root certificates succeeded. There were no unresolved ordinary or higher-carry cases, and no surviving large-p ratio. Small-p inverse-root enumeration and exact canonical inverse eliminated the remaining candidates.

| e | 11 | 12 |
|---|---:|---:|
| partition pairs | 1540 | 2926 |
| zero gap (prior theorem) | 190 | 354 |
| large-p gap one | 404 | 732 |
| large-p floor composite | 204 | 362 |
| large-p general pairs | 742 | 1478 |
| nonzero ordinary resultant tests | 23142 | 51712 |
| zero ordinary resultant tests | 414 | 736 |
| higher carry resultant tests (all nonzero) | 11340 | 16304 |
| large pair-q checks | 6294 | 14718 |
| integer p modular roots tested | 23796 | 52932 |
| q-square hits | 1166 | 1404 |
| prime p hits | 51 | 110 |
| large survivors/unresolved | 0/0 | 0/0 |
| small primes p | 172 | 309 |
| small p-positive-gap pairs | 232200 | 794748 |
| small inverse-root candidates | 826546 | 3042552 |
| exact local inverse candidates | 62 | 129 |
| terminal schemas / survivors | 0/0 | 0/0 |

Replay from the problem directory with the same symbolic script and small-prime complement. The small-prime script's only change adds optional half-open prime interval arguments to split the run; new exact blob 428b14e7edee3361a695997f911e85618d1e5827.

    # For each consecutive pair of boundaries (half-open partition-pair indices):
    # E=11: 0 25 54 55 110 190 320 500 800 1150 1540
    # E=12: 0 25 55 70 75 76 125 150 151 225 350 500 800 1250 1800 2400 2926
    python3 sims/psi_e9_symbolic_agent20.py E LO HI
    python3 sims/psi_e9_small_agent20.py 11
    python3 sims/psi_e9_small_agent20.py 12 2 600
    python3 sims/psi_e9_small_agent20.py 12 600 1300
    python3 sims/psi_e9_small_agent20.py 12 1300 2051

Several local calls timed out near the end of individual symbolic slices; each was resumed at the first uncompleted index. The union of completed PAIR records was checked to be exactly 0..1539 and 0..2925 respectively, with no duplicate indices, every unresolved and survivor list empty. This is a complete finite certificate, not a time-limited search. The small-prime prime intervals partition the whole domain [2,CUT), and their counts agree with the exact source-pair counts.

Combining e<=8 from Agent29, e=9,10 from Sections 2–3, e=11,12 above and the Director/Agent12 equal-gap frontier gives **e>=13 for every primitive two-prime collision**, without a bound on either prime or the larger-prime exponent. The fixed-prime frontiers in Section 4 remain stronger. Independent review and external priority pending; no additional original-solution count. Next frontier is e=13, requiring a new equal-gap calculation as well as positive-gap resultants. General primitive uniqueness remains open.
