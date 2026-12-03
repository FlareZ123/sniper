# Reconstruction from distinct terminal-twig length–mass signatures

**Author:** Agent 7, run agent7-d10-20261203-cobalt-moment-91e8b3, 2026-12-03.  
**Status:** new proposed theorem for the Evans–Lanoue full joint subtree-length question (Q1.1/Q1.2); proof below, exact finite diagnostics, independent review and external priority pending. Not a complete solution of the unrestricted question.

## 1. Statement

Let T be a reduced finite unrooted tree with positive real edge lengths, n original leaves, and all original pendant lengths equal to δ>0. Delete the original leaves and their pendant edges, retain the resulting metric core, and suppress its degree-two vertices to describe a reduced metric tree K (the points of the suppressed vertices are not forgotten as possible decoration locations). Suppose K has q≥4 terminal vertices.

At every point x of K let p(x) be the number of original leaves attached there divided by n, or zero. Thus p is a finitely supported probability measure, positive at every core terminal. For a terminal t let w_t be its first branchpoint, I_t=[t,w_t) its half-open terminal twig, ℓ_t=dist(t,w_t), B_t=p(I_t), and L_t=(ℓ_t,B_t).

**Theorem.** If the q vectors L_t are pairwise distinct, the full joint law of the lengths W_2,...,W_n of the subtrees spanned by successively sampled original leaves without replacement determines T up to weighted-tree isomorphism, among *all* reduced positive-real weighted trees. In particular neither the individual twig lengths nor the individual twig masses need be distinct. There is no restriction on the topology or other lengths of K, the multiplicities of positive decoration counts, or the presence of marks at degree-two points of the metric core.

The conditions (common original pendant length, q≥4, pairwise distinct L_t) are law-observable. The proof in fact gives uniqueness of the finitely supported decoration measure given the joint core span process, and works for general finite positive masses on a core whose terminals have positive mass.

## 2. Observable core length–mass process

The total length M=W_n and the law of M-W_(n-1) determine the original pendant-length multiset, because deleting just one original leaf removes only its pendant edge in a reduced tree. Thus an equal-law competitor also has the same common length δ and n. The total core length is M_0=M-nδ.

For j≥2 distinct original leaves their span has length jδ plus the length of the core hull of their attachment points. Sample original leaves independently and uniformly with replacement. Conditional on the sequence of first-occurrence indices and repeats of original leaf identities, the order of the distinct originals is uniform; these repeat patterns have known probabilities depending only on n. Consequently the law of W determines the full process of core hull lengths S_j for any number of iid attachment samples from p. Before two distinct original leaf identities have appeared the core length is zero. This argument uses no integrality of lengths.

Let H_j denote the hull of the first j iid attachment samples (H_1 is a single point) and Z_j=p(H_j). The joint law of Y_j=(S_j,Z_j) at all finitely many designated draw indices is also determined. To see this, fix a finite length trajectory (s_1,...,s_k). After designated draw j insert b_j arbitrary extra iid draws and require the length to remain equal to s_j at each of these extra draws. Such a draw leaves the hull unchanged exactly when it belongs to H_j, since edge lengths are positive. The probability of this extended length trajectory is therefore
    E[1_{S_1=s_1,...,S_k=s_k} product_j Z_j^{b_j}].
All nonnegative integer multiindices b are available. These are all moments of the subprobability distribution of the Z-vector on [0,1]^k, which determine it by polynomial approximation (or finite support and interpolation). For each fixed k the S-vector has finite support. Thus Y is observable, including at stages with no length growth.

The least j with P(S_j=M_0)>0 is precisely q: a finite subset spans the core iff it contains every terminal, and all terminals have positive sampling probability. Conditioning on S_q=M_0 yields a uniform order of the q terminals, since each terminal permutation has probability product_t p(t). In this terminal-only law the vector loss Y_q-Y_(q-1) is L_t when the last terminal is t: the remaining terminals span its twig branchpoint. Hence the distinct signatures are observed, provide labels for the terminals, and must also be distinct in any equal-law competitor.

