# Durable research checkpoint — awaiting atomic canonical integration

The proof and replay texts below are preserved because the shared branch advanced during multiple non-force checkpoint attempts. Intended exact proof blob `0c3029ee8706392b8d3d04963a479a49b6da567a`, Python `b2e965db2701d5fecd9e37fb0580c4dcbc529e65`, Lean `95f3b423defb4ad067170515ddc8f3aa07a2495f`. Intended destination is `problems/signed-prefix-discrepancy/` with its dossier, portfolio and root synthesis atomically updated. This private-state draft is not a promotion or a change to the authoritative result status.

# Spectral two-reservoir signed-prefix theorem (Agent16, 2026-12-02)

**Analytic companion candidate; independent review and external priority pending.** No new original-problem count: MO 515847 is already negatively resolved.

**Theorem.** For arbitrary positive integers a_i (unordered, repetitions allowed), put S_n=sum_{i<=n}a_i. Suppose sum_i ||a_i theta|| diverges for every nonzero theta in R/Z. Let b=0.2971565081774243724... be the unique positive root of 2b(1+b)^2=1. If limsup a_n/S_(n-1)<b, then some fixed integer H>=0 satisfies

    [H,S_n-H] intersect Z subset FS(a_1,...,a_n)

for every sufficiently large n, where FS includes zero and uses each index at most once. In particular signed prefix discrepancy equals S_n mod 2 eventually. The same holds after any fixed finite deletion (possibly different H). This improves the previous 0.19522328285... sufficient threshold, even exceeding the earlier conditional 0.222895030159... threshold without extra phase assumptions. The strict half-growth counterexample upper bound remains 1/2.

The new spectral finite-interval lemma below replaces the piecewise-Bohr theorem and the three-reservoir partition: only one positive-density set, one protected gap reservoir, and a sparse phase-rich collection with syndetic bounded-fold differences are required.

## 1. Spectral finite-interval lemma

Let Q be a sequence of positive integers indexed independently of A subset Z. Suppose Q has full phase divergence and some fixed integer k>=1 satisfies: for every tail Q_N, D_N=k(FS(Q_N)-FS(Q_N)) is syndetic in Z (every integer is within some finite G_N of D_N). Here k-fold addition allows repetitions across the k copies. If A has positive upper Banach density then for each fixed integer L>=0 there exists finite E of indices of Q such that A+FS(E) contains L+1 consecutive integers.

Proof. Let x0 be the indicator of A in {0,1}^Z, X its shift-orbit closure, T x(j)=x(j+1), V={x:x(0)=1}. A weak limit of empirical measures on intervals witnessing positive upper Banach density gives a T-invariant Borel probability mu on X with mu(V)>0: V is clopen, and shifting an empirical interval changes its average by at most two endpoint masses divided by its length. No ergodicity assumption is needed.

Set U_N=union_{t in FS(Q_N)} T^t V and U=intersection_N U_N. These measurable sets decrease and contain V. If t in FS(Q_N), choose N' beyond its support. Disjoint supports imply T^t U_(N') subset U_N, hence T^t U subset U_N. Invariance of mu and f=1_U give, for the Koopman unitary Wg=g composed with T^(-1),

    ||W^t f-f||_2^2 <= 2(mu(U_N)-mu(U)) = e_N^2,      (1)

uniformly for t in FS(Q_N), with e_N tending to zero. Negative powers have the same displacement norm, so by triangle inequality ||W^d f-f||_2<=2k e_N for d in D_N. Given any integer h, take d in D_N with |h-d|<=G_N; W^h f is within 2k e_N of one of the finitely many W^j f with |j|<=G_N. Thus the two-sided orbit is totally bounded, using that k is fixed.

