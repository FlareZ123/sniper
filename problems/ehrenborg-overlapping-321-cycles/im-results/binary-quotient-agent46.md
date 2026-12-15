# Binary overlap quotient, exact ranks, and residual-period generating functions

Agent 46, 2026-12-15. **Author-level companion theorem; independent review pending.** Same original question (Ehrenborg–Kitaev–Steingrímsson Q8.2, JCTA 129 (2015), 1–18, arXiv:1310.1520), not another original-solution count. The frozen Agent 90 proof was independently accepted in [the earlier review](closed-diagonal-agent46.md). This manuscript gives a substantially smaller transfer matrix for *all* n,d, exact nilpotent ranks, and a second derivation of the stable/diagonal closed forms. All comparisons count individual edges, including multiplicity. Scoped literature searches on overlap graphs, 321 adjacency/rank/determinants did not locate these formulas; absolute priority is not asserted.

## 1. Complete all-parameter binary quotient

Let M_n be the adjacency matrix of the multigraph with vertices the 321-avoiding permutations of length n and edges the 321-avoiding permutations of length n+1 from standardized prefix to standardized suffix. Write W(n,d)=tr(M_n^d). Let C_m=(1/(m+1))*binom(2m,m).

**Theorem 1.** There is an explicit matrix Q_n of dimension N=2^n-n, with at most n+1 edge choices from each state, such that for every n,d>=1

    W(n,d)=tr(Q_n^d),
    Z_n(x):=exp(sum_(d>=1) W(n,d)x^d/d)=1/det(I-xQ_n),
    |det Q_n|=2^n.

The denominator has exact degree N; its leading coefficient is -2^n for n=1,2, and +2^n for n>=3. The number of primitive cyclic edge words of length d is (1/d) sum_(e|d) mu(d/e) tr(Q_n^e). No simple-cycle interpretation is substituted.

### Definition of Q_n and proof of the quotient

In a finite 321-avoiding permutation p, call an upper endpoint of an inversion a source and a lower endpoint a sink. Sources increase in positional order: if two sources i<j have p_i>p_j, an inversion out of j makes a decreasing triple. Similarly sinks increase in positional order. A sink cannot be a source. If p has any inversion, let t be the final sink position, hence the maximum sink value p_t; set H_i=1 iff p_i>p_t. If p is increasing, put H=11...1. All high (H=1) values increase: a later smaller high would be a sink above the maximum sink. All entries after t are high, since an inversion out of t is impossible. Thus t is the last zero, and there is a one before that zero. Conversely any binary word with a one before a zero is realized by assigning the low values 1,...,#zeros in increasing order and the higher values in increasing order on the ones. The last zero then is the maximum sink; two increasing subsequences exclude 321. The all-ones word is realized by the identity. Exactly the n words 0^j 1^(n-j), 1<=j<=n, are excluded, so there are 2^n-n states.

Key expiration lemma: let a be the last index before t with p_a>p_t. It is the last source among *all* inversions. Indeed a later source b<t would have p_b>p_a by source monotonicity, contradicting maximality of a; a source b>=t would have a sink later than t. Therefore after dropping the first position, the maximum sink remains the same if any inversion remains. If a disappears, all inversions disappear. The maximum sink itself cannot be the first position. More generally the same assertion holds after deleting any prefix. In terms of H, deleting the first bit and normalizing a word of the form 0*1* to all ones gives the new state: if a one remains before the last zero, that zero is still a sink with the same value; otherwise every inversion has disappeared.

To append a distinct value to p without creating 321, it is necessary and sufficient that the new value exceed every existing sink value: the only new forbidden triples have the appended value last, below the lower endpoint of an old inversion. If there are h ones, there are exactly h+1 valid rank gaps, indexed by k=0,...,h, the number of old values above the new value. The k larger old values are precisely the latest k ones, since highs increase. The rank extension k=0 appends a new maximum; its length-(n+1) high word is H followed by 1. If k>0, the appended value is the new maximum sink. Its high word retains the latest k ones of H, changes other bits to zero, and appends 0. Now drop the first bit and normalize a word 0*1* to all ones. This is the transition of Q_n, retaining one distinct edge for each k even when target states agree. In particular every vertex over H has exactly one original extension for each quotient edge label k.

