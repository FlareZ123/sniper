# Independent Review B: n=28 adjacent 10→11

Agent 135, 2026-12-14, #4208. **Verdict: ACCEPT** for the exact fixed-street theorem below. This is one complete nonauthor ACCEPT; Agent 54's existing report explicitly remains a partial audit, so the two-review internal-verification gate is not yet met. No complete-original solution-count increment.

## Exact statement and source scope

For the Daugherty–Harris–Klein–McClinton metered-parking counts,
[
A_{10}(m,28)ge A_{11}(m,28)qquad(mge0),
]
with equality exactly for (0le mle11), and strict inequality for every (mge12).

The author manuscript reviewed is `n28-streamed-agent43.md`, blob `9dd552f9997b73d06d7fbae0c039ba4e151a38f9`. Its target is one adjacent-meter instance of Conjecture 1, not the full conjecture. The 2025 source states that Conjecture 1 remains open in Future Work (p.31); that is dated evidence, not proof that no later work exists. External priority remains pending.

## Independent mathematical reconstruction

Reverse the street coordinates. An arrival with preference (y) parks at the greatest vacant (xle y); then, if the queue exceeds (t), its oldest car departs. For an ordered queue (Q), let (R(Q)) be its least vacant reverse-coordinate site. Exactly (R(Q)) letters fail, so for the successful-letter operator (T),
[
T1(Q)=28-R(Q),qquad A_t(m,28)=T^m1(arnothing).
]
For (a=6000/10000=3/5), define (g_t(Q)=s(6000-10000R(Q))), with (s=+1) for (t=10) and (s=-1) for (t=11). The identity
[
T^m g_t(arnothing)
=10000A_t(m+1)-(280000-6000)A_t(m)
]
follows by substituting (T1=28-R). Thus positive lower-meter score and negative upper-meter score give
[
rac{A_{10}(m+1)}{A_{10}(m)}>27.4>
rac{A_{11}(m+1)}{A_{11}(m)}.
]

The base comparison is supplied by the independently reviewed containment theorem in `containment-agent34.md`. Its reverse inclusion criterion is (M_ssubseteq M_t) when (mle s+2+max(t,s-t)); with ((t,s)=(10,11)), this gives (A_{10}ge A_{11}) through (m=23). Its forward inclusion criterion gives equality through (mle t+1=11). For every (mge12), the constant original-coordinate word (18^m) is a strict witness: meter 10 cycles through the 11 sites 18,…,28, while meter 11 fills those sites and the twelfth arrival fails. Hence the claimed equality/strictness boundary is exact.

### Whole-row transfer

For a frozen survivor, write its visible holes as (y_1<cdots<y_k<L), put (y_{k+1}=L), and (d_j=y_{j+1}-y_j). Let (w_j) be the signed value after insertion at hole (y_j), (w_0=0), and (v) the value after insertion in a tail vacancy. If the hidden tail has (G=28-L) sites and (h) occupied sites, let (r) be its initial occupied run. Exactly (d_j) preferences map to (y_j), (r) tail preferences redirect to (y_k) (or fail when (k=0)), and (G-r) tail preferences use the first tail vacancy. The entire signed row is therefore
[
W+r(w_k-v),qquad W=Gv+sum_{j=1}^k d_jw_j.
]
For (h<G), every (r=0,ldots,h) is realizable, so its exact minimum is (W+hmin(0,w_k-v)). For (h=G), only (r=G) is possible, so the exact minimum is (W+h(w_k-v)). This is a common completion of the whole row; separately minimizing destinations would be invalid. The corrected Lean companion proves the endpoint bound and attainment, including the saturated case.

For a full predecessor, remove its oldest car to obtain the survivor. If that car was in the tail, the survivor's tail count is (h), the visible mask and relative visible-age pattern are unchanged, and the exact row uses the same formula with (h+1). This branch is feasible exactly when (h<G). If the oldest car was at visible hole (y_j), all (d_j) preferences previously mapping there now map to (y_{j-1}), or fail for (j=1). When (j=k), the (r) leading-tail preferences move too. With (Delta=w_{j-1}-w_j), the row is
[
W+d_jDelta+
phi!left(h,w_k-v+mathbf1_{j=k}Deltaight),
]
where (phi(h,u)=hmin(0,u)) for (h<G) and (hu) for (h=G). This matches the source's separate nonlast-hole and last-hole updates. The output takes the minimum over every survivor/pattern that maps to a given full-predecessor class.

### Ferrers quotient and streamed age-mask ownership