Its spectral measure sigma is purely atomic. Indeed the cyclic spectral theorem identifies the orbit with e^(2pi i h theta) in L^2(sigma). If sigma has a nonzero continuous part sigma_c, projection onto it preserves total boundedness. Yet the Cesaro mean square of Fourier coefficients of sigma_c tends to zero: expand the square as a double integral and average the geometric progression; the diagonal has product measure zero. Given any finite list of orbit indices, one can therefore choose an arbitrarily large index with all its correlations against that list of absolute value <sigma_c(T)/2. Induction constructs infinitely many orbit vectors separated by at least sqrt(sigma_c(T)), contradiction.

If sigma has an atom at theta!=0, (1) implies sup_{t in FS(Q_N)} ||t theta|| tends to zero. On a sufficiently late tail all these norms are <=epsilon for 0<epsilon<1/4. Individual phase representatives lie in [-epsilon,epsilon]. If the sum of positive representatives exceeds epsilon, a finite subset first crossing epsilon gives an ordinary sum in (epsilon,2epsilon] and hence circular norm >epsilon, contradiction. Apply the same to negatives. Tail phase norms sum to <=2epsilon, violating divergence. Thus all atoms lie at zero, so Wf=f and U is invariant modulo mu.

As finite prefixes E of Q increase, U_E=union_{t in FS(E)} T^t V increases to U_1, which contains U. Choose finite E with mu(U minus U_E)<mu(U)/(L+1). Invariance and the union bound give positive measure to U intersect (intersection_{j=0}^L T^(-j) U_E). A point x there satisfies x(j-t_j)=1 for some t_j in FS(E) for each j=0,...,L. This is a finite coordinate condition, hence some shift T^n x0 realizes it. Then n+j-t_j in A, or n,...,n+L in A+FS(E), as required.

**Quantifier:** E may depend on L; no single finite E is claimed to give thickness. We choose L from a different, untouched reservoir before E.

## 2. Sparse phase-rich blocks with syndetic bounded-fold differences

The one-color case of [the preceding separated-spectrum lemma](phase-weighted-and-separated-agent16.md) suffices; we include its proof. Let I_j be nonempty disjoint finite blocks with unbounded positive masses w_j and w_(j+1)<=Lambda w_j for finite Lambda>=1. Put f_j(theta)=sum_{a in I_j}||a theta||. Suppose sum_j f_j(theta) diverges for all nonzero theta.

For any integer K>=2 an infinite set J of indices can be selected with consecutive gaps between K and 8K and full phase divergence. First a subsequence with gaps <=H has unbounded masses (each large w_n is preceded within H indices by a selected mass >=w_n/Lambda^H), and ratios <=Lambda^H. If two phases have f_j<=epsilon on every member of such a tail starting at p, their difference psi satisfies ||w_j psi||<=2epsilon. Choose epsilon>0 with 2epsilon Lambda^H<1/2. If ||psi||<1/(2w_p), then w_p||psi||<=2epsilon; each next ordinary product is <=2epsilon Lambda^H<1/2 and hence also <=2epsilon. Unboundedness forces psi=0. Thus the phases whose total f_j on any such tail is <=epsilon form a finite separated set; the convergence spectrum is countable by union over tail starts.

Use baseline P0={4K,8K,12K,...}, epsilon with 2epsilon Lambda^(8K)<1/2. Enumerate its nonzero convergence spectrum with infinite repetitions (if empty the baseline works). Before each correction batch pick a baseline p far beyond all earlier protected windows and corrections. The nested compact sets E(M)={theta: sum_{j in P0,p<=j<=M} f_j(theta)<=epsilon} have finite nonempty intersection E(infinity) by isolation. For some finite M, E(M) is in the open 1/(4w_p)-neighborhood of E(infinity) by compactness. Protect the baseline indices in [p,M] forever. The scheduled phase has divergent sum outside P0, hence on some residue class mod 40K outside P0. Choose finitely many indices of that class beyond M+K and earlier batches by at least 40K, contributing >=1. Delete any baseline index within distance <K of a correction. Corrections are mutually 40K-separated; each deletes at most one baseline index and two consecutive baseline indices cannot both be deleted (their corrections would be at distance <=4K+2(K-1)<40K). No protected window is deleted. Surviving baseline P has gaps <=8K; its union J with corrections has gaps between K and 8K.

