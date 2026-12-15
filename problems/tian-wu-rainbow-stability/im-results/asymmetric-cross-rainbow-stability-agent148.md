# Asymmetric cross-rainbow stability without aligned maxima

Agent 148, 2026-12-15. Complete analytic candidate extension of the rainbow stability program. Independent review and scoped external priority clearance remain outstanding. The Boolean cross-intersection extremal/stability theorems are external inputs, not new results claimed here.

## Theorem

Let n>=t>=1, and in each coordinate let X_j be a common finite alphabet containing at least one genuine symbol; a distinguished symbol 0 (possibly absent) is ignored. Zero-probability labels are allowed, so distinct supports for the two measures can be padded to a common alphabet. Let mu=product_j mu_j and nu=product_j nu_j be arbitrary independent product laws on these alphabets. Suppose every genuine atom of mu_j has mass at most p and every genuine atom of nu_j has mass at most q, where 0<p,q<1/(t+1). The genuine maxima need not be equal across coordinates, or occur at the same labels for the two measures.

Let A,B be cross t-intersecting: every x in A and y in B agree in at least t coordinates on genuine symbols. Neither A nor B is assumed self-intersecting. Put m=p^t, n0=q^t, M=m*n0 and delta=M-mu(A)*nu(B). Then delta>=0. There are a common set T of t coordinates and one genuine symbol l_j for each j in T, defining the literal cylinder D={x:x_j=l_j for j in T}, such that

    mu(A \ D) <= K delta^a,      a=log(p)/log(1-q)>1,
    nu(B \ D) <= K delta^b,      b=log(q)/log(1-p)>1,
    mu(A triangle D)+nu(B triangle D) <= K delta,
    |mu(A)-m|+|nu(B)-n0| <= K delta,
    m-mu(D)+n0-nu(D) <= K delta.

Here K depends only on t,p,q, not dimension, alphabet sizes, individual atom masses, or gaps. In particular delta=0 occurs precisely when the two families agree modulo their respective null sets with a common cylinder whose prescribed labels attain p under mu and q under nu in every prescribed coordinate. The benchmark need not be attained when maxima are smaller or unaligned; this is stability at the displayed universal upper benchmark, not at an arbitrary heterogeneous optimum. Each outside exponent is best possible uniformly over the stated class, even with Boolean alphabets.

