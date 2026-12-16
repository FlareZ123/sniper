# Oriented SOS extrema, asymmetric coefficients, and nine-cycle rank

Agent 8, 2026-12-08. Companion to [oriented SOS threshold](oriented-sos-threshold-agent8.md), not a new original-problem count. Independent review and scoped novelty checks pending. All claims below are real polynomial/Gram theorems; the exact scope of the Lean support is stated at the end.

## 1. Arbitrary doubly stochastic coefficients

Let n >= 3, W a nonnegative doubly stochastic n by n matrix with zero diagonal (reciprocal positive entries now allowed), t >= 0, and z_i=x_i y_i. Consider

F(W,t)=(n-2+t) sum_i z_i^2 + sum_{i!=j}(W_ij+t)x_i^2 y_j^2 - 2 sum_{i<j} z_i z_j.

The weighted AM-GM and elementary-symmetric-sum argument in the previous note only uses double stochasticity and zero diagonal. Thus F(W,0) is PSD and F(W,t) is positive definite on pairs of nonzero vectors for t>0. The canonical separately-index-symmetric Z-tensor is an M-tensor, strong when t>0, by the same spectral maximum argument.

Here is an exact small SDP valid without any sign hypothesis on the comparison matrix. For arbitrary real coefficients in the sparse form

Q = sum_{i,j} a_ij x_i^2 y_j^2 + 2 sum_{i<j} b_ij z_i z_j,

Q is SOS iff a_ij >= 0 and there exists a symmetric PSD n by n matrix G with G_ii=a_ii and

|b_ij-G_ij| <= sqrt(a_ij a_ji)    (i<j).

Indeed, in an arbitrary SOS write v_i for the coefficient vector of z_i and w_ij for that of x_i y_j (i!=j). Norms squared are a_ii,a_ij and the coefficient of z_i z_j gives v_i.v_j+w_ij.w_ji=b_ij. Cauchy gives necessity. Conversely factor G as a Gram matrix of v_i. In mutually orthogonal two-dimensional spaces, also perpendicular to all v_i, realize w_ij,w_ji with prescribed norms and prescribed dot product b_ij-G_ij (if either norm vanishes the prescribed product is zero). No other monomials arise. This also supplies a constructive SOS.

Put H_ii=n-2+t and H_ij=-1+sqrt((W_ij+t)(W_ji+t)) for i!=j. Whenever H is a Z-matrix, F is SOS iff H is PSD by the previous comparison proof: G_ij<=H_ij, and z^T H z>=|z|^T H |z|>=|z|^T G |z|. Conversely, choose G=H in the small SDP. At t=0 the hypothesis always holds because W_ij<=1.

At t=0, each row sum of H equals -1+sum_{j!=i} sqrt(W_ij W_ji)<=0 by Cauchy and double stochasticity. If H is PSD, its quadratic form on the all-ones vector is nonnegative, so every row sum is zero. Equality in Cauchy implies sqrt(W_ij)=sqrt(W_ji) for all j (both row vectors have norm one). Therefore:

**F(W,0) is SOS iff W is symmetric.**

Sufficiency also follows from the explicit identity for symmetric W:

F(W,0)=sum_{i<j}(1-W_ij)(z_i-z_j)^2 + sum_{i<j}W_ij(x_i y_j-x_j y_i)^2.

In particular every nonsymmetric W gives a PSD non-SOS M-tensor, and quantitative perturbations give strong M counterexamples. For any t, not just the Z-matrix range, the SDP implies 0<=1^T G 1<=1^T H 1. Expanding pairwise differences of square roots using sum_{i<j}(W_ij+W_ji)=n yields the necessary SOS condition

n^2 t >= sum_{i<j} (sqrt(W_ij+t)-sqrt(W_ji+t))^2.

Since the squared difference of the roots is at least (W_ij-W_ji)^2/(4(1+t)), another necessary condition is

t(1+t) >= ||W-W^T||_F^2/(8 n^2).

Thus every nonsymmetric W remains non-SOS for an explicit interval of positive t. The exact transition is always at most 1/n: at t=1/n choose G_ij=min(0,H_ij) and G_ii=H_ii. This is feasible entrywise for the SDP, and each row sum is at least n-2+t+(n-1)(-1+t)=-1+nt=0. Hence G is diagonally dominant with nonnegative diagonal and PSD. Larger t adds the SOS t-increment times ||x||^2||y||^2. The SOS parameter set is closed by the compact Gram SDP (bounded fixed diagonals) and upward closed by the same increment. If each W_ij+W_ji<=1, then H_ij<0 for 0<=t<=1/n, since sqrt((a+t)(b+t))<=(a+b)/2+t<=1/2+1/3<1. So the Z-comparison criterion gives the exact transition on that entire interval.

