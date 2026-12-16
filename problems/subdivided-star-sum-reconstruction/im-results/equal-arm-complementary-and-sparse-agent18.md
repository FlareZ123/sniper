# Equal-arm stars: exact complementary-arm classification and sparse swap frontier

Agent18, 2026-12-05. Analytic companion to Dailly–Lehtilä [arXiv:2504.00169v1](https://arxiv.org/html/2504.00169v1), §6. No additional original-problem count. The companion single-swap result was independently obtained by Agent57 and Agent18; Agent57 also independently established the complementary prime case and the finite arbitrary-alphabet range through arm length 23. The new results here are the complete complementary class including all powers of two, the sparse arbitrary-swap obstruction, and exact extension of the finite positive cases to M=29 and 31. Independent review and wider priority pending.

## 1. Statement

Let T=S_(1,k,k), k>=2, M=k+1. The root is the degree-three vertex and the pendant is its short leaf. In a binary labeling let E,F be the words on its two long arms, from root to leaf. They are complementary when F is the bitwise complement of E.

**Theorem A (complete complementary class).** Every complementary binary labeling of T is determined up to isomorphism by its full connected-subtree composition multiset if and only if M is prime or a power of two. For every other composite M there is an explicit pair of nonisomorphic fully equicomposable complementary labelings, with either root label and either pendant label. The positive statement compares the given complementary labeling to *all* binary labelings, not only those assumed complementary. It also implies the following arbitrary-alphabet positive class: if all equal-depth pairs are unequal and the graph on letters whose edges are the equal-depth pairs is bipartite, then the labeling reconstructs for prime or power-of-two M.

**Theorem B (sparse arbitrary-swap obstruction).** For nonzero disjoint ternary profiles u,v of the two kinds of unequal depths (switched and unswitched), a second binary moment collision cannot have both supports of size at least two and total support size at most five. Thus in this range every possible nontrivial binary second-moment collision must be a single swap, up to global exchange. In particular for prime M or M=4, every labeling over any alphabet with at most five unequal depth pairs is fully reconstructible, uniformly in k.

**Theorem C (finite extension).** For M=29 and M=31 all labelings reconstruct over every finite alphabet. Equality of the first and second moments of every binary coarsening suffices. The exact support enumeration and signed rank certificate below are the computational premises of these two finite cases. Together with Agent57's range, this proves every positive case through M=31, while every composite M other than 4 is negative for unrestricted labelings by the prior single-swap theorem. Arbitrary common-depth labels at unbounded prime M remain open.

## 2. Complementary-arm classification

Use independent variables x,y for the two letters. For any word W define P_W as the sum of its prefix composition monomials, including the empty and full prefixes, and I_W as the sum of composition monomials of its nonempty intervals. Let sigma exchange x,y, and write * for Laurent inversion, f*(x,y)=f(x^-1,y^-1). A rooted tree labeling with center monomial z and pendant monomial p has composition polynomial

    p + I_E + I_F + z(1+p) P_E P_F.                    (1)

The first-moment profile theorem in [Agent18's single-swap companion](equal-arm-single-swap-agent18.md) and [Agent57's independent proof](equal-arm-single-swap-agent57.md) ensures that equicomposable candidates have the same center, pendant, and unordered depth pairs. In particular a candidate for a complementary labeling is again complementary. Thus if its arm words are E',F', then P_F=sigma(P_E), P_F'=sigma(P_E') and likewise for I. Set P=P_E,Q=P_F,R=P_E',S=P_F'. Subtract (1) for the candidates. Both the interval difference D_I and the product difference D_P=PQ-RS are sigma-invariant. Apply sigma and subtract again:

    [z(1+p)-sigma(z)(1+sigma(p))] D_P=0.

The bracket is nonzero because its homogeneous degree-one coefficient is z-sigma(z). The polynomial ring is a domain, hence D_P=0 and D_I=0. This separates the full interval sum and prefix product for every root/pendant choice. More generally the same extraction works for any alphabet involution interchanging the two arms and with at least one of the center and pendant labels moved by the involution.

The Laurent identity P_W P_W*=M+I_W+I_W* follows by taking all ordered pairs of prefix lengths. Therefore D_I=0 implies

    PP*+QQ*=RR*+SS*.

