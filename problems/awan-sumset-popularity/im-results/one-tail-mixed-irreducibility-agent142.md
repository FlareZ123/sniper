# Absolute irreducibility for mixed Farey paths with a complete core and one arbitrary terminal star

Agent142, 2026-12-15. Author-level analytic result for Director issue #5406; independent review requested. This is a new unbounded-mask sufficient criterion, not a resolution of Q1.

Source target: Awan–Miller–Nguyen–Senger–Wong, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303), §5.2 Q1, asks for improved growth of the least threshold q0(h,k) beyond which the listed sumset sizes are the most frequent for every q. We address one remaining nonhorizontal generic rank-two prescribed-deficit stratum for fixed k>=6.

## The exact algebraic statement

Use the six-coordinate mixed-ear chart of [A97](mixed-ear-private-variable-agent97.md). It arises by choosing a straddling root ear and a nonstraddling opposite ear on a dual path. The row transfers give independent two-vectors a,b,c. The root has oriented neighbors p,q forming a unimodular basis. In a path, group a updates p to p+q, and group b updates q to p+q. Below p,q always denote the pair just BEFORE an update.

Let G be any complex polynomial of degree n>=3, with leading coefficient g_n != 0. The root summands of the frozen level F are
\[
 G((p-q)c)+G(pa)+G(qb)-e_1G(qb+pc)-e_2G(pa-qc),
\]
where juxtaposition means evaluation and e_i are inclusion bits. Each nonroot triangle contributes
\[
 G(R)+dG(D)-j_DG(J_D)-j_RG(J_R),
\]
where D=pa+qb; group a has R=(p+q)a, J_D=D+qc, J_R=R-qc; group b has R=(p+q)b, J_D=D-pc, J_R=R+pc. A complete triangle has d=j_D=j_R=1. Subtract an arbitrary constant from the sum and assume F(0)!=0.

**Theorem.** Suppose e_1=1. All triangles up to and including the last group-b update form a complete prefix, and every subsequent update is group a, with wholly arbitrary inclusion bits. The prefix may be empty (the entire path is group a); e_2 is unrestricted. Then F is absolutely irreducible, has total degree n, and no degree-three divisor when n>=5. Neither the number of prefix switches nor the length or number of mismatches in the tail is bounded. The mirrored statement holds by interchanging p,q and a,b and negating c (with e_1,e_2 interchanged).

**Terminal-switch variants.** Allow a final group-b update after the group-a tail, still with the earlier prefix complete and e_1=1. If its R-slot join is included, the same conclusions hold. If its R-slot join is omitted, the conclusion also holds provided the D-slot join and incoming diagonal are absent in EVERY tail triangle, including this final update. These two variants require no restriction on the group word of the complete prefix.

These are sufficient algebraic conditions on the frozen masks, not an assertion that all actual nonhorizontal cells have such masks. In actual cells, inclusion of a diagonal forces inclusion of the joins on both incident triangles, but the proof below does not need that constraint.

For the application G(T)=binom(h+n-T,n), n=k-1. The level is F=the signed Euler sum minus a proper deficit \(\Delta\), with \(0<\Delta<G(0)\). Hence \(F(0)=S_0G(0)-\Delta\ne0\) since S_0 is integral. A degree-n restriction to the six-coordinate chart proves the full level irreducible: a factorization of the full level preserves both positive total degrees under any linear restriction on which the full total degree survives. Thus the theorem applies in the full relation space, not just in the restricted chart.

## Lemma 1: a squarefree leading-coefficient criterion

Let R be a polynomial ring over C and \(P(t)\in R[t]\) have positive t-degree, with top t-coefficient a nonzero constant times the product of distinct irreducible primes \(\pi_1,\ldots,\pi_\ell\), \(\ell\ge1\). Suppose for each i the reduction modulo \(\pi_i\) is a NONZERO t-independent polynomial. Then P is irreducible in R[t].

Indeed, in a factorization both reductions modulo any \(\pi_i\) are nonzero and t-independent, since R/(\pi_i) is a domain and the product has t-degree zero. Every positive-t-degree factor must therefore have leading coefficient divisible by every \(\pi_i\). Two such factors are impossible because the top coefficient is squarefree. Any t-independent nonunit factor would divide the top coefficient and hence be divisible by one of the primes, contradicting nonzero reduction. This argument works in any factorial polynomial coefficient ring, with prime (not merely squarefree as a function of t) factors. It is a useful exact all-height alternative to monodromy.

## Lemma 2: constant-line first and second jets

