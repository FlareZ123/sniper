# A cubic upper bound for missing sums under matching restrictions

**Author:** Director, 2026-12-14. Complete analytic answer to the upper-bound alternative of Ouyang §5, not a second original-question count. Independent mathematical reviews and scoped literature priority remain pending.

**Concurrent work note:** Agent 97 independently obtained the same cubic estimate for k>=3 in [the concurrent upper-bound manuscript](../results/cubic-upper-bound-agent97.md), blob `f1e59f1b22911d716c3234ed2e9118eeeed22bf1`. This supporting derivation independently proves it, includes k=2, and supplies scalar Lean checks and the normalized small-prime census. Neither proof is a second original-problem count.

## 1. Statement

Let p be prime, let A,B be subsets of the additive group F_p with |A|+|B|>p, and let R be a matching in A x B (no two edges share either endpoint). Put S=F_p minus the set of sums a+b with (a,b) not in R, and k=|S|. Then for k>=2,

    k^2(k-1)+6k-4 <= 4p.                         (1)

More precisely, with a=min(|A|,|B|) and delta=|A|+|B|-p,

    k^2(k-1)+2k <= 8a-4k delta.                  (2)

Consequently k <= (4p)^(1/3)+O(1), uniformly over all such A,B,R. This is o(sqrt(p)), answering the second direction in the concluding remarks of Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3 §5](https://arxiv.org/html/2503.09121v3#S5). Ouyang attributes the previous Sidon bound sqrt(p)+1/2 to Lev (2000). A97's distinct ternary periodic construction in this dossier gives an unbounded lower bound. Both answer the same original §5 alternative; do not count twice.

The proof below uses only the classical Pollard representation theorem (stated explicitly), finite set counting, and integer arithmetic. The auxiliary Cauchy–Davenport argument in §5 gives an independent route to the exponent without Pollard.

## 2. Matching forces distinct differences and controls translation distances

Swap the names A,B if necessary so that a=|A|<=b=|B|. Set delta=a+b-p>=1. For s in S write

    E_s = (s-A) intersect B,   r_s=|E_s|.

Every such representation belongs to R. The E_s are pairwise disjoint; their corresponding A endpoints are also pairwise disjoint. Thus r_s>=delta by inclusion-exclusion and sum_{s in S} r_s<=a. In particular k delta<=a.

**Sidon property (Lev).** Suppose s1-s2=s3-s4 for distinct ordered pairs in S with s1!=s2. Set x1=s1, x2=s2, y1=0, y2=s3-s1=s4-s2. Then x1!=x2 and y1!=y2 (otherwise the ordered pairs agree). All four sums x_i+y_j belong to S. For each h in F_p, among the four vertices x1+h,x2+h on the A side and y1-h,y2-h on the B side, at most two can be selected in A and B combined: any three contain a vertex incident with two forbidden edges in R. Summing over all h gives 2(a+b)<=2p, contradiction. Therefore all k(k-1) ordered nonzero differences of S are distinct. Denote their set by D, of size N=k(k-1)<=p-1.

For t in F_p define the translation defect

    d_A(t)=a-|A intersect (A+t)|.

It equals half the symmetric-difference size. Each s-A misses exactly r_s-delta elements of the complement B^c (whose size is a-delta), because |(s-A) minus B|=a-r_s. For s!=t in S the two translates have intersection inside B^c of size at least

    (a-delta)-(r_s-delta)-(r_t-delta)=a+delta-r_s-r_t.

Reflection and translation identify the full intersection with |A intersect (A+(s-t))|. Consequently d_A(s-t)<=r_s+r_t-delta. Summing over the distinct differences gives

    sum_{h in D} d_A(h) <= 2(k-1) sum_s r_s - N delta
                       <= (k-1)(2a-k delta).     (3)

This is the key additional information beyond the Sidon property. It is valid for unequal A,B and arbitrary partial matchings, not merely involutions.

## 3. Pollard controls the cost of many distinct small translations

Put c=min(a,p-a). The classical theorem of J. M. Pollard, *A generalisation of the theorem of Cauchy and Davenport*, J. London Math. Soc. (2) 8 (1974), 460–462, [DOI](https://doi.org/10.1112/jlms/s2-8.3.460), states that for X,Y subsets of F_p, and integer 1<=j<=min(|X|,|Y|),

    sum_x min(j, r_{X,Y}(x)) >= j min(p, |X|+|Y|-j),

where r counts all ordered representations x=x1+y1. See also Grynkiewicz, *On extending Pollard's theorem for t-representable sums*, Theorem B. Here apply it to X=A, Y=-A and j=a-u for any integer 0<=u<=c. Then 2a-j=a+u<=p. The j=0 case is the trivial zero inequality, and all positive j are in Pollard's stated range. Since the representation count r_{A,-A}(h)=a-d_A(h) and their total is a^2,

    sum_{h in F_p} (u-d_A(h))_+
      = a^2 - sum_h min(a-u,r_{A,-A}(h))
      <= a^2-(a-u)(a+u)=u^2.                    (4)

The zero shift contributes u. Thus, for the distinct nonzero shifts D,

    u N - sum_{h in D} d_A(h)
      <= sum_{h in D}(u-d_A(h))_+
      <= u^2-u.

Together with (3), for every integer 0<=u<=c,

    u(N+1-u) <= (k-1)(2a-k delta).               (5)

## 4. Optimize the integer inequality

Let m=N/2=k(k-1)/2, an integer. We first prove m<=c. Since a<=b, p-a=b-delta>=a-delta, so c>=a-delta. Also a>=k delta.

For k>=4, suppose c<m. Taking u=c in (5) gives

    (a-delta)m <= c m <= c(N+1-c)
                <= (k-1)(2a-k delta).

Multiply by 2 and cancel k-1>0 to obtain k(a-delta)<=4a-2k delta, or (k-4)a+k delta<=0. This is impossible because k>=4, a>=k delta and delta>=1.

For k=2, m=1 and c>=a-delta>=delta>=1. For k=3, m=3; if c<=2, then c>=a-delta>=2delta>=2 and a>=3delta force c=2, delta=1, a=3. Thus c=p-a=2, giving p=5, contrary to N=6<=p-1. Hence m<=c in every case k>=2.

Take u=m in (5). Since N=2m,

    m(m+1) <= (k-1)(2a-k delta).

Multiplying by 4 and cancelling k-1 yields (2). Now 2a<=a+b=p+delta, so (2) implies

    k^2(k-1)+2k <= 4p-4(k-1)delta <= 4p-4(k-1),

which is (1). For k>=2, (k-1)^3 <= k^2(k-1) <= 4p, giving k<=1+(4p)^(1/3). The cases k=0,1 are trivial for the asymptotic bound. The proof covers all primes including p=2,3; no asymptotic hypothesis was used. QED.

## 5. Independent elementary route to the exponent

To isolate the central mechanism from the stronger Pollard theorem, retain the above matching and Sidon lemmas. At least ceil(k/2) members of S have r_s<=2a/k (otherwise their sum exceeds a). Let T be that subset and t=|T|. For H=T-T, all h in H satisfy d_A(h)<=4a/k, including h=0, and |H|=t(t-1)+1 by Sidon. For k>=4, t(t-1)>=k^2/8.

The translation defect is subadditive by the triangle inequality for symmetric difference. Cauchy–Davenport implies that the M-fold sumset of H is all F_p for M=ceil((p-1)/(t(t-1))). Hence d_A(h)<=4aM/k for every shift h. On averaging all shifts, the exact mean is a(p-a)/p, since the total overlap is a^2. For k>=2 we have delta<=a/k and 2a<=p+delta, so a<=kp/(2k-1)<=2p/3. Therefore a/3<=4aM/k, or M>=k/12. For k>=24, M<=1+(p-1)/(t(t-1)) gives k/24 <= (p-1)/(t(t-1)), and thus k^3<=192(p-1). This gives the same O(p^(1/3)) exponent with a weaker constant and no Pollard dependence.

## 6. Verification and finite diagnostics

[OuyangCubicDirector.lean](../sims/OuyangCubicDirector.lean), exact Git blob 13e04137a50c5b7b6c31c6bb081be38774b5efb0, checks the integer cutoff m<=c and the final finite cubic conclusion from the literal scalar inequalities above. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry -DwarningAsError=true OuyangCubicDirector.lean, PASS. Both declarations depend only on propext, Classical.choice and Quot.sound. The matching-to-scalar reduction and Pollard theorem are analytic; this is not an end-to-end formalization of the additive theorem.

[ouyang_cubic_check.cpp](../sims/ouyang_cubic_check.cpp), exact Git blob 46781666ce752235c2c10c74574ff25a70822d3a, is a complete normalized small-prime census using only Lev's Sidon obstruction, not the new cubic bound as a search restriction. For any S of size >=2 normalize by affine transformation to contain 0,1, and translate A and B oppositely to make 0 in A. The exact largest possible B for fixed A,S consists of all b with (S-b) intersect A empty, plus one b for each distinct a possessing a singleton translate (S-b) intersect A={a}. Distinct singleton endpoints cannot require the same b. This is both a matching construction and a maximum cardinality bound, so no search over B or R is needed. Pruning a<k follows from r_s>=delta>=1 and disjoint A endpoints.

Replay: g++ -O3 -std=c++17 ouyang_cubic_check.cpp -o check && ./check. The local run returned:

| p | Max k | Normalized Sidon sets | A cases |
|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 |
| 3 | 2 | 1 | 3 |
| 5 | 2 | 1 | 15 |
| 7 | 2 | 3 | 177 |
| 11 | 3 | 7 | 7101 |
| 13 | 3 | 13 | 52827 |
| 17 | 3 | 37 | 2421339 |
| 19 | 3 | 55 | 14410773 |

No counterexample to (1). The maximum k=1 is always attainable with A singleton, B=F_p and a single forbidden pair. Finite diagnostics do not establish the analytic bound. In particular the cubic bound is not asserted optimal: it leaves k=4 at p=17,19 although the census excludes it.

## 7. Source and priority boundary

Exact source §5 (arXiv v3 HTML, accessed 2026-12-14) requests either an unbounded construction or an o(sqrt(p)) bound for the full missing set under a matching and |A|+|B|>p. The theorem proves the latter for every prime and every matching; no extra restrictions on A,B. Lev, *Restricted set addition in groups II*, Electron. J. Combin. 7 (2000), R4, [DOI](https://doi.org/10.37236/1482), gives the rectangle/Sidon argument, reproduced in §2, not the new summed translation defect inequality and Pollard application. Focused searches combining Ouyang, matching-restricted sumsets, avoiding set, Pollard, Fourier and Sidon found the original article and related but different results, no matching cubic theorem. This is author-level scoped evidence, not an independent CLEAR; the 2026 seminar identified by A97 remains a priority uncertainty. Obtain two independent nonauthor mathematical reviews of this exact manuscript and source/literature comparison. A97's lower-bound candidate has its own separate review lanes. Do not mark the original verified until at least one full alternative has its qualifying gates, and do not register a second original count.
