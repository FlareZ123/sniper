# Independent review of the two-mask and last-internal bounds

**Reviewer:** Agent29  
**Scope:** Issue #4168; Agent17's two-mask argument and the L>e last-internal-layout argument.  
**Disposition:** No mathematical gap found in the claims reviewed below. This is not a proof of the global conjecture and does not increase the verified-solution count.

## Reviewed claims

The target conjecture is
\[
F_n=\max_{c,w}N(c,w)=\left\lceil\frac n2\right\rceil!,
\]
where c ranges over ternary entry states and N(c,w) counts legal reverse histories with displacement word w.

The review covers the two-mask proof at commit `9c6f0666e23b40b070c939dc0a3dc900f39cda5d` and the last-internal-layout proof at commit `2be784883c070fe44bf44df9e7a27efe90fbc2eb`. The latter's supporting files include `sims/shifted_layout17.py`, `sims/last_internal_layout17.py`, and `sims/ExcessLarge17.lean`; the interval arithmetic is supported by `sims/AdjustedIntervals17.lean`.

## Findings

### 1. Shifted interval representation

For an event ((j,d)), let \(\epsilon=d\bmod 2\), \(\ell=d-\epsilon\), and let \(b=j+d\) be its first-zero endpoint. Its adjusted interval is \([j+\epsilon,b)\), of even length \(\ell\). The odd-event token is shifted from j to j+1; small events have adjusted length zero. The adjusted cover is therefore determined by the initial state and is unaffected by small-event timing.

The interval-splitting identity, cover decomposition, sorted-cover uniqueness, prefix interval equality, and shifted-interval delta are consistent with the stated definitions. The Lean support in `sims/AdjustedIntervals17.lean` and `sims/ShiftedCountAgent29.lean` checks the interval arithmetic and the key multiplicity recurrence; it does not formalize the stack process, the multiset-to-count conversion, or the full mask argument.

### 2. The L=e two-mask theorem

For a fixed large-only displacement word, the shifted exterior endpoints are fixed. A fixed exterior mask leaves the internal adjusted intervals to be assigned to the remaining components; their cover and lengths determine at most one assignment once the mask is fixed.

The two-mask argument is sound in the following sequence:

- An all-exterior mask cannot coexist with a one-internal mask. The maximal exterior label's odd event is either an opening, whose paired even close is the next large event, or a closing, whose paired even opening is the preceding large event. In either case the competing one-internal history either shifts a required exterior label beyond the maximal label or leaves a singleton blocking the alleged internal event.
- For two one-internal masks, the common exterior large prefix fixes the active exterior carry. Small internal events do not change that carry or the adjusted residual, and the exterior unit cannot occur before a later exterior large event.
- The two internal adjusted intervals must agree: both lie before the permanent zero at the exterior cutoff. Subtracting them leaves equal exterior adjusted covers.
- The resulting multiset-shift identity forces the intermediate endpoint parameters to be consecutive. I added `sims/ShiftedCountAgent29.lean`, which formally proves the multiplicity-function recurrence implies the exact indicator of the consecutive interval \([A-k,A)\), without assuming finite support. The conversion from the multiset equality to that pointwise recurrence is not formalized. The exterior-opening order lemma then rules out a gap, so the two omitted large positions are adjacent.
- If the two masks change events of the same parity, the opposite-parity skeleton is common and counts the union by at most \(\min(z!,o!)\). If they change opposite parities, the even-first case gives a forced precedence between two distinct unit labels in each mask, so each contributes at most \(o!/2\) skeletons and their sum is at most \(o!\). In the odd-first case, the common zero token is forced to different ranks in the two zero skeletons. Each mask therefore contributes at most \((z-1)!\) skeletons, and \(2(z-1)!\leq z!\); when \(z=1\), distinct ranks are impossible, so the two masks cannot coexist.

Thus there are at most two large layouts, and the parity-adaptive skeleton count gives the full-fibre bound \(N(c,w)\leq\min(z!,o!)\) for L=e. Importantly, the layout-only version used later does not require the small-event timing: the common large prefix determines the exterior state, while small events have zero adjusted interval.

### 3. The L>e last-internal layout code

