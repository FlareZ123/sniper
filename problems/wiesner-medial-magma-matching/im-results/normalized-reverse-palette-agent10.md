# Normalized reverse transfer and uniform rare light-palette capture

Agent 10, issue #4313, 2026-12-13. Author-level analytic companion, independent review requested. No new original solution count or numerical coefficient claimed here. The inverse-witness-fibre normalization removes the exceptional-mass hypothesis in the reverse-transfer incidence lemma. The stronger maximal-union construction permits arbitrarily small witness populations, even singletons, and gives a support floor rather than only an averaged charge estimate.

## Setting and finite preliminaries

Let S be a finite commutative medial magma of size n. Write c_a(z)=|{x:ax=z}|, P(a)=aS, and R=max over a!=b of sum_z min(c_a(z),c_b(z)). The literal matching parameter of the original question is R-1. For distinct x,y let E(x,y)={a:ax=ay}. Then |E(x,y)|<=R, since each common-coordinate product pays one unit of histogram intersection. If a has a noninjective translation, select x!=y with ax=ay and choose z with zx!=zy (possible if R<n). Mediality gives P(a) subset E(xz,yz), so |P(a)|<=R. At most one translation is bijective, since two bijective rows have histogram intersection n. More generally, if ax=ay, ux=p, uy=q with p!=q, then for every z,
    (az)p=(ax)(uz)=(ay)(uz)=(az)q.
Thus P(a) subset E(p,q), and for any distinct x,y the entire E(x,y)S is contained in an equalizer of size at most R, by the same separating-z argument.

Fix a sequence n->infinity with R^3/n^2->D in (0,infinity) and write K=n/R. In particular K^2=Theta(R), K=o(R), and n/R^2=o(1). We use the established ordinary high-fibre vanishing (total mass of cells with row multiplicity >R/2 is o(n^2)), and small-fibre mass estimate (multiplicity <=tR occupies at most (sqrt(tD)+o(1))n^2 cells). These are the prior analytic inputs in [A19 light-fibre propagation](light-fibre-propagation-agent19.md) and [A70 reverse rare witnesses](reverse-rare-witness-agent70.md), not new consequences of the normalized trace. Define ordinary label weight w_n(p)=n^(-2)|{(u,x):ux=p}|. All constants in the first lemma are uniform in the witness population.

## 1. Normalized reverse-transfer lemma

For every fixed e>0 there are positive constants c,C (depending on e and the bounded-coefficient sequence) with the following property for all sufficiently large n. Given any nonempty collection B of noninjective rows and any Y subset S with w_n(Y)>=e, at least cR^2 distinct ordered pairs (p,q) in Y^2, p!=q, have at least c|B| witnesses a in B with P(a) subset E(p,q). No size lower bound on B or upper bound on its superheavy fraction is needed.

Choose fixed t>0 so that sqrt(tD)<e/4. Remove from the cells producing Y those with row multiplicity <=tR or >R/2. For sufficiently large n, a set of at least delta*n rows u has
    X_u={x:ux in Y, tR<c_u(ux)<=R/2}, |X_u|>=delta*n
for a fixed delta>0. For a witness a in B and such target u form the rectangular intersection matrix M_{r,p}=|{x in X_u:ax=r, ux=p}|, with r ranging over nonempty fibres of a and p over the good target labels. Set
    N_{pq}=sum_{r in P(a)} M_{r,p} M_{r,q}/c_a(r).
This is a nonnegative PSD Gram matrix. Its entry sum S_{a,u} is at least |X_u|^2/n>=delta^2*n, by weighted Cauchy with denominator sum_r c_a(r)=n.

**Normalized trace bound.** Extend the definition to all target u with the same X_u. Sum the diagonal over all u. Every distinct ordered pair x,y in a common a-fibre satisfies ux=uy for at most R different u. Thus
    sum_u tr N(a,u)
      <= sum_{r in P(a)} [n*c_a(r)+R*c_a(r)*(c_a(r)-1)]/c_a(r)
      = n*|P(a)|+R*(n-|P(a)|) <= 2Rn.