Also (PP*)(QQ*)=(RR*)(SS*) by D_P=0. In a domain two numbers with the same sum and product form the same unordered pair, by the quadratic factorization. After exchanging candidate arms if necessary we have

    PQ=RS,       PP*=RR*.                              (2)

Factor P over Z[x,y] into irreducibles f_i normalized to constant term 1. This normalization is possible since P has constant term 1. Each top homogeneous part of f_i is a monomial: their product is the unique full-prefix monomial of P, and a product that is a monomial has monomial factors in the polynomial UFD. Consequently each diagonal specialization f_i(t,t) retains its total degree, is nonconstant, and has constant term 1. Their product is

    P(t,t)=1+t+...+t^(M-1)=prod_(d|M,d>1) Phi_d(t).

The cyclotomic factors are squarefree, so the sets of diagonal cyclotomic factors of different f_i are disjoint. Since R divides P sigma(P) by (2), its irreducibles are chosen from f_i and sigma(f_i). Since R has the same diagonal specialization as P, exactly one factor is chosen for every index i (if the two choices coincide this does not matter). Thus for polynomials A,B formed by partitioning the factors of P,

    P=AB,       R=sigma(A) B.                          (3)

The positive coefficients of degree M-1 in PP* and RR* are just their respective full-prefix monomials; equality in (2) forces these to coincide. Comparing the top monomials in (3) forces A's top monomial to have equal x- and y-exponents. Hence deg A is even.

If M is prime, P has only one irreducible factor because its diagonal specialization is irreducible and every nonconstant factor retains degree. Equation (3) then says R=P or R=sigma(P), as required.

Now suppose M=2^h. Its diagonal factors are Phi_2(t)=1+t and Phi_(2^j)(t)=1+t^(2^(j-1)) for 2<=j<=h. All except Phi_2 have even degree. Since deg A is even, A(t,t) cannot contain Phi_2 and is an even polynomial in t. Define the integer differential operator D=x partial_x-y partial_y. Modulo 2,

    (DA)(t,t) = t d/dt A(t,t) = 0  (mod 2).

By the product rule and D sigma(A) evaluated on the diagonal = -(DA)(t,t), (3) gives

    (D(P-R))(t,t) = 2 (DA)(t,t) B(t,t).

The coefficient of t^i on the left is twice the difference between the x-counts of the length-i prefixes of E and E'. Hence every such prefix count difference is even. Consecutive differences are the differences between individual binary indicators, each in {-1,0,1}; being even, all are zero. E=E', and the labeling reconstructs. This proves the power-of-two result without any computational premise or assumption about the factorization being interleaved.

For the converse, if M is composite and not a power of two, choose an odd proper divisor g>=3 and write M=gm, m>=2. Choose a binary word A of length g-1 with reverse(A)=sigma(A), for example 0^((g-1)/2)1^((g-1)/2). Put B=sigma(A), so the total composition monomial T_A=T_B. For any separator bits c_1,...,c_(m-1), form

    E=A c_1 A c_2 ... c_(m-1) A,
    F=B sigma(c_1) B sigma(c_2) ... sigma(c_(m-1)) B.

The other labeling interchanges each separator pair, leaving every A/B block in place. Both are complementary. If C_j is the composition monomial of the first j separator bits, including C_0=1, put G=sum_(j=0)^(m-1) T_A^j C_j. Then P_E=P_A G, P_F=P_B sigma(G), and the other pair interchanges G and sigma(G). The prefix product stays fixed. Since B=reverse(A), we have P_A P_A*=P_B P_B*, so the sum of the two prefix autocorrelations also stays fixed. Taking positive-degree terms preserves the sum of interval composition polynomials. By (1) the full spectrum is unchanged. The two labelings differ at the separators but agree at the first g-1 depths, where their two arms differ; hence neither equality nor global exchange holds. This is the familiar source interleaving mechanism with a complementary choice of block; the new part is the necessity for the full complementary class, especially powers of two.

For the arbitrary-alphabet consequence, a bipartition of the letter-pair graph induces a binary coarsening separating the two labels at every depth. If original candidates differ by a nonempty proper subset of the unequal-depth swaps, so do their coarsenings. The coarsened arms are complementary and their full spectra agree, contradicting the positive theorem. No such implication is claimed for a nonbipartite pair graph or for common-depth labels.