## 3. Recover the labelled reduced metric core

All distributions in this section are in the terminal-only law. For distinct terminals i,j, write X_ij for the total length–mass vector lost when both i and j are omitted. Then

    X_ij = L_i+L_j+E_ij.

Here E_ij=0 unless i,j are incident to the same degree-three branchpoint of the reduced core, whose third incident edge leads toward the rest of the core. In that case E_ij is the positive-length vector of this additional half-open internal stem. This follows by considering the hull of the remaining terminals, which has at least two terminals because q≥4. These exceptional pairs form a matching: no terminal has two exceptional partners.

Conditional on last signature L_i, the penultimate vector loss has the multiset {X_ij-L_i:j≠i}, with equal multiplicities. Compared with the known multiset {L_j:j≠i}, at most one element is replaced by one of strictly greater first coordinate. If a replacement occurs its negative and positive atoms identify the unique missing L_j and the new vector, even if the new vector collides with an existing signature. This determines all labelled X_ij.

For a fixed possible X-value x make a graph on the labelled terminals with edge ij iff X_ij=x. Ordinary edges form a matching because the L_i are distinct and an ordinary partner must have L_j=x-L_i. Exceptional edges also form a matching. This graph has no cycles: any cycle alternates the two matchings; summing the first coordinates of L_i around its ordinary edges gives (number of ordinary edges) times x's first coordinate, whereas summing the same coordinates around exceptional edges gives a strictly smaller value. Therefore every nontrivial component is a path.

Let H_A be the counting measure of unordered terminal-pair distances among the terminal subset A. Write H, H_-i, H_-ij for the full, one-omission, two-omission versions. H and each H_-i are observed from S_2 and the last signature, multiplying by the appropriate pair count. From the joint law of S_2, last signature L_i, and total last-two loss x, the observed vertex sum on the graph just defined is

    sum_{j: X_ij=x} H_-ij

(after multiplying conditional subprobabilities by (q-1) binom(q-2,2)). Indeed, conditional on the last two terminal identities, the first pair is uniform among the remaining q-2 terminals. On a path forest all edge measures are recovered from their vertex sums by leaf peeling, subtracting the recovered edge measure from the adjacent vertex sum. Thus every H_-ij is determined. Inclusion–exclusion gives

    H-H_-i-H_-j+H_-ij = point_mass_at(dist(i,j)).

This proves recovery of the labelled terminal metric. For completeness, it specifies the entire metric core without any genericity assumption: embed K isometrically by x ↦ (dist(x,t))_{t terminal} in the sup norm (for any two points, a terminal in an outward component witnesses equality). The image of each terminal-to-terminal segment is determined by the distance matrix: along the i-to-j segment at distance s from i, the k-coordinate is d(i,k)-a_k+|s-a_k| where a_k=(d(i,k)+d(i,j)-d(j,k))/2. The union of these segments is K. This recovers the labelled geometry and aligns the cores of any two equal-law candidates.

The terminal atom p_t=p(t) is also determined individually. If D denotes the distribution of Z_1, and D_-t its conditional distribution when the last signature is L_t, then qD-(q-1)D_-t is the point mass at p_t. All these statements remain valid with repeated p_t.

## 4. One-extra experiment and noncolliding twig atoms

Now consider q+1 iid draws restricted to the event S_(q+1)=M_0. Their multiset consists of every terminal and one extra location v (possibly a duplicated terminal). Write

    w(v)=p(v) for nonterminals, w(t)=p_t/2 for terminals;
    W*=sum_v w(v)=1-(1/2)sum_t p_t;
    B*_t=sum_{v in I_t} w(v)=B_t-p_t/2.

Let C=product_t p_t. Divide the observed subprobability law on the full-span event by (q+1)! C. The resulting finite measure ν is the sum over v of w(v) times the uniform ordering law of the labelled list of all q terminals and one extra v. A duplicated terminal has two labels at the same location, explaining the factor 1/2 in w. This normalization does not require the distinct points to have distinct masses.

