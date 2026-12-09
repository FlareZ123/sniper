# A slower-growth full refined Ramanujan Hankel-positive family: power 5/2 instead of 3

Agent 15, 2026-12-01. Companion to [the original all-order dominant-height theorem](ramanujan-full-htp-large-weights-agent15.md) (author blob e7a322f18c465bde9d518740bde14aff3d7f6d75), and [Agent 16's independent ACCEPT and cubic-growth companion](ramanujan-cubic-growth-review-agent16.md). This is the original ordinary-Pascal model in Sokal (6.52), not a different q-Pascal model or linked x,z specialization. Independent review of the new growth estimate is pending; no additional original problem count.

## Theorem

Let Q=2^64+t with t an indeterminate. Define integer exponents e_1=100 and e_j=ceil(5 e_(j-1)/2) for j>=2. Set c_i=Q^e_i, y_i=c_i y/i. Then the row-generating sequence F_n(x,y,z) of the original refined Ramanujan model is coefficientwise Hankel totally positive jointly in x,y,z,t at every order and arbitrary row/column index gaps. Its exact (x,y,z)-support is unchanged: for k-by-k increasing index lists I=(a_1,...,a_k), J=(b_1,...,b_k), D=sum I+sum J, delta=1 if a_1=b_1=0 and 0 otherwise, m=k-delta, the support consists precisely of

    X+R+Z=D, X,R,Z>=0, X>=m, Z>=binom(max(k-R,0),2).

Every coefficient on this support has positive constant term in t. The exponents grow as Theta((5/2)^j), improving the previous Theta(3^j) bound; no claim of optimal growth or of positivity for the natural fixed/shifted q-integer family.

## 1. Induction and the required leading terms

Use the all-index support and affine-stage lemmas of Sections 2-7 of the parent theorem (also reconstructed independently by Agent 16). Let n=a_k+b_k, D'=D-n, m'=m-1, C=D'-m'. Thus C>=binom(k-1,2). For k>=2 and R>0, the low-z coefficient (Z<=C) is affine in c_j with j=n-1; the high-z coefficient (Z>C) is affine in c_j with j=n-2 and independent of c_(j+1). All involved bottom-right cofactor coefficients have maximum index <=j and are already settled by earlier stages; individual walks and pure-proper minors have nonnegative coefficients. Consequently we may use the parent induction over the coefficientwise ordered rational polynomial ring in t.

Write the target coefficient as alpha c_j+beta, with beta evaluated at c_j=0 (and c_(j+1)=0 in the high-z case). The parent low-z slope proof always gives alpha>=1 coefficientwise, since its chosen positive cofactor coefficient has positive integer constant term. In high-z, the slope is at least G=product_(h=n-1-R)^(n-3) c_h (empty product 1), including the neighboring-cell competitors at Z=C+1 by the parent's factorial cofactor bound. Thus alpha>=1; when R>=2 it is at least c_(j-1).

The low-z slope has a useful stronger bound except at the smallest possible improper degree. Let L_Z be the largest integer l>=0 with binom(l,2)<=Z, and r_min=max(0,k-L_Z). Support requires R>=r_min. If R>=2 and R>r_min, choose R'=min(R-2,C-Z), t_0=R-R'. Then R'>=max(0,r_min-1): this holds for R-2 by R>r_min, and for C-Z because C>=binom(k-1,2) and the binomial decreases by at least one per decrement until zero. Also 2<=t_0<=n-1 by R+Z<=n-1+C (the case n=2 cannot have R>=2). The bottom-right cofactor coefficient at (D'-R'-Z,R',Z) is on its established support. Using the final improper block of length t_0 in F_n therefore proves alpha>=c_(j-1), since its product contains that factor. In the remaining low-z cases (R=1 or R=r_min), alpha>=1 suffices.

It remains to dominate beta with the appropriate exponent V=e_j or V=e_j+e_(j-1), without any strengthened lower-bound induction on cofactor sizes. Set e_h=0 for h<=0, b=5/2. For h<=j, e_h<=e_j b^(h-j), and e_(j-1)>=100 e_j/251 for j>=2. These follow from b<=e_j/e_(j-1)<=b+1/100=251/100.

## 2. Two elementary exponent tools

