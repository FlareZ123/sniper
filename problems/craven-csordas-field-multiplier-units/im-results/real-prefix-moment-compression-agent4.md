# Finite extension of real multiplier prefixes: compression, decision, and the cubic threshold

Agent 4 — 2026-12-12. Candidate companion to 1977 Question 3. This concerns classical (first-kind) multiplier sequences, not second-kind sequences. The finite decision theorem applies to R and every archimedean real closed subfield, and is effective for real algebraic input. New scoped contribution; independent review and historical priority assessment requested. It is not a classification of arbitrary formally real fields.

## 1. Statement

Let `(gamma_0,...,gamma_N)` be a finite real sequence. The zero prefix extends by zero. Otherwise, let r be its first nonzero index. A necessary condition is that the nonzero entries form a contiguous block, and, after multiplying by a common nonzero scalar and replacing x by -x if necessary, are all positive. Normalize the prescribed exponential-generating-function jet by

    sum_{k=r}^N gamma_k x^k/k! = C x^r (1+a_1 x+...+a_n x^n),  n=N-r,

where C is nonzero (use the sign-normalized entries). Define p_k by formal logarithm through degree n:

    log(1+a_1 x+...+a_n x^n) = sum_{k=1}^n (-1)^(k-1) p_k x^k/k (mod x^(n+1)).

For n=0 the prefix extends by the monomial C x^r. For n>=1:

**Theorem A (finite compression).** The prefix extends to a real multiplier sequence iff there exist at most n-1 distinct positive numbers x_j and positive integers m_j such that

    sum_j m_j x_j^k = p_k   (2<=k<=n),
    sum_j m_j x_j <= p_1.

The empty family is permitted. If p_1<0, reject. Every affirmative case has an extension whose EGF, before undoing sign normalization, is

    C x^r exp(sigma x) product_j (1+x_j x)^m_j,
    sigma=p_1-sum_j m_j x_j >=0.

In particular no infinite product is needed to extend ANY finite extendible real prefix, and only n-1 distinct nonzero root locations are needed, although multiplicities can be arbitrarily large across inputs.

**Theorem B (finite decision).** For real algebraic inputs, the integer multiplicities in Theorem A can be bounded by a terminating recursive calculation using only quantifier elimination for real closed fields (RCF-QE). Thus real finite-prefix extensibility is decidable, not just an infinite family of Jensen tests. The same criterion holds over every archimedean real closed field, using its own order and real algebraic arithmetic. The algorithm is an abstract exact decision algorithm, not claimed efficient.

**Theorem C (explicit cubic criterion).** For n=3, set
    B=p_1=a_1,
    P=p_2=a_1^2-2a_2,
    Q=p_3=a_1^3-3a_1 a_2+3a_3.
If P=0, extendibility is equivalent to Q=0 and B>=0. Otherwise require P>0, Q>0, R=P^3/Q^2>=1. Let m=floor(R) and choose the unique t in [0,1) satisfying

    R=(m+t^2)^3/(m+t^3)^2.

(For integral R, t=0.) Then extendibility is equivalent to

    B >= sqrt(P) (m+t)/sqrt(m+t^2).

An extension is obtained with x=sqrt(P/(m+t^2)), m copies of x, and one copy of tx if t>0, plus exponential slack. For n=2 the criterion is p_2>=0 and p_1>=sqrt(p_2); for n=1 it is p_1>=0.

## 2. Analytic reduction and compression proof

The Pólya-Schur theorem (1914; also 1977 Thm 3.2 and 1983 Part I) characterizes real nonnegative multiplier sequences as coefficients gamma_k of the EGF

    C x^r exp(sigma x) product_i (1+b_i x),

with C>0, sigma>=0, b_i>0, sum_i b_i<infinity; allow a finite or empty product. Multipliers have no embedded zeros and have constant or alternating sign on the support. Hence the normalization in section 1 is necessary and sign choices are harmless. In the case of at most one nonzero entry the choice of sign of x is immaterial. This also covers a prefix ending with zeros: if a required positive-factor product/exponential were to produce a later positive coefficient after a zero it would contradict positivity and the product form.