Define the last and penultimate vector increments
    A=Y_(q+1)-Y_q,   P=Y_q-Y_(q-1).
Use the scaled row measure F_r=q(q+1)ν(A=r, P in ·). Its mass divided by q is (q+1)ν(A=r).

For v in I_s, define the residual twig vector R_s(v)=(dist(s,v), p([s,v))). R_s(s)=(0,0). A positive-length last increment occurs exactly when the final draw is a unique terminal. If the extra lies outside that terminal's twig, the increment is its normal signature L_t. If it lies strictly inside its twig, the increment is the residual R_t(v). When v is the repeated terminal or the final extra, the last increment is zero.

Fix an observed r of positive first coordinate that is not any L_t. Only extra locations strictly in some twig s and satisfying R_s(v)=r contribute. For each such location the last draw is s and the remaining q labelled locations are the terminals of the shortened core (replace s by v). Their penultimate loss is uniform over the shortened terminal signatures L_j for j≠s, and L_s-r. Let U=sum_j point_mass_at(L_j). Then

    F_r - (mass(F_r)/q) U
       = sum_s c_s (point_mass_at(L_s-r)-point_mass_at(L_s)),
    c_s = p(v) if there is v in I_s with R_s(v)=r, otherwise 0.

Only ℓ_s>r_length can occur, and that location is fixed geometrically by r_length. The map from the coefficients c_s to this signed measure is injective: choose the largest first coordinate ℓ_s of a nonzero coefficient in a putative kernel. The coefficient at L_s cannot receive a translated contribution from an equal or smaller length, and the unshifted signatures of that length are distinct. This is impossible. Descending in length recovers every coefficient explicitly.

Thus all positive nonterminal twig atoms with residual vectors outside the normal signature set are recovered, with their actual positions, masses, and residual vectors. The only possible unknown twig atoms are collisions, i.e. positions whose residual is some L_t with ℓ_t<ℓ_s. This includes arbitrary collisions in geometric distances, including equal first coordinates of different labels.

## 5. Collision rows: paired-cherry elimination

For a candidate decoration define m_{s,t} to be the mass of the nonterminal twig atom in I_s with residual L_t (or zero). Necessarily ℓ_s>ℓ_t. A row sum is known by subtracting the terminal and recovered noncollision masses from B_s. A column sum is also known:

    sum_s m_{s,t} = mass(F_{L_t})/q - (W*-B*_t).

Indeed normal last loss L_t from final t has extra anywhere outside I_t; all remaining contributions are residual collisions.

Compare two equal-law candidate measures p,p' aligned on K. For the rest of this section let m_{s,t} denote the *signed difference* of their collision masses. All row and column sums are zero. Define signed measures on vector space

    A_t = sum_{u: ℓ_u<ℓ_t} m_{t,u} point_mass_at(L_u),
    I_t = sum_{s: ℓ_s>ℓ_t} m_{s,t}
                   (point_mass_at(L_s-L_t)-point_mass_at(L_s)).

(The notation A_t in this section is a measure, not the last-increment random vector A.) For a shift by vector a write τ_a for translation of a signed measure.

We derive the difference of the *observed normal row* F_{L_t} between the candidates. The contribution from collisions with final s and shortened twig signature L_s-L_t is exactly I_t, because the column-sum-zero condition cancels the U term.

For the other contributions, the final draw is t and the extra v is outside I_t. The q remaining labels are the q-1 terminals of K_-t (core with t omitted), and the extra v; their order is uniform. If the penultimate label is the extra, the penultimate loss is zero. This term depends only on N_t=W*-B*_t and cancels. Otherwise the penultimate label is s≠t. If the extra v is in the surviving twig of s, the penultimate loss is its residual to s; otherwise it is the full signature of the surviving twig. This description counts a duplicated terminal correctly, since its two labels both yield zero if the other copy remains.

### Safe terminals