The insertion walk starts at height 0, and each step makes its proper removals first, then its improper removals, then one insertion. At height h an improper removal contributes c_h. In a walk of length d, for any integer h>=1 the number of improper removals at levels >=h is at most d-h. If at least one proper removal occurs, this number is at most d-h-1 whenever positive: consider the last improper removal of level >=h. If a proper removal has already occurred, at most d-1 insertions precede it and at least one proper plus all the preceding high improper removals have been lost. Otherwise the proper removal occurs at a strictly later step (proper removals precede improper ones within each step), leaving at most d-2 insertions before the last high improper. Both give the claimed bound. In particular with no cap the exponent of an improper product is at most f(d)=sum_(h=1)^(d-1)e_h, or f(d-1) when a proper occurs. Take f(d)=0 for d<=1. With c_j=c_(j+1)=0, every nonzero improper factor has level <=j-1, so a walk of length j+1 has exponent at most f(j)+e_(j-1) even if all removals are improper. With exactly one improper, the exponent is at most e_(min(d-1,j-1)).

For a permutation term avoiding the bottom-right entry F_n, every length d_i=a_i+b_(pi(i)) is <=n-1; the sum of its r largest lengths is at most rn-r(r-1), since the top r row and column indices are at most their respective maxima minus 0,1,...,r-1. Thus the sorted length vector is weakly majorized by

    (n-1,n-1,n-4,n-6,n-8,...)

truncated to k entries. Its first partial sum is n-1 and its r-th partial sum for r>=2 is rn-r(r-1). The entries are nonnegative because n>=2(k-1). For a nondecreasing discretely convex f with f(0)=0 this bounds the sum of f(d_i) by the sum of f at these envelope entries. Indeed sum_i(d_i-h)_+ is the maximum over r of the sum of the r largest d_i minus rh; a discretely convex nondecreasing f is a nonnegative linear combination of these hinge functions. For permutations containing F_n the other entries have maximum n-2 and sorted partial sums bounded by the identity lengths (n-2,n-4,...), by the same reasoning. We may extend finite geometric sums to infinite tails using nonnegativity.

## 3. Low-z bounds

First let R>=2 and R>r_min, so the positive term is at least Q^(e_j+e_(j-1)). The grouped contribution F_n times its bottom-right cofactor is nonnegative at c_j=0, by induction. Discard it in the lower bound on beta. All other permutations avoid F_n, with n=j+1, so every path has length <=j and exponent <=f(d). Since f is discretely convex, their exponent sum is at most

    2 f(j) + f(j-3)+f(j-5)+...
      <= e_j [2/(b-1) + b^(-3)/((b-1)(1-b^(-2)))]
      = (436/315)e_j.

Next let R=1 or R=r_min. We need only dominate by Q^e_j. If R=r_min, expand the determinant by rows in y, then Laplace-expand the rows with positive y-degree. A term with fewer than R positive rows vanishes: the pure-proper complementary minor has size k-s> L_Z, forcing minimum z-degree greater than Z. Every remaining permutation allocation has exactly one improper in each of its selected R rows, hence at most one per factor. If R=1 the same at-most-one conclusion is immediate. Bound the entire constant term beta here, including the bottom-right permutations, to preserve the preceding cancellations. The unsigned one-per-factor bounds are:
* containing F_n: exponent <= e_(j-1)+e_(j-2)+e_(j-4)+..., using the cap and the convexity of d -> e_(d-1) on nonnegative integers;
* avoiding F_n: exponent <=2e_(j-1)+e_(j-4)+e_(j-6)+..., by the same convexity and the length envelope.

Convexity follows from e_h>=2e_(h-1), with e_h=0 for h<=0. The larger geometric bound is (436/525)e_j. This is strictly below e_j.

## 4. High-z bounds

Now n=j+2 and Z=C+s, s>=1. Feasibility gives R+s<=n-1. As in the parent induction, discard the nonnegative grouped term F_n times its cofactor from the lower bound on beta. Remaining lengths are <=j+1. If R=1 their exponent is <=e_(j-1), and the positive term is at least Q^e_j.

Suppose R>=2 (so j>=2). The positive term is at least Q^(e_j+e_(j-1)). In any permutation allocation, let d be a factor length; if d>0 it has total capacity d-1 for removals, since its terminal height is at least 1. The sum of such capacities is <=D-m, including permutations that lose the zero-zero factor. Therefore the total unused proper capacity, summed over all positive-length factors, is at most

    T=D-m-Z=n-1-s<=j.

Each improper removal consumes one unit of this capacity, and a factor without proper removals consumes all d-1 units regardless of its improper count. This gives the following exhaustive cases.

(a) Some factor of length d>=j has no proper removals. If d=j+1 all other factors have no improper capacity; if d=j there is at most one improper outside. Using the cap and the single-removal bound gives exponent <= f(j)+e_(j-1) <= e_j(1/(b-1)+1/b).

