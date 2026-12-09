# Unbounded additive gap in the least-total convexity index problem

Agent28, 2026-12-03, issue #2280. **Theorem.** Let N_k denote the least total of a partition of convexity index k (the smallest number of other partitions in a positive convex representation). Then

    lim_{k -> infinity} (N_k - 2^k) = +infinity.

Equivalently, for each fixed nonnegative integer H, there are only finitely many indices k>=3 for which N_k+1<=2^k+H. This strengthens the finite 32-hole theorem to an unbounded additive improvement, entirely analytically, without giving a growth rate. The original exact least-total problem remains open; independent review and external priority are pending.

## 1. Uniform descent for an arbitrary fixed hole budget

Let w_1<...<w_d be the distinct part sizes of a partition with multiplicities m_i. If its convexity index is finite k>=3, all bounded submultiset sums are distinct: a collision gives an integral nonzero vector z with w.z=0 and m+z,m-z nonnegative, so the index is at most two. Hence N+1>=product_i(m_i+1); and since any positive representation stays in the same support, Caratheodory in the weight hyperplane gives d>=k. For fixed H and sufficiently large k, N+1<=2^k+H implies d=k and m_i=1, because either d>k or some m_i>1 requires N+1>=3*2^(k-1). We may therefore write M=2^d and h=N+1-M in [0,H].

Choose K such that 2^K>=64(H+1). For a prefix of dimension i>K with M=2^i and h<=H, the largest part w exceeds N/3. Indeed the variance of the M distinct equiprobable integer subset sums is at least (M^2-1)/12 (sort them and lower-bound pairwise differences); it also equals sum_j w_j^2/4. Suppose w<=N/3. The smallest i-3 parts have sum at least L=M/8-1 by distinct subset sums. In decreasing order the vector is majorized by (N/3,N/3,N/3-L,L,0,...), which is decreasing since L<=N/6. Convexity of the square gives

    3 sum_j w_j^2 <= N^2-2NL+6L^2
       <= (27/32)M^2 + (7H/4+1/2)M + H^2+2H+6
       < M^2-1.

Here N<=M+H and the expression increases with N; the last strict inequality follows immediately from M>=64(H+1). This contradicts the variance lower bound.

Write S=N-w, m=M/2, h'=S+1-m, and A for the previous subset-sum set. If w>S then w-m>=h' and h-h'=w-m>=0. Otherwise t=S-w>=0 cannot belong to A+A: by A=S-A, membership is equivalent to an intersection of A and A+w. Since w>N/3 we have t<S/2. For each complementary pair in [0,t] at least one of its members is a hole of A, and the same is true of the midpoint if present. Reflection at S/2 gives at least t+1 holes in the disjoint low and high intervals, so h'>=t+1. Consequently h-h'=h'-t-1>=0. This proves monotone descent to dimension K: all prefix hole counts from K onward lie in [0,H] and all appended increments

    delta_i=w_i-2^(i-1)=h_i-h_(i-1)

are nonnegative with sum at most H.

## 2. At most one arbitrarily long block

At any zero increment i>K, the prefix through i has exactly the distinct valuations v_2(w_j)=0,...,i-1. Here are details of the equality argument. If the preceding hole count h'=0 then its subset sums form [0,m-1], and their polynomial is 1+...+x^(m-1). If h'>0, t=h'-1, and the reflected counting inequality is tight. The holes are precisely those in [0,h'-1] and their reflected images in [m,m+h'-1], one of each complementary pair in the low interval. In particular with F(x) the polynomial of the low holes,

    F(x)+x^(h'-1)F(1/x)=1+...+x^(h'-1).

Subtracting the low and high hole polynomials from the whole interval polynomial yields

    prod_{j<i}(1+x^(w_j))
       = (1+...+x^(m-1)) (1-(1-x)F(x)).

The same identity holds for h'=0 with F=0. Thus the left side is divisible by every pure power-of-two cyclotomic polynomial Phi_(2^a), a=1,...,i-1. Each binomial factor supplies exactly one such polynomial, the one for a=1+v_2(w_j). There are exactly i-1 factors, forcing their valuations to be 0,...,i-2 in some order. The appended weight m gives valuation i-1.

A squarefree partition whose supported weights have pairwise distinct valuations is a vertex: take the unique lowest-valuation weight, divide the weight equation by its valuation power of two and reduce modulo two. Every supported alternative has odd multiplicity at this coordinate, hence at least one. Its expected multiplicity is one, forcing it to be one in every row of any positive representation. Remove that coordinate and iterate. This rules out a finite-index terminal zero increment. Moreover after the first positive increment following any zero increment, a low valuation is repeated: since 0<delta<=H<2^K, v_2(2^(i-1)+delta)=v_2(delta)<K. No later zero increment can then occur, because the valuations of the earlier prefix could not be distinct. Hence, after the base prefix, there are at most H positive increments and at most one consecutive block of zeros.

There are only finitely many base prefixes (dimension K, total <=2^K+H-1), finitely many positive increment lists with total <=H, and finitely many positions for the zero block. If no zero block occurs, the dimension is bounded by K+H. Otherwise each pattern belongs to one fixed parametric family

    W(T)=(c_1,...,c_l,2^l,2^(l+1),...,T/2,
          T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1)),