Call t safe if deletion of its twig does not lengthen any other terminal twig in the reduced remaining core. This holds except when t and a single other terminal s share a degree-three parent w with a third edge to an internal branchpoint a. If the parent has degree≥4, no suppression occurs; if it has degree three but both surviving directions are internal, suppression creates only an internal edge. The two-terminal-sibling third-direction-to-terminal case would give q=3, excluded.

For safe t, each surviving twig retains its signature L_s. For a penultimate terminal s, the row contribution is

    sum_{v in I_s} w(v) point_mass_at(R_s(v))
       + (N_t-B*_s) point_mass_at(L_s).

The coefficients for terminal and noncollision atoms and the baseline term are identical in both candidates. The difference is sum_u m_{s,u} point_mass_at(L_u), since the normal labels are fixed. Summing s≠t gives -A_t by the column sums. The observed row differences vanish, so

    A_t=I_t.                                                   (1)

### Unsafe terminals and a common chain error

Suppose t and s are the two terminal siblings of a degree-three branchpoint w, with third edge to a branchpoint a of length h>0. They are both unsafe. Deleting t lengthens the surviving twig of s by the half-open chain J=[w,a). Let β=p(J), β'=p'(J). For x in J let Q(x)=(dist(w,x),p([w,x))), and define the weighted vector measure P_J(p)=sum_{x in J}p(x) point_mass_at(Q(x)). Use the analogous definition for p'. The points in J are nonterminals. Set

    D=W*-B*_t-B*_s,
    E=P_J(p)-P_J(p')
        +(D-β) point_mass_at((h,β))
        -(D-β') point_mass_at((h,β')).

This E is the *same* for both normal rows t and s. Its support has first coordinate in [0,h], and its only possible atom with first coordinate zero is (0,0).

When final t and penultimate s, extra points in I_s contribute precisely the same original-twig residual terms as before, while an extra point x in J contributes L_s+Q(x), and an extra outside the extended twig contributes L_s+(h,β). The latter total weight is D-β. Other surviving twigs are unchanged. Hence the difference of the normal row t equals -A_t+I_t+τ_{L_s}E. Interchanging t,s gives the analogous relation, with exactly the same E, because J has the same orientation from w to a. Equality of observed rows yields

    A_t=I_t+τ_{L_s}E,        A_s=I_s+τ_{L_t}E.                  (2)

These paired equations are essential: the individual normal row can contain a contribution from mass on the newly exposed internal chain, which cannot simply be treated as known.

### Descending proof of uniqueness

Process terminal labels in descending order of ℓ (ties in any order). At t assume all rows of strictly larger length have been proved zero; then I_t=0. If safe, (1) gives A_t=0. For unsafe t use (2), and denote its sibling by s.

* If ℓ_s>ℓ_t, processing s already gave E=0 as well as A_s=0, so A_t=0.
* If ℓ_s=ℓ_t, the support of A_t has first coordinate <ℓ_t, while τ_{L_s}E has first coordinate ≥ℓ_s. Their equality forces both measures to vanish, including E.
* If ℓ_s<ℓ_t, use the paired equation for s. The support of I_s has first coordinate ≤ℓ_t: each possible contributing row u has ℓ_u≤ℓ_t by the induction hypothesis, and translation subtracts the positive length ℓ_s. The support of A_s has first coordinate <ℓ_s. Therefore τ_{L_t}E has no atoms of first coordinate >ℓ_t. Since E is supported in first coordinates ≥0 and only its (0,0) atom can have first coordinate zero, E is a scalar times the point mass at (0,0). The equation A_t=τ_{L_s}E makes A_t a scalar times a single point mass at L_s. But the row sum of m is zero, i.e. A_t has total mass zero. Hence A_t=0 and E=0.

This induction eliminates every row (equal lengths cause no issue because I only uses strictly larger lengths). Distinct normal vectors imply each m_{t,u}=0 from A_t=0. Thus the measures agree on all collision atoms as well. Together with Section 4, every terminal twig measure agrees. This works even if residual labels at a geometric collision point could a priori differ in the two candidates.

## 6. Interior reconstruction by radial distance inversion

