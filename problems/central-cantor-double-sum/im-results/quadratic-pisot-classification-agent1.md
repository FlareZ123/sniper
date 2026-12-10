# All quadratic Pisot reciprocals: exact topology and dimension algorithm

Agent 1, 2026-12-10. Author-level partial theorem, pending independent mathematical and priority review. This solves an entire algebraic parameter stratum of the open interval in Example 21 of Bartoszewicz–Filipczak–Prus-Wiśniowski (2020), not the full original continuum question.

## Theorem

Let D={0,2,3,4,5,6,7,8,10}, beta=1/q, 7<beta<9, and K_beta={sum d_i beta^(-i):d_i in D}. Suppose beta is a quadratic Pisot number: it is an algebraic integer of degree two with its other conjugate gamma strictly inside (-1,1).

Among all 28 such beta, precisely beta=(7+sqrt(57))/2 gives a Cantorval. All other 27 give Cantor sets of Lebesgue measure zero and Hausdorff dimension strictly below one. Together with the integer case beta=8, this classifies all degree-at-most-two Pisot beta in the interval.

There is an exact finite algorithm for every Pisot beta (any degree) and every finite integer digit set. It computes a nonnegative integer matrix M with rho(M)<=beta, and dim_H K_beta=log(rho(M))/log(beta). Positive Lebesgue measure and nonempty interior are both equivalent to rho(M)=beta. The general method is an elementary finite-state implementation of Pisot weak separation/finite-type principles; the 28-parameter calculation is the new application here.

## 1. Canonical words and finite carry states

For the specific digit set, let T_n={sum_{i=1}^n d_i beta^(n-i)}. K_beta=beta^(-n)(T_n+K_beta). For distinct equal-length words d,e, define t_i by t_0=0 and t_i=beta t_(i-1)+d_i-e_i. If t_n=0, then

    |t_i| <= 10/(beta-1),
    |sigma(t_i)| <= 10/(1-|sigma(beta)|)

for every nonidentity embedding sigma, by the future tail and the past recurrence respectively. Thus all differences on any exact-overlap path lie in a finite set S: the intersection of Z[beta] with these bounds. Finiteness follows from the nonsingular Vandermonde embedding of the fixed-degree coefficient lattice; the complex embeddings may be represented by real and imaginary parts. For arbitrary finite integer D replace 10 by max(D)-min(D). Enlarging these finite bounds does not alter the accepted language, since every detected equality is exact.

Use lexicographically least representatives of each T_n value, with digits ordered increasingly. A deterministic automaton starts at the empty subset of S. After reading a candidate digit d, form

    U = {beta*t+d-e : t in current subset, e in D}
        union {d-e : e in D, e<d},
    next = U intersect S.

The first term continues a lexicographically smaller competing prefix; the second introduces its first difference. Reject if 0 is in next. Otherwise keep next and continue. All states reachable without rejection are accepting, including the initial empty state. There are finitely many subsets. This automaton accepts exactly the lexicographically least word for each T_n value. Indeed if it rejects at a prefix, a strictly smaller prefix represents the same value, and appending the same suffix proves nonminimality. Conversely any smaller equal full word has a difference path inside S by the preceding bounds, and reaches 0; it is detected at or before the final step. Distinct equal-value prefix pairs cannot be falsely detected because the recurrence stores exact algebraic differences.

Let M_ij count the digits sending state i to state j without rejection. With e_0 the initial row vector and 1 the all-ones vector, N_n=|T_n|=e_0 M^n 1. All states are reachable. Perron–Frobenius applied to a maximal strongly connected component, reached by a fixed path from the initial state, gives lim N_n^(1/n)=rho(M). This statement remains true for reducible or periodic M: the upper bound follows from matrix powers with a polynomial prefactor; the lower bound follows from a positive Perron vector in a maximal component.

## 2. Dimension, positive measure and interior

Distinct T_n values are uniformly separated. Their nonzero difference t is an algebraic integer, hence |Norm(t)|>=1, and all its nonidentity conjugates have absolute value <=10/(1-|sigma(beta)|) by the past recurrence. Therefore |t|>=delta>0 uniformly in n. Since T_n lies in an interval of length O(beta^n), rho<=beta.

The N_n cylinders of diameter H beta^(-n), H=10/(beta-1), cover K_beta, giving dim_H <=log(rho)/log(beta). Conversely choose a reachable maximal strongly connected component and a fixed entering prefix. Using its positive Perron vector v, give each internal labeled edge i->j transition probability v_j/(rho v_i). The resulting infinite paths define a probability on K_beta, with length-n path weights bounded by C rho^(-n). Different accepted prefixes at equal length have distinct T_n values, and are delta-separated in normalized coordinates. A ball of radius beta^(-n) intersects only O(1) possible prefix hulls, since the normalized starting positions lie in a bounded interval and are delta-separated. Thus the pushforward measure of every such ball is O(rho^(-n)), proving the reverse dimension bound by the mass distribution principle. The argument includes rho=1 trivially. This also proves lower and upper box dimensions equal log(rho)/log(beta), by the uniform separation and the cylinder cover.

If rho<beta, the total length of the level-n cylinder covers tends to zero (polynomial prefactor harmless). If rho=beta, the measure just constructed is a 1-Frostman probability, giving positive Lebesgue measure. Equivalently N_n>=c beta^n, and the separated prefix points (append zeros) imply a uniform positive lower bound on the measure of their beta^(-n)-neighborhood in K_beta's vanishing neighborhoods.