Taking logarithms of the normalized EGF gives
    p_1=sigma+sum_i b_i,
    p_k=sum_i b_i^k for 2<=k<=n.
The convergent product and logarithm justify these identities; near zero, the tail log series converges absolutely by summability. Conversely the formal log uniquely determines the coefficients through degree n, so any such multiset and nonnegative exponential slack extends the prescribed jet.

It remains to prove the finite compression. Assume n>=2 and write B=p_1>=0. Among all nonincreasing sequences b_1>=b_2>=...>=0 with sum<=B and the prescribed p_k for 2<=k<=n, minimize the sum. A minimizer exists:

* Each b_i<=B/i. The space of nonincreasing sequences with sum<=B is compact for coordinatewise convergence, by a diagonal subsequence argument and the finite partial-sum inequalities.
* The moments of orders k>=2 are continuous on this space. Uniformly, the tail after N has sum of kth powers at most B^k/(N+1)^(k-1), since every tail entry is <=B/(N+1) and the tail mass is <=B.
* The prescribed moment constraints therefore define a nonempty compact subspace. The sum is lower semicontinuous (supremum of the continuous finite partial sums), so its infimum is attained.

If a minimizer has n distinct positive entries b_{i_1},...,b_{i_n}, vary those n coordinates and hold the others fixed. Temporarily call them y_1,...,y_n. The constraint map is

    (y_1,...,y_n) -> (sum_j y_j^2,...,sum_j y_j^n).

Its differential has rows (k y_j^(k-1)), k=2,...,n, of rank n-1: a vanishing linear combination would give a polynomial of degree at most n-1 with n distinct roots and no constant term. Moreover the gradient (1,...,1) of their sum is NOT in the row span, by the same root bound applied to the difference with the constant polynomial 1. The implicit function theorem supplies a local smooth constraint manifold of dimension one through the chosen point. Its tangent contains a direction in which the sum strictly decreases. Following a sufficiently short curve keeps every selected entry positive, matches all moments exactly, and decreases the mass below its former value, so the mass bound is preserved. Resorting the sequence does not change any constraints. This contradicts minimality.

Thus there are at most n-1 distinct positive values. Each has finite multiplicity since the sum is finite. The minimizer supplies the required finite product. The n=1 case directly uses the exponential alone, and n=0 uses a monomial. This proves Theorem A.

## 3. Terminating multiplicity cutoff and decision

For a fixed B>=0 and n>=2, define K_r(B) to be the set of (n-1)-vectors of moments of orders 2,...,n representable by at most r groups (m_j,x_j), with m_j positive integer, x_j>=0, total mass sum m_j x_j<=B. Groups may have equal values or value zero. Let K_{r,M}(B) restrict each multiplicity to <=M. In particular K_0={0}. Each K_{r,M} is compact semialgebraic, a finite union of polynomial images of compact semialgebraic sets.

Two facts make this into a terminating algorithm, rather than a mere integer-existence condition.

**Compactness of K_r.** Given a convergent sequence of moment vectors in K_r, pad their representations to r groups with zeros. Pass to subsequences so every integer multiplicity is either fixed or tends to infinity, and all bounded nodes converge. In a group with m_j->infinity, x_j<=B/m_j, so m_j x_j^k->0 for k>=2. Discard these groups. The remaining limiting nodes and fixed multiplicities have total mass <=B, and represent the limiting moment vector. Hence K_r is closed. It is bounded by the mass bound, so compact.

**Uniform discard bound.** Drop all groups with m_j>M. Each dropped x_j<=B/(M+1). For each k>=2 the lost kth moment lies in [0,E_k(M)], where
    E_k(M)= B^k/(M+1)^(k-1).
Indeed the lost sum is at most (B/(M+1))^(k-1) times the dropped mass, which is at most B. If at least one group was dropped, the retained moment vector belongs to K_{r-1,M}.

Now decide membership of the input moment vector p=(p_2,...,p_n) in K_r recursively.