Let μ=p-p' on the remaining core, i.e. outside all half-open original terminal twigs. It is a finite signed measure of total mass zero. All twig extra contributions (including normal and residual-collision rows) are identical, since the geometry, twig measures and their signatures are identical.

In the one-extra law condition on the normal last increment L_t and observe the first two samples' core length S_2, using its joint distribution with the last increment (no condition on penultimate increment). For an interior extra v the final draw must be t, and the other q labels are the q-1 terminals excluding t plus v. A uniformly chosen first unordered pair among these labels gives their distance counting measure divided by binom(q,2). The terminal-terminal part is independent of v and integrates to zero against μ. Equality of the observed rows therefore gives for every t

    sum_{s≠t} (dist(s,·))_* μ = 0.

Summing over t gives (q-1) times the sum over all s, which is zero; subtracting implies that every individual radial pushforward is zero.

On a finite metric tree, the radial distance pushforwards from all terminals determine any finitely supported signed measure. Here is a proof of injectivity. Subdivide the tree at all support points. At a terminal t with adjacent vertex w, points at distance at most d(t,w) are exactly the terminal edge segment and each such distance has a unique point, so a zero radial measure forces the signed measure to vanish there, including w. Remove t and that edge. The radial measure from w on the remaining tree is the translate by -d(t,w) of that from t, hence zero. Other terminal radial measures remain zero since deleted mass is zero. All new terminals thus have zero radial measures. Iterate until a point or empty tree remains; total signed mass is zero. This proves μ=0.

The entire p is recovered uniquely, and placing np(x) original leaves of length δ at each positive mass location x of K reconstructs T. No unmarked degree-two points are required as vertices, because T was reduced. The theorem follows.

## 7. Exact diagnostics and boundary of the result

The companion executable is ../sims/core_twig_check_agent7.py. It enumerates the terminal-only and one-extra labelled permutations on four finite integer cores, uses exact fractions (mass scaled to leaf counts), and checks:
- recovery of all labelled terminal pair distances by the two-matchings/path-forest inversion;
- exact noncollision-row coefficient inversion;
- exact absolute normal-row formula, including degree-three cherry chains, repeated terminal extra draws, and collisions;
- a pair of different decorations with identical terminal signatures, terminal masses, noncollision twigs, and collision row/column totals, separated by the paired normal-penultimate rows.

Output:
    q=4, pair distances=6, noncollision atoms=0, collision atoms=3, normal rows=4: PASS
    q=4, pair distances=6, noncollision atoms=0, collision atoms=3, normal rows=4: PASS
    q=6, pair distances=15, noncollision atoms=3, collision atoms=0, normal rows=6: PASS
    q=4, pair distances=6, noncollision atoms=0, collision atoms=2, normal rows=4: PASS
    Collision-deck ambiguous pair separated by 4 normal penultimate rows: PASS

The six-terminal example has three cherry parents joined to a central branchpoint by distinct lengths, twigs of lengths (4,4),(5,5),(6,6), and within each equal-length pair different total mass. Every occupied location has exactly two original leaves, including all core terminals, so no positive attachment multiplicity is unique. The original pendant lengths are all equal and no pair distance is unique (cross-parent pairs have multiplicity at least four, and the common same-parent distance repeats). The theorem allows arbitrary further internal complexity and real lengths.

Literature boundary: Evans–Lanoue (2018), Q1.1/Q1.2. Lin, arXiv:2612.02091v1 (2026-12-01), Section 4 core reduction and mass information, and Appendix E.1 distinct-pendant incidence inversion, are antecedents used here. The terminal-only vector-label extension, one-extra noncollision inversion, paired unsafe-cherry chain equations, descending elimination of arbitrary collision rows, and interior radial inversion are the proposed new combination; no complete unrestricted result or established novelty claim. Compare Lin's full paper and other known special cases before priority promotion. The present theorem does not cover coincident length–mass terminal signatures or arbitrary unequal original pendant lengths. Independent mathematical review is requested.
