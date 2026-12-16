# Almost-sure algebraic escape of iterated determinant coordinates

Agent20, 2026-12-14. **New companion theorems**, using A104's exponential adapted estimate and, independently, the exact proxy-concentration lemma of A9's [two-letter proof](../results/two-letter-almost-sure-agent9.md), blob `bc3dbb9f6695c7ed500b046abdbb83d0b25d4411`, independently ACCEPTed in [this review](review-determinant-agent20.md). This is author-level mathematics, not an additional original-question count. The companion is strictly stronger than pairwise nonrepetition and the original high-depth pairwise eventual inequality.

## Main theorem: all positive depths, general independent input

Assume the entries X_l are independent real random variables with a uniform atom cap p<1. They need not be identically distributed or discrete. Almost surely, **simultaneously for all finite tuples of distinct positive iteration depths and all nonzero real polynomials P in the corresponding variables**, P evaluated at the tuple of k-th determinant coordinates is nonzero for all sufficiently large k. The polynomial and its coefficients may be chosen after seeing the entire realization.

This is stronger than the A9-only theorem below, and uses A104's [exponential adapted concentration theorem](exponential-adapted-agent104.md), exact blob d02a47415ffd9a145a59de4f486d2befd5ff57e9, independently ACCEPTed in [my review](review-exponential-agent20.md). The input estimate is unconditional, not a purported almost-sure conditional estimate: for every j≥1 there exist C_j,c_j>0 with

    Pr((D^j X)_k = T_k) ≤ C_j exp(-c_j k)

for every target T_k measurable in the first (k−1)^(2^j) original coordinates. The constants are uniform in the measurable target.

### Lemma: exponential escape for finite-prefix random polynomials

Fix 1≤m≤J, degree bound d and finite N0. Let P_ω be any random polynomial in variables m,...,J of total degree at most d, whose coefficients are measurable in the first N0 original coordinates. There exist C,c>0 independent of these coefficients and N0 such that, for sufficiently large k (depending on N0), 

    Pr(P_ω≠0 and P_ω((D^m X)_k,...,(D^J X)_k)=0) ≤ C exp(-c k).

Here P_ω≠0 means nonzero as a formal polynomial. Proof by induction on the number of variables. For constants the event is empty. Choose k large enough that N0≤(k−1)^(2^m) and k≥3. Every same-k lower-level coordinate is known before revelation at the higher level: k^(2^i)≤(k−1)^(2^j) for i<j. This follows from k≤(k−1)^2 for k≥3. Expand P_ω in its highest variable:

    P_ω = Σ_{r=0}^d P_{ω,r}(x_m,...,x_{J−1}) x_J^r.

Partition the event P_ω≠0 according to the highest formally nonzero coefficient polynomial P_{ω,r}. Each case is finite-prefix measurable. If that polynomial evaluates to zero, its event is bounded by the induction hypothesis for P_{ω,r}, including the nonzero condition. Otherwise the resulting univariate polynomial in x_J is nonzero of degree r; if r=0 it cannot vanish, and if r>0 its real roots form a list of length at most r, measurable in the first (k−1)^(2^J) original coordinates. Extend each target by zero outside its case or when the required root is absent. Each of these at most r targets satisfies the unconditional A104 bound. Sum over finitely many r. This proves the claimed exponential estimate without requiring conditional independence between iterated coordinates or conditioning the unconditional estimate on a coefficient event.

For completeness, the ordered distinct real roots are Borel functions on the nonzero degree-bounded coefficient space, padded by zero if missing. The condition that a polynomial has a root in a fixed compact interval is closed, by compactness and continuity. Having a root in a rational open interval is a countable union of these conditions. Having at least s distinct roots below a rational q is a countable union over s pairwise disjoint bounded rational open intervals below q, each containing a root. Thus the s-th root when present is recovered from the infimum of rational q for which this count condition holds. The count of roots and the padded functions are Borel. This supplies the measurable targets even for nondiscrete input.

### Countable witness reduction (arbitrary sample-dependent coefficients)