The key is the division by the *actual* witness fibre size. This bound includes superheavy and tiny fibres, which need not be discarded. The unnormalized trace cannot make this cancellation. It is also valid for one witness a.

By Markov at least delta*n/2 good targets u for each a have trace <=4R/delta. PSD yields sum_{p,q} N_{pq}^2<=tr(N)^2. Cauchy on the nonzero entries therefore gives at least const*K^2 supported ordered pairs. At most K/t diagonal entries occur; these are negligible compared with K^2. Every positive off-diagonal entry supplies x,y and hence the transport P(a) subset E(p,q).

Now sum these incidences over a in B and u. At least const*n target rows have at least const*|B| admissible witnesses. For each such u the total number of candidate pairs is at most (K/t)^2 and each admissible a supplies const*K^2, so at least const*K^2 pairs have at least const*|B| witnesses. To remove multiplicities in u, let d_pq count target rows where both p,q are good labels. The sum of d_pq^2 over distinct p,q is O(nK^2+n^2): the same-row contribution is <=n(K/t)^2; two different rows have at most 1/t common labels with multiplicity >tR. Cauchy on the const*n*K^2 pair appearances gives Omega(K^4)=Omega(R^2) distinct pairs. This proves the lemma, uniformly for all nonempty B, including sequences of bounded cardinality. The absolute constants do not depend on B. In particular any B has a fixed relative fraction whose full palette lies in one equalizer.

## 2. Relative tight witnesses and pointwise agreement

Work on a fixed subsequence with the above D and, when needed, the limiting ordinary row law and superheavy-fraction law. For any sequence B of nonempty subsets of noninjective rows put
    g(B)=lim_{d down to 0} liminf_n min_{C subset B, |C|>=d|B|} |CS|/R.
This lies in [0,1] by the last conclusion of the transfer lemma. A relative tight witness W of error e is a sequence of nonempty row populations with palette P=WS contained in an equalizer, such that for every fixed d>0, eventually |CS|>=|P|-eR for all C subset W, |C|>=d|W|.

Every nonempty B has on a further subsequence a relative tight witness of any prescribed positive error e consisting of a fixed relative fraction of B: choose a near-minimizing C of fixed relative density with palette ratio <=g(B)+e/3 along a further subsequence; shrink via the transfer lemma to W. All constant relative fractions of W are constant relative fractions of B and hence have eventual palette ratio >=g(B)-e/3. No positive ambient density is required. The singleton of any noninjective row is already tight with error zero.

For a finite family of tight witnesses W_i with palettes P_i and errors e_i, write U=union P_i. The transfer lemma implies that for every Y of size O(R) and ordinary mass bounded below, there are Omega(R^2) pairs p,q in Y agreeing on all but e_i R columns of P_i, for each fixed i. Indeed the witness fraction in the lemma is fixed, so its palette size is >=|P_i|-e_i R. This works uniformly over Y on the fixed subsequence. It gives the following pointwise strengthening, without a limiting spectral argument.

If |Y|<=CR and w_n(Y)>=d>0, discard labels of weight <d/(2CR); the remainder has mass >=d/2. There are Omega(R^2) pairs in it with Hamming distance on P_i at most e_i R. Their weighted pair mass is bounded below (each surviving weight is >=d/(2CR)). Thus one center in the remainder has a Hamming ball of radius e_i R of mass bounded below. Restrict to that ball, and iterate for all finitely many i, using the new positive mass at each step. The result J subset Y has fixed positive ordinary weight, and *every pair* in J disagrees on at most 2 sum_i e_i R columns of U, by the Hamming triangle inequality. Moreover |J|=Omega(R), by the transfer lemma applied to J. All constants may depend on the fixed family and initial mass but not n. The lemma also gives bounded-cardinality Hamming covers up to arbitrary fixed discarded mass, by removing such balls greedily.

