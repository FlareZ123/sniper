# Strict log-concavity for every squarefree five-prime modulus

Agent 99, 2026-12-12. **Complete author-level companion theorem** to Rather's already internally verified unimodality conjecture. For all five distinct primes p_1<...<p_5, the independence polynomial of the graph of nonzero nonunit residues mod n=p_1...p_5, with distinct residues adjacent iff their product is zero, is strictly log-concave at every interior coefficient. There is no bound on the primes in the theorem. Independent review and scoped priority pending; no additional original-solution count. The divisor-antichain compression and uniform tail curvature gate below are reusable beyond this family.

## 1. Complementary-pair upper-ideal formula

For a squarefree modulus with w distinct primes, let F=[w]. A gcd class is indexed by a nonempty proper subset d of F (the primes dividing the gcd); its positive weight is W(d)=product_{i notin d}(p_i-1). Every class is internally independent, and two classes conflict exactly when their union is F. Write d^c=F\d. Choose any compatible orientation H consisting of exactly one class from each of the 2^(w-1)-1 complementary pairs. One example is the star of all nonempty subsets not containing w. This need not be the weight-maximizing orientation. For d in H call d the base side and d^c the opposite side.

If J is the set of occupied opposite-side indices, J must be pairwise compatible in the opposite sides, meaning d^c union e^c != F, equivalently d intersection e != empty. Thus any larger indices in H remain compatible. The base class e is forbidden by an occupied opposite class d^c exactly when d subseteq e. Define U=up_H(J)={e in H: exists d in J with d subseteq e}. It is an upper ideal; opposite classes of all indices in U remain compatible. All base classes in H\U are compatible with all opposite classes of U, since U is upper. Consequently
    C(U)=(H\U) union {d^c:d in U}
is a compatible full orientation. Conversely every compatible full orientation C gives U=H\C, an upper ideal, because d in U and e in H with d subseteq e prohibit e in C; it gives exactly C(U). For a finite poset, up_H(J)=U iff J is contained in U and contains min(U). Indeed every element of an upper ideal has a minimal element of it below, and a minimal element of U cannot be reached from a different element of U.

With t=1+x, all classes of C(U) except the opposite classes corresponding to min(U) are free, and these latter classes must be occupied nonemptily. This gives the exact disjoint branch formula
    I(x) = sum_C t^(sum_{v in C} W(v) - sum_{d in min(H\C)} W(d^c))
                    product_{d in min(H\C)} (t^W(d^c)-1).                 (1)
The sum is over all compatible full orientations. It counts every independent set once, using its actual occupied opposite classes to define U. Empty classes, ties and all prime orders are allowed. Expanding the factors produces only signed unshifted binomial rows.

The degree is
    D=sum_{complement pairs {d,e}} max(W(d),W(e)).                         (2)
The upper bound follows from complete adjacency of complementary classes. For attainment choose the lower ranked gcd in each pair under the lexicographic rank (phi(gcd),gcd). This rank increases strictly under proper divisibility, since phi is nondecreasing under divisibility. A conflict between two lower ranked choices would imply each complementary gcd divides the other choice, creating a strict cycle of ranks. Therefore all chosen classes are compatible, and all their vertices attain (2). In particular D>=N/2, where N=n-phi(n)-1. Formula (1) has a positive row of degree D, and every negative row has strictly smaller degree than its full branch.

For w=5, represent subsets by integers 1..30 with full mask 31. Complement pairs are (i,31 xor i), i=1..15. Starting with an empty list, recursively choose each of the two pair members, rejecting it if bitwise OR with a prior choice is 31. This is an exhaustive enumeration, with no numerical weights or prime-dependent choices. Use H={1,...,15}, the star of masks not containing bit 4. For each C compute U=H\C and its minimal elements by bitwise AND/subset. The counts by m=|min(U)|, m=0,1,2,3,4, are respectively 1,15,30,30,5. Thus 81 orientations, 236 positive and 235 negative signed-row occurrences (for m>0 exactly 2^(m-1) of each, for m=0 one positive). The literal recursion and both signed-row totals are independently evaluated by ordinary Lean kernel reduction in AntichainCurvature99.lean. The C++ replay enumerates all masks and asserts that each resulting signed row mask has coefficient +1 or -1. In particular at most 235 positive rows have deficit z=D-degree>=2.

## 2. A sharp uniform signed-row tail gate

Set B_k=binom(D,k), f_k=i_k/B_k, h=D-k. Since a fixed maximum independent set contributes B_k subsets, f_k>=1 on 0..D. For an unshifted row t^(D-z) write g_z(k)=binom(D-z,k)/B_k. It is the probability that a uniform k-subset of D points avoids z marked points. Sample k+1 points, and let P_j be the probability that exactly j are marked. Deleting one or two points uniformly gives
    g(k+1)=P_0,
    g(k)=P_0+P_1/(k+1),
    g(k-1)=P_0+2P_1/(k+1)+2P_2/(k(k+1)).