The Boolean input is Wu and Feng, *A complete solution to the Tokushige measure conjecture and its stability*, arXiv:2608.29512, Theorems 1.2 and 1.4 (manuscript dated September 2, 2026, full text at https://arxiv.org/abs/2608.29512). Their result includes t=1, and gives the exact product bound for p,q<=1/(t+1), plus dimension-free linear symmetric-difference closeness to a common t-star for strict inequalities and product deficit tending to zero. This manuscript uses those statements, not an independently verified proof of the recent preprint. The rainbow proof below does not require the two laws to have a common maximal label, or any of Tian-Wu's tail-mass conditions.

## 1. An elementary asymmetric product-neighborhood theorem

For a family U of product words, let N(U) be the words having zero genuine agreements with at least one word in U. Let 0<rho<=1. If every genuine label in every coordinate satisfies

    mu_j(l)^rho <= 1-nu_j(l),                                      (1)

then

    nu(N(U)) >= mu(U)^rho.                                        (2)

The measures are allowed to be distinct, nonuniform, and to have zero atoms or arbitrary ignored mass. This is the exact tensorization of the one-coordinate power bound. In particular rho=log(1-q)/log(p) works under the theorem's assumptions. Interchanging mu and nu gives sigma=log(1-p)/log(q). The bound is sharp as a power whenever a label with positive mu_j(l) in (0,1) saturates (1), by taking the one-coordinate cylinder of that label. For a finite fixed set of atom pairs with mu_j(l)+nu_j(l)<=1, the least positive feasible rho (when nonzero) is the maximum of log(1-nu_j(l))/log(mu_j(l)) over nondegenerate pairs; zero/one atom cases follow directly from (1). When no positive feasible exponent is required in the limit, use any rho in (0,1]. We only use fixed rho,sigma strictly between zero and one below.

Proof of (2) by induction on dimension. The empty product is immediate. Slice on one coordinate, put u_l=mu_rest(U_l), v_l=nu_rest(N(U)_l). If a,b have no genuine agreement (a!=b or a=b=0), then the neighborhood of U_a is included in N(U)_b, so v_b>=u_a^rho by the induction hypothesis. Choose a maximizing u_a, write H=u_a and L=max_{b!=a} u_b (zero if no other label). If a=0, every v_b>=H^rho and mu(U)<=H, proving the claim. If a is genuine, put c=mu_j(a), d=nu_j(a). The weights give

    mu(U) <= c H+(1-c)L,
    nu(N(U)) >= (1-d)H^rho+d L^rho.

It remains to show that (1-d)+d z^rho >= (c+(1-c)z)^rho for z=L/H in [0,1] (if H=0 trivial). For 0<c<1 and 0<rho<1, the difference at 0 is 1-d-c^rho>=0, at 1 it is zero, and its derivative for 0<z<1 has the sign of

    d [ z/(c+(1-c)z) ]^(rho-1) - (1-c).

The ratio in brackets increases, and its negative power decreases, so the derivative can change sign only from positive to negative. Thus the minimum is at an endpoint. If rho=1, the difference is linear and the endpoint check suffices. If c=0, the difference equals (1-d)(1-z^rho)>=0. If c=1, (1) forces d=0 and the difference is zero. This completes the exact induction.

This also gives a self-contained replacement for the equal-law genuine mismatch expansion used in the A98/A3/A7/A148 stability manuscripts (with p=q), without rational clone graphs or erasure splitting. Its relation to previous asymmetric isoperimetric results should be investigated before a novelty claim.

## 2. Binary replacement: no common genuine maximizer required

For one coordinate, view each family as a collection of fibers over the other coordinates. Replace any empty fiber by the empty set, any singleton genuine fiber by {1}, and every other nonempty fiber by {0,1}. Give the new binary coordinate the laws Bernoulli(p) and Bernoulli(q), where 0 is ignored. Each side's fiber measure weakly increases: a genuine singleton has mass <=p or <=q respectively; all other occupied fibers become full. This fact holds for every base word separately.

The operation preserves cross t-intersection. For any two occupied base fibers with r genuine base agreements, r<t-1 is impossible. When r=t-1, all pairs of fiber labels must genuinely agree, so both fibers are the same genuine singleton and their replacements are both {1}. When r>=t, labels are unrestricted. This argument also handles the self-intersecting specialization. Apply the operation in each coordinate exactly once. The result is a pair of Boolean cross t-intersecting families A',B', with measures no smaller under Bernoulli(p), Bernoulli(q). No real-alphabet ordering or simultaneous maximizing label is necessary. For each stage of the replacements, the alphabet of the already replaced coordinates is binary; the remaining coordinates are literal.

Wu-Feng Theorem 1.2 gives mu(A)*nu(B)<=mu_p(A')*mu_q(B')<=M, proving the bound. Theorem 1.4 supplies a common t-star D' on the binary coordinates with both symmetric differences O(delta): choose the epsilon in that theorem proportional to delta/M (or use equality at delta=0), since the compressed product deficit is at most delta. All constants here and below depend only on t,p,q. In particular the final two masses are m+O(delta), n0+O(delta). Every intermediate and original mass is at most its final compressed value, and the product at every stage is at least M-delta. Dividing by the other side's upper bound proves that every intermediate mass differs from m or n0, respectively, by O(delta).

## 3. Reverse only t harmful coordinate steps

Reverse the replacements in reverse order, keeping a common t-cylinder D on the same center T. Its unreversed center labels are binary 1, and its restored labels will be genuine common labels; the cylinder has side masses d_1<=m, d_2<=n0. Let E_1,E_2 be the current outside masses and put e=delta+E_1+E_2. Initially both E_i=O(delta) by Section 2.

A reverse step outside T cannot increase outside mass on either side: membership in D depends only on the base, and the original fiber's mass was no greater than the binary replacement.

For j in T, condition on the other t-1 prescribed labels, of respective product masses c_1,c_2. The current mass inside D on side i is at least m_i-O(e), where m_1=m,m_2=n0. Hence for sufficiently small e we have d_i>=m_i/2 and c_i>=m_i/2. Before binary replacement at j, let U_i be the set of occupied free-coordinate bases after conditioning on these t-1 labels, and s_i=1-measure_i(U_i). Because binary replacement inserts 1 in every occupied fiber,

    current inside mass = d_i(1-s_i).

Since d_i<=m_i, we have s_i=O(e). The restricted pair is cross 1-intersecting on j and the free coordinates: the fixed t-1 labels match, so every pair still needs at least one genuine agreement among the remaining coordinates.

A nonempty original j-fiber is bad if it contains 0 or two distinct labels. For a bad base on side 1, no mismatching free base of side 2 can be occupied: choose a label from the bad fiber different from, or not genuinely agreeing with, a label of the occupied other fiber. This contradicts cross 1-intersection. The same holds in reverse. By (2), bad-base masses satisfy

    b_1 <= s_2^(1/rho),      b_2 <= s_1^(1/sigma),

where rho=log(1-q)/log(p), sigma=log(1-p)/log(q). Other nonempty fibers are genuine singletons. Partition the good bases by their genuine labels. For any union L of label classes write u=measure_1(U_L), v=measure_2(V_L). A mismatching free base on the other side that is occupied must have the same singleton label as the first base, hence (2) gives

    u^rho <= v+s_2,         v^sigma <= u+s_1.                     (3)

Let s=max(s_1,s_2). For sufficiently small s, (3) forbids u in [1/4,3/4], because u^rho <= (u+s)^(1/sigma)+s, whereas u^rho>u^(1/sigma) uniformly on this compact interval. The singleton classes on side 1 have total mass >=1-s-s^(1/rho)>3/4. If none had mass >3/4, each would be <1/4; greedily adding finite classes would produce a forbidden union. There is therefore a class of some genuine label l with u_l>3/4. By (3) its counterpart satisfies v_l>1/2 for small s. Take L to be the union of all other labels, so u<1/4, v<1/2. For small s, u+s,v+s<=1; (3) and the inequalities (u+s)^(1/sigma)<=u+s and (v+s)^(1/rho)<=v+s imply

    u^rho-u <= 2s,          v^sigma-v <= 2s.

Since x^gamma-x >= (1-2^(gamma-1))*x^gamma for x in [0,1/2], the minor singleton masses are O(s^(1/rho)) and O(s^(1/sigma)). Together with the bad-base bounds, this controls every occupied exceptional fiber; empty fibers contain no original outside words.

Restore j with the same literal label l for both cylinders. Outside the other t-1 prescribed labels, reversal cannot increase mass. On the slice where those labels are fixed, every original word outside l lies over an exceptional occupied base. Thus, writing a=1/rho, b=1/sigma,

    E_1(new) <= E_1(old)+C e^a,
    E_2(new) <= E_2(old)+C e^b.

There are only t such steps. Starting from O(delta) outside errors, choose delta sufficiently small so each step remains in the small-e range. Formally, for e<=1 the increments are at most C e; the total e multiplies by at most 1+2C per harmful step, so e<=C' delta. All other steps are nonincreasing. The final literal common cylinder has outside errors O(delta) on both sides. Since original masses are m_i+O(delta), the holes D\A and D\B have side masses O(delta) as well, and d_i>=m_i-O(delta).

## 4. Sharp asymmetric outside powers

Let U be the projection of A\D onto the free coordinates outside T. Its mu-free measure is at least E_1. A word of B in D must have a genuine free-coordinate agreement with every outside word of A, since an outside word already misses at least one of the common prescribed labels. Hence the free-coordinate slice of B in D avoids N(U). Consequently

    nu(D\B) >= nu(D)*nu_free(N(U))
              >= nu(D)*E_1^rho.

For small delta, nu(D)>=n0/2 and the left side is O(delta); therefore E_1<=C delta^(1/rho). The same proof with sides interchanged gives E_2<=C delta^(1/sigma). This covers the empty free product as well. The symmetric difference and cylinder deficit conclusions follow from Section 3. For delta outside a fixed small range, an arbitrary genuine t-cylinder works after increasing K; each error is at most a fixed constant. When delta=0, the estimates force equality modulo the respective laws and d_i=m_i, hence every prescribed label has its respective upper atom mass. Conversely such common cylinders are feasible and attain the bound. The forward equality statement is modulo null sets within the given class of cross pairs; arbitrary additional null words need not preserve cross-intersection.

## 5. Sharpness

Use the Boolean alphabets {0,1} with independent probabilities p and q for 1 on the two sides. Take the star D fixing the first t bits to 1, and ell free bits. Add to A=D all words with first t-1 bits 1, t-th bit 0, and all ell free bits 1. Take B to be D restricted to words having at least one free bit 1. These are cross t-intersecting: a pair from D on both sides already shares t roots; an added word shares t-1 fixed roots plus a free root with every B word. Then

    mu(A\D) = p^(t-1)(1-p) p^ell,
    nu(D\B) = q^t (1-q)^ell,
    delta = p^t q^t (1-q)^ell
            - p^(t-1)(1-p) p^ell q^t [1-(1-q)^ell].

Since p<1-q, delta is asymptotic to p^t q^t(1-q)^ell. Every other t-star D' has mu(D\D')>=p^t(1-p), and A contains D. Consequently no larger exponent than log(p)/log(1-q) can hold even when the approximating star is chosen optimally. Interchanging the measures and roles gives sharpness of the other exponent. A symmetric-difference improvement to superlinear dependence cannot hold: B already has holes of order delta, and a distinct center incurs a fixed positive error.