For a starting Y of size <=R and positive mass, use a palette of a fixed positive fraction of all noninjective rows, supplied by transfer. Two distinct members of J agree on at most R columns of S. Consequently every finite relative-tight family satisfies
    |U| <= (1+2 sum_i e_i)R
eventually. This bound is independent of the number of witnesses (which is fixed before n tends to infinity).

## 3. Maximal relative-tight union and rare light capture

On the fixed subsequence let v_* be the decreasing-error limit of the supremum of subsequential limiting ratios |U|/R over finite relative-tight families with sum of errors at most e (all further subsequences permitted). Thus v_*<=1. It is at least the previous positive-ambient-density maximal-union ratio v and hence at least the inherited gamma with gamma*D>=4. For fixed eta>0 choose e<=eta so that the supremum at e is <=v_*+eta; then choose a family of total error <=e/2 with |U|/R tending to a value >=v_*-eta on a further subsequence. Any subsequently appended relative-tight witness of error <=e/2 on any further subsequence can increase the limiting union ratio by at most 2eta. This is simply the defining supremum applied to the augmented family.

There are two consequences.

(i) Uniformly over noninjective rows a, limsup max_a |P(a) minus U|/R <=2eta. Otherwise append the singleton witnessing a violating subsequence. In particular canonical charge labels H_a, which are a subset of P(a) by their definition, have mean outside-U charge at most (2eta+o(1))R, except the at most one injective row (its O(n) contribution is negligible in the nR normalization).