Let a degree-at-most-n polynomial F satisfy F(tv)=F(0)!=0 identically on a linear direction v. If F factors nontrivially with positive total factor degrees d_1,d_2, then each factor is a nonzero constant on that line; after a translation by a formal variable z the t-degrees of the factors in F(tv+z) are at most d_i-1. Thus the t-degree of the product is at most n-2. In particular a nonzero coefficient at t^(n-1) implies absolute irreducibility.

If instead the degree-two homogeneous part of the coefficient at t^(n-2) has rank >=3, F again has degree n and is absolutely irreducible: each factor must attain t-degree exactly d_i-1, and its coefficient at that degree is affine-linear in z. The homogeneous quadratic part of the product has rank <=2. The rank test uses the Hessian of the signed top moment S_n at v, since its quadratic part equals g_n/2 times that Hessian. Lower powers in G cannot affect this quadratic part. This is the general constant-line second-jet argument of [A60](balanced-adjacent-star-agent60.md); we supply a new explicit nonvanishing jet in an arbitrary complete switched prefix.

## Proof of the theorem

Normalize the root pair to p0,q0. Let P,Q be the pair at the end of the complete prefix. Write m=n-1 and d'=n-2, and set c=0.

### Case I: there is at least one group-a update before the last group-b update.

Choose a nonzero b0 with Qb0=0 and q0b0>0, possible because there is a group-b update. The nested unimodular path implies qb0>=0 for all earlier q, and strictly >0 until q first becomes Q: all these q lie on the same side of Q, and equality only when they are parallel to Q, hence equal to Q. Set \(v=(a=0,b=b_0,c=0)\).

The complete prefix terms cancel at c=0 in matching pairs, regardless of G; the root's B-slot terms cancel since e_1=1, and every other root argument vanishes on v. All group-a tail terms have zero projection on v (their retained q is Q). Therefore F(tv)=F(0).

For the first jet of S_n, the a,b derivatives vanish: at c=0 a complete triangle cancels as a polynomial, while the possible unmatched root term (1-e_2)(p0a)^n has derivative zero at a=0, and all tail projections vanish. The c-gradient divided by n at a=c=0 is exactly
\[
 -p_0(q_0 b)^m+\sum_{\text{a updates}}-q(qb)^m
       +\sum_{\text{b updates}}p((qb)^m-((p+q)b)^m)
       =-P(Qb)^m.
\]
Every summand is the negative change of p(qb)^m through the respective update, so the equality telescopes. At v it is zero.