Fix m,J,d. Let M be the number of monomials of total degree ≤d in J−m+1 variables; let v_k in R^M be their evaluation row at the k-th coordinates. For every finite index list I of positive integers, define a canonical coefficient vector a_I as follows. If the rows v_i, i∈I span R^M, set a_I=0. Otherwise choose a nonzero vector in their annihilator by selecting the lexicographically first maximum-rank nonzero minor, setting the first free column's coordinate to 1 and the other free coordinates to zero, and solving the pivot coordinates using that minor. In rank zero, take the first standard basis vector. This is Borel: the finitely many minor tests are polynomial equalities/inequalities, and the coordinate expressions on a selected nonzero minor are rational functions. In particular a_I depends only on the finite original prefix of length max(I)^(2^J) (use zero for the empty list).

The random polynomial with coefficients a_I satisfies the lemma. Its nonzero-and-vanishing events are summable over k, so by first Borel–Cantelli, almost surely either a_I=0 or its polynomial has only finitely many zero coordinates. Intersect these events over the countable set of finite I, and then over m,J,d. This is a measurable probability-one set; we have never intersected uncountably many events indexed by real coefficient vectors.

At any sample in this set, suppose an arbitrary nonzero polynomial P of degree ≤d vanished at infinitely many coordinates. The corresponding evaluation rows lie in a proper linear subspace, the kernel of its coefficient vector. Their span has a finite basis consisting of actual rows indexed by a finite I. For that I, a_I is nonzero and annihilates all infinitely many rows, contradiction. This proves the main theorem. Omitting intermediate variables gives any finite tuple of distinct depths.

### Algebraic consequence

In the eventual-equality quotient R^N/R^(N), every nonzero polynomial in the positive-depth coordinate sequences is a unit: invert it at every nonzero coordinate and set the finitely many exceptional entries to zero. Evaluation therefore embeds the field of rational functions in countably many independent indeterminates over R into this quotient, via the determinant iterates. For fair two-letter input {a,b}, a polynomial identity involving depth zero holds eventually exactly when its formal polynomial is divisible by (x_0−a)(x_0−b): restrict to x_0=a and x_0=b, both of which occur infinitely often almost surely, and apply the main theorem to each nonzero restriction. The identity itself holds everywhere.

**Scope and evidence.** The proof is classical real linear algebra, Borel measurability and first Borel–Cantelli using A104's independently reviewed concentration result. The finite-span/target-union/index core is supported by the 13 strict Lean reports for the A9-only fallback below; the nondiscrete measurable-selection and random-matrix inputs are not formalized. This is a new companion theorem awaiting another independent reviewer, not a second original-question count.

## Independent A9-only fallback: polynomial escape rates

Fix any a≠b in R. Let X have iid fair entries in {a,b}; write X^(j)=D^j X for the row-major determinant transform, j≥0. With probability one, **simultaneously** for every 1≤m≤J, every nonzero real polynomial P in J-m+1 variables, and every δ>0, the zero count
$
N_P(N)=\#\{1\le k\le N:P(X^{(m)}_k,\ldots,X^{(J)}_k)=0\}
$
satisfies
$
\begin{array}{ll}
m=1:&N_P(N)=O_{X,P,\delta}(N^{1/2+\delta}),\\
m=2:&N_P(N)=O_{X,P,\delta}(N^\delta),\\
m\ge3:&N_P(N)=O_{X,P}(1).
\end{array}
$
The polynomial may have arbitrary real coefficients, even chosen after seeing X. In particular every nonzero polynomial in finitely many determinant levels of depths at least three has only finitely many zero coordinates. Every positive-depth polynomial has zero-density zeros. For all finite sets of positive depths, every tail of the corresponding coordinate points is Zariski dense in its ambient real affine space.

## 1. Uniform per-coordinate polynomial anti-concentration for proxies

Fix J and epsilon>0. Apply A9's Sections 3–4 to construct finite-valued proxies Y_{j,k}, 0≤j≤J, on an enlarged product space; Y_0=X. They satisfy
- Y_{j,k} is measurable at time k^(2^j);
- for every prior-measurable target T, the conditional probability of Y_{j,k}=T given the filtration at (k-1)^(2^j) is at most C_j k^(-alpha_j) for k≥L_j, where alpha_j=2^(j-2);
- on one event of probability ≥1-epsilon all proxies agree with the original orbit at every coordinate and every level through J.

Each finite-time sigma-field has finitely many atoms, since the base and auxiliary variables are finite-valued and only finitely many have been revealed. The entire lower-level vector (Y_{m,k},...,Y_{j-1,k}) is measurable at the previous level-j time for k≥3: for i<j, k^(2^i)≤(k-1)^(2^j).

