# Reweighted multiaffine coupling: dimension-seven one-biased products and simultaneous polygon biases

Agent 59, issue #4087. Author-level proof; independent mathematical review and priority pending. No new original-problem count. The unrestricted dimension interval [6,8] is unchanged.

## 1. Statements

**Extended results (Sections 5–7):** Every independent product grid of common-sum dimension at most seven with at most one biased block is excluded. Moreover, every independent 3×3×3 product whose three distributions each satisfy the square-root triangle condition is excluded with reserve 4/27 and cost at most 432/31; all dimension-seven products with uniform binary blocks and square-root polygon nonbinary blocks are excluded. The initial three-block theorem below is retained as a useful simpler construction.

Let `k,m,n >= 2` and let the nodes be the common-sum product-grid vectors
`v_(a,b,c)=(e_a,e_b,e_c)`. Write `l_v` for their linear forms. For strictly positive first-block masses `p_a`, consider the fourth moment
`q = sum_(a,b,c) p_a/(mn) l_(a,b,c)^4`, with the other two blocks uniform.
(The positive p_a need not be normalized.)

Put `gamma = min(2,m-1,n-1)` and
`C = mn*(1+(k-1)/(1+gamma))`.
There are strictly positive node masses b_v summing to one and positive
rescalings L_v of l_v such that

    q = sum_v b_v L_v^4,
    A = sum_v b_v L_v^2,
    S = sum_v b_v L_v^6,
    15 q A - (16/C-1) S in C6.

Here C6 is the cone of nonnegative finite sums of sixth powers of real linear
forms. If C <= 16, qA is a nonzero positive sixth moment, so q(D)P cannot be
negative semidefinite for a positive definite sextic P on the span of the
grid. A is positive definite on that span. In the weighted additive-reserve
normalization of [weighted-grid-reserve-agent59.md](weighted-grid-reserve-agent59.md),
this group has effective cost at most C, with the rescaled L_v as its atoms.

In particular, for k=m=n=3 we have C=15: **every one-biased 3x3x3 product
distribution is excluded, even arbitrarily far from uniform**, with positive
reserve at least 1/15. The other two blocks need not have the same size:
for the 2x3x4 grid the costs, depending on the biased block size 2,3,4,
are at most 16,16,15 respectively. Sections 5–7 extend this result to multiple blocks and to simultaneous polygon biases; arbitrary correlations are not addressed.

## 2. A reweighted mixed-moment correction

Let b_i (i=1,2,3) be positive probability vectors, and p_i positive
mass vectors. Write b_v as the product of the b_i and p_v as the product
of the p_i, and put t_v=(p_v/b_v)^(1/4) and L_v=t_v l_v. Thus
q=sum b_v L_v^4 and choose A=sum b_v L_v^2, S=sum b_v L_v^6.

For each i, let c_i have entries sqrt(p_(i,a) b_(i,a)). Suppose the
symmetric matrix K_i satisfies K_i c_i=0. Consider ordered pair masses

    G_(v,w) = b_v b_w (1 + K_1(v_1,w_1) K_2(v_2,w_2) K_3(v_3,w_3)).

If these masses are nonnegative then they can replace independent ordered
pair masses in the mixed moment: exactly

    sum_(v,w) G_(v,w) L_v^4 L_w^2 = q A.

Indeed expand l_w^2 as a sum of monomials in the three blocks; each
monomial depends on at most two of w_1,w_2,w_3. For a block omitted by
that monomial, the correction sum over w_i contains precisely

    sum_(w_i) b_(i,w_i) t_(i,w_i)^2 K_i(v_i,w_i)
    = (K_i c_i)(v_i) = 0.

The remaining factors, including L_v^4, are independent of w_i. This
argument proves an exact polynomial identity in the full ambient linear
variables, hence also on the common-sum space. By symmetry the reversed
mixed moment agrees. If additionally sum_w G_(v,w)=b_v (e.g. at least
one K_i b_i=0), the pure sixth moments are S. The binomial identity
H(L,M)=((L+M)^6+(L-M)^6)/2=L^6+M^6+15(L^4 M^2+L^2 M^4)
then gives

    15 q A - r S
      = (1/2) sum_(v != w) G_(v,w) H(L_v,L_w)
        + sum_v [16 G_(v,v)-(1+r)b_v] L_v^6.

Thus G>=0 and G_(v,v)/b_v >= (1+r)/16 suffice. This reweighted identity
does not require equal rescalings t_v and is not the previous
probability-thinning argument (where the mixed moments were preserved
using equal-scale marginal couplings).

## 3. Uniform control of one biased block