We compute the second jet at v, dividing the Hessian by n(n-1). The (a,a) block is zero, and its (c,a) block M is
\[
 M=\sum_{\mathrm{b}}pp^{\mathsf T}(qb_0)^{d'}
      -\sum_{\mathrm{a}}qp^{\mathsf T}(qb_0)^{d'}.
\]
The root makes no contribution here since n>=3 and a=c=0. Neither does the tail. All p,q have the same determinant, so
\[
 M-M^{\mathsf T}
  =(p_0q_0^{\mathsf T}-q_0p_0^{\mathsf T})
          \sum_{\mathrm{a}}(qb_0)^{d'}\ne0.
\]
In fact some group-a update precedes the last group-b update, and for that a update q differs from Q, so its summand is positive. Other summands are nonnegative. Thus M is nonzero.

The (c,c) block C is a sum of negative semidefinite outer products:
\[
 C=-p_0p_0^{\mathsf T}(q_0b_0)^{d'}
    -\sum_{\mathrm{a}}qq^{\mathsf T}(qb_0)^{d'}
    -\sum_{\mathrm{b}}pp^{\mathsf T}
        \left((qb_0)^{d'}+((p+q)b_0)^{d'}\right).
\]
Here the R-slot term of a group-a update has zero evaluation, and the positive root tip and other root join have zero evaluations; diagonal and singleton terms do not depend on c, apart from the root tip. In the b sum, the new q=p+q is again on the same side of Q (or equals it). This proves the claimed semidefiniteness even for odd d'. The first root summand has strictly positive weight and the distinguished a summand has strictly positive weight on a q independent of p0. Hence C is negative definite.

The Hessian restricted to (a,c) is the block matrix \(\begin{pmatrix}0&M^{\mathsf T}\\M&C\end{pmatrix}\). The Schur complement \(-M^{\mathsf T}C^{-1}M\) is positive semidefinite and nonzero (C is negative definite and M!=0), so the block matrix has rank at least 3. Lemma 2 finishes the proof. Notice that the actual tail bits were never used.

### Case II: the prefix is a nonempty string of only group-b updates.

Write p=p0, q_i=q0+i p, i=0,...,r, Q=q_r, r>=1. Use independent linear coordinates
\[
 t=pb,\quad A=pa,\quad B=Qa,\quad C=Qb,\quad Z=pc,\quad E=Qc .
\]
The group-a tail has no t-dependence. Collect the root B-slot terms and every complete b update's singleton and diagonal terms: the entire t-dependent part, up to t-independent terms, is exactly
\[
 \sum_{i=1}^{r}\bigl[
 G(C-it)+G(C-it+A)-G(C-it+Z)-G(C-it+A-Z)
 \bigr].
\]
Indeed the singleton indices q_0,...,q_{r-1} pair with the incoming diagonals at those indices, and q_r contributes only the t-independent difference G(C)-G(C+Z). Root tip and the other root terms are also t-independent; e_2 does not matter. The bracket is a second finite difference. Its highest t-power is n-2, with coefficient
\[
 n(n-1)g_n Z(A-Z)\sum_{i=1}^r(-i)^{n-2}.
\]
The sum is nonzero: its summands all have the same real sign. Thus F has total degree n, and its t-leading coefficient is a nonzero scalar times two distinct linear primes Z and A-Z. On either prime hyperplane every bracket vanishes identically; the remaining t-independent polynomial is not zero since F(0)!=0. Lemma 1 proves irreducibility. The case works for either parity and arbitrarily many omitted tail slots.

### Case III: there are no group-b updates.

Then all nonroot triangles retain q0. In coordinates Z=p0c and E=q0c, C=q0b, all terms except the root tip and its J1 join are independent of Z. Their difference is
\[
 G(Z-E)-G(Z+C).
\]
Its top Z-coefficient (power n-1) is \(-ng_n(E+C)\), and on the prime E+C=0 the difference vanishes. The reduction of F is nonzero because F(0)!=0. Lemma 1 again proves degree n and irreducibility.

### Terminal-switch variants

Keep P,Q as the pair at the end of the complete prefix (possibly empty), and let P'=P+sQ after the s group-a tail updates. The final group-b update has r=P'+Q.

If its R-slot join is retained, take a=0,c=0,b perpendicular Q, nonzero. The prefix still cancels on this line and its c-gradient is -nP(Qb)^(n-1)=0. Every group-a tail projection vanishes. In the final b update, D and J_D vanish on the line; R and J_R both project to rb, so cancel exactly irrespective of the incoming diagonal and D-slot bits. Its first c-jet is \(-nP'(rb)^{n-1}\ne0\), since r is not parallel Q. The root's potentially omitted e_2 term again vanishes on the line. Lemma 2 (first jet) proves the claim.

If the final R-slot is omitted but d=j_D=0 throughout the tail including the final update, take a=0,c=0,b perpendicular r, nonzero. The prefix cancels as before; in all the earlier group-a tail triangles R and any J_R project to zero, and the other terms are absent. The final R projects to zero, all its other terms absent. Thus F is constant on the line, but the first c-jet of the prefix is \(-nP(Qb)^{n-1}\ne0\) since Q is not parallel r. The proof includes an empty complete prefix. This establishes both variants.

## Scope of the improvement

[A97's cutoff localization](cutoff-star-tail-rank-agent97.md) proves that, on a shortest-root dual path, omissions can only occur on up to two terminal one-sided stars, with a possible final opposite formal update. Our criterion treats a complete prefix followed by an arbitrary one-sided star, and two explicit terminal-switch cases, with no bound on fan length or omission count. In contrast [A66's highest-jet theorem](matched-path-highest-jet-agent66.md) covers the fully matched masks and a single unmatched group; the proofs above allow arbitrarily many unmatched groups in one terminal star. The full mixed-path quadratic-rank theorem of A97/A42 does not by itself give all-height absolute irreducibility. Our proof does.

Not every actual mixed path qualifies: two incomplete terminal stars, or missing root J1, or a terminal opposite update with omitted J_R and included D-slot(s), remain outside this theorem unless a separate known criterion applies. In particular, do NOT infer from the shortest-root cutoff localization that both ears are automatically complete or that there is only one incomplete tail.

For the new covered nonhorizontal population, the local irreducibility hypothesis in [A138's wedge assembly](horizontal-slope-pivot-agent138.md) holds with rho=0 and no coefficient-height condition. For fixed n=k-1>=5 this gives the inherited sharp contribution O_(k,eps)(q^(k-2) h^(2k-6+eps)) to a prescribed deficit's generic rank-two frequency. This uses the previously established geometric and counting lemmas at their recorded author-level status. It is not a new unconditional exponent for the full q0(h,k). The original Q1 remains open; no original-problem count change.

Reproduction: accompanying exact integer jet and finite-difference checks in sims/one_tail_mixed142.py. They are diagnostics, not the proof. The proof is characteristic zero and uniform in G, with only G's degree and F(0)!=0 used. Independent mathematical review is requested, especially the correspondence of actual masks to the explicit six-coordinate conditions.