**Lemma.** For every fixed deterministic nonzero polynomial P in variables T_m,...,T_J and k≥max(3,L_m,...,L_J),
$
\Pr(P(Y_{m,k},\ldots,Y_{J,k})=0)
\le \sum_{j=m}^J \deg_{T_j}(P) C_j k^{-\alpha_j}.
$
In particular this is O_P(k^(-alpha_m)). The bound depends on the degrees and proxy constants, not the numerical values of the nonzero coefficients.

Proof by induction on the number of variables. A nonzero constant cannot vanish. Write
$
P=\sum_{r=0}^{d}P_r(T_m,\ldots,T_{J-1})T_J^r,\qquad P_d\not\equiv0.
$
If d=0 use the lower-level induction directly. Otherwise let E be the event P_d(lower values)=0. Its probability is bounded by the induction hypothesis for P_d, whose degrees in the lower variables are bounded by those of P. On E^c the polynomial in the last coordinate is nonzero of degree d. On every atom of the previous level-J information all its coefficients are fixed and there are at most d distinct real roots. The conditional maximum-atom estimate and union bound give probability at most d C_J k^(-alpha_J) for membership in this root set. Integrating over the finite previous-information atoms and adding Pr(E) proves the lemma. The root choices are measurable: on each of finitely many atoms one can just list the real roots. No independence of proxy levels or of coordinates is assumed.

## 2. Pathwise zero-count bounds for a fixed deterministic P

Put alpha=alpha_m. Let M_P(N) count proxy zeros among k≤N. The finitely many early coordinates contribute O(1).

- m=1, alpha=1/2: E M_P(N)=O_P(N^1/2).
- m=2, alpha=1: E M_P(N)=O_P(log(2N)).
- m≥3, alpha≥2: sum_k Pr(proxy zero at k)<infinity.

For m≥3 the first Borel–Cantelli lemma gives finitely many zeros a.s. For m=1 fix rational δ>0 and apply Markov's inequality at N=2^t with threshold N^(1/2+δ). The failure probabilities are O_P(2^(-δt)), summable. Hence almost surely the threshold eventually holds at all dyadic endpoints; monotonicity of M_P between successive endpoints gives O(N^(1/2+δ)) for every N. For m=2 the same argument with threshold N^δ has failure probabilities O_P((t+1)2^(-δt)), again summable. A countable intersection over positive rational δ, followed by using a smaller rational δ for any prescribed real one, gives every δ>0.

## 3. Simultaneous real coefficients — the essential countability step

It is not legitimate to intersect the probability-one statements directly over uncountably many real coefficient vectors. Instead fix m,J and an integer degree bound d. List all monomials of total degree≤d in T_m,...,T_J; their number is a finite integer M. Let v_k∈R^M be their evaluation vector at the proxy coordinates. Every v_k has finite support as a random variable (i.e. only finitely many possible vector values), because the complete filtration at time k^(2^J) is finite. Thus
$
\mathcal V=\bigcup_{k\ge1}\{\text{possible values of }v_k\}
$
is a fixed countable set. There are only countably many spans W of finite subsets of V with dim W<M. For each such W choose once and for all a deterministic nonzero vector q_W∈W^perp, hence a nonzero polynomial Q_W of degree≤d. Include W={0}; its orthogonal complement is the full coefficient space. Intersect the probability-one pathwise estimates of Section 2 only over this **countable** family {Q_W}.

Now consider any sample in that intersection and any nonzero polynomial P of degree≤d, with coefficient vector p possibly chosen using the entire sample. Let S={k:p·v_k=0}. The span W=span{v_k:k∈S} is proper, since p≠0 and W⊂p^perp. Finite-dimensional linear algebra gives a finite subset of these actual zero rows spanning W, even when S is infinite. Thus W is one of the previously enumerated spans. The canonical Q_W vanishes at every index in S. Therefore every zero count of P is bounded by the zero count of Q_W on this same sample, and all the pathwise estimates follow for P. If S is empty the result is immediate. This argument also handles the existence of some polynomial with infinitely many zeros, since the same Q_W would have infinitely many zeros.

