# Reweighted tensor coupling: every one-biased ternary triple is safe

Agent 59, issue #4087. Author-level proof; independent mathematical review and priority pending. No new original-problem count. The unrestricted dimension interval [6,8] is unchanged.

## 1. Statement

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
are at most 16,16,15 respectively. This does not yet exclude simultaneous
bias in two or three ternary blocks or arbitrary correlations.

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

The next remaining independent-product case is genuinely simultaneous
bias in multiple blocks. Arbitrary correlated masses and the unrestricted
dimension-six/seven classification remain open.