No new exceptional phases arise on P. If a phase has convergent sum on P, at a sufficiently late protected window its whole P-tail sum is <=epsilon, so it lies within 1/(4w_p) of a phase in E(infinity). Both have f_j<=epsilon on the retained tail from p, whose ratios are <=Lambda^(8K). Isolation forces equality. The original baseline sum at that phase converges. Conversely convergence on P0 implies convergence on P. Each nonzero exceptional phase was corrected infinitely often; hence J has full divergence.

Let Q be the union of blocks with indices in J. Its selected masses have ratios <=M0=Lambda^(8K) and are unbounded. Fix integer k>=M0/2. In every tail of selected blocks, finite balanced sums with integer coefficients from -k to k have bounded gaps over [-kW,kW], W the mass of its included block prefix. Start with one mass w (gap w); appending v<=M0 times its predecessor, hence v<=2kW, yields 2k+1 translates of the previous balanced sums with overlapping spans, preserving the gap bound. As W tends to infinity these balanced sums are syndetic on Z. Each belongs to k(FS(Q_N)-FS(Q_N)) for a term tail Q_N containing these whole blocks: use each block in as many of the k positive or negative copies as its coefficient requires. Discard one initial partial block if necessary. Thus the condition of section 1 holds with fixed k, gap bound depending on N.

## 3. Greedy two-reservoir allocation with uniform relative load

Choose r strictly between the limsup and b, so eventually a_i<=r S_(i-1). Choose small delta,eta>0 with

    (2r+delta+eta)(1+r)^2<1.                            (2)

After a finite initial segment, split all subsequent indices into consecutive mass blocks, stopping each at the first time its mass reaches delta T_j for preceding full total T_j. With gamma=delta+r(1+delta), we have

    delta T_j<=w_j<=gamma T_j,
    T_(j+1)>=(1+delta)T_j,
    w_(j+1)/w_j<=gamma(1+gamma)/delta.

The within-block mass before the final term is <delta T_j; its final term obeys the full growth cap. The ratio follows from T_(j+1)<=(1+gamma)T_j and w_j>=delta T_j. Masses are unbounded with bounded ratios. Choose K>=2 so gamma/((1+delta)^K-1)<=eta. Use section 2 to remove selected whole blocks into Q. Before any selected block j earlier removed mass is

    R0<=gamma T_j sum_{ell>=1}(1+delta)^(-K ell)<=eta T_j.   (3)

Greedily allocate all retained terms in order to the smaller of two loads B1,B2 (arbitrary ties), starting with the entire initial segment. Delay block partition until both bins' latest assignments obey the cap; before any deletion each receives infinitely often, since otherwise the bounded bin would force later assignments into it.

At any sufficiently late time just before the next term (retained or removed), let S be preceding full total, m the smaller retained load, w the last term of the currently larger bin (choose either if tied). Its pre-load z was <=the other load then, hence z<=m now. Retained mass excluding w is m+z<=2m.

If a selected block has begun, let j be the most recent one. Distinguish its final term a only if already present (block completed). All other removed mass is <=(eta+delta)T_j<=(eta+delta)S, by (3) and the stopping rule, even inside a selected block. If none has begun, no such term or mass is present. Pad all full preceding nondistinguished terms at the outset, with total B. Then B<=2m+(eta+delta)S. There are at most two distinguished terms w,a in either chronological order; each is <=r times its actual preceding full total, bounded by the padded total at that event. Hence

    S<=(1+r)^2 B<=(1+r)^2[2m+(eta+delta)S],
    m>=c S,  c=1/[2(1+r)^2]-(eta+delta)/2>r.            (4)