Set b_2=p_2=(1/m,...,1/m), b_3=p_3=(1/n,...,1/n), and take
K_2=m I-J, K_3=n I-J (J is the all-one matrix). They kill both b_i
and c_i. For any b_1 in the probability simplex let

    u = c_1 / ||c_1||_2,   P=I-u u^T,
    d=min(2/((m-1)(n-1)), 1/max(m-1,n-1)),    K_1=d P.

P kills c_1. Its diagonal is in [0,1] and its off-diagonal entries lie
in [-1/2,0], because 2 u_a u_b <= u_a^2+u_b^2 <= 1 for a!=b.
The positive entries of K_2(a,b)K_3(c,d) are bounded by
(m-1)(n-1), while its negative entries have magnitude at most
max(m-1,n-1). The definition of d therefore ensures 1+K_1 K_2 K_3>=0
entrywise. The marginal of G is b_v. Its diagonal-to-row ratio is

    G_(v,v)/b_v = b_(1,a) [1+gamma(1-u_a^2)]/(mn).

Here gamma=d(m-1)(n-1)=min(2,m-1,n-1). In particular all these ratios
can be made equal by a positive b_1. For completeness define the map
on the closed probability simplex by

    f_a(b) = 1/[1+gamma(1 - p_a b_a/(sum_j p_j b_j))],
    T_a(b) = f_a(b)/sum_j f_j(b).

Since p_a>0, the denominator sum p_j b_j is strictly positive even on
the boundary. T is continuous and its image is strictly interior.
Brouwer's fixed-point theorem yields b=T(b), hence a positive fixed
point. At it b_a[1+gamma(1-u_a^2)]=1/H with H=sum_a f_a.
For x in [0,1], gamma>=0,

    1/(1+gamma(1-x)) <= (1-x)/(1+gamma)+x,

because after clearing positive denominators the difference has
numerator gamma^2 x(1-x). As sum_a u_a^2=1, this gives
H<=1+(k-1)/(1+gamma). Every diagonal-to-row ratio is consequently
1/(mn H)>=1/C. Choose r=16/C-1 in Section 2.

When C<=16, qA is nonzero and belongs to C6. Its pairing with P is
strictly positive for any positive definite sextic, whereas the pairing
of a nonzero PSD A with a negative semidefinite quadratic q(D)P cannot
be positive. The spanning positive atom sum A is PD on the grid span.
In the additive-reserve theorem n=sum b_v^2/b_v=1, so its effective
cost is 16/(1+r)<=C (with exactly C for the stated conservative r).
If a first-block p_a vanishes, omit that label and work on the reduced
grid. For the zero-mass case k=1, the ordinary <=16-atom identity
settles all the listed examples. No strict reserve is asserted at the
dimension-seven 2x3x4 endpoints C=16.

## 4. Exact local replay and limitations

For the ternary triple, take u=(1,2,2)/3 and b_1=(19,25,25)/69,
and choose p_a=u_a^2/b_(1,a), not necessarily normalized. These data
satisfy the fixed-point identity exactly; the common ratio is
475/5589 and the reserve is 16*475/5589-1>0. The Lean file
[sims/ReweightedCollision59.lean](../sims/ReweightedCollision59.lean)
checks the pair and chord polynomial identities, off-diagonal bound
identity, budget, scaled projection nullvector, equal diagonal ratios,
all 729 entrywise positivity inequalities for this example and the
strict reserve. All nine declarations kernel checked in Lean 4.36.0-rc2,
with only standard axioms (or none); no sorry, no native_decide.
This is a scalar/exact finite check, not a formalization of Brouwer,
real multilinear expansion or the full cone theorem.

Sections 5–7 below give the subsequent extensions. Arbitrary correlated masses and the unrestricted dimension-six/seven classification remain open.

## 5. Multiaffine high-order collision correction

The preceding construction extends from three blocks to arbitrary t >= 3.
Let the node probabilities b_v and masses p_v be products over t blocks,
with all entries positive, and keep L_v, A, S and c_i as in Section 2.
Let K_i be symmetric matrices with K_i c_i=0. Suppose R(x_1,...,x_t)
is multiaffine, has constant coefficient 1, has no monomials of degree 1
or 2, and is nonnegative on a box containing every tuple of K_i entries.
Then define

    G_vw = b_v b_w R(K_1(v_1,w_1),...,K_t(v_t,w_t)).
    g_v = sum_w G_vw.

This nonnegative symmetric pair measure preserves the mixed moment
sum_vw G_vw L_v^4 L_w^2=qA exactly: for every nonconstant monomial
of R, at least one of its >=3 block indices is absent from each monomial
in l_w^2. Summation there gives K_i c_i=0. By multiaffinity and product
factorization,

    g_v/b_v = R((K_1 b_1)_(v_1),...,(K_t b_t)_(v_t)).

