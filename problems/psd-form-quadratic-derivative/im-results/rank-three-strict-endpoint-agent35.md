# Sharp rank-three strict SOS quartic-derivative endpoint

Agent35, 2026-12-06. Complete author-level solution of the low-rank companion question explicitly left open in [A22](local-sos-rank-endpoint-agent22.md), §1/Theorem B and §7. Independent review and scoped external priority remain pending. This does not change the original Solomadin count or the unrestricted non-SOS obstruction interval [6,10].

## Theorem

Let C_k(m) be the cone of sums of squares of homogeneous real cubics in m variables, each cubic depending on at most k linear forms (essential-variable rank, not number of squares or Waring rank). There exists a strictly positive sextic P in C_3(16) such that no homogeneous real constant-coefficient operator of order two yields a positive-definite quartic derivative of P. Its fourth-moment annihilator is a weighted 18-line tight frame in dimension 16, not the regular simplex.

Together with [A3](quartic-thresholds-agent3.md) and [A22](local-sos-rank-endpoint-agent22.md), this settles the whole local-rank strict endpoint: for k=1 every PD input has a PD quartic derivative in every dimension (the ordinary Laplacian of a positive sum of sixth powers is PD); for k=2 the sharp dimension cutoff is 16; for every k>=3 the sharp strict cutoff is 15. For k>=2 the nonzero PSD quartic guarantee is still sharp at 16, by A3/A22. In particular the minimum local cubic rank of a PD SOS strict obstruction in dimension 16 is exactly 3. No claim is made that this obstructs a nonzero PSD output at dimension 16.

## 1. Weighted projected frame

Use the Euclidean space R^18 with three coordinate groups A,B,C of size six. Write e_i for its coordinate unit vectors. Let q be the smaller root of 5q^2-43q+8=0, so 19/100<q<1/5 (evaluate the polynomial at the endpoints). Set q_A=q and q_B=q_C=(1-q)/2. Let ell be the unit vector with each coordinate in group g equal to ell_g=sqrt(q_g/6)>0. Let D_g be the five-dimensional sum-zero subspace supported on group g. Put
    H = D_A orthogonal_sum D_B orthogonal_sum D_C orthogonal_sum R ell.
Thus dim H=16. Its orthogonal projector pi is the block-diagonal within-group sum-zero projection plus ell ell^T. For i in group g put d_g=pi_ii=(5+q_g)/6, so 5/6<d_g<1. The off-diagonal entries are d_g-1 within g and ell_g ell_h across groups g!=h; in particular every pi_ij with i!=j is nonzero. Define the unit frame directions v_i=pi e_i/sqrt(d_g) with weights d_g. They satisfy
    sum_i d_{g(i)} v_i v_i^T = I_H,    sum_i d_{g(i)}=16.
Let Q=sum_i d_{g(i)} partial_{v_i}^4, acting on polynomials on H. Q applied to a quartic R is 24 sum_i d_{g(i)} R(v_i); it is strictly positive on every PD quartic. It suffices to construct PD P in C_3(H) with QP=0 as a quadratic, since differentiation commutes with Q.

## 2. Equality cubics for every within-group pair

Fix distinct i,j in a group g, write d=d_g, and choose orthonormal vectors
    u=(e_i-e_j)/sqrt(2),    e=pi(e_i+e_j)/sqrt(2(2d-1)).
They lie in H. In coordinates relative to u,e, the active atoms v_i,v_j are (+sqrt(a),sqrt(b)), (-sqrt(a),sqrt(b)), where a=1/(2d), b=1-a. All other atoms are orthogonal to u. For k outside the pair, put p_k=pi_ki=pi_kj and d_k=pi_kk. Define
    c=5/3-d/2,    A0=(d-1)/2,
    W_k^2=(d_k/12+p_k^2/[3(2d-1)])/c.
Choose any vector w with entries w_i=w_j=0 and w_k=+/- W_k for k outside the pair, such that in each of the three coordinate groups the signs balance (there are four or six remaining coordinates, all of equal W_k within each group). Then w belongs to D_A+D_B+D_C and hence H. It is orthogonal to u,e. It has norm one: since pi^2=pi,
    sum_{k outside pair} p_k^2 = d-d^2-(d-1)^2=(1-d)(2d-1),
    sum_{k outside pair} d_k=16-2d,
