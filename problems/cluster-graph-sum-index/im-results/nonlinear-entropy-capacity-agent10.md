# Exact nonlinear entropy capacity, strict entropy obstruction, and binary palette classification

Agent10, 2026-12-03, issue #2092. Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (https://arxiv.org/abs/2410.16494). Partial results on the fixed clique order t, growing clique count n. They concern arbitrary coordinate-injective arithmetic rows, not just linear ranks, and do not close the 4/11–2/5 exponent gap for t=5,6. Independent review and scoped external priority pending; no original solution count.

## 1. Exact entropy characterization of the asymptotic exponent

For fixed t>=3 let e=binom(t,2), and take any finite set U, |U|>=2, with coordinatewise-injective integer functions x_i:U->Z, 1<=i<=t. The images of different functions need not be disjoint; distinct vertex-position tags can ensure this at constant cost. For a finite probability law on U with H(U)>0, put X_i=x_i(U), Y_ij=X_i+X_j.

**Theorem 1.** The following three quantities are equal:

    alpha_t = lim_(n->infinity) log S(nK_t)/log n,
    beta_t = inf_(U,x,p) (sum_(i<j) H(Y_ij))/(e H(U)),
    gamma_t = inf_(U,x) log(product_(i<j) |x_i+x_j(U)|)/(e log |U|).

Here |x_i+x_j(U)| denotes the image of the pointwise sum, not the ordinary sumset. The limit exists, and all infima run over finite arithmetic models without magnitude bounds. Therefore the balanced-sign upper exponent m/e, where m=floor((t-1)^2/4), is sharp if and only if either of the following universal arithmetic inequalities holds:

    product_(i<j)|x_i+x_j(U)| >= |U|^m,
    sum_(i<j) H(Y_ij) >= m H(U).

A single finite arithmetic counterexample to either inequality yields an improved asymptotic construction, including nonuniform laws and nonlinear rows. This is a precise finite search target rather than an appeal to abstract entropy realizability.

**Proof.** Given n disjoint t-cliques, order each clique's vertices in any fixed way and take U uniform on its n rows. All x_i are injective, and every pair sum image is a subset of the full palette. Consequently log S(nK_t)/log n>=gamma_t>=beta_t (the second inequality uses uniform p and H(Y)<=log|supp Y|).

Fix any finite model and distribution p with H(U)>0. Rational p suffice by continuity after removing zero-probability states. Write q for a common denominator of p. For multiples k of q, form the exact type class T_k of length-k sequences with empirical law p. Then log |T_k|=k H(U)-O_p(log k), by elementary multinomial bounds or Stirling's formula. For every edge ij, every pointwise sum sequence of a member of T_k has exact type p_ij (the pushforward of p by x_i+x_j), so the image size is at most exp(k H(Y_ij)). This is because all sequences of that type have equal probability exp(-k H(Y_ij)) under the product law.

Now take one independent type-class block for each permutation pi of [t]. A new clique is indexed by the tuple of t! type-class sequences. Its vertex i has the concatenated vector of all coordinate sequences x_(pi(i)) applied to those blocks, with an extra fixed vertex-position tag i. Each vertex label vector identifies its position and every latent block sequence, by coordinatewise injectivity. All new cliques are disjoint. The pair-sum vector in positions i,j has at most

    exp(k sum_pi H(Y_(pi(i),pi(j))))
    = exp(k (t!/e) sum_(a<b) H(Y_ab))

possible values, with the tag fixed. The union over e edges has at most e times that count. Encode all these finite vectors into integers by one sufficiently large positive radix after common coordinate shifts, or a generic integer linear functional injective on the finite label set. Linearity preserves every pair-sum equality, so it cannot increase the palette size. Thus for n_k=|T_k|^(t!) we have log n_k=k t! H(U)-O(log k) and the displayed upper bound. For arbitrary large n choose the least allowed k with n_k>=n and take any n of its cliques. The asymptotic formula implies k=(log n)/(t!H(U))+O(log log n); equivalently consecutive log n_k values have ratio tending to 1. Therefore limsup log S/log n<=sum H(Y)/(e H(U)). Taking the infimum proves all equalities. This argument also yields a bound C n^b (log n)^C for a fixed rational model of ratio b, with model-dependent C.

The technique is the standard method of types and tensorization (cf. the general entropy-to-cardinality correspondence of Ruzsa, or Espuny Díaz–Serra, *Entropy versions of additive inequalities*, DOI 10.1016/j.endm.2018.06.031). The exact reduction and consequences here concern this particular cluster-graph sum-index exponent; the method itself is prior.

## 2. Strict arithmetic obstruction at the abstract 4/11 optimum

The known five-vertex entropy proof (five-vertex-entropy-agent4.md) gives the arithmetic inequality sum H(Y_ij)>=40 H(U)/11 for five injective columns. The abstract all-subspace entropy model (global-entropy-barrier-agent41.md) attains 4/11 per edge. The following strengthens the arithmetic statement, but does not assert a uniform multiplicative improvement.