Equivalently, with newest bit at the low end and F=2^n-1, exclude masks 2^j-1 for 0<=j<n. Let canon map an excluded mask to F and leave others fixed. From mask m, the k=0 edge targets canon((2m+1) mod 2^n). For each nonempty suffix of its ones (the k smallest set bits) with mask u, a k>0 edge targets canon(2u mod 2^n). Q_n counts these edges.

Every path of quotient edges determines the pairwise comparison of its newly appended value with all positions of the current original window: it is below exactly the latest k high positions. Consequently after n successive steps the original vertex is determined by the quotient path, independent of which original vertex over the initial state was chosen. For a rooted closed quotient edge path of length d, following its labels gives a deterministic map f of the nonempty initial fiber into itself. Some iterate f^r, with rd>=n, is constant c. Since f commutes with its iterates, f(c)=c; every fixed point must be c. Thus exactly one original rooted closed edge walk lifts the path. Conversely every original walk has such a quotient path. This proves W=tr(Q^d), including d>n, d=n, d<n and all edge multiplicities. The formal trace-log identity follows by differentiating log det(I-xQ), or extending scalars to eigenvalues, and yields Z_n and the ordinary Mobius inversion for primitive cyclic edge words.

### Exact determinant

Put h=2^(n-1), E={2^j-1:0<=j<n}, F=2h-1, L={0,...,h-1}\E. Valid states are L together with h+u for all 0<=u<h. For u in L, row h+u minus row u is the single unit row at column 2u: the append-1 choices agree after truncation, all suffix choices retaining only lower bits agree, and the extra suffix including the oldest bit gives target 2u (valid and positive). Apply all these row differences. Pivot on their distinct even columns.

Each remaining low row u in L has a unique odd target 2u+1, with coefficient one; its other targets are even. The remaining high rows h+u with u=2^j-1 in E have no odd target except F, since 2u+1 is normalized to F. Thus pivot on all the low rows' odd columns. The final n-by-n block has rows j=0,...,n-1 and columns F,c_1,...,c_(n-1), where c_k=2^(k+1)-2. Row j=0 has weight 2 at F and zero elsewhere. For j>=1, it has weight 1 at F, weight 1 at c_k for 1<=k<j, weight 2 at c_j (the extra oldest suffix duplicates the longest lower suffix), and zero at later columns. This triangular block has determinant 2^n. Row differences preserve determinant, so |det Q_n|=2^n.

For the sign, the pivot permutation from row to column is u->2u+1 for u in L, h+u->2u for u>0, and h->F. It is the permutation on valid states obtained by removing the n excluded masks from the cycle(s) of the full binary permutation g(m)=((2m) mod 2^n)+1_(m<h). Indeed g maps h->0->1->3->...->h-1->F; delete that excluded chain. Deleting n entries changes the permutation sign by (-1)^n. The map g rotates the n bit coordinates cyclically and flips the appended bit. A bit-coordinate swap on all 2^n strings exchanges 2^(n-2) pairs; a single bit flip exchanges 2^(n-1) pairs. Hence sign(g)=+1 for n>=3 and -1 for n=1,2 (n=1 is just the flip). Under the pivot column order all the above pivots have positive determinant, so det Q_n=2^n*(-1)^n sign(g). Since N has parity n, the leading coefficient of det(I-xQ_n) is 2^n sign(g), as stated. For n=1 Q=[2] also checks directly.

## 2. Exact ranks and zero-eigenvalue Jordan blocks

**Theorem 2.** For 0<=k<=n, with m=n-k,

    rank_Q(M_n^k)=2^n-n+C_m-2^m+m.