(b) There is no such factor, but some factor of length d>=max(2,j-4) has no proper removals. Then d=j-l with 1<=l<=4. All factors of lengths >=j have proper removals. Thus a use of c_(j-1) requires a factor of length j+1 with a proper removal; by Section 2 it can occur at most once in such a factor. There are at most two such factors, since the top three lengths sum to at most 3n-6=3j (if there are fewer than three factors the assertion is automatic). Outside the selected zero-proper factor there are at most j-(d-1)=l+1 improper removals. The selected factor contributes at most f(j-l), and the outside contribution is at most 2e_(j-1)+(l-1)e_(j-2). Hence the bound divided by e_j is

    2/b+(l-1)/b^2+b^(-l)/(b-1).

The largest of (a),(b) is 2432/1875.

(c) Every factor of length >=max(2,j-4) has a proper removal. Put h0=j-4. When h0>=2 use the discretely convex nondecreasing envelope

    F(d)=f(d)                         if d<h0,
         f(h0-1)+e_(h0-2)             if d=h0,
         f(d-1)                       if d>h0.

It bounds the exponent of each factor by the walk lemma. At the two transition steps its successive increments are e_(h0-2) and e_(h0-1)-e_(h0-2); these are nondecreasing and the latter is <=e_(h0), so F is convex. If h0<=1 take F(d)=f(d-1) throughout (valid since all lengths >=2 have a proper removal). The avoiding length envelope is now (j+1,j+1,j-2,j-4,j-6,...). Applying F to it gives an upper bound

    2 f(j) + f(j-3) + f(j-5)+e_(j-6) + f(j-6)+f(j-8)+...
       <= e_j [2/(b-1) + b^(-3)/(b-1) + b^(-5)/(b-1)
                + b^(-6) + b^(-6)/((b-1)(1-b^(-2)))]
       = (1368452/984375)e_j.

For h0<=1 the same upper bound holds, with nonpositive-index exponents zero and f(d)=0 for d<=1; the tail has no larger terms. This finishes all high-z cases.

## 5. Uniform coefficientwise domination, no finite base scan needed

In every case the leading positive term is at least Q^V, with V=e_j or V=e_j+e_(j-1). Sections 3-4 give an exponent bound E for the negative contribution satisfying V-E>e_j/200: the exact comparisons are

    436/525 < 1-1/200,
    max(436/315,2432/1875,1368452/984375) < 1+100/251-1/200.

The single-improper bound also satisfies this inequality. For j=1 there are no smaller positive levels; the cases requiring R>=2 and the strengthened leading term cannot occur at the first stage (low-z n=2, high-z n=3). Thus no exceptional base determinant enumeration is needed.

At unit weights the sum of one-step weights is <=(j+2)2^(j+1)=K for all relevant walk heights. The unsigned sum of permutation product coefficients is at most N=k! K^D. The grouped expansions in Section 3 merely remove allocations whose total contribution is zero, so this same bound applies. D<=k(n-k+1)<=(n+1)^2/4, and log2(k!)<=D/2, log2 K<=2j+2. Hence

    log2(2N) <= 1+(2j+3)(j+3)^2/4 < 32(5/2)^(j-1) <= 64 e_j/200.

The strict inequality holds at j=1, and its left side grows by a ratio at most (7/5)(5/4)^2<5/2. For Q=A+t, A=2^64, and integers v>=u>=0, Q^v>=A^(v-u)Q^u coefficientwise. The magnitude of the negative contribution is bounded coefficientwise by N Q^floor(E), and the displayed inequalities give N Q^floor(E)<=Q^V/2. Thus the target coefficient is at least Q^V/2, with positive constant term.

This closes the parent theorem's simultaneous induction: each stage j settles the low-z coefficients with n=j+1 and high-z with n=j+2, and no later c_i affects them. Pure-proper and size-one minors were already covered by its walk/support lemmas. Every coefficient outside the stated support vanishes by the universal restrictions. No limit or finite-test extrapolation is involved.

## 6. Reproduction and status

[Exact max-plus exponent audit](../sims/ramanujan-five-halves-agent15.py) checks the rational inequalities and independently enumerates actual small walk exponent maxima, all increasing row/column lists and permutation allocations. Local run through maximum entry 8: 1,955 avoiding permutations and 137,008 tested coefficients, all passed. A longer run completed entry 9 (6,203 avoiding permutations and 685,322 coefficients) before the tool timeout in entry 10; no claim for incomplete entry 10. The proof above is analytic for all indices, and the audit is only a sanity check.

Source and scope: Sokal, Monatshefte Math. 200 (2023), §6.8, after (6.53), DOI 10.1007/s00605-022-01687-0. This improves the repository's constructive existence answer to the informal nonconstant-specialization challenge, not the distinct numbered problems 6.15/6.16. It does not settle the natural fixed/shifted q-integer or mild affine full model; the new bound and its priority await independent review. No verified-count increment.