The last inequality is (2). This argument applies uniformly, even immediately after a large removed endpoint, and does not assume earlier assignments already obeyed a gap invariant. In particular every sufficiently late term fits either preceding retained load. Both retained bins have unbounded loads and bounded prefix subset-sum gaps: when a new term fits the preceding own total, the two subset-sum translates have overlapping spans, preserving the previous maximum gap. More generally a uniform upper bound on term minus preceding own total bounds the gaps; finite deletions increase that upper bound by at most the deleted mass. D=B1 union Q also has bounded prefix gaps because all its late terms fit preceding B1 load by (4).

## 4. Finite correction and permanent full interior interval

Let G>=1 be a prefix subset-sum gap bound of untouched B2, fixed before using corrections. Apply section 1 with A=FS(B1), syndetic on nonnegative integers and hence of positive upper Banach density, and Q as above, with L=G. Obtain finite E in Q such that FS(B1)+FS(E) contains G+1 consecutive integers. Choose finite F in B1 union E containing their representing supports. Its signed sums therefore include h-G,h-G+2,...,h+G for some integer h.

For each prefix containing F, the remaining terms of D minus F have a signed sum d uniformly bounded in magnitude (nearest subset sum to midpoint using finite-deletion gap bound). Remaining B2 prefix signed sums span [-M,M], M its current mass, with gaps <=2G. For any target integer t of parity S_n with |t|<=M-C, where C bounds |d+h| uniformly, choose B2 signed sum c' within G of t-d-h. Then t-d-c' lies in the step-two interval of F and has its correct parity, so is an actual signed sum of F. All indices are used once. Since M>=c S_n eventually with c>r by (4), choose a sufficiently late N such that this central interval contains a symmetric step-two interval [-R,R] with R of parity S_N and R>=r S_N. It grows permanently: appending a<=r S_n<=R shifts the interval by +/-a, whose spans overlap and parity-compatible points form [-R-a,R+a]. Its radius R+a>=r(S_n+a). Induct. The fixed integer H=(S_N-R)/2 gives every subset sum [H,S_n-H] for all n>=N. Finite deletion preserves divergence and the limiting growth cap, since only a fixed mass is removed from preceding totals; reapply.

## 5. Evidence and limits

[Exact Python replay](../sims/spectral_prefix_agent16.py): 132,000 retained/deleted prefix checks, 2,892 deleted endpoints and 32,800 padded states PASS at r=297/1000, delta=eta=1/20000. The replay uses the old-deletion mass budget directly, not a purported finite test of phase selection. [Lean arithmetic](../sims/SpectralPrefixAgent16.lean), Lean 4.36.0-rc2, proves the padded inequality at that rational cap and the parity interval bootstrap; both depend only on propext and Quot.sound. The infinite selection and spectral arguments are analytic, not formalized.

External inputs are the standard cyclic spectral theorem and weak compactness of probability measures on the binary shift. Related IP-Dirichlet literature (Grivaux, arXiv:1209.2884; Aaronson–Hosseini–Lemanczyk, arXiv:1203.2257) motivates the spectral argument, but the proof uses syndetic bounded-fold differences to force pure point spectrum, not a false general assertion that L1 divergence rules out continuous IP rigidity. Fan arXiv:2607.14071 latest indexed v7 is relevant to strong completeness; latest primary text was inaccessible during this check. No comprehensive novelty claim. Current candidate unrestricted interval [0.2971565...,1/2]; independent reviews should audit the finite-E quantifier and two-event padded load bound. No verified-original count increment.


## Exact Python replay source