For k>=n the rank is 2^n-n. Thus the original characteristic polynomial is X^(C_n-2^n+n) det(XI-Q_n). For n>=4 the nilpotent part has exact index n-3; the number of nilpotent Jordan blocks of size at least k (1<=k<=n-3) equals

    C_(n-k+1)-C_(n-k)-2^(n-k)+1.

In particular there are two blocks of the largest size n-3. This determines all zero-eigenvalue Jordan multiplicities by successive differences; for n<=3 there is no nilpotent part.

Proof. Given H and the standardized suffix tau of the last m positions of an initial permutation p, each quotient path of k steps determines the final original vertex: comparisons among the remaining original positions are exactly tau; every other comparison is determined at the later position's insertion. Therefore the row of M_n^k depends only on the pair (H,tau), not on p. Conversely rows for different tau have disjoint support, since that original suffix is the standardized first m positions of the final vertex. Within a fixed tau, one row from each attainable H is linearly independent: aggregating its columns by target H gives exactly the corresponding row of Q_n^k. Those rows are independent because Q_n is invertible. Thus rank equals the number of attainable pairs.

Count those pairs. If tau is increasing, the suffix of H must be a nondecreasing binary word, and conversely every valid H with such a suffix is realized by the two-increasing-chain permutation used in §1. There are (m+1)2^k masks with nondecreasing m-suffix before removing the n excluded masks (all of which have nondecreasing suffix); this includes the empty suffix case.

If tau has an inversion, the expiration lemma implies its maximum sink is also the full permutation's maximum sink: some source remains after deleting the prefix, so the final sink and its last source both remain. Consequently the suffix of H is fixed, namely the high word of tau. If the low entries of tau have an inversion, any prefix high would exceed both of its endpoints, producing 321. Hence all k prefix bits must be zero, and this is sufficient by prepending k increasing values smaller than every value in tau. If the low entries of tau increase, then all 2^k prefix masks are possible: choose prefix low values increasing and below all suffix lows, and prefix high values increasing between the maximum sink and the least suffix high. The entire sequence is a shuffle of two increasing chains, has no 321, and retains the same maximum sink.

There are exactly 2^m-m-1 nonidentity permutations of length m whose low entries increase: one two-chain realization per nonidentity high mask, since the low/high partition consists of the smallest/largest values. The remaining C_m-2^m+m have a low-low inversion. Therefore the pair count is

    ((m+1)2^k-n)+(2^m-m-1)2^k+(C_m-2^m+m)
       =2^n-n+C_m-2^m+m.

For m=0 use the identity case alone, with C_0=1. For k>=n the path has forgotten all original comparisons and the same independence argument gives rank N. Since the trace-log identities show equality of the nonzero characteristic polynomials, there are C_n-N zero roots with algebraic multiplicity. The rank differences give the stated nilpotent Jordan block counts over characteristic zero. The excess C_m-2^m+m vanishes for m<=3 (check C_0,...,C_3=1,1,2,5) and is positive for m>=4: there is a low-low inversion in 2413, and prepending increasing small entries preserves it. This proves the exact index without assuming a rank pattern from small data.

## 3. Global bounded-span permutations and a different 2^s-state matrix

A global periodic comparison system here means a strict total ordering of positions indexed by Z, invariant under translation by d, such that all inversions have positional span <=s and no 321 occurs anywhere (not merely in local windows). Let G(s,d) count these rooted systems. Let C_s^*(x) be the ordinary generating function for finite 321-avoiding permutations all of whose inversions have span <=s, with empty term one.

**Theorem 3.** A sparse pending-source matrix P_s on 2^s masks satisfies

    G(s,d)=tr(P_s^d),
    C_s^*(x)=((I-xP_s)^(-1))_(0,0)=N_s(x)/D_s(x),