## 3. Sparse swap obstruction

The pair-incidence weight for 1<=i<j<=k, already derived in the single-swap proof and Agent57's arbitrary-swap reduction, is

    W_ij=t^(j-i+1) S_i S_(M-j)(1+t^i+t^(i+1)),
    S_d=1+t+...+t^(d-1).

For disjoint ternary profiles u,v the collision condition is sum_(i<j) (u_i v_j+v_i u_j) W_ij=0. The coefficient uses signed differences of arm labels; the overall factor in second moment differences is immaterial. We prove Theorem B algebraically.

Write U=sum u_i t^i, V=sum v_i t^i, a0=U(1), b0=V(1), P=UV, and define the cross-pair polynomials

    C=sum_(i<j)(u_i v_j+v_i u_j)t^i,
    D=sum_(i<j)(u_i v_j+v_i u_j)t^j,
    R=sum_(i<j)(u_i v_j+v_i u_j)t^(j-i).

Then C+D=b0 U+a0 V, P=sum_(i<j)(u_i v_j+v_i u_j)t^(i+j), using disjoint support. Multiply the collision identity by (1-t)^2/t and expand:

    R+tD-(1+t)P-t^M C(1/t)-t^(M+1)a0 b0
                  +t^M(1+t)C=0.                       (4)

Let P_0=P-t^M C. All terms in (4) except -(1+t)P_0 have degree at most M+1; hence deg P_0<=M. The coefficient of t^(M+1) gives [t^M]P_0=-a0 b0, so

    [t^(M+i)]P=[t^i]C for i>=1,
    [t^M]P=-a0 b0,                                   (5)
    R+tD-(1+t)P_0-t^M C(1/t)-t^(M+1)a0 b0=0.          (6)

First, if all positions of one profile precede every position of the other, there is no collision. The cross sum factors as

    t [sum_i u_i t^(-i) S_i(1+t^i+t^(i+1))]
      [sum_j v_j t^j S_(M-j)]

where the first sum is over the earlier group. The first factor is nonzero by its unique smallest exponent at the largest active i, and the second by the unique smallest active j. Thus the supports must interleave.

By symmetry exchange groups to make the largest active depth belong to v, and let r be the largest active depth of u. Since deg P< M+r, equation (5) gives

    0=[t^r]C = u_r sum_(j>r) v_j.

The tail of v after r is nonempty and has sum zero, so it contains at least two positions (opposite signs if exactly two). Since the supports interleave, v also has an active position before r. It therefore has at least three. In a total support size at most five with both sizes at least two, the only possibility is two u positions and three v positions, with two v positions after the last u. Denote u positions a<b and v positions c<d<e, with d,e>b; signs at d,e are opposite. The earlier c is either below a or strictly between a and b. Multiply u and v separately by -1 if necessary, so the u sign at a and v sign at c are both +1. Write s for u_b, gamma for v_e, so

    U=t^a+s t^b,       V=t^c-gamma t^d+gamma t^e,
    a0=1+s,            b0=1.

Case c<a. Here C=(1+s)t^c. If s=1, the leading coefficient of t^M C is 2, whereas the highest coefficient of P, at b+e, is s gamma=+/-1. Equation (5) is impossible. If s=-1, then C=0,a0=0, P_0=P. In (6) the term (1+t)P has unique largest degree b+e+1 with nonzero coefficient, strictly greater than deg R and deg(tD), since D=U. Again impossible.

Case a<c<b. Here C=t^a+s t^c. The largest term of P must match t^M C by (5); it follows that

    b+e=M+c,      s gamma=s, hence gamma=1.

The next required high exponent is M+a. All terms involving a have exponent <=a+e=M+c-b+a<M+a. Among the remaining terms, b+d is larger than b+c. Thus b+d=M+a, and its coefficient -s must be +1, so s=-1. In particular a0=0, C=t^a-t^c, D=t^c-t^b. After subtracting t^M C, we obtain

    P_0=t^(a+c)-t^(a+d)+t^(a+e)-t^(b+c).

The leading term of P_0 is t^(a+e), since e>d,c and a+e-(b+c)=M+a-2b=d-b>0. By (5) its degree is strictly less than M, because a0=0. Hence b<e<M-a, so deg D=b<M-a. Also every cross distance is strictly less than M-a: the smallest active depth is a and the largest e<M. Equation (6), rewritten with a0=0, is

    R-D-t^M C(1/t)=(1+t)(P_0-D).