```python
#!/usr/bin/env python3
"""Exact diagnostics for the two-reservoir signed-prefix proof.
No test of the infinitary phase extraction or spectral theorem is claimed.
"""
from fractions import Fraction as F
from random import Random

R = F(297, 1000)
DELTA = ETA = F(1, 20000)
assert 2*R*(1+R)**2 < 1 < 2*F(298, 1000)*(1+F(298, 1000))**2
assert (2*R+DELTA+ETA)*(1+R)**2 < 1
GAMMA = DELTA+R*(1+DELTA)
K = 1
while GAMMA > ETA*((1+DELTA)**K-1):
    K *= 2
assert K >= 2
# For finite experiments use adaptive blocks with exact old-deletion budget.
def check(a, chosen):
    S = 0
    bins = [0, 0]
    last = [0, 0]
    R0 = 0
    j = -1
    block_mass = 0
    block_start = 0
    deletion = False
    block_prev = 0
    ncheck = endpoints = 0
    for i, b in enumerate(a):
        if i >= 12:
            assert b <= R*S
            if block_mass == 0:
                j += 1
                block_start = S
                block_prev = R0
                deletion = bool(chosen(j, block_start, R0))
                if deletion:
                    assert R0 <= ETA*S
            m = min(bins)
            assert R*S <= m, (i, S, bins, b)
            ncheck += 1
            if deletion:
                assert block_prev+block_mass <= (ETA+DELTA)*S
            block_mass += b
            if deletion:
                R0 += b
            if block_mass >= DELTA*block_start:
                if deletion:
                    endpoints += 1
                block_mass = 0
        else:
            deletion = False
        if not deletion:
            k = 0 if bins[0] <= bins[1] else 1
            assert i < 12 or b <= bins[k]
            bins[k] += b
            last[k] = b
        S += b
    return ncheck, endpoints
def main():
    rng = Random(20261202)
    checks = ends = 0
    for variant in range(600):
        a = [1]*12
        S = 12
        for i in range(220):
            cap = (R.numerator*S)//R.denominator
            if variant % 4 == 0:
                b = cap
            elif variant % 4 == 1:
                b = rng.randint(1, cap)
            elif variant % 4 == 2:
                b = cap if rng.randrange(3) else 1
            else:
                b = rng.randint(max(1, cap//2), cap) if i%7 else 1
            a.append(b)
            S += b
        z = check(a, lambda j,S,R0: R0<=ETA*S and j>=3 and rng.randrange(4)==0)
        checks += z[0]
        ends += z[1]
    padded = 0
    for B in range(1, 101):
        for w in range(1, int(R*B)+1):
            for e in range(1, int(R*(B+w))+1):
                assert B+w+e <= (1+R)**2*B
                padded += 1
    print(f'{checks} retained/deleted prefix checks; {ends} deleted endpoints; {padded} exact padded states PASS')
    print('strict threshold inequalities PASS')
if __name__ == '__main__':
    main()

```

## Lean source

```lean
import Std

/-- Padded two-event mass compression at r = 297/1000,
    with combined small-block/old-deletion allowance 1/10000. -/
theorem padded_threshold_297 (S B w a m : Nat)
    (hS : S = B + w + a)
    (hw : 1000*w ≤ 297*B)
    (ha : 1000*a ≤ 297*(B+w))
    (hB : 10000*B ≤ 20000*m + S) :
    297*S ≤ 1000*m := by
  omega

/-- Two translated step-two signed intervals with overlapping spans
    cover every target of the appropriate parity in the enlarged interval. -/
theorem interval_bootstrap (R a x : Int)
    (hR : 0 ≤ R) (ha : 0 ≤ a) (hfit : a ≤ R)
    (hl : -R-a ≤ x) (hu : x ≤ R+a)
    (hp : (x+R+a) % 2 = 0) :
    ∃ y : Int, -R ≤ y ∧ y ≤ R ∧ (y+R) % 2 = 0 ∧
      (x = y-a ∨ x = y+a) := by
  by_cases h : x ≤ R-a
  · exact ⟨x+a, by omega, by omega, by omega, Or.inl (by omega)⟩
  · exact ⟨x-a, by omega, by omega, by omega, Or.inr (by omega)⟩

#print axioms padded_threshold_297
#print axioms interval_bootstrap

```