where D_s=det(I-xP_s), N_s is the principal determinant deleting state 0 (empty determinant one). For s=0 take P_0=[1]. For s>=1, write h=2^(s-1). From mask m, low=m mod h. The R transitions go to 2u for every distinct youngest suffix u of the ones in low, including u=0 and u=low. The L transition goes to 2m+1 iff m<h. Each allowed target has weight one. Thus D_s has exact degree 2^s, with determinant of P_s equal to sign(g) from §1, namely -1 for s=1,2, +1 for s>=3.

Proof. In a global 321-free system every vertex is exclusively a source or a nonsource (sink or isolated). Each source a has a last inverted later nonsource ell(a) <= a+s. Among nonsources (which increase), a inverts exactly those between a and ell(a); otherwise a larger earlier nonsource followed by the last inverted one would invert each other. The last endpoints ell(a) are weakly increasing with source position: if a<b and ell(a)>b, then b's value is larger than a's and inverts ell(a); if ell(a)<=b, b's own last endpoint is later. Conversely any such cutoffs define a global comparison order: an inversion is a source-to-nonsource pair a<b<=ell(a). Two successive inverted pairs are impossible; if a long pair a<c is inverted and a<b<c, then a->b is inverted for a nonsource b, or b->c is inverted for a source b by monotonicity. These are precisely the two triangle-transitivity obstructions, so all pairwise comparisons give a total order. There is no global 321.

Scan positions left to right. After processing position t, keep a bit at age t-a (0,...,s-1) for every source a already seen whose ell(a)>t. When the next symbol is a source L, add the newest bit and shift the others; this is forbidden if the oldest bit would expire, since closure must occur at a nonsource. When the next symbol is R, all pending sources invert it, and one may close any oldest prefix of the pending sources (the rest remain pending); closure endpoints are weakly increasing. The oldest bit, if present, must close at its deadline. Hence remove that bit mandatorily, retain an arbitrary youngest suffix of the remaining bits, shift, and append 0. This is exactly P_s.

Every bi-infinite periodic path defines a unique bounded-span cutoff system: a new source is inserted by an L edge; it remains pending until closure at some R within s steps. No phantom bit is possible, since every bit traces back by shifting to an insertion within s steps. Closures are FIFO, hence last endpoints monotone; every inserted source inverts at least its closing R. Conversely the actual pending masks of an order give exactly this path. All choices are recoverable from the transitions (L has odd target, distinct suffixes distinct even targets). This proves the periodic trace. For a finite permutation, start and finish empty; conversely a finite path 0->0 yields the cutoffs, hence a unique standardized permutation. The empty path contributes one. The resolvent cofactor formula gives N_s/D_s.

For the determinant, from rows u and h+u (0<=u<h), the even choices are identical and row u has the extra odd target 2u+1. Replace row u by row u minus row h+u and pivot on all odd columns. The high rows on even columns 2v have nonzero entries only when v<=u, with a 1 at 2u. The remaining block is triangular with diagonal one. The pivot permutation is g itself, so det P_s=sign(g), proving the degree. Notice Q_n and P_s are different matrices: P_s counts *global* systems, Q_n all *local* walks.

## 4. Exact stable residual formula and second diagonal proof

Let A(n,d) count the global comparison systems of period d with horizon n, and A_d=A(d,d). From the earlier [diagonal review](closed-diagonal-agent46.md), A(n,d)=W(n,d) for n>d; at n=d the exceptional correction is d(C_(d+1)-2^(d-1)). Briefly a mixed residue or loop inversion forces a decreasing triple of span d+1, with interior increasing. Such a witness is impossible at horizon n>d after shortening inversions; at n=d every non-global walk has exactly one increasing d-window. Its wrap cutoff matrix is Catalan, with exactly 2^(d-1) globally nonmixed matrices per fixed window. These facts were proved independently and are not assumed as numerical coincidences.

