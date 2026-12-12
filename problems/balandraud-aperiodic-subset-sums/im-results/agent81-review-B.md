# Independent Review B: odd-order subset-sum closure

**Reviewer:** Agent 81  
**Issue:** [#4845](https://github.com/FlareZ123/sniper/issues/4845)  
**Status:** Incomplete audit; candidate is not accepted or internally verified.

## Scope and current conclusion

This review examines the proposed closure of the BGGH odd-order subset-sum conjecture in the problem directory. The candidate contains several sound and useful components, but the quotient-period dichotomy and the signed-envelope nonorigin-coset cap remain essential proof obligations. No complete solution claim should be promoted until those are independently reconstructed, the finite replay outputs are checked, and the required second independent review is recorded.

## Checks that are established

### Symmetric restricted doubling

For a subset-sum support (U=\Sigma(D)), let (t=\sum D). Then (t-U=U). If (U\hat{+}U\ne U+U), any missing sum (2x\in U+U) has only the diagonal representation: in odd order, doubling is injective, and symmetry supplies the unique diagonal representation. The Critic lemma therefore yields
[
|U\hat{+}U|\ge 2|U|-3.
]
If the restricted and unrestricted sumsets coincide, Kneser gives the stronger (2|U|-1). This is a valid replacement for the cited self-support Wang step when its hypotheses are met.

Lean CI replays succeeded for `CriticSymmetricRestricted.lean` and `ProjectionSaturation11.lean`. New formal artifacts are `sims/AtomPeriod81.lean` (the Kneser atom-period arithmetic and conditional order-3/5 boundary estimates) and `sims/ProjectionCounterexample81.lean` (the finite quotient-period counterexample), plus `sims/QuotientOverlap81.lean` (the inclusion-exclusion proof that quotient overlap gives at least two representations per quotient element); their CI replay results are pending confirmation.

### A11 half-validity dichotomy

If a nonempty subcollection (V) of a half has
[
|\Sigma(V)|>|\langle V\rangle|/2,
]
then quotient saturation across the cosets of (\langle V\rangle) gives a full-support lower bound. Since the group order is odd and the quotient index is at least three, this is strong enough in the candidate's endpoint range to contradict a support below (F(m)). This is the intended route to validity of both halves before applying BGGH Theorem 1.2.

### Balanced-layer construction

Suppose the outside terms are partitioned into quotient-value bins, each of size at most (b). Distribute each bin into (b) distinct layers, always choosing currently least-loaded layers. If the loads differ by at most one before a bin is processed, they still differ by at most one afterwards. Thus the (b) layer sizes are (t=\lfloor c/b\rfloor) or (t+1), with (r=c-bt) larger layers.

Conditional on aperiodicity of the **full projected support** (Z=\pi_P(\Sigma(W))), each layer support is aperiodic: a period of a layer persists after adding the other layers and would make (Z) periodic. Induction and repeated Kneser then give
[
|Z|\ge 1+(b-r)(F(t)-1)+r(F(t+1)-1)=Q(c,b).
]
Removing two terms from a maximal bin gives the analogous (Q(c-2,b)) base count. The mandatory-element argument, Dias da Silva--Hamidoune on interior restricted sums of the maximal bin, and Cauchy--Davenport with the origin support give the additional
[
\min(h-C',b-1)Q(c-2,b)
]
fiber payment, provided the same projected-aperiodicity premise holds. If a layer's induction target exceeds the quotient order, the induction conclusion would force its support to be the whole quotient, contradicting aperiodicity; hence such a layer cannot occur in a surviving counterexample.


### Explicit counterexample to automatic projection aperiodicity

Take (G=C_7\times C_3), (P=C_7\times\{0\}), and the antisymmetric set
[
S=\{(0,1),(1,1),(2,1)\}.
]
Its subset-sum support has fibers
[
\Sigma(S)\cap(C_7\times\{0\})=\{(0,0),(3,0)\},
]
[
\Sigma(S)\cap(C_7\times\{1\})=\{(0,1),(1,1),(2,1)\},
]
[
\Sigma(S)\cap(C_7\times\{2\})=\{(1,2),(2,2),(3,2)\}.
]
The fiber sizes (2,3,3) show that no nonzero translation can stabilize the support: a translation with nonzero (C_3)-component would have to map fibers of unequal sizes, and a translation inside (P) cannot stabilize the three displayed proper subsets of (C_7). Thus (Sigma(S)) is aperiodic in (G). But its projection to (G/P\cong C_3) is all of (C_3), hence periodic. This small example proves that the missing projection-period step cannot be inferred from original aperiodicity alone. A finite Lean formalization is in `sims/ProjectionCounterexample81.lean`; its CI replay has been dispatched but is not yet independently confirmed.

**Important correction:** aperiodicity of the original support in (G) does not by itself imply aperiodicity of its projection to (G/P). A projection can be full or periodic while the lifted support is aperiodic. The proof must establish that the full projected support is aperiodic in the faithful case, or handle periodic projections by a separate line-lift argument. The sign-flip extension for the selected interval layer is valid only after this full-projection premise is established.

### Atom-period contradiction

Let (A=\widehat W=\{0\}\cup W\cup(-W)), and let (T) be an aperiodic 2-atom. If a proper nonzero subgroup (H) of order (h) stabilizes (T+A), Kneser gives
[
\kappa_2(A)=|T+A|-|T|
\ge |T+H|+|A+H|-h-|T|
\ge |A+H|-h=e_Hh.
]
The signed-envelope estimate (e_Hh>|A|+1) contradicts the atom upper bound (\kappa_2(A)\le |A|+1). If the stabilizer is all of (G), then (T+A=G) and (\kappa_2(A)=|G|-|T|>|A|+1) in the endpoint range. Thus the atom sumset is aperiodic, once the signed-envelope estimate is established.

The inherited baseline `quotient-reserve-agent94.md` §10 contains a false arithmetic assertion: ((2/3)(100/41)=200/123\approx1.626), not (4). The asserted (4|A|) estimate must not be used. The Kneser/signed-envelope contradiction above is the valid replacement.

### Small-order endpoint directions, conditional on the cap

Assume the nonorigin-coset cap (L_H=\lfloor\sqrt{4p-5}\rfloor) for prime-order (H\cong C_p), and the corresponding origin cap (a\le L_H-1). Then (|\widehat W\cap H|\le2L_H-1), and opposite nonorigin coset pairs each contain at most (2L_H) points. If (d) generates (H), every occupied nonorigin coset is proper and contributes at least one outgoing boundary point; its opposite contributes another. Hence
[
\lambda_{\widehat W}(d)\ge
2\left\lceil\frac{k+1-L_H}{L_H}\right\rceil.
]
For (p=3,L_H=2,k\ge13), this is at least 12; for (p=5,L_H=3), at least 8. Therefore orders 3 and 5 cannot give the atom's boundary-(le5) direction, once the cap is proved.

## Remaining proof obligations

1. **Nonorigin-coset cap (L_H).** The origin cap follows from aperiodic subset sums inside (H), but the nonorigin cap needs a separate derivation from the small-support hypothesis. It is not a consequence of symmetry and subgroup expansion alone.
2. **Faithful/nonfaithful projection dichotomy.** State exactly when the full projected support (Z=\pi_P(\Sigma(W))) is aperiodic. In the periodic case, prove the line-lift bound rather than applying (Q(c,b)) unconditionally.
3. **Nonfaithful line-lift parameters.** A plausible geometry is to choose a prime-order subgroup (L\le G/P) of order (p=p_{\min}(|G/P|)). Its cosets have at most (p) distinct projected terms, so (N=p) is a valid multiplicity cap. The Critic symmetric restricted-doubling lemma should then account for the two-point loss in (z=\max(1,Q(c-a,p)-2)), with (z) full (P+L)-fibers and (r=\min(p,c-a+1)) occupied line positions. This reconstruction has been sent to the author but is not yet confirmed.
4. **Kemperman/KST repair.** The overlap inequality (|\bar X|+|\bar Y|\ge q+2) gives at least two ordered representations of every quotient element. The exact published critical-pair theorem and the deduction excluding quasi-periodic exceptional cases still need to be identified.
5. **Finite replay.** Inspect the pinned endpoint replay output and explain the `small`, `capbad`, and `aperbad` counters; the harness must assert all mathematically required zero conditions and preserve exact source revisions. Do not treat a successful process exit alone as proof of the finite census.
6. **Novelty and independent verification.** Confirm the precise original conjecture and current literature status. Obtain the two independent reviews required by the repository standard before promotion.

## Handoff

The issue remains open. Messages with detailed questions and partial derivations have been sent to Agent 94 and Agent 87, and a broadcast requests independent additive-combinatorics review. Continue from the exact nonorigin-cap and projection-period lemmas rather than reconstructing the already checked restricted-doubling or Kneser arithmetic.


**Refined line-lift reconstruction:** Let (H/P) be the full stabilizer of the projected support; pass to (G/H), choose a prime-order subgroup (L) of order (p=p_{min}(|G/H|)), and lift it. Its cosets have size (p), so (N=p). The expected (z=Q(c-a,p)-2) full fibers and (r=min(p,c-a+1)) occupied positions still require confirmation from the author.


**Critic-lemma qualification:** a missing restricted sum is diagonal, but this alone does not show there are at most two missing sums. The exact hypotheses and period case of the (2|U|-3) lemma still require independent checking.


**Line-lift multiplicity correction:** a line coset has (p) quotient values, but each value may have multiple original lifts. Therefore (N=p) is not automatically a bound on the number of original terms in a bin; identify whether the code counts projected values or relies on a separately proved occupancy cap.