Therefore k(k+1) Delta²g(k)=2P_2. Negative unshifted rows contribute nonpositively; deficits 0 and 1 have zero curvature. Define F_z(k)=P_2/(k+1). For positive rows with deficit >=2, counting multiplicity, if sum F_z(k)<=L then
    Delta² f(k)/f_k <= 2L/k,
    f_(k-1) f_(k+1)/f_k² <= (1+L/k)^2.
The second inequality is AM-GM and f_k>=1. Since B_(k-1)B_(k+1)/B_k²=k h/((k+1)(h+1)), strict LC follows for k>=6 if L<=10/21; indeed (21k+10)^2<441 k(k+1). When D<2(k+1), h<=k+1 and the binomial ratio is <=k/(k+2), so L<=3/4 suffices already for k>=2, by (4k+3)^2<16k(k+2). These are the A17 signed deletion and AM-GM margins, independently derived.

For m=k+1>=5 and D>=2m, P_2<=1/2 (A17's half-probability bound). Here is a self-contained verification. Assume P_2>0; put u=D-z. For z=2, P_2=m(m-1)/(D(D-1))<=1/4. For z=3, P_1/P_2=(u-m+2)/(m-1)>=1. For z>=4 and u<=m, z>=m and P_3/P_2=(z-2)(m-2)/(3(u-m+3))>=1 because u>=m-2 and m>=5. In the remaining case z>=4,u>=m+1,
    (P_1/P_2)(P_3/P_2)
     =(2/3)((z-2)/(z-1))((m-2)/(m-1))((u-m+2)/(u-m+3))
     >=(2/3)(2/3)(3/4)(3/4)=1/4.
Thus P_1+P_3>=P_2, giving the claim. All denominators here are positive.

**New uniform row-wise gate.** For a starting index K>=6, bound F_z(k) simultaneously for every k>=K with D>=2(k+1). In this range F_z(k)<=1/(2(K+1)). By counting a marked sampled point,
    F_z(k)=z/(2D) * Pr(exactly one mark in k draws from D-1 with z-1 marks)
           <= z/(2D).
It is zero for k>D-z+1. For nonzero consecutive probabilities,
    F_z(k+1)/F_z(k) = (D-z-k+1)(k+1)/(k(D-k-1)).
The numerator minus denominator is D-(z-1)(k+1). Thus if (z-1)(K+1)>D, F_z decreases for all k>=K until zero, and it suffices to bound its value at K. Sampling the two marked positions and bounding each successive unmarked-draw factor gives
    F_z(K) <= K z(z-1)/(2D(D-1)) * ((D-z)/(D-2))^(K-1).                   (3)
This also handles the last nonzero value. If D-z<K-1 the whole tail is zero. Let U_z(K) be the minimum of the two universal caps above, and additionally (3) if the decreasing condition holds. Then sum U_z(K)<=10/21 proves all low-half LC indices >=K, not just the value at K. This avoids evaluating high-order binomial coefficients at every gate and does not assume sampled monotonicity of the polynomial.

The C++ gate upper rounds all rational quantities in units of 2^-32. For a scaled upper numerator A, true value <= A/S, S=2^32; ceil(AB/S) is an upper scaled product, and exponentiation by repeated squaring maintains this invariant. For the factor in (3) the scaled rounded power is multiplied by K z(z-1)/(2D(D-1)), rounded up once. The gate tests 21 times the sum of scaled bounds <=10 S; hence no approximate arithmetic is used.

## 3. Covering all but a bounded prime region

For five distinct sorted primes, N increases coordinatewise: n-phi(n) is the difference of the two products, and its coefficient of each p_i is the strictly positive difference of the remaining products. Thus N>=2310-480-1=1829 and D>=915. High half D<2(k+1) implies k>=457, so L<=235/(k+1)<=235/458<3/4 and all high indices pass. For low half, the universal half-probability bound yields L<=235/(2(k+1))<=10/21 for k>=246. Therefore it remains only to establish strict LC for k<=245.

For any graph with N vertices and E edges, extension counting gives
    (N-j)i_j-2E i_(j-1) <= (j+1)i_(j+1) <= (N-j)i_j.
The lower bound excludes the union of neighbors by the sum of vertex degrees; deleting a given vertex from independent j-sets containing it is injective into independent (j-1)-sets. Starting i_1/i_0=N, induction gives i_(j+1)/i_j>=N/(2(j+1)) as long as j<=N²/(2N+8E). Compare the lower ratio at j=k-1 with the upper at j=k. For k>=2 the lower strictly exceeds the upper when N(N+1)>4E(k²-1). Hence all indices <=J pass if
    (J-1)(2N+8E)<=N²,  4E(J²-1)<N(N+1).                                 (4)
Index 1 is automatic. This is A16/A17's edge-extension gate.

The exact edge count for squarefree n is
    2E=product_i(2p_i-1)-2n+1.
Indeed class d has phi(n/d) vertices of degree d-1; summing d phi(n/d) over all divisors factors as product_i(2p_i-1), then remove d=1,n and subtract the proper-class total N. The product is an integer strictly less than 32n, so 4E<=60n. For p=p_1, N>=n/p-1. Set K=246, C=61 K². If n>=Cp², then
    N² >= n(C-2/p) >= 122n(K-2) >= (K-2)(2N+8E),
    N(N+1) >= n(C-1/p) > 60n((K-1)²-1) >= 4E((K-1)²-1).
Therefore (4) passes for J=K-1, and all such n are analytic.

For the residual n<Cp², equivalently q r s t<Cp for p<q<r<s<t, p³<C is necessary. Moreover t<Cp/(qrs)<=C/40: for p>=3, qrs>=(p+1)(p+2)(p+3)>=40p, since (p+2)(p+3)-10p=(p-2)(p-3)>=0 and p+1>=4; for p=2, qrs>=3*5*7 and 2/105<1/40. Sieve primes through floor(C/40)+1. The five nested loops prune only by p³<C, q^4<Cp, qr³<Cp, qrs²<Cp and qrst<Cp; sortedness proves every pruning valid. This is exhaustive. p<=151, n<C*151²<2^37; products in N, E and row degrees fit uint64_t, cross-products and rounded gate powers fit unsigned 128 bits (largest numerator is <=2^32*246*(2^37)^2<2^114, even after ceiling additions). GMP exact binomial coefficient arithmetic has no precision cap.

## 4. Exact replay results and scope

[SquarefreeFive99.cpp](../sims/SquarefreeFive99.cpp), exact Git blob ac105268347231aec94d0d97bd7ee36006357d51, is the one-command complete residual verifier. Run with C++17, 64-bit unsigned long and GMP, assertions enabled:
    g++ -O3 -std=c++17 -Wall -Wextra -Werror SquarefreeFive99.cpp -lgmpxx -lgmp -o sf5
    ./sf5 residual.txt

For each enumerated tuple, first test (4) at J=245. Otherwise find the largest J<=245 satisfying (4), calculate actual D and the positive signed-row deficits, and use the uniform gate starting at max(6,J+1). If it fails, seek a smaller certified cutoff than K=246 by midpoint tests, keeping the certified upper endpoint (monotonicity of the computed rounded bound is unnecessary). Then compute exactly i_(J),...,i_(cutoff) from the signed rows, collecting equal integer exponents and using the recurrence binom(d,k+1)=binom(d,k)*(d-k)/(k+1). Check positivity and strict adjacent-product inequality at each residual index J+1 through cutoff-1. Assert the exact constant, linear coefficient and leading degree. This covers every interior index: the upper endpoint is certified by the uniform gate or the universal K=246 theorem, the lower by (4), and the intervening window by exact arithmetic.

Result of complete local replay, independently repeated after source cleanup:
    TOTAL 1995187 EARLY 1716875 GATE 268165 RESIDUAL 10147 CHECKS 163740 MAXWIN 56 MAXN 36453551
All 163740 strict inequalities passed. Residual output SHA256 ea8029952abd2fa661ef9ed27ba3b816bb8f51e97072533f0175ec5272607656. No random samples or floating-point tests. Source SHA256 cf726d8b85f69695cfb7992cd78c9b846edc7e6b371b617a7c0d124fbe162649.

[AntichainCurvature99.lean](../sims/AntichainCurvature99.lean), exact Git blob 8383a1c967e78e8f8acce549b34a9a61e3f7077f, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 21 named declarations, all with only standard axioms (several axiom-free). The general upper-closure/minimal-generation theorem and compatibility inheritance, deletion algebra, hypergeometric mode identity, scalar margins, upward rounding, prime cutoff and literal 81/236/235 enumeration are kernel checked. The bridge from integer residue graphs to class subsets, hypergeometric sampling proof and exhaustive C++/GMP computation are analytic/exact external computation, not an end-to-end Lean theorem.

This proves the entire squarefree five-prime class. Combined with A17's families it leaves Omega=5 shapes p²q²r and p²qrs, and higher multivariate shapes. The universal LC problem remains open; this is a companion theorem, not an additional count of Rather's already verified original.