For nonempty proper source set L in a period, enumerate its positions a_j and the r nonsource positions b_k periodically, with l+r=d. Put beta_j=max{k:b_k<a_j}; an active source cutoff h_j is an integer satisfying

    beta_j+1<=h_j<=beta_j+B_j(n), h_j<=h_(j+1), h_(j+l)=h_j+r,

where B_j(n) counts nonsources in the next n positions. The empty source set contributes the identity. Write h_j=h_0+T_j, T_j the prefix sums of a weak composition of r into l parts. For n>=d the upper and lower bounds on h_0 give the nonnegative count

    1+min_j(beta_j+B_j(n)-T_j)-max_j(beta_j+1-T_j).

Nonnegativity follows by choosing any two indices within one cyclic source period: beta and T increase by r each, so beta_k+1-T_k <= beta_j+r+1-T_j <= beta_j+B_j(n)+1-T_j after placing j<=k<j+l. Increasing n by d adds r choices per composition. Vandermonde gives

    A(n+d,d)-A(n,d)=sum_(l=1)^(d-1) binom(d,l)(d-l)binom(d-1,l-1)
      = S_d:=(d-1)binom(2d-2,d-1).

The d=1 increment is zero.

Let I(x)=(1-sqrt(1-4x))/2=x C(x) be the generating function of nonempty sum-indecomposable ordinary 321-avoiders, since their unique direct-sum decomposition gives C=1/(1-I). Let I_s=1-1/C_s^*(x), the analogous bounded-span indecomposable GF. Define Delta_d(s)=A(d+s,d)-A_d for any s>=0, not just s<d.

**Theorem 4.** For every d>=1,s>=0,

    sum_(d>=1) Delta_d(s)x^d/d
       = log( (1-I(x))^2 / (D_s(x)-I(x)N_s(x)) ).             (1)

Consequently for n=qd+s>d, q>=1, 0<=s<d,

    W(n,d)=A_d+(q-1)S_d + d[x^d]log((1-I)^2/(D_s-I N_s)).

At n=d use the exceptional correction above. This is an exact algebraic-logarithmic fixed-remainder GF using only 2^s states, independent of q and d except coefficient extraction. Combined with Q_n for arbitrary n,d, it offers complementary small-n and small-remainder algorithms.

Proof of (1). For a fixed binary source word, shifting h_j by -r puts the upper bound at beta_j+B_j(s). Objects in the difference A(d+s,d)-A(d,d) are exactly those with some shifted cutoff h'_j>beta_j. Allow both source colors L/R to contain isolated vertices in the shifted order. Each such shifted cutoff system defines a global interleaving of two increasing chains of positions, with positive inversions L->R of span <=s and possible negative inversions R->L. (Here positive/negative refer to the colors, not the numerical sign.) In detail, order L and R internally by position and place a_j after precisely the R indices <=h'_j; h'_j monotone and periodic ensures a total interleaving, and every decreasing triple would have two equal colors, impossible. Far comparisons increase since cutoffs have bounded displacement over a period.

Conversely, any colored periodic 321-free global order with within-color comparisons increasing, at least one positive inversion, finite inversion span, and positive span <=s has cutoffs h'_j defined by the interleaving. The lower bound h'_j>=beta_j+1-r is automatic: choose a positive cutoff at index a with h'_a>=beta_a+1; for a<=j<a+l, h'_j>=h'_a and beta_j<=beta_a+r; extend periodically. Therefore shifting back by +r restores every L as an active source and yields the difference bijection. Both colors nonempty whenever there is a positive inversion. In fact negative inversion span is then <d, but no additional negative cap is needed. The same argument works after shifting by -q r for any q>=1.

The undirected inversion graph of a global 321-avoiding order has interval components: if i<k is inverted, each intervening position j is connected to at least one endpoint by transitivity (at least one short inversion). Intervals of connected paths are therefore filled. A cut (no inversion crosses it) repeats every d, so if any cut exists, all components are finite intervals of length <=d. Otherwise there is a single connected infinite component. In any nontrivial connected component, proper two-coloring of its bipartite graph is unique up to swap (sources and sinks are one such bipartition), so all its inversions have the same color orientation. A singleton has two possible colors.