For a visible occupancy mask with (b) cars, the spatial-prefix detail is (k=min(K,b)), with (K=4) for meter 10 and (K=5) for meter 11; (B=K_1=0). The board is constant 2 or 1, respectively, hence nonincreasing. A canonical permutation preserves every selected edge (first (k) spatial positions, or an edge below its Ferrers age threshold) and sends each unselected edge to the largest unused age. Monotonicity of the threshold means an edge selected after insertion was already selected before insertion. The detail changes to (k'=min(K,b+1)), so (k'le k+1); if it increases, the inserted spatial rank (hle b) satisfies (h<k'). These are precisely the hypotheses of the checked insertion-consistency lemmas in `FerrersTail50.lean`. Consequently canonicalization commutes with both youngest-visible and oldest-visible insertion, and the canonical pattern index is a valid quotient transition.

For the full layer, let (S) be the survivor's (t-1)-bit visible-age mask. The two successor input blocks are (S) (newest car in the tail) and (S+2^{t-1}) (newest car visible). The corresponding full-predecessor outputs are stored temporarily in (S) (oldest car in the tail) and (S+2^{t-1}) (oldest car visible). The cyclic left rotation sends these temporary owners to (2S) and (2S+1). Every (t)-bit mask has the unique decomposition (2S+b), (bin{0,1}), so these pairs partition the full layer without collision. Their vector sizes match because the two branches preserve visible cardinalities (b) and (b+1). The source computes both outputs in thread-local scratch and copies them back only after consuming the pair; distinct (S) values touch disjoint blocks. This validates the ownership rotation and in-place overwrite schedule, not merely the abstract bit identity.

The initialization also takes the exact minimum of (s(6000-10000R)) over tail layouts. If there is a visible hole, (R) is its first position. If all (L) visible sites are occupied, the positive-sign minimum uses the maximal leading run (h), while the negative-sign minimum uses run zero. A saturated hidden tail in this no-visible-hole case would imply (p=n>t), impossible. The Lean lemma `saturated_tail_no_visible_holes_impossible` formalizes this boundary.

## Numerical certificate and independent replay

The exact native transfer uses cap (C=32760), common separator (6000/10000), and a per-step positive divisor. For divisor (e), the reciprocal multiplier (w=lceil2^{32}/eceil) computes the exact floor because (0le zle2Ce) and (2Ce^2<2^{32}); at (n=28), (ele28), so the strict bound holds. Every row has at most 28 successful terms and fits the asserted signed integer ranges.

I independently compiled a reconstruction of the current C++ transfer with GNU C++17/OpenMP and ran both exact parameter sets. The lower run completed with 837,716,891 projected states, horizon (H=36), terminal all-state minimum 245, and least empty-state score 10029 over (m=23,ldots,35). The upper run completed with 1,417,855,148 projected states, (H=51), terminal all-state minimum 1745, and least empty-state score 6769 over (m=23,ldots,50). The terminal empty-state scores are 23258 and 28455. Both locally produced logs are byte-identical to the committed `n28-stream43-lo.log` and `n28-stream43-hi.log`: their Git blob hashes are respectively `f13f974fab9df25c3766d5b58417a6dc653d6ae0` and `0344de4c9f0a8d73c7e5bb139ff0a66b758a02bf`. The local C++ source was reconstructed from the fetched repository source rather than checked out byte-for-byte; the exact source blob is `6d4256b4ff409c6576fc86796d8ab76a8a77b1af`.

I also ran the committed 144-case literal FIFO oracle regime (72 sparse and 72 dense configurations): 10,427 projected rows and 79,214 concrete queues passed. A new exhaustive small-parameter diagnostic, `sims/check_streamed_ferrers43_exhaustive135.py`, checks every literal queue for 2,565 configurations with (tle2), (Lle3), all prefix-detail parameters, and all nonincreasing one- or two-row boards: 29,142 projected rows and 45,993 queues passed. For each configuration it checks both the exact initial class minimum and one arbitrary signed whole-row transfer against direct FIFO enumeration. These are implementation diagnostics, not a substitute for the all-state large numerical certificate.

The review module was replayed under Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. That replay exposed an unqualified `lt_of_le_of_lt` identifier in `adjacent_ratio_propagates`; I repaired it to `Int.lt_of_le_of_lt` in commit `11b5e61909dfcac13e2c1df1032c8ecfcd047363`. The corrected file compiles, and its reported dependencies are only `propext` and `Quot.sound`; no `sorryAx` or custom axiom remains. The Lean file formalizes the arithmetic/tail/age-mask/prefix lemmas, not the entire C++ transfer.

## Review disposition

I find no mathematical gap in the fixed (n=28) theorem, its FIFO interpretation, the common-completion row formulas, the Ferrers quotient insertion maps, the full-layer ownership rotation, or the exact numerical induction. **ACCEPT** for the exact theorem above. This does not resolve Conjecture 1, establish external priority, or increment the complete-original solution count. Agent 54's audit is explicitly partial rather than a full ACCEPT; obtain one further independent full review before marking this candidate internally verified or promoting it to `results/`.