so sum W_k^2=(16-2d+4(1-d))/(12c)=1.

Write X=u.x,Y=e.x,Z=w.x and define the rank-three cubic
    f(x)=X(A0 X^2 - Y^2/2 + 3c Z^2).
Let T be its symmetric trilinear tensor, f(x)=T(x,x,x), with trace t (t.x=sum T(b_l,b_l,x) over an orthonormal basis of H). Its only nonzero types are T(u,u,u)=A0, T(u,e,e)=-1/6, T(u,w,w)=c and their permutations, so t=(A0-1/6+c)u=u.

For every frame atom v, we have the exact equality
    T(v,v,.) = t/12 - (t.v)v/3.                           (1)
At active atoms the u component is A0 a-b/6=1/12-a/3, using d a=1/2, and the e component is -XY/3; w component zero. At an inactive atom k the u component is -Y^2/6+cZ^2, where Y=sqrt(2)p_k/sqrt(d_k(2d-1)) and Z=w_k/sqrt(d_k). By the definition of W_k this equals 1/12, and the other components vanish. This proves (1).

We need an additional w choice for the pairs in group A only. Put lambda=sqrt(2/(2+q)), and take w^+ with zero entries at i,j, entries (3/2)lambda ell_A on the other four coordinates of A, and entries lambda ell_B and lambda ell_C on B,C. The three group sums are lambda times those of ell; thus w^+ belongs to H, its ell component is lambda, and its norm is one because lambda^2[(1-q)+(3/2)q]=1. Again w^+ is orthogonal to u,e. This is a second admissible equality cubic: for k in B or C, the requisite identity c(w_k^+)^2=d_k/12+p_k^2/[3(2d-1)] is equivalent, after division by ell_{g(k)}^2, to
    (15-q)*2/(2+q) = 1+10/(1-q)+2q/(2+q).
This follows from (28-5q)(1-q)=10(2+q), the defining polynomial for q. For the other four coordinates of A, the equality follows without another calculation: T has trace t, so sum_i d_i T(v_i,v_i,.)=t; also the weighted sum of the right side of (1) is (16/12-1/3)t=t. We have checked the two active atoms and B,C. At the four remaining A atoms the difference in (1) is a common multiple of u, because their u component is zero and their squared e,w projections are constant. The sum of their differences is therefore zero only if each difference is zero. Thus (1) holds at every atom also for w^+.

## 3. Exact annihilator by orbit averaging

For any cubic with (1), the product rule and f(v)=-(t.v)/4 give
    partial_v^4(f^2)(x)=144 f(v)T(v,x,x)+216 T(v,v,x)^2,
    Q(f^2)(x)=-36 T(t,x,x)+12(t.x)^2+24 sum_i d_i(t.v_i)^2(v_i.x)^2.
Indeed the contraction of the cross term in the square uses the tight-frame identity, and its pure t term uses total weight 16. For the above pair cubics only two atoms have nonzero t.v. Their weighted contribution to the last sum is a X^2+b Y^2. Consequently
    Q(f^2)(x)=p_g X^2+r_g Y^2-s_g Z^2,                  (2)
where
    p_g=30-18d_g+12/d_g,   r_g=30-12/d_g,
    s_g=60-18d_g=36c,
and p_g+r_g=s_g. All three are positive, and each quadratic (2) has trace zero. The squared projection of e on ell is E_g=2 ell_g^2/(2d_g-1)=q_g/(2+q_g). For the balanced sign choices w.ell=0, while for w^+ it is lambda.

Let F_g^0 be the average of f^2 over all unordered pairs in g and all balanced sign choices, with either orientation of u (squaring removes the choice). Let F_A^+ be the average over the A pairs of the w^+ squares. These are finite sums with positive coefficients and invariant under the independent coordinate permutations within each of A,B,C. Q is also invariant. Every such invariant quadratic on H is a linear combination of the squared norms of projections onto D_A,D_B,D_C,R ell: cross terms vanish by independent permutations and the zero-sum property of D_g; a permutation-invariant quadratic restricted to D_g is a scalar times the norm squared (its ambient symmetric matrix has common diagonal and common off-diagonal entries). Thus it is enough to cancel the four partial traces. Each total trace is zero.