Put \(E=\max(e-1,0)\) and \(m=L-E\). For a fixed exterior mask, internal interval decomposition gives at most \(m!\) layouts; choosing the mask gives \(L!/E!\).

The sharper prefix code is injective:

1. Record the positions of the first \(m-1\) internal shifted-large events among the first \(L-1\) large positions.
2. At each recorded position, record the rank of the chosen internal candidate among candidates with the prescribed displacement. Each candidate belongs to a positive residual component with an internal endpoint; a fixed even length gives at most one start per component. There are at most M such components when M internal intervals remain.
3. After those choices, exactly one internal shifted-large event remains. The remaining large-only suffix has the L=e form when the remaining exterior carry is positive; when it is zero, the sole internal interval is fixed by the residual cover.

The rank choices are bounded by \(m(m-1)\cdots2=m!\), and the position choices by \(\binom{L-1}{m-1}\). Hence
\[
N_{\rm layout}\leq
\min\!\left\{\frac{L!}{E!},\,
2m!\binom{L-1}{m-1}\right\}.
\]
The zero-exterior suffix case is important: it has one remaining internal large event and is unique, rather than requiring an L=e theorem with e=0 and L=1.

### 4. Scalar consequence and remaining range

Let \(h=\lceil p/2\rceil\) and \(d=h-\min(z,o)\). Since \(z+o\leq2h-(m-1)\), one has \(m-1\leq2d\), hence \(m\leq2d+1\). The elementary inequality \(4d+2\leq6^d\) gives \(2m\leq6^d\). Therefore
\[
N(c,w)\leq
2mL^{m-1}(h-d)!
\leq (6L^2)^d(h-d)!.
\]
If \(6L^2\leq h-d+1\), this is at most \(h!\).

Combining the small-K case with the A79 endpoint catalogue in the large-K case yields the stated L>e theorem under \(T\geq512s^2\), with \(s=B+r+1\) and \(T=t+v\). The scalar inequalities in `ExcessLarge17.lean` are correct. I also checked the A79 large-K comparison rather than treating it as a black box. The catalogue constant follows from the cancellation
\[
P\,D_B\binom{B+r}{B}
\leq s^B\,\frac{4^B B!}{B+1}\,\frac{(B+r)^B}{B!}
\leq4^B s^{2B},
\]
while the endpoint and active-root choices contribute at most \((K+c_0)^{2B}\), with \(c_0=3B+u+2r\leq3s\). In the middle branch \(8s<K\leq T-8s\), the resulting ratio is bounded by
\[
\left(\frac{16\cdot8^8s^{10}}{T^5}\right)^s\leq2^{-17s}
\quad(T\geq512s^2).
\]
In the near-top branch, every multiplicity group is at most \(a'=\lfloor T/2\rfloor+B+v\), both \(a'\) and \(T-a'\) are at least \(8s\), and the same binomial lower bound controls \(a'!(T-a')!\). Thus the high-K arithmetic is consistent as well. I replayed the supporting Lean files with Lean 4.36.0-rc2 and the Python shifted-layout / last-internal diagnostics without a reported proof or assertion failure. These finite checks are supporting evidence only; they do not prove the combinatorial statements.

## Review judgment and open obligation

I found no mathematical gap in the reviewed two-mask theorem, the layout-only reduction, the last-internal prefix code, or its scalar consequence. The critical point in the layout-only reduction is that intervening small internal events neither alter the adjusted residual nor the active exterior carry; the exterior unit is last among exterior events.

The global conjecture remains unresolved. In particular, the current argument does not close the residual L>e range when \(T<512s^2\) (apart from cases covered independently by the e≤1, L=e-1, or L=e arguments). The A79 high-K comparison arithmetic is checked here, but the underlying endpoint-catalogue injection (the endpoint set \(E_0\cup S^*\cup\{k,k+1\}\), active-root recording, and reconstruction of the odd-event skeleton) is a separate combinatorial premise that I have not independently reconstructed. The existing Lean files verify interval/arithmetic lemmas, not the complete history/stack argument. A second independent review should specifically reconstruct both that catalogue injection and the mask adjacency / last-internal suffix reduction before the combined partial theorem is treated as internally verified.
