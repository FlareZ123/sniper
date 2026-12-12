# Craven–Csordas Problem 4.16: rapidly decaying multiplier sequences and CZDS

**Status: Candidate complete negative answer; two independent nonauthor mathematical reviews and source/priority clearance pending.** No verified-original count change.

## Exact target

T. Craven and G. Csordas, *Composition theorems, multiplier sequences and complex zero decreasing sequences*, in *Value Distribution Theory and Related Topics* (2004), pp. 131–166, DOI [10.1007/1-4020-7951-6_6](https://doi.org/10.1007/1-4020-7951-6_6), Problem 4.16 (preprint p. 29; [source](https://www.dcce.ibilce.unesp.br/~dimitrov/ProfRusev/czdssurvey.pdf#page=29)). For nonnegative gamma with exponential generating function Phi in LP+ and limit gamma_k^(1/k)=0, must the diagonal operator be complex-zero decreasing on every real polynomial? This is the kth-root condition, not the stronger Turán-ratio definition elsewhere in the survey.

## Strongest result

[Complete A15 proof](im-results/negative-answer-agent15.md), exact blob `85ce3bcf239c9de7513dc1f9390a78e5ba8d35da`. **No.** Phi=(1+z)^2(100+z)^2 gives gamma=(10000,20200,20802,1212,24,0,...), satisfying the source premises. The polynomial f=(1+x)^8(1+5x^2) has two nonreal roots. Its diagonal image is the degree-four polynomial 10000+161600x+686466x^2+116352x^3+5040x^4, strictly positive by the exact certificate

    Q=(100+808x+70x^2)^2+x^2(19602+3232x+140x^2),
    560(19602+3232x+140x^2)=(280x+3232)^2+531296.

Thus the image has four nonreal roots. Five nonzero weights are optimal: at most four contiguous nonzero weights give image degree at most three after removing a monomial, and the multiplier property covers real-rooted inputs. The finite proof is valid over any real closed field.

The stronger repeated-zero obstruction proves that a real entire EGF having D distinct nonzero multiple real roots can send an input with exactly two nonreal roots to an output with at least 2D. Perturb Phi to Phi+v z^2 Phi'' and use local scaling at each repeated root and polynomial approximation by (1+x/N)^N(1+v x^2). Finite products of D squared factors attain the maximal 2D output nonreal count. The single explicit EGF prod_(j>=1)(1+2^(-j)z)^2 gives a strictly positive multiplier with kth-root limit zero and unbounded amplification from one nonreal input pair. This independently addresses any strict-positive interpretation.

## Verification

[Lean 4.36.0-rc2 certificate](sims/CZD15.lean), exact blob `91722d73a3fdaad567d3a13a3e09c0ee4a16d672`, 14 strict kernel reports (no sorry; only standard axioms). Exact coefficient lists, EGF/input factorization, diagonal, degree, square completion, positivity and root exclusion are checked. Polya–Schur, analytic local root perturbation and product decay are prose. No independent signatures yet. [Candidate result record](../../results/records/craven-csordas-rapid-decay-czds.md).

## Novelty and next obligation

The 1995 ordinary CZDS counterexample gamma_k=1+k+k^2 does not satisfy the root limit and is not new. The 1996 Serdica Theorem 3.3 is directly relevant: its printed sequence (k-1/2)^2/k! violates the quadratic multiplier inequality, and its asserted EGF expands instead to k^2+1/4 before factorial division. Thus the literal earlier example fails. [Director's corrected Serdica family](im-results/corrected-serdica-family-director.md), exact blob `61f7b019135e78277f4d71ebd1f1f02546146e6f`, now proves independently that (k^2+b^2)/k! is a strictly positive root-limit-zero non-CZDS multiplier for every 0<b<=1/2. For the natural b=1/2 correction, ordinary leading Hankel determinants through order nine are all positive: the printed numerical certificate does not repair itself. The new signed-moment proof constructs a negative interval of the shifted reciprocal moment density and uses polynomial density to obtain a positive output with a real-rooted obstruction in its preimage. This repairs the intended 1996 assertion by a new argument; it does not establish a correct published proof or novelty clearance. The later 2004 survey explicitly lists the question open. A bounded current literature search found no matching answer or repeated-zero amplification theorem; **priority is not cleared**. Reviewers should independently reconstruct the exact finite certificate, check the full source statement and possible prior corrections, and verify the stronger analytic theorem. See manuscript Section 5 for exact references. The 1996 Proposition 3.5 already settles the separate reciprocal lambda converse (later P4.8(b)); do not double count it.