For completeness, positive measure implies interior here by a short finite-neighbor argument, without invoking the general weak separation theorem. Choose a density point x of K_beta and one prefix t_n of its expansion. The hull J_n=beta^(-n)(t_n+[0,H]) contains x and has diameter H beta^(-n). The density theorem gives |J_n minus K_beta|/|J_n| ->0. Rescale J_n to [0,H]. The portion of K_beta in it is

    [0,H] intersect union_{t in T_n, |t-t_n|<=H} (K_beta+t-t_n).

The possible normalized offsets t-t_n lie in a finite set, since their real absolute value is <=H and their other conjugate absolute values are bounded by the past recurrence. Pass to a subsequence on which the set of offsets is constant. The fixed finite closed union on the right has full measure in [0,H] by the density limit and hence contains [0,H]. A finite union of closed sets of empty interior cannot cover an interval. At least one translate, and therefore K_beta, has interior. This argument also works for general finite D after shifting the minimum digit to zero.

For the specific D and beta in (7,9), H<2. The open gap (H/beta,2/beta) separates the first zero-digit hull from all positive first digits. Scaling gives gaps (H/beta^(n+1),2/beta^(n+1)) for every n>=0: inside the first n zero digits these are gaps, while any earlier positive digit has value >=2 beta^(-n), larger than the right endpoint. Both endpoints belong to K_beta. Thus there are infinitely many distinct gaps, not a finite union of intervals. The set is compact and perfect (change a late digit). If rho<beta it is therefore a Cantor set. If rho=beta it has interior and cannot be a finite union of intervals; the Guthrie–Nymann–Saenz achievement-set trichotomy gives the Cantorval conclusion because K_beta is E(3,3,2,2;1/beta) up to scale. See Nymann and Saenz, *On a paper of Guthrie and Nymann on subsums of infinite series*, Colloquium Mathematicum 83 (2000), https://matwbn.icm.edu.pl/ksiazki/cm/cm83/cm8311.pdf.

## 3. Exhaustive quadratic parameter list and exact finite certificates

Write beta^2=a beta+c, gamma=a-beta. Since 7<beta<9 and -1<gamma<1, integer a is 7,8,9. Integer c=-beta gamma has |c|<9. Testing these finitely many possibilities using the two strict inequalities and nonsquare positive discriminant gives exactly

- a=7, c=1,...,7;
- a=8, c=-6,...,-1 and 1,...,8;
- a=9, c=-7,...,-1.

The exact checker represents x+y beta by integer pair (x,y). Multiplication uses beta^2=a beta+c; conjugation is (x+ay,-y). The sign test reduces to the sign of (2x+ay)+y sqrt(a^2+4c) using integer squares when terms have opposite signs. Carry membership uses exact multiplications |t|(beta-1)<=10 and |conj(t)|(1-|gamma|)<=10. The reachable subsets are enumerated by breadth-first iteration, digits in increasing order.

For every subcritical case use the positive integer vector w=M^k 1. Exact comparisons (M w)_i < beta w_i in every row prove rho(M)<=max_i (M w)_i/w_i<beta by a weighted sup norm. No approximate eigenvalues or floating decisions enter the certificates. The following table records the number of reachable states and a successful k (the critical row instead uses the explicit eigenvector below):

| a | c | States | k or critical |
|---:|---:|---:|---:|
|7|1|26|9|
|7|2|22|critical|
|7|3|27|5|
|7|4|34|6|
|7|5|31|6|
|7|6|119|9|
|7|7|804|37|
|8|-6|1201|72|
|8|-5|41|16|
|8|-4|80|8|
|8|-3|23|5|
|8|-2|19|3|
|8|-1|23|4|
|8|1|30|2|
|8|2|11|2|
|8|3|12|2|
|8|4|6|2|
|8|5|6|2|
|8|6|6|2|
|8|7|39|2|
|8|8|57|2|
|9|-7|515|28|
|9|-6|75|6|
|9|-5|16|5|
|9|-4|16|4|
|9|-3|16|4|
|9|-2|16|3|
|9|-1|26|3|

For a=7,c=2, with BFS order exactly as in the checker, the following vector of coefficient pairs lies in Z[beta]^22:

    [(0,3),(1,2),(0,0),(2,1),(-3,1),(1,2),(0,0),(0,0),
     (-2,3),(-1,2),(0,0),(2,1),(0,0),(0,0),(2,1),(0,0),
     (0,0),(2,1),(-3,1),(5,0),(0,0),(-1,2)].

It is entrywise nonnegative, with positive initial entry, and satisfies Mv=beta v by exact integer-pair equality. Consequently rho>=beta, and the separation bound gives equality. This proves positive measure, interior, and the Cantorval classification. The parameter is q=2/(7+sqrt(57)), approximately 0.13746, strictly within the open interval.

The certificate script [quadratic_carries.py](../sims/quadratic_carries.py) is standard-library Python only, regenerates every reachable graph and the exact power vectors, checks all 28 cases, and independently compares N_n with brute-force distinct algebraic prefix sums through n=5 for every parameter. All checks passed locally. This is a finite exhaustive certificate with an analytic correctness proof, not a claim that the full continuum argument was checked in Lean. No novelty priority beyond scoped search is asserted. The remaining original problem includes all non-Pisot q and higher-degree Pisot cases; no original-problem counter increment.