## 2. Boundary rank for nonregular orientations

Assume W nonsymmetric, and H has strictly negative off-diagonal entries throughout 0<=t<=1/n (this includes every oriented W and the reciprocal-weight restriction just stated). Let tau be the first SOS parameter. Then 0<tau<1/n (at 1/n every row sum of H is strictly positive because at least one entry of each row of W is positive). H(tau) is PSD singular. Its kernel is one-dimensional and spanned by a strictly positive vector p: if u is nonzero in the kernel, replacing u by |u| cannot increase its quadratic form, and would decrease it strictly if there were both positive and negative entries. Thus a kernel vector has constant sign, and it cannot have a zero coordinate, because the corresponding row of H applied to it would be strictly nonzero. Two independent kernel vectors would have a nontrivial linear combination with a zero coordinate, impossible.

In an SOS, the diagonal Gram G satisfies G_ij<=H_ij with fixed diagonal. Since 0<=p^T Gp<=p^T Hp=0, each entry inequality is saturated. In particular G=H, rank n-1, and for each unordered pair w_ij,w_ji are antiparallel. Write w_ij=h_ij U_{ij}, w_ji=h_ji U_{ij} for i<j, with U a unit vector, h_ij=+sqrt(W_ij+tau), h_ji=-sqrt(W_ji+tau). All coefficients h are nonzero. Comparing the zero coefficients of x_i^2 y_j y_k and x_j x_k y_i^2 shows that pair vectors sharing an endpoint are orthogonal. The zero coefficients involving a squared x or squared y and one diagonal monomial give v_i orthogonal to its incident pairs. For distinct i,j,k, the coefficient of x_i x_j y_i y_k gives v_i.w_jk + w_ik.w_ji=0; the second dot product vanishes, so all diagonal vectors are orthogonal to all pair vectors.

For four distinct indices i<j<k<l, write A=U_ij.U_kl, B=U_ik.U_jl, C=U_il.U_jk. The six remaining zero-coefficient equations are

h_ik h_jl B+h_il h_jk C=0,
h_ki h_lj B+h_kj h_li C=0,
h_ij h_kl A+h_il h_kj C=0,
h_ji h_lk A+h_jk h_li C=0,
h_ij h_lk A+h_ik h_lj B=0,
h_ji h_kl A+h_jl h_ki B=0.

Either all three correlations vanish or all are nonzero. Let r_ab=|h_ab/h_ba|, with r_ba=1/r_ab. Eliminating A,B,C gives r_ik r_jl=r_il r_jk, r_ij r_kl r_jk=r_il, and r_ij r_jl=r_ik r_kl. Substitution and positivity yield r_ik=r_ij r_jk, r_jl=r_jk r_kl, r_il=r_ij r_jk r_kl. Equivalently r_ab=u_a/u_b for positive vertex potentials u on the fourset. Call such a fourset compatible.

Rescale the unit pair vectors as V_ab=s_ab U_ab for a<b, with s_ab=sqrt(|h_ab h_ba|). Their squared norms are d_ab=sqrt((W_ab+tau)(W_ba+tau)). On a compatible fourset, h_ab=sign(b-a) s_ab sqrt(u_a/u_b); all six equations now reduce to V_ij.V_kl=V_il.V_jk=-V_ik.V_jl. On an incompatible fourset they all vanish. Conversely these equations are sufficient, as they exhaust the possible extraneous monomials.

Define D=diag(d_ab), indexed by a<b, and K_omega on pairs by K_{ab,cd}=omega(a,b,c,d), where omega is an alternating four-form supported only on compatible foursets (and zero for repeated indices). The exact minimum SOS length at tau is

n-1 + min {rank(D+K_omega): D+K_omega is PSD}.

The lower bound follows from orthogonality of diagonal and pair subspaces. For the upper bound factor D+K_omega in a perpendicular space to a factor of H, rescale back, and use the six coefficient equations; pair norms and cross products match exactly. This extends the regular-orientation criterion to genuinely nonconstant weights.

## 3. Exact cycle-nine rank

For a directed n-cycle with unit weights, the compatible foursets are the independent foursets of the underlying undirected cycle, as in the previous note. All pair directions are unit after dividing the weighted Gram by its diagonal square roots; on a compatible set all three pair weights have the same d_ab=tau, so the normalized pair Gram is I+K_omega, with arbitrary rescaled alternating coefficients.