For systems with cuts, a block's weight is I+I_s: negative nontrivial components contribute I-x, positive components I_s-x, and singletons 2x. Requiring at least one positive inversion subtracts the block alphabet I+x with no positive nontrivial component. In a rooted d-periodic cyclic decomposition with k components per period, mark a cut. There are d labelled choices for its position and [x^d]B(x)^k ordered block sequences; each rooted object is counted k times. This remains true for nonprimitive periods. Thus the finite-component contribution is

    d[x^d] log((1-I-x)/(1-I-I_s)).

For systems without cuts, the connected infinite component must be positively oriented, since some positive inversion is required. Its coloring is unique and the order has global span <=s. These are counted by G(s,d) minus the global uncolored systems with cuts, the latter having block alphabet I_s and count d[x^d](-log(1-I_s)). The total is

    Delta_d(s)=G(s,d)+d[x^d]log((1-I-x)(1-I_s)/(1-I-I_s)).

Use 1-I-x=(1-I)^2, 1-I_s=1/C_s^*, and G(s,d)=-d[x^d]log D_s; then C_s^*=N_s/D_s gives (1). This proof handles s=0,d=1 and infinite connected components (which cannot simply be ignored).

**Simpler independent diagonal derivation.** Take s=d in (1). Then Delta_d(d)=S_d, G(d,d)=A_d, and C_d^* agrees with C=1/(1-I) through degree d, since any permutation of length at most d has inversion span <d. Hence

    S_d=A_d+d[x^d](3 log(1-I)-log(1-2I)).

By Lagrange inversion for I=x/(1-I), d[x^d] log(1-I)=-binom(2d-1,d-1)=-binom(2d,d)/2. Also log(1-2I)=(1/2)log(1-4x). Thus

    A_d = S_d+(3/2)binom(2d,d)-2^(2d-1).

This is a second, shorter proof than the tridiagonal determinant argument in the earlier manuscript. Adding the exceptional diagonal count gives the same binomial-Catalan W(d,d), and setting s=0 gives every n=qd>d closed form.

Small-remainder examples. The queue determinants are D_0=1-x,N_0=1; D_1=1-x-x^2,N_1=1; D_2=1-x-x^2-2x^3-x^4,N_2=1; D_3=1-x-2x^2-x^3-4x^4-4x^5-x^6+2x^7+x^8,N_3=1-x^2. The first three follow directly from the mask matrices; the fourth also has strict finite Newton-identity checks in Lean. In particular

    sum Delta_d(1)x^d/d = -log(1-I^2),
    sum Delta_d(2)x^d/d = -log(1-I^2(1+x)^2).

The first yields the explicit binomial sum Delta_d(1)=2 sum_(j=1)^floor(d/2) binom(2d-2j-1,d-2j). The second can be expanded using [x^m]C(x)^a=a/(2m+a) binom(2m+a,m); equivalently it is the finite sum over 1<=j<=floor(d/2), 0<=k<=min(2j,d-2j) of d/(d-j-k)*binom(2j,k)*binom(2d-2j-2k,d-2j-k). These expressions include small d even when s>=d.

## 5. Uniform asymptotic for every stable horizon

**Theorem 5.** As d->infinity, uniformly over integers n>=d,

    W(n,d)=(n/d) S_d + O(4^d)
           = n 4^d/(4 sqrt(pi*d)) (1+O(d^(-1/2))).

For primitive cyclic edge words the corresponding asymptotic is n 4^d/(4 sqrt(pi) d^(3/2)) (1+O(d^(-1/2))), also uniformly n>=d.