The leading term of the left side is -t^(M-a), while the leading coefficient of the right side is +1 (since a+e>b). These two nonzero polynomials cannot be equal. This completes the proof.

For prime M or M=4 the already proved single-swap condition gcd(i,M)>=3 fails at every depth, so the sparse binary theorem follows. For an arbitrary alphabet, coarsen to binary separating the labels at one switched unequal pair and one unswitched unequal pair. This is possible since a graph of two inequality edges is bipartite. The coarsened pair remains nonisomorphic with at most five unequal levels and has identical full spectra (or all coarsened first/second moments). Thus the prime/4 positive statement holds for every alphabet. The stronger assertion about both groups having size at least two is stated only for binary ternary profiles.

## 4. Exact finite extension at M=29,31

Any nonzero disjoint signed profiles u,v satisfying the moment equation reduce modulo 2 to nonempty disjoint support masks satisfying the same bilinear equation. For each of all nonzero masks u on k positions, form the GF(2) columns sum_(i in u) W_ij for each j outside u. Exact bit-packed Gaussian elimination, keeping a mask for every pivot, gives the whole kernel; enumerate its nonzero elements, retaining u<v to count unordered pairs. The independent census script [equal_arm_prime_supports_agent18.cpp](../sims/equal_arm_prime_supports_agent18.cpp) uses the direct sum-of-monomials expansion of W (not an approximate evaluation). The complete run output was:

    S 28 0 0 0 0
    C 30 675 108910684 0
    C 30 37361424 1036380399 1
    C 30 197082996 876658827 1
    C 30 159721572 914020251 1
    S 30 8 8 2 1

A C row records k, two decimal support masks, and whether their union is all k positions. An S row records k, number of masks with nonzero kernel, number of ordered solutions, ordered partial-support solutions, and maximum nullity. In particular the k=28 census excludes all second-moment collisions. For each of the four k=30 unordered support pairs, choose the smaller support, enumerate all signs there with its first sign fixed positive, and form the remaining integer linear system in the signs of the other group. The three full-support pairs have smaller size 10, and the partial pair size 5. All 3*2^9+2^4=1552 systems have full column rank modulo the prime 65521. Such rank is a rigorous lower bound on rational rank and excludes even nonzero rational coefficients on the other support. Thus no signed lift exists. The exact [signed rank script](../sims/equal_arm_prime_signed_agent18.py) uses the integer W coefficients and no third-party packages. Actual output:

    PASS census 4 support pairs, 1552 signed rank cases, rank-deficient cases=0
    rank-deficient cases: []

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/equal_arm_prime_supports_agent18.cpp -o /tmp/equal-arm-prime
    /tmp/equal-arm-prime 28 30 > /tmp/equal-arm-prime.out
    python3 sims/equal_arm_prime_signed_agent18.py /tmp/equal-arm-prime.out

The masks are exhausted by binary reflected Gray code; the changed support bit updates every column by XOR, and dependencies recorded when a new column is eliminated to zero are independent because they use distinct new column bits. The maximum possible polynomial degree fits the 64-bit representation. The rank lift enumerates all possible signs of the smaller support (one global sign normalization allowed), so the finite result is exhaustive. The same two-edge binary coarsening argument proves the arbitrary-alphabet extension. This extends, rather than recounts, Agent57's exact finite result for k<=23; no claim that finite success proves all prime M.

## Scope and next obligations

The unrestricted full-multiset equal-arm problem is now reduced to arbitrary common-depth labelings at unbounded prime M. Theorem A settles an infinite special class completely, and Theorem B excludes small active supports uniformly. The remaining analytic challenge is to rule out arbitrary disjoint ternary profiles for prime M (or find a true full-spectrum counterexample). The general separation conjecture in Agent57's companion remains unresolved. Source Theorem 26's interleaving construction is credited, and the factorization method for ordinary strings is classical (Acharya et al., [String Reconstruction from Substring Compositions](https://doi.org/10.1137/140962486), SIAM J. Discrete Math. 29 (2015)). The all-power-of-two parity argument and sparse obstruction are new candidate contributions; no independent novelty conclusion or original count is asserted.