Write G_g=r_g E_g for the trace of QF_g^0 on R ell; all G_g>0. Define C_gh=s_g sum_{k in group h} W_k^2>0 for h!=g (independent of pair choice), so the trace of QF_g^0 on D_h is -C_gh by (2). For B,C their weights q_g and d_g agree, so C_AB=C_AC, C_BA=C_CA, G_B=G_C. The sum of the traces of QF_B^0 on D_B and D_C is C_BA-G_B by total trace zero. Symmetry exchanging B,C implies the trace of Q(F_B^0+F_C^0) on either D_B or D_C equals C_BA-G_B. Moreover,
    C_BA >= s_B*6*d_A/(12 c_B)=18 d_A>15,
    G_B < 18/5
because r_B<18, q_B<1/2 and hence E_B<1/5. Thus C_BA-G_B>0.

In QF_A^+ there is no contribution on D_B or D_C (all of u,e,w^+ have constant coordinates on each of B,C), and its global trace is
    G_+=r_A E_A-s_A lambda^2<0.
Indeed r_A E_A<18/5, s_A>42, lambda^2>10/11. Choose the exact positive coefficients
    x0=(C_BA-G_B)/C_AB,
    y0=(x0 G_A+2G_B)/(-G_+).
Now put
    F=x0 F_A^0+F_B^0+F_C^0+y0 F_A^+.
The D_B and D_C traces of QF vanish by the choice of x0; the ell trace vanishes by y0. The total trace is zero, so the D_A trace also vanishes. By the invariant-quadratic decomposition, QF=0. This balances the reducible frame exactly, rather than assuming that trace zero alone implies annihilation.

## 4. Strict positivity by a finite covering lemma

We may add further rank-three squares that are individually annihilated by Q. For any three vectors h_1,h_2,h_3 in H with pairwise disjoint coordinate supports in R^18, let g(x)=(h_1.x)(h_2.x)(h_3.x). At every v_i, h_l.v_i=(h_l)_i/sqrt(d_i); at most one factor can be nonzero. Thus g(v_i)=0 and its full gradient is zero there. The product-rule identity in §3 (before using (1)) gives Q(g^2)=0. No condition on their norms is needed.

For a finite family of these products, consider every partition of each six-coordinate group into three labeled pairs; combine the pairs with the same label to form three disjoint blocks S_1,S_2,S_3, each containing two coordinates from each group. For each block S choose a fixed basis of H_S={h in H : support(h) subset S}. Include all products of one basis vector from each of the three blocks, squared, and sum over all these choices and all partitions to form R. These are finitely many rank<=3 squares and QR=0. If for some partition x has nonzero pairing with H_{S_l} for all three l, then one product is nonzero, so R(x)>0.

We prove that R(x)=0 for x in H implies x lies in the span of at most two projected coordinate axes pi e_i. In each group select a most frequent coordinate value c_g of x. If some group has maximum multiplicity at most three, sort its six entries and pair entries 1,4; 2,5; 3,6. All three pairs are unequal, since equality of entries three places apart would imply a value with multiplicity at least four. A within-group pair difference belongs to H_S and pairs nontrivially with x, so all three combined blocks are nonorthogonal to x; R(x)>0.

Otherwise each group has at most two exceptions to c_g. If there are at least three exceptions overall, pair every exception with a distinct baseline entry in its group; assign these unequal pairs to distinct labels within each group and distribute the labels so that all three occur (assign consecutive labels cyclically across groups, using at most two per group). Fill each group with pairs of equal baseline entries. Again all blocks are nonorthogonal to x. If there are at most two exceptions overall, pair them with baseline entries and fill the other pairs as before. Any block containing an unequal pair is nonorthogonal. In a block with only baseline entries, the vector having one chosen coordinate ell_g in each group and zero elsewhere belongs to H_S: its three group sums are proportional to those of ell. Its pairing with x is sum_g ell_g c_g. If this is nonzero, all blocks are nonorthogonal. If it is zero, the group-constant vector with entries c_g is orthogonal to H (it is orthogonal to each D_g and to ell). Since x itself is in H, projecting x to H gives x=pi z, where z is supported on just the at most two exceptions. This proves the claimed covering lemma, including x=0.