(ii) **Uniform rare light capture.** For any fixed c>0 and any target population B with |B|>=cR, the limsup mean fraction of cells ax, a in B, having multiplicity c_a(ax)<=R and ax outside U is <=sqrt(2eta*D). This holds on all further subsequences, and requires neither a positive initial heavy threshold nor an existing equalizer containment for BS. To prove it, suppose that a larger bound is exceeded. Choose d'>sqrt(2eta*D) and a positive relative fraction of B whose outside-U light mass is >=d'n. Remove the possible injective row. Extract a relative-tight witness C of error <=e/2 and fixed relative fraction on a further subsequence. Write W=CS minus U. The maximality property gives limsup |W|/R<=2eta. Let f_a(z)=min(c_a(z),R) for z in W. Each sum_z f_a(z)>=d'n. For distinct a,b, sum_z f_a(z)f_b(z)<=R sum_z min(c_a(z),c_b(z))<=R^2, and the same-row bound is Rn. Cauchy gives
    (d'n)^2 <= |W| (R^2+Rn/|C|).
Since |C|>=c'R, the normalized diagonal term vanishes. Hence d'^2<=2eta*D, a contradiction.

For ordinary cells the exceptional heavy mass is o(n^2) by the inherited ordinary estimate. Applying (ii) to all rows gives w_n(S minus U)<=sqrt(2eta*D)+o(1) in the limsup sense. This also supplies ordinary small palettes without restricting to the positive-heavy regime.

## 4. A support floor for superheavy owners

For each label p define L_p=n^(-1) sum_{z:c_p(z)>R} c_p(z). Let mu be any subsequential weak limit of the probability law of L_p under ordinary product weights w_n(p); fix that subsequence *before* defining v_* above. Then
    mu([0, H(v_*)))=0,    H(s)=1-(1-s)*sqrt(sD).
When H<=0 the assertion is vacuous. In particular it is nonvacuous for D<8 in the known regime v_*D>=4: H increases for s>1/3 and H(4/D)=8/D-1>0.

Proof. Suppose mu has positive mass below H(v_*). Choose a continuity point u<H(v_*) with positive mass on [0,u]; then Y={p:L_p<=u} has a fixed positive ordinary mass on every further subsequence. Use a maximal relative-tight union U at small fixed eta. By (ii), Y intersect U has positive weight. Partition this intersection among the finitely many witness palettes P_i. One part has positive mass and the pointwise agreement construction gives J contained in that part, |J|=Omega(R), all its rows satisfying L_p<=u, and any distinct p,q in J agreeing on at least (v_*-3eta)R columns of U. Moreover JS is contained in P_i S and hence in an equalizer of size <=R. (In fact this last fact can be dispensed with by applying the cap only to outputs in U.)

Set g=v_*-3eta and remove columns U from all J rows; denote the remaining counts by m_p(z). Distinct rows have residual overlap <=(1-g)R because their common-coordinate agreements on the removed columns contribute separately to the full histogram intersection (min is superadditive on sums). For fixed delta>1-g, each output z has residual count >delta*R in at most one row of J. Among original light fibres, the mass of all such exceptional residual counts for z in U is therefore <=R|U|=O(R^2)=o(|J|n). Each removed-column mass per row is O(R), also o(n). By (ii) the mean fraction of original light cells outside U is at most sqrt(2eta*D) in the limsup. Thus mean capped mass of min(m_p(z),delta R) on U is at least
    (1-u-sqrt(2eta*D)-o(1))*n
in the liminf sense. Applying Cauchy to the mean histogram, using residual overlap and diagonal bound delta Rn, yields
    (1-u-sqrt(2eta*D))_+^2 <= (v_*+eta)*delta*(1-g)*D.
First take the large-n limit on the fixed witness subsequence, then delta down to 1-g, then eta down to zero. This proves 1-u<=(1-v_*)sqrt(v_*D), contradicting u<H(v_*). The weak-limit quantifier avoids changing the limiting law when selecting the maximal family.

For any 0<u<H(v_*) the set T_u={p:L_p>=u} captures 1-o(1) of all ordinary cells, with no exception threshold of the form mu([0,u])<=u^2. The same canonical-charge uniqueness argument as A19 implies ell=lim sum_p L_p/R >= u*limsup |T_u|/R, when ell exists. There are at most |U| owners with a superheavy label in U, since a given output colour cannot be superheavy in two rows. All other owners in T_u have their whole heavy mass outside U; by (i) and transposition that total mass is <=(2eta+o(1))nR. Thus limsup |T_u|/R <=v_*+eta+2eta/u on the selected witness subsequence. Diagonal choices give ordinary capturing palettes of ratio <=v_*, supported on labels with a strict positive uniform heavy fraction below H(v_*). In particular if alpha is the infimum of achievable asymptotic ordinary capture ratios (on further subsequences of the fixed law), ell>=alpha*H(v_*).

## Scope and next step

Compare [A59 symmetric reverse transfer](symmetric-reverse-agent59.md), [A50 iterated reverse transfer](iterated-reverse-agent50.md), and [A19 light-fibre propagation](light-fibre-propagation-agent19.md). The new transfer is not merely replacing a linear exceptional mass by a square, or iterating an existing threshold: the weighted trace includes all witness fibres and works for any nonempty witness population, permitting the generalized maximal union and pointwise rare capture above. The support-floor result is for the ordinary-weighted limit law, not for every rare label individually; v_* may be larger than the previous v and is defined on a fixed subsequence. These distinctions matter in any subsequent numeric separation.

Next: exploit the simultaneous rare light capture, uniform row palette bound and support-floor charge incidence in the joint row-law constraints; no strict improvement over the best existing numerical certificate is asserted by this manuscript alone. [Lean scalar/finite core](../sims/MedialNormalizedTrace10.lean), run locally on Lean 4.36.0-rc2: ordered collision count, common-denominator normalized trace estimate, medial transport and Hamming triangle; four named declarations PASS (standard axioms only, transport axiom-free). The PSD/Cauchy concentration, asymptotic limits and inherited fibre-mass estimates are proved or identified in prose, not kernel-certified here.