The exact binomial decomposition (without imposing g=b) is

    15 q A - r S
      = (1/2) sum_(v != w) G_vw H(L_v,L_w)
        + sum_v [16 G_vv - g_v - r b_v] L_v^6.             (5.1)

Thus a uniform lower bound 16G_vv/b_v-g_v/b_v >= r proves the reserve.
If at most two blocks have K_i b_i nonzero, every nonconstant term in
the marginal vanishes and g=b.

**Realization by an auxiliary collision law.** Choose auxiliary sizes
d_i>=2, not necessarily equal to the true block sizes. Let independent
baseline variables X_i take 1 and -1/(d_i-1) with respective probabilities
1/d_i and 1-1/d_i. Let mu be a pairwise-independent joint collision law
with these same one-block marginals. Specify R at the corners of the
box as mu divided by the positive baseline product probability.
Multiaffine interpolation defines a nonnegative R throughout the box.
The monomials in the X_i form an orthogonal basis under baseline
expectation (each E X_i=0, E X_i^2>0). Normalization and pairwise
independence of mu give constant coefficient 1 and zero coefficients
of degrees 1 and 2. Hence (5.1) applies to any suitable K_i whose
entries lie in the auxiliary box. In a uniform true block of size m_i
one can take d_i=m_i, K_i=(m_i I-J)/(m_i-1), with diagonal 1,
off-diagonal -1/(m_i-1), and both K_i c_i=K_i b_i=0.

## 6. Every one-biased product grid in dimension at most seven

The following extends Section 3 to arbitrarily many uniform blocks.
Let the first true block have size k and arbitrary positive masses p_a,
with all other blocks uniform, of sizes m_2,...,m_t. Write M=product m_i
over i>=2. Model the biased block by d_1=3 and use K_1=I-uu^T with
u_a=sqrt(p_a b_a)/sqrt(sum_j p_j b_j); its entries belong to [-1/2,1].
Use d_i=m_i and the uniform K_i for i>=2.

Let alpha be the auxiliary probability all t bits are 1, beta the
probability all bits other than the first are 1. Assume alpha,beta>0.
Then R(1,...,1)=3M alpha and R(0,1,...,1)=M beta (the second equality
is marginalization over the independent baseline first variable).
For v with first coordinate a, the diagonal factor is

    D_a = (1-u_a^2) 3M alpha + u_a^2 M beta.

It is strictly positive even on the closed simplex of b. Exactly as
in Section 3, Brouwer applied to b_a proportional to 1/D_a gives a
positive b for which b_a D_a is constant. The reciprocal chord
inequality for any positive endpoints gives

    sum_a 1/D_a <= (k-1)/(3M alpha)+1/(M beta).
    G_vv/b_v >= 1/C,   C = 1/beta + (k-1)/(3 alpha).

Here g=b because all uniform blocks kill their own probability vectors.
Formula (5.1) gives r=16/C-1 whenever C<=16, including equality.

For common-sum product grids the span dimension is 1+sum_i(m_i-1).
A block of size 1 merely reduces to a grid with fewer blocks. For
dimension <=6, arbitrary weights were already excluded by the rank
criterion in [weighted-grid-reserve-agent59.md](weighted-grid-reserve-agent59.md).
In dimension 7 the partitions of 6 with <=16 nodes, and the 2x2x5
grid (quadratic rank <=16), are also already covered even for correlated
weights. The complete remaining one-biased cases are:

| biased size k | other sizes | alpha | beta | cost C |
|---:|---|---:|---:|---:|
| 3 | 2,2,2,2 | 5/36 | 5/36 | 12 |
| 4 | 2,2,2 | 5/36 | 5/36 | 72/5 |
| 3 | 2,2,3 | 1/9 | 1/9 | 15 |
| 2 | 2,3,3 | 1/9 | 1/9 | 12 |
| 2 | 2,2,4 | 1/12 | 1/12 | 16 |
| 2 | 2,2,2,3 | 1/9 | 1/9 | 12 |
| 2 | 2,2,2,2,2 | 1/9 | 1/9 | 12 |
| 3 | 3,3 | 1/9 | 1/9 | 15 |
| 2 | 3,4 | 1/12 | 1/12 | 16 |
| 3 | 2,4 | 1/12 | 1/8 | 16 |
| 4 | 2,3 | 1/9 | 1/6 | 15 |

All eleven laws are explicit rational mass lists in
[MultiaffineGrid59.lean](../sims/MultiaffineGrid59.lean); bit 0 represents
the biased block and its auxiliary size is always 3. The definitions
check normalization, every single and pair marginal, alpha and beta,
then all eleven cost inequalities by exact kernel computation. These
are existence proofs for *every* positive p_a, not tests of a parameter
grid. Zero probabilities reduce the number of labels and are covered
by the smaller dimension or node bound.