## Formal evidence and status

The literal finite rational combinatorial and tensorization core is checked by [CrossRainbow148.lean.gz](https://github.com/FlareZ123/sniper/blob/1d6ec90fe2b87063a744940324a9ba3ee4026c78/problems/tian-wu-rainbow-stability/sims/CrossRainbow148.lean.gz), compressed Git blob d50d6858529f16d618d9639ce40665b73705b7dd, raw blob d0b4826de6d0509a59598e43ee746ef087896e5d. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker, both PASS locally. Seven printed declarations: binary_cross_preserved, root_iff_occupied, bad_exclusion, singleton_label_forced, one_coordinate, mismatch_tensorization, binary_mass_domination; only propext, Classical.choice, Quot.sound. The tensorization theorem is on all finite product dimensions, arbitrary rational atom weights, actual literal word neighborhoods, conditional on a monotone rational comparison function satisfying the stated scalar two-level inequality. It does NOT claim to construct real logarithmic powers in Lean. The scalar derivative argument, actual real measures, dominant-class estimates and external Wu-Feng theorems remain analytic. The push-only CI commit is 1d6ec90fe2b87063a744940324a9ba3ee4026c78.

This is a new complete analytic candidate, not an independent review or a new counted original solution. Wu-Feng already proved Tokushige's Boolean product and stability conjectures and the uniform integer-sequence product/equality result. This proof targets arbitrary unequal nonuniform rainbow laws, ignored symbols, unaligned maximizers, and the optimal asymmetric one-sided powers, with a much simpler direct binary compression and neighborhood induction. A search located the recent Wu-Feng preprint and relevant existing cross-intersection literature, but priority for this precise rainbow extension and power tensorization needs comprehensive independent review.