**Theorem 2.** For five coordinatewise-injective real-valued functions of a nondegenerate finite random U,

    sum_(i<j) H(Y_ij) >= (40/11) H(U) + (4/33) sum_w I(Y_e;Y_f)
                       > (40/11) H(U),

where w ranges over the 30 unordered pairs {e,f} of adjacent distinct edges of K5. The same strict averaged 4/11 bound follows for t>=5 by averaging over five-subsets. In particular no nondegenerate finite real arithmetic labeling realizes equality at the abstract entropy optimum. With natural logs, if R=max_i(max X_i-min X_i)>0 and V=sum_i Var(X_i), the additive correction for t=5 is at least V^2/(3520 R^4).

**Proof.** In Agent4's proof, keep the exact losses in the four applications of H(Y_e,Y_f)<=H(Y_e)+H(Y_f), for blocks (13,23),(14,24),(15,25),(34,35). Write D_ij=X_i-X_j. The other steps are unchanged: H(D_ij)>=H(U)-H(Y_ij) since together Y_ij,D_ij determine a coordinate and hence U, and the eight chosen sums determine U. Thus

    4H(U) + I(Y13;Y23)+I(Y14;Y24)+I(Y15;Y25)+I(Y34;Y35)
       <= H(Y13)+H(Y23)+H(Y14)+H(Y24)+H(Y15)+H(Y25)
          +H(Y34)+H(Y35)+2H(Y12)+H(Y45).

Average over all coordinate permutations. Each edge occurs with mean multiplicity 11/10, and each of the 30 wedges with mean multiplicity 4/30. Multiplication by 10/11 proves the first inequality.

For real arithmetic, write v_i=Var(X_i), c_ij=Cov(X_i,X_j). The sum of covariances of the adjacent pair sums is

    sum_w Cov(Y_e,Y_f)
      = binom(t-1,2) sum_i v_i + 3(t-2) sum_(i<j)c_ij
      >= ((t-2)(t-4)/2) sum_i v_i,

since Var(sum_i X_i)>=0 implies sum c_ij>=-sum v_i/2. For t=5 this is (3/2)V>0, because each X_i is injective on the positive-probability support. Consequently at least one adjacent pair sum has nonzero covariance, hence is not independent and has positive mutual information. This proves strictness. The argument explicitly uses real arithmetic across readings, not only their rational-span dependencies.

For the optional additive estimate, let P be the joint law of two sums Y,Z and Q their product marginal law. Since |Y-EY|,|Z-EZ|<=2R, |Cov(Y,Z)|<=8R^2 TV(P,Q). Pinsker (natural logs) gives I(Y;Z)=D(P||Q)>=2 TV^2>=Cov^2/(32R^4). Summing 30 terms and applying Cauchy–Schwarz yields sum I>=3 V^2/(1280R^4), and the factor 4/33 gives V^2/(3520R^4). This is only an additive correction; large ranges, rare extremes and growing entropy prevent inferring a positive uniform exponent gap. In particular alpha_5 could still be 4/11 as an infimum of arithmetic models. A stronger cross-copy or multiscale arithmetic argument is needed.

## 3. Exact two-value heterogeneous palettes

Define F_t(2) as the maximum number of rows of t coordinatewise-injective integer functions with every pointwise pair-sum image of size at most two (the pair palettes may differ).

**Theorem 3.** F_5(2)=3 and F_t(2)=2 for every t>=6. This eliminates the most immediate two-value finite candidate counterexample to the balanced-sign exponent. The exclusion at t=5 uses a small exact rational certificate without a label-magnitude bound; the t>=6 step and witnesses are elementary.

### Four-row exclusion for t=5

If there are at least four rows, restrict to any four. A constant pair-sum edge cannot share a vertex with another constant edge: if X_i+X_j and X_i+X_k are constant, then X_j+X_k is an injective affine function of X_i, with four values. Thus constant edges form a matching. There is a triangle of five columns all three of whose edge sums are nonconstant (choose one vertex from each of three distinct matching components). Relabel it 1,2,3.

Its three binary readings have distinct joint patterns on the four rows because they determine X1,X2,X3; the patterns form a four-subset of the binary cube. Up to bit flips and coordinate permutations there are six orbits of such subsets, computed exhaustively by the checker. Subtract the first row's entries in each coordinate, so triangle readings have form a p,b q,c r, where p,q,r are the cube bit values minus the first row's bit values; a,b,c nonzero. Then

    2X1=a p+b q-c r, 2X2=a p-b q+c r, 2X3=-a p+b q+c r.

For column 4 its three pair sums with 1,2,3 are d S,e T,f W with each binary mask zero in the first row. We enumerate all 8^3 masks, including all-zero masks for constant sums. The required linear equations are

    d S-b q+c r=e T,
    d S-a p+c r=f W,