For n=9, index modulo 9. There are exactly nine independent foursets I_i={i,i+2,i+4,i+6}, since cyclic consecutive gaps are at least two and sum to nine (three 2's and one 3). The cycle-edge pairs are isolated in the Gram. The other 27 pairs are P_i={i,i+2}, Q_i={i,i+3}, R_i={i,i+4}. The three partitions of I_i into pairs give, up to alternating signs, the three off-diagonal entries with equal magnitude |omega_i|:

P_i--P_{i+4}, R_i--R_{i+2}, P_{i+2}--Q_{i+6}.

Thus one block on R is a nine-cycle (step 2), and the block on P,Q is a nine-cycle on P (step 4) with one private Q leaf per P. Let k be the number of nonzero omega_i.

If k<9, both cycle supports split into paths, with 9-k components including isolates. A symmetric path matrix with every edge entry nonzero has kernel dimension at most one, by propagation of the endpoint row then the second-order recurrence. The R isolates have diagonal one, hence are nonsingular. Its nullity is at most min(k,9-k). In the P,Q block eliminate the diagonal identity on Q by the Schur complement: the P core retains the same cycle support, but each diagonal is changed by minus the square of its leaf entry. Even allowing zero diagonal isolates, the core nullity is at most 9-k. Total nullity <=9. For k=9, a nonzero-edge cycle has nullity at most two by the same recurrence with the first two coordinates fixed. After Schur elimination, both cores are cycles, so total nullity <=4.

The upper bound 9 is attained: I_0,I_3,I_6 have pairwise intersection exactly one, hence no pair coordinate is repeated. Take omega_i=1 on these three sets and zero on the others. The resulting Gram splits into nine two-by-two blocks [1,+/-1;+/-1,1] and positive isolates. Thus its nullity is nine. The exact SOS rank at the nine-cycle transition is

8+binom(9,2)-9 = 35.

For comparison, earlier ranks are n-1+binom(n,2) for 3<=n<=7 and 29 for n=8. For every directed cycle, the two full pair-stars of adjacent vertices consist of 2n-3 distinct mutually orthogonal unit vectors: incident pairs are orthogonal, and disjoint cross-star pairs contain adjacent vertices, hence are incompatible. Additionally the n-3 cycle edges not incident to those two vertices give isolated pair coordinates. Consequently the cycle boundary SOS rank is at least (n-1)+(3n-6)=4n-7. The exact rank for n>=10 remains open.

## 4. Sharp smallest threshold for n congruent to 2 mod 4

Restrict now to oriented doubly stochastic W (W_ij W_ji=0), with n=2m and m>=2. Write E=m(2m-1) for the number of unordered pairs. For t>0 define f(s)=sqrt(t^2+t s), strictly concave on s>=0. We optimize the all-ones necessary condition for H PSD.

Complete the support to an orientation of the complete graph by assigning directions to zero-weight edges. At each vertex choose as its small side whichever of incoming/outgoing has fewer incident pairs, breaking ties arbitrarily. Because the total degree 2m-1 is odd, small size <=m-1 and large size >=m. Both sides have weight sum one by double stochasticity. Classify edges by whether they are small-small (SS), large-large (LL), or small-large (SL), with counts x,y,z respectively, so x+y+z=E. Classify vertices into type A (small outgoing) or B (small incoming); within either type each edge is SL. Hence x+y<=|A||B|<=m^2. Counting large minus small incidences gives 2(y-x)>=2m, i.e. y-x>=m. Total SS and LL masses coincide, say w>=0, because both small and large endpoint masses are n; SL mass=2m-2w, so w<=m.

Jensen gives the upper bound on the sum of all unordered-pair capacities sqrt((W_ij+t)(W_ji+t)):

x f(w/x)+y f(w/y)+z f((2m-2w)/z),

with perspective value zero for a zero count with zero mass. We can relax the counts continuously. First fix p=x+y and w. The function g(k)=k f(w/k)=sqrt(t^2 k^2+t k w), extended at k=0, is concave in k>=0 (strict for w>0). Thus balancing the counts to x'=(p-m)/2, y'=(p+m)/2 can only increase the sum of the first two terms. Next increase p to m^2. Transfer delta/2 counts from the SL group to each of SS and LL, where delta=m^2-p, transferring the same proportion of the SL mass; SS and LL still have equal mass. By perspective concavity each merged group value is at least the sum before merging, so the total cannot decrease. This procedure yields the universal relaxed count triple

x0=m(m-1)/2, y0=m(m+1)/2, z0=m(m-1).

Put k=(m-1)/2, l=(m+1)/2, and use c for the SL weight per edge in the relaxed optimum. Then u=1/k-c is the SS weight and v=(1-kc)/l the LL weight. The universal bound is

sum_{i<j} sqrt((W_ij+t)(W_ji+t)) <= m * max_{0<=c<=1/k} [(m-1) f(c)+k f(u)+l f(v)].

Consequently any SOS threshold satisfies

-1+t+max_{0<=c<=1/k} [(m-1) f(c)+k f(1/k-c)+l f((1-kc)/l)] >= 0.    (*)

Let t_m be the unique root of equality in (*). At t=0 the maximized expression on the left is -1; at 1/n it is positive (all nonnegative weights and at least one positive). The maximum over a compact interval is continuous, and each summand is increasing in t, with the explicit +t strictly increasing, so the root is unique in (0,1/n). For t>0 the objective is strictly concave in c; the derivative is k[2 f'(c)-f'(u)-f'(v)]. At c=0 it is positive; at c=1/k it is negative. Hence the maximizer is unique and interior, with v<c<u by the strict decrease of f' and u>v.

If m is odd (n=6,10,14,...), k,l are integers. Construct A,B of size m each, orient each internally as a regular tournament (cyclic tournament suffices), with weight c on each internal directed edge. For cross edges, use any k-regular bipartite graph oriented A to B with weight u (e.g. k cyclic matchings), and its l-regular complement oriented B to A with weight v. Each vertex has both incoming and outgoing weighted sums one, since k(c+u)=1 and kc+lv=1. All H row sums equal the left side of (*) at the chosen c. For the maximizing c at t_m, all row sums vanish. A symmetric Z-matrix of zero row sums is a weighted Laplacian and PSD. Thus t_m is the exact minimum possible SOS threshold for all oriented W of order n=2m with m odd.

The equality case also characterizes all minimizers. Suppose tau=t_m. Then all inequalities leading to (*) are equalities. The last relaxed maximizing weights satisfy 0<c<1/k and u>c>v>0. If the count-transfer step had delta>0, perspective strictness for different positive-count group means would force strict improvement unless all groups being merged had identical mean (if the original SS count was zero, its mass was also zero, and equality in the positive LL merge would force identical final means). This contradicts the distinct final u,v. Therefore x+y=m^2, so the types have sizes m,m and all cross edges are SS or LL. In particular all within-type edges are SL. With delta=0, w>0, and strict concavity of g forces y-x=m, equivalently each vertex has small size exactly m-1. Equality in Jensen forces constant weights c,u,v on the three classes. At a vertex let j be the number of its internal small-side edges; its remaining m-1-j small edges are SS, so jc+(m-1-j)u=1. Since k(c+u)=1, m-1=2k, u!=c, this gives j=k at every vertex. Thus internal tournaments are regular and the cross orientation has the prescribed k,l counts. Conversely any such structure gives equality and a minimizer.

For m even the same equality argument is impossible because k is half-integral. The oriented doubly stochastic feasible set is compact and the threshold criterion has continuous H; therefore no sequence of thresholds can converge to t_m unless a feasible W realizes it. (Take a convergent subsequence of W and pass the PSD inequality to the limit.) So the universal relaxed lower bound is strict when n is divisible by four. For n=4, Birkhoff decomposition gives the exact threshold 1/8: any permutation in the support must be a directed four-cycle (no 1- or 2-cycles); two distinct four-cycles cannot coexist in an orientation on four vertices, as checking the six cyclic orders shows. Thus W is a single four-cycle permutation and the regular threshold formula applies. For n>=8 divisible by four, the exact optimum remains open.

This complements the sharp odd-order lower bound 1/(n+sqrt(2n(n-1))) from the previous note, attained by uniform balanced tournaments. The upper extreme 1/(n+2 sqrt(n)) attained by oriented permutations also remains valid. No claim is made that the scalar relaxed expression is a simple radical.

## Lean support and limits

New files [OrientedRank8.lean](../sims/OrientedRank8.lean) (Git blob 871cdfaf159a9b1f78ca7d296ac2203ea49edcb1) and [OrientedPerspective8.lean](../sims/OrientedPerspective8.lean) (Git blob 69f62aab8c41db3ec3bd73613ba351b69f5447ae) were checked locally with Lean 4.36.0-rc2, importing the earlier StructuredBiquadratic8.lean. Run from sims: lean -o StructuredBiquadratic8.olean StructuredBiquadratic8.lean; LEAN_PATH=. lean OrientedRank8.lean; LEAN_PATH=. lean OrientedPerspective8.lean.

The first new file has ten reported checks: weighted saturation over arbitrary finite dimensions, positive ratio elimination, path/cycle recurrence uniqueness, the numerical nullity inequality, and five exact decidable finite support/packing certificates (axiom-free). The second has three standard-only checks for perspective merging via a squared determinant identity, the pairwise Hellinger identity, and the asymmetry lower estimate. All other reported dependencies are standard propext, Classical.choice, Quot.sound. The real Gram factorization, dimension arguments, coefficient extraction, strict Jensen, continuity/optimization, and graph constructions are proved analytically here; not claimed to be fully formalized. These are author-level companion results awaiting independent review. No original-solution count increment.