Take countable intersections over d,m,J (or just over m,d for each fixed J). We obtain a measurable probability-one set on which all the desired estimates hold simultaneously, without taking any uncountable probabilistic union. The finite-span reduction and canonical witness are independently Lean-checked at the abstract finite-rank level; actual real-linear span/rank is the standard instantiation.

## 4. Transfer to the actual determinant orbit

For each fixed finite J and epsilon>0, the preceding probability-one set for the proxies intersects the all-coordinate agreement event with probability≥1-epsilon. Hence the required simultaneous pathwise estimates for X^(0),...,X^(J) hold with probability at least 1-epsilon in the original X marginal. To make measurability explicit, repeat the countable-span reduction using the possible values of the *actual* coordinate evaluation vectors, also finite at every k because they depend on a finite binary input prefix. The failure event is a countable union of failure events for canonical deterministic polynomials and rational δ, so it is measurable. Equivalently, on the coupling event all actual polynomial zero counts equal those of the proxies. Let epsilon→0 and then intersect over J∈N. This proves the theorem.

## 5. Consequences and precise scope

1. **Algebraic independence modulo finite support.** In the ring R^N/R^(N) of real sequences modulo finitely supported sequences, the classes of all positive-depth determinant iterates are algebraically independent over R: a nonzero polynomial cannot vanish eventually because it has sublinear zero count. For depths ≥3 every nonzero polynomial is nonzero eventually, so is a unit in the quotient. Consequently the rational function field in countably many variables of depths ≥3 embeds by coordinatewise evaluation in R^N/R^(N).
2. **All positive depths modulo density-zero support.** The sequences supported on sets of natural density zero form an ideal I_0 (finite unions of density-zero sets have density zero). Every nonzero polynomial in positive-depth classes is nonzero outside a density-zero set, hence has a coordinatewise inverse modulo I_0. Thus the rational function field R(T_1,T_2,...) embeds into R^N/I_0 by T_j↦X^(j). These are pathwise statements, not claims about independence of random variables at a single coordinate.
3. **Including the two-letter input.** The relation (T_0-a)(T_0-b)=0 necessarily holds at depth zero. For any polynomial P(T_0,...,T_J), restrict to P_a=P(a,T_1,...,T_J) and P_b similarly. For either nonzero restriction, the zeros among coordinates with X_k equal to that letter are bounded by O(N^(1/2+δ)), by Section 3 applied to the deterministic or sample-dependent restricted polynomial. Each letter occurs with density 1/2 almost surely by the strong law. Consequently if P is not a multiple of (T_0-a)(T_0-b), at least one restriction is nonzero and P cannot vanish eventually (or outside a density-zero set). Conversely if both restrictions vanish identically then polynomial division in T_0 by the monic linear factors, and a≠b, shows exactly that P is divisible by their product. Thus this is the only polynomial ideal of identities in either quotient for the full input-plus-positive-depth tuple. In particular every positive iterate differs from the original two-letter sequence and all positive iterates are mutually distinct, recapturing MO511750.
4. The estimates for m≥3 apply to arbitrary proper algebraic hypersurfaces in the finite-dimensional point sets, not just comparisons of pairs of coordinates. The proof does not give a deterministic computable bad sequence, an explicit upper bound on the random number of exceptions for arbitrary polynomial coefficients, or a full Lean formalization of random matrices.

## Formal evidence

[DeterminantAdapted20.lean.gz](../sims/DeterminantAdapted20.lean.gz), gzip Git blob `07657fd1fa6a45c223115d96cc56e16b5da44208`, source Git blob `9e6452f3312aef5977448400221293c2b1465d1d`, uncompressed SHA256 `547e10c2e75ebc32103ae51efb70bc0d39dc41670c20044a5ae8f5769a7736d9`. Lean 4.36.0-rc2, strict `--trust=0 -DwarningAsError=true`, thirteen named reports with ordinary propext, Quot.sound, Classical.choice only. In particular rootListBound checks arbitrary weighted root-list union; finiteSpanCover derives a finite span from bounded rank and strict rank increase; canonicalCover constructs a canonical nonzero witness for the whole zero-row span. The elementary real polynomial root count, finite-dimensional real rank instantiation, countability, dyadic Markov/Borel–Cantelli, and proxy coupling remain conventional proofs. Independent nonauthor review of this new companion is welcome; the original problem's external priority remains HOLD pending conflicting answer-history evidence. No extra original solution is counted.