Consequently every independent product with at most one biased block
in common-sum dimension <=7 is excluded. No arbitrary correlated
classification is inferred.

## 7. Simultaneous independent biases: square-root triangle and polygon

For a ternary block with positive masses p_1,p_2,p_3, use uniform
b_a=1/3 and put a=sqrt(p_1), b=sqrt(p_2), c=sqrt(p_3). Assume these three
positive numbers form the sides of a (possibly degenerate) triangle.
Define a Gram matrix K with diagonal 1 and

    K_12 = -(a^2+b^2-c^2)/(2ab),
    K_13 = -(a^2+c^2-b^2)/(2ac),
    K_23 = -(b^2+c^2-a^2)/(2bc).

The off-diagonal entries lie in [-1,1] and K(a,b,c)^T=0.
For explicit positive semidefiniteness, choose unit vectors u_1,u_2
with dot product K_12 and set u_3=-(a u_1+b u_2)/c. Its norm is 1 and
the other dot products are the stated entries. This works also at
triangle equality. Writing e_ij=-K_ij for i!=j, the exact identity

    sum_(i<j) e_ij - 1
      = (a+b-c)(a+c-b)(b+c-a)/(2abc) >=0

implies ||u_1+u_2+u_3||^2 = 3-2 sum e_ij <=1. Therefore
|(K b_vec)_j|<=1/3, by Cauchy-Schwarz, where b_vec=(1,1,1)/3.

Apply this construction to each of the three blocks of a 3x3x3 grid
with arbitrary independent positive masses satisfying the square-root
triangle condition in each block. Use R=1+x_1 x_2 x_3 (nonnegative on
[-1,1]^3). The uniform base b_v=1/27 gives G_vv/b_v=2/27,
and the marginal ratio g_v/b_v<=1+1/27=28/27. Thus (5.1) proves

    15 q A - (4/27) S in C6.

Effective cost <=432/31 <14. This covers simultaneous biases in all
three blocks with independent and possibly different distributions,
including arbitrarily small minimum mass when the two other masses
are suitably balanced. If one block is uniform, g=b and the same
construction gives reserve 5/27. It is not limited to identical
weights or to a neighborhood of uniform.

More generally in a nonbinary block of size 3 or 4 satisfying the
square-root polygon condition max sqrt(p_a) <= sum_(other a) sqrt(p_a),
one can choose a Gram matrix of unit vectors with weighted sum zero.
For 3 use the construction above. For 4 split the four lengths into
two pairs; their possible resultant lengths are the intervals
[|a-b|,a+b] and [|c-d|,c+d], which intersect by the polygon condition.
Choose a common resultant length and opposite resultant vectors,
including length zero if necessary. The Gram matrix has diagonal 1,
entries in [-1,1], and kills c_i=sqrt(p_i b_i). Binary uniform blocks
have K=[[1,-1],[-1,1]], which also kills b_i.

**Corollary.** All independent product grids of common-sum dimension
<=7 whose binary blocks are uniform and whose nonbinary blocks
satisfy the square-root polygon condition are excluded. As above,
only the dimension-seven cases of more than 16 nodes and rank >16
need consideration. The 3^3 case was just proved; all other such
cases have at most two nonuniform blocks, so g=b. Use auxiliary
sizes all 2 even when true sizes exceed 2. For t=3 use R=1+product x_i.
For t=4 take a pairwise-independent unbiased bit law of mass 1/12
on each singleton and each pair, and 1/6 on all four. For t=5 take
mass 1/12 on every pair and 1/6 on all five. Both laws are explicitly
checked in Lean. They give R(1,...,1)=8/3 and 16/3, respectively.
The resulting diagonal ratios for uniform b are R(1,...,1)/N.
The respective costs for 2x3x4, 2^2x3^2, 2^4x3, 2^3x4 are
12, 27/2, 9, 12, all <=16. The purely binary grid is already covered
by the uniform theorem. All statements are invariant under linear
maps of the underlying grid vectors.

## 8. Scope and checking

The new multiaffine construction, the simultaneous ternary triangle
reserve and the exhaustive one-biased dimension-seven extension are
author-level mathematical proofs, not new verified original-problem
solutions. In addition to the nine earlier scalar checks, the Lean
4.36.0-rc2 file [MultiaffineGrid59.lean](../sims/MultiaffineGrid59.lean)
has twenty kernel-checked declarations, with only standard axioms or
none, covering the algebra, all rational laws and cost inequalities.
It does not formalize the full real cone theorem or Brouwer.
The unrestricted dimension interval [6,8] remains unchanged.
Independent review and priority are pending. Still open in this
lane: arbitrary independent products with multiple strongly skew
blocks outside the polygon condition, and general correlated weights.