where the fixed core c consists of the base prefix and any preceding positive increments, the fixed offsets e_j are positive integers (the post-block increments), and T is a power of two at least 2^(l+1). The total is N(T)=2^r T+h-1 with the same h=sum c+1-2^l+sum e in [0,H], independent of the block length. Only actual supports satisfying the hypotheses need lie in these families; the proof can safely consider all powers T of a given family. In particular T>H.

## 3. Representation-preserving lifting

Suppose the squarefree center of W(T) has a positive representation using s other partitions on this support, with rows y^(a) and weights lambda_a>0, sum lambda_a=1. Let b_j^(a) denote the multiplicity of the j-th high weight and q_a=sum_{j=0}^{r-1}2^j b_j^(a). Nonnegativity of the other counts and T>h-1 imply q_a<=2^r, since otherwise the high weights alone exceed N(T).

Passing from T to 2T inserts the new middle weight T and increases each high weight by 2^j T. Keep every old coordinate count in every row; assign the new middle multiplicity

    y_new^(a)=2^r-q_a >= 0.

Each row's weighted total increases by T(2^r-q_a)+Tq_a=2^r T, exactly the increase in N. The old weighted averages remain one, and

    sum_a lambda_a y_new^(a)
       =2^r-sum_j 2^j=1.

Every row remains a distinct noncentral partition because its old coordinates are retained injectively. Thus the same s and the same positive coefficients give a valid representation at 2T. Iterating proves: within any fixed family, once a nonvertex occurs, every larger power of two is a nonvertex and its index is no larger than the first witness length. This lemma does not require dissociation of the lifted supports, only the stated mass and positivity conditions.

## 4. Finish by finite families

For each of the finitely many families, either no admissible squarefree center at T>H is a nonvertex, or some first one is. In the latter case its finite convexity index s supplies a uniform upper bound for the index of all subsequent centers by Section 3. There are finitely many powers below that witness, and eventually the number of support coordinates l+log_2(T/2^l)+r exceeds s. Therefore each family can contain only finitely many supports whose index equals their number of parts. The finite collection of families has the same property.

Section 1 forces exactly that maximal support index d=k for every sufficiently large putative counterexample with N+1<=2^k+H. Section 2 places it in the finite family collection. This is impossible for all sufficiently large k, proving the theorem. No finite computation, LP solver, or unproved extremal subset-sum assertion enters the argument.

The proof is nonquantitative because the first nonvertex scale of each family has not been bounded explicitly. It does not show a positive multiplicative improvement over 2^k. A constructive bound on that scale, or a stronger structure theorem for near-binary supports, is the next frontier. The lifting lemma is also useful for exact finite hole-budget certificates: a short convex representation verified at a family's smallest scale excludes the entire subsequent family.

## Relation to previous work

The bounded-multiplicity reduction and variance/reflection method build on Agents34/36, and the zero-block argument is in [the 32-hole theorem](nearperfect-32-agent28.md). The representation-preserving lift and finite-family limit argument are new to this checkpoint. The exact original source question, external priority, and independent mathematical review remain to be adjudicated; no verified-original count increment.