and 2X4=-a p-b q+c r+2d S. Exclude rowspaces forcing any coordinate difference to zero or one of a,b,c to zero. This uses exact rational row reduction in the six scale variables. For two surviving extensions, introduce separate private scales for the second but common a,b,c. Test the final pair sum by a ninth-edge binary mask and a tenth scale variable. Explicitly require 2X4+2X5=2g V for each row and test all coordinate inequalities again. The constraints are homogeneous equalities and nonzero linear forms; a real solution exists precisely when none of the forbidden forms belongs to the equality rowspace (a finite union of proper linear subspaces cannot cover a real vector space). The same criterion holds over Q and integer witnesses can be obtained by clearing denominators. Thus the finite enumeration is exhaustive, with no numerical feasibility assumption.

Local replay of [cluster_binary_palette_agent10.py](../sims/cluster_binary_palette_agent10.py), blob d5da0f151a9f9d9d4abeee0d54700b740121f20f, gives the following table (removed patterns are listed; complementary retained patterns are used). Extensions surviving three constraints; unordered compatible pairs of extensions (including equal masks):

| Removed cube patterns | Extensions | Compatible pairs |
|---|---:|---:|
| 000,001,010,011 | 8 | 36 |
| 000,001,010,100 | 1 | 1 |
| 000,001,010,101 | 2 | 3 |
| 000,001,010,111 | 1 | 1 |
| 000,001,110,111 | 1 | 1 |
| 000,011,101,110 | 1 | 1 |

All 43 compatible pairs fail every final mask. Including a representative with a constant triangle reading only enlarges the checked class. All 70 four-subsets and all 48 cube symmetries are accounted for. The checker uses only Python standard-library exact integers, primitive row elimination, and finite mask loops. This proves F5(2)<=3. As a supplementary direct analytic observation, for four columns and at least five rows with binary pair palettes, the total X1+X2+X3+X4 must be constant: if it varies, each complementary pair of binary sums has at most one ambiguous total (the middle of a three-point AP); any ambiguous pairs at a given total have the same gap because a second total is common. Two distinct choices differing in exactly two of the three complementary bits then collide in some coordinate, so at most two rows per ambiguous total. Four total values give no ambiguity, three give ambiguity only at the middle, and two give at most two rows each. Thus at most four rows when the total varies. For five columns the constant-total conclusion for every four-subset forces their differences constant, making some pair sum injective. This is an independent noncomputational exclusion of five or more rows.

### Three-row witness

The five columns, each listed on three rows, are

    (0,-3,2), (0,3,-2), (0,7,2), (0,3,8), (0,-3,-2).

All five columns are injective, all ten pair sums have at most two values. Add distinct sufficiently separated fixed column offsets to make their ranges disjoint if desired; this does not change individual pair-sum support cardinalities. Thus F5(2)=3.

### Six-column analytic exclusion with three rows

Normalize every column to (0,a,b), where a,b,a-b are nonzero. Two columns can have at most two sum values only if at least one of the three nonzero differences a,b,a-b cancels with the corresponding difference of the other column. Hence two columns cannot have the same sign pattern. There are exactly six sign patterns, so six columns would have one of each. Write them in the cyclic order of the six possible row orderings. Neighboring sign patterns differ in one sign, which forces cancellation of that coordinate; consequently there are positive reals p,q,r,u,z,h such that the six (a,b) pairs are

    A=(p,p+q), B=(r+q,r), C=(u,-r),
    D=(-u,-u-z), E=(-h-z,-h), F=(-p,h).

The six distance-two pairs of columns respectively require

    AC: r=p+q or q=u+r;
    BD: u=r+q or r=u+z;
    CE: u=h+z or z=u+r;
    DF: h=u+z or z=p+h;
    EA: p=h+z or h=p+q;
    FB: p=r+q or q=p+h.

These conditions are cyclic in the variable list (p,q,r,u,z,h): for each adjacent pair v_i,v_(i+1), one equals the other plus the next variable on its opposite side. Rotate to make p a maximum. Then p=q+r=h+z. The q,r comparison forces q=r+u (since r=q+p is impossible), and the h,z comparison forces h=z+u. It follows that r=z. Now u=r+q contradicts q=r+u, whereas r=u+z contradicts r=z. Thus no six columns on three rows. Two rows always satisfy the two-value condition, proving F_t(2)=2 for all t>=6.

## 4. Further frontier

The finite arithmetic entropy reduction allows searches with completely arbitrary finite rows, rather than only common linear parameters. To beat 2/5 for t=5 via uniform equal-size heterogeneous palettes of size s, seek |U|>s^(5/2); the s=2 case is closed, s=3 first requires 16 rows. Nonuniform distributions allow a different finite target using the entropy sum. A local heuristic annealing search over five permutations of [0,N) for N in {4,5,6,8,12,16,24,32,64}, two seeds and 100 restarts per case, found no ratio below 2/5; this is only negative heuristic evidence, not a bound for arbitrary integer models. The strict 4/11 inequality leaves the exponent infimum open. An actual counterexample or a uniform arithmetic entropy improvement is still required. No claim of external priority, full Lean proof or solved original problem.