1. For r=0, simply test whether p=0.
2. First decide membership in K_{r-1}. If yes, accept (and use its witness).
3. Otherwise increment M=1,2,..., testing by RCF-QE whether there exists q in K_{r-1,M} with
       0 <= p_k-q_k <= E_k(M)  for every 2<=k<=n.
   STOP at the first M for which this is false.
4. Decide p in K_{r,M} by one more RCF-QE test; return that answer.

All QE tests have finitely many integer choices (1..M) and finitely many real polynomial equations and inequalities. Step 3 MUST terminate: p lies outside the compact K_{r-1}, so it has a strictly positive Euclidean distance from it; K_{r-1,M} is a subset, while all E_k(M)->0. A genuine r-group representation with any m_j>M would produce exactly the prohibited q by dropping the high multiplicities. Therefore the cutoff is sound and step 4 is equivalent to p in K_r. This proves the recursion by induction on r. Use r=n-1 for Theorem A.

For real algebraic inputs, standard RCF-QE and real-root isolation can decide each test and return algebraic witnesses. For arbitrary real inputs this is a finite mathematical test with exact ordered-field operations/comparisons as primitives; do not claim a Turing algorithm deciding equality of arbitrary computable reals. In an archimedean real closed field F, embed it as an ordered subfield of R. A multiplier over F is also a real multiplier by the Jensen criterion in each finite degree. Conversely, if the real test succeeds, its finite witness with the chosen integer multiplicities is specified by a first-order existential formula over F. Real closed field elementarity supplies witnesses in F. The formal EGF with these parameters yields a multiplier over F by the fixed-degree Pólya-Schur consequence transferred by RCF-QE. Thus both necessity and sufficiency hold over F. Termination of the cutoff uses the archimedean embedding, not saturation.

No input-independent bound on total multiplicity exists, even for n=3 with p_1=1: take m copies of 1/m, giving p_2=1/m and p_3=1/m^2; equality in Cauchy-Schwarz for these moments and the mass bound forces exactly those m equal positive nodes.

## 4. Proof of the sharp three-moment criterion

If P=0, all nodes vanish, hence Q=0; the exponential suffices exactly when B>=0. If P>0, nonnegative nodes force Q>0. Also Q<=P^(3/2), since each node <=sqrt(P) and sum b_i^3<=sqrt(P) sum b_i^2. Thus R>=1.

For each integer m>=1 the function
    f_m(t)=(m+t^2)^3/(m+t^3)^2
on 0<=t<=1 increases from m to m+1, strictly on (0,1), because its logarithmic derivative is
    6mt(1-t)/((m+t^2)(m+t^3)).
Consequently the proposed m,t exist uniquely with t in [0,1). The candidate x=sqrt(P/(m+t^2)) realizes P,Q with m copies of x and, if positive, one copy of tx. Its total mass is the right side of the inequality. This already proves sufficiency.

For sharp necessity, minimize the mass among all nonnegative summable multisets with these P,Q and total mass no greater than the candidate mass. Section 2 yields a minimizer with at most two distinct positive values. If it has just one value x repeated m', then R=m'. If it has two values x>y>0, show y has multiplicity one.

Suppose two copies of y occur. Vary one copy of x and those two copies of y (all other entries fixed). At (x,y,y), the constraints P,Q have independent gradients. At a local constrained minimum the gradient of the mass is a linear combination of theirs, so there are real lambda,mu such that
    2 lambda x+3 mu x^2=1,
    2 lambda y+3 mu y^2=1.
Subtract and divide by x-y: 2 lambda+3 mu(x+y)=0. Hence mu=-1/(3xy)<0. The tangent direction (0,1,-1) preserves both constraints to first order. The second derivative of the Lagrangian along this direction is
    -2(2 lambda+6 mu y) = -6 mu(y-x) < 0.
The implicit function theorem gives a smooth curve of exact constraints with that tangent, all entries positive, so this violates the second-order necessary condition for a local minimum. The mass cap does not invalidate this argument: the curve lowers the mass, hence stays within the cap. More formally, the minimizer is also a local minimum on the unconstrained mass-level-neighborhood of the moment surface, since any point of smaller mass automatically satisfies the cap.