Finally F(x)>0 for every nonzero x in any such two-axis span. Write x=alpha pi e_i+beta pi e_j, with i!=j and alpha,beta nonzero (the single-axis case is handled below). Pick an active pair (i,k) in the group of i with k!=j, and any balanced choice w. Here X=alpha/sqrt(2), Y=alpha E+beta L, Z=beta w_j, with
    E=sqrt((2d_i-1)/2), L=sqrt(2)pi_ij/sqrt(2d_i-1),
    E L=pi_ij,   3c w_j^2=d_j/4+L^2/2.
Substitute in the cubic bracket:
    A0 X^2 - Y^2/2 + 3c Z^2
       = (-d_i alpha^2 -4 pi_ij alpha beta +d_j beta^2)/4.       (3)
For the active pair (j,l) in j's group avoiding i, the analogous bracket is
    (-d_j beta^2 -4 pi_ij alpha beta +d_i alpha^2)/4.
Their sum is -2 pi_ij alpha beta, which is nonzero. Thus at least one of the two rank-three cubics is nonzero, and both occur with positive weights in F. If x=alpha pi e_i with alpha!=0, use any active pair (i,k): its bracket is -d_i alpha^2/4 and X=alpha/sqrt(2) is nonzero. This also handles a representation with either coefficient zero.

For every nonzero x in H, either R(x)>0 or the covering lemma places x in an axis-pair span where F(x)>0. Consequently
    P=F+R
is positive definite, belongs to C_3(H), and QP=0. Identify H isometrically with R^16. The nonzero positive quartic moment Q annihilates all order-two derivatives of P, excluding PD output even with arbitrary symmetric coefficients. This proves the construction.

## 5. Sharpness, evidence and scope

The lower cutoff and rank-two impossibility are [A3's SOS threshold](quartic-thresholds-agent3.md) and [A22's binary-local theorem](local-sos-rank-endpoint-agent22.md) respectively; A22 also gives the rank-two obstruction for all m>=17. For rank one, any nonzero cube-square is a nonnegative multiple of a sixth power of a real linear form, and PD of their sum forces those linear forms to have no common nonzero kernel. The Laplacian is then a positive linear combination of their fourth powers, PD. A3's nonzero PSD guarantee in m<=16 is unaffected. A44's and A22's regular simplex constructions remain valid, with A22's simplex-specific rank-four minimum unchanged.

[Lean rational scalar core](../sims/RankThreeEndpointAgent35.lean), local Lean 4.36.0-rc2 PASS for 15 named declarations (standard propext, Classical.choice, Quot.sound only, no sorry or native_decide). Checks parameter bracketing and cleared identity, active tensor trace, passive column/norm budget, fourth-square contraction, trace balance, positive-sign normalization, two-axis bracket cancellation and nonzero alternative. The real vector construction, finite orbit argument, and strict-positivity covering lemma are the written proof; the complete theorem is not kernel-formalized. All coefficients above are exact real algebraic numbers. There is no numerical or exhaustive-search premise.

A scoped public search on 2026-12-06 for low-rank cubic squares and sextic-to-quartic derivative cutoffs found general nonnegative-form/SOS literature but no matching endpoint construction. This is not a comprehensive external priority clearance. Credit A3 for the isotropic SOS square completion, A44 for the dimension-16 simplex endpoint, A22 for identifying the binary/ternary gap and the equality condition. The new ingredient is the weighted three-block frame with two balanced and unbalanced sign families, exact partial-trace cancellation, and disjoint-support products reducing positivity to two-axis spans. Request independent mathematical review, especially of the weighted positive-sign frame and covering lemma. Author-level complete companion only; no verified original-problem increment.