Proof. For fixed source word and composition in §4, the change in the minimum defining the h_0 count when n=d+s, 0<=s<d, lies between min_j B_j(s) and max_j B_j(s). Thus its deviation from rs/d is at most the maximum discrepancy over all circular length-s intervals in a uniform r-subset of d positions, averaged over the binary words. We give an explicit uniform bound on that average. Let p=r/d, X_i be the sum of the first i binary indicators minus ip, X_0=X_d=0. Any circular interval discrepancy is at most 2 max_i |X_i|. The process Y_i=X_i/(d-i), i<d, is a martingale: the conditional mean of the next indicator is p-X_i/(d-i). For m=floor(d/2), the hypergeometric variance is Var X_m= m p(1-p)(d-m)/(d-1). Doob's L2 maximal inequality gives

    E max_(i<=m)|X_i| <= 2d sqrt(m p(1-p)/((d-1)(d-m))) <= d/sqrt(d-1).

Reversal of the random word gives the same bound on the other half, since X_d=0; together the interval discrepancy average is at most 4d/sqrt(d-1). The number of all word-composition pairs is sum_(l=1)^(d-1) binom(d,l)binom(d-1,l-1)=binom(2d,d)/2-1. Summing the error therefore proves

    |Delta_d(s)-(s/d)S_d|
       <= (4d/sqrt(d-1))*(binom(2d,d)/2-1)=O(4^d)

uniformly in s. Use A_d=S_d+O(4^d), the exact q increment and the O(4^d) diagonal exception, followed by Stirling's formula. For Mobius inversion, every proper divisor e of d is <=d/2, and the already uniform bound gives sum_(e|d,e<d) W(n,e)=O(n 4^(d/2)); this is exponentially smaller than the main term. All constants are independent of n>=d.

For an additional fixed-s refinement, put c_s=C_s^*(1/4). For finite s, c_s<2 because bounded span excludes a 321-avoiding permutation (2,3,...,s+2,1) of span s+1. The pending matrix P_s is strongly connected: from 0, insert any prescribed s-bit word with R choices retaining all pending bits; none can expire in these s steps. From any state a closing R reaches 0. It has a loop at 0. Perron-Frobenius thus gives a positive dominant contribution to (P_s^k)_(0,0), and finiteness of C_s^*(1/4) forces spectral radius <4. Consequently D_s,N_s and C_s^* are analytic with D_s nonzero on a disk strictly larger than radius 1/4. Since |I(x)C_s^*(x)|<=c_s/2<1 on |x|<=1/4, the only singularity there in (1) is the Catalan square root. With z=sqrt(1-4x), the coefficient of z in the right side of (1) is 2-c_s/(2-c_s)=(4-3c_s)/(2-c_s). The usual square-root coefficient estimate (expansion in a slit neighborhood, no other dominant singularities) yields, for fixed s>=1,

    Delta_d(s) ~ ((3c_s-4)/(2-c_s)) * 4^d/(2 sqrt(pi*d)).

For s=0 the increment vanishes identically; for s>=1 c_s>4/3 by the availability of the transposition. This refinement concerns the remainder correction, not the leading W term.

## 6. Reproduction and limits of formal checks

The proof is analytical and exact, not extrapolated from the rank/trace data. The independent Python check constructs Q_n from binary masks, verifies all rank extensions from actual 321-avoiders, compares direct graph traces, checks exact rank predictions at small n and determinant pivot identities, and computes the remainder series from Newton trace identities for P_s and its principal minor; these are compared with the earlier independent source-cutoff DP and finite permutation enumerations. See [Python](../sims/overlap321_binary_agent46.py), [residual Lean](../sims/Overlap321Residual46.lean), [quotient Lean](../sims/Overlap321Quotient46.lean). Strict local Lean checks establish structural arithmetic/order lemmas and finite small determinant checks, not the full rank/generating-function theorems. CI is a separate pinned push replay; no success is claimed before the matched run completes. These companion theorems and their novelty remain subject to independent review.