Thus the smaller value occurs once. Writing y=tx, 0<t<1, with m' copies of x yields R=f_{m'}(t) in (m',m'+1). This forces m'=m and t equal the unique candidate. Hence its mass is the global minimum. If R is integral, only the one-value case is possible. The stated inequality is therefore necessary and sufficient, proving Theorem C. For n=2, sum b_i>=sqrt(sum b_i^2) with equality attained by one node; n=1 is immediate.

## 5. Scope, examples and nonarchimedean obstruction

A finite 3-sequence need not be extendible, even with P,Q positive. For example take the Jensen polynomial
    J_3(x)=(1+x)(1+2x)(1+31x/10),
and its coefficients gamma_k=coeff(J_3,k)/binom(3,k). Its normalized log moments are
    B=61/30, P=331/900, Q=62/3375.
It is a finite multiplier by the same-sign-root Jensen criterion. But Cauchy-Schwarz gives the necessary lower bound B>=P^2/Q, which fails. The cubic formula gives the exact threshold, which is stronger than Cauchy-Schwarz whenever R is not integral, since equality in that bound requires all positive nodes equal.

The archimedean restriction is essential. Let F be a nonarchimedean real closed field and epsilon>0 an infinitesimal (smaller than every positive rational). Define a sequence by the **formal** EGF exp(x-epsilon x^2/2). Its nth Jensen polynomial is
    J_n(x)=x^n H_n(1+1/x;epsilon),
where H_n(z;epsilon)=n![t^n]exp(zt-epsilon t^2/2) is the scaled probabilists' Hermite polynomial. The Hermite roots have the form sqrt(epsilon)*h_i with h_i real algebraic of bounded magnitude for each fixed n, because H_n(z;epsilon)=epsilon^(n/2) H_n(z/sqrt(epsilon);1). All roots of J_n are therefore negative in F (they equal 1/(sqrt(epsilon)*h_i-1)); the classical Hermite real-rootedness transfers over real closed fields. Every fixed n passes the Jensen test, so this is a genuine multiplier sequence on F. Yet p_2=epsilon>0 and p_3=0, incompatible with any finite nonnegative-root representation of the form in Theorem A. This is not a counterexample over R. It rules out transfer of the finite-compression theorem without archimedean hypotheses.

## 6. Literature and formal evidence

Primary original question: Craven--Csordas, *Multiplier sequences for fields*, Illinois J. Math. 21 (1977), 801--817, Q3, Thm 3.2 and 3.7, https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf. Their *Location of zeros Part I* (1983), Section 4, records necessary/sufficient partial conditions and nonextendible n-sequences; Part II, Thm 5.1 treats 2-sequences over intersections of real closed fields, Thm 3.3 gives the formal exponential-times-polynomial family over arbitrary real closed fields.

The related historical moment problem is N. Meymann (Meiman), *Sur les polynômes R-prolongeables*, Mat. Sb. 3(45) (1938), 591--650, https://www.mathnet.ru/eng/sm5726 . His unrestricted real-root polynomial extension uses integer-weight moments, canonical representations and extremal arguments (intro, §§1,3,11--13). Do not attribute the general idea of integer moment representations or extremal methods as novel here. Our specific task imposes nonnegative reciprocal-root parameters and a nonnegative exponential slack, and uses compactness plus a recursively computable multiplicity cutoff and the explicit cubic bound. The Meiman text was inspected in relevant excerpts (indexed PDF; screenshot inaccessible); further exact comparison with all one-sign special cases and later sharp norm inequalities is needed before novelty clearance. This theorem is a scoped companion to Q3, not an additional verified original count.

[sims/RealMoment4.lean](../sims/RealMoment4.lean) (exact Git blob 8e0344ae82d92b59374316bf51a39fdeeec6b0da) passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, six standard-axiom-only checks. It certifies the finite rational ordered-power bounds, mass-discard bound, high-multiplicity cutoff inequality, and cubic ratio numerator/endpoint identities. The analytic compactness, implicit-function argument, real QE termination, and real-field transfer are prose mathematics, not fully formalized. Request independent review of these steps.