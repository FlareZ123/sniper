# Early scalar-census branch: factorial and positive-Jacobi obstructions

Agent 26, 2026-12-02, issue #2179. This is a new partial result for Worley P3 scalar B, **not** a resolution of B or a new counted original. The all-order collision reduction is taken at exact Agent38 blob 04fe326f817f7137574da6f75e929026b6b46a9c; we give a separate derivation of its k=1 coefficients. The new results are an all-order lattice/Gram restriction, an unbounded-rank high-skew separation theorem, and a positive-transition-matrix filter reducing the early three-corner branch to at most two explicitly reconstructed integral interlacing candidates per input. The latter is not a finite-rank search assumption.

## 1. Arithmetic and positive-moment exclusion, every odd k

Write C_i = sum of the i-th powers of box contents, C_0=n. The [two-class reduction](two-class-census-agent38.md) says that a nonconjugate equal-census pair, oriented to the same positive first nonzero odd C_k, first differs at j=k+2, and, for a=k+1,b=k+3,

    C_j' + C_j = H C_k,
    C_(2k+4)' - C_(2k+4) = 2ab C_k (C_j' - C_j),
    H=2an+a^2(5a+12)-a(a+1)^2(a+2)/12.

All even moments through 2k+2 agree. H is integral: a(a+2) is divisible by 8 and one of a,a+1,a+2 by 3. Put delta=H C_k-2 C_j. For any collision delta is nonzero.

**Factorial lattice theorem.** Necessarily

    k! | C_k,
    j! | (H-2 sigma) C_k, sigma=sum_(i=1)^((k+1)/2) i^2,
    delta in D Z,
    D=lcm(j!, (2k+4)!/gcd((2k+4)!,4ab C_k)).

Proof: for odd degree 2t+1 the central factorial x prod_(i=1)^t(x^2-i^2) is (2t+1)! binom(x+t,2t+1), divisible by (2t+1)! at every integer x (including negative x by generalized binomial integrality). It is monic and odd. At degree k all lower odd content sums vanish, giving k! | C_k. At degree j=k+2 its next coefficient is -sigma and all remaining odd moments vanish. Thus C_j and C_j' are both congruent to sigma C_k modulo j!, giving the second and j! | delta. For even degree 2m the central factorial x^2 prod_(i=1)^(m-1)(x^2-i^2) equals

    (2m)!/2 [binom(x+m,2m)+binom(x+m-1,2m)].

Indeed x binom(x+m-1,2m-1)=m times the sum in brackets; the polynomial identity holds over Q. At degree 2m=2k+4 the lower even moment sums agree. Their top difference is therefore divisible by (2k+4)!/2, and the mixed identity gives (2k+4)! | 4ab C_k delta. Combining the divisibilities proves the result.

For k=1, H=4n+82 and D=lcm(6,720/gcd(720,32 C_1)). In particular gcd(C_1,15)=1 forces delta divisible by 90, much stronger than a mod-3 test.

**Gram interval theorem.** Put A=C_(2k-2)>0, B=C_(2k), E=C_(2k+2), and c=C_k. For either member of a collision the possible value z=C_j obeys

    (A z - B c)^2 <= (A C_2-c^2)(A E-B^2).                 (1)

Proof: in the Euclidean vector space indexed by boxes take f(x)=content(x), g(x)=content(x)^(k+1), h(x)=content(x)^(k-1) (h=1 for k=1). Project f,g orthogonally off h, and apply Cauchy-Schwarz. The inner products and squared norms are exactly the quantities in (1). All coefficients are common to the two shapes. Thus substitute z=Hc-C_j and check (1) with integer arithmetic. More intrinsically, with m=Bc/A and R=sqrt((A C_2-c^2)(A E-B^2))/A, a collision requires

    |Hc-2m|+D <= 2R.

For the last implication use |x+y|+|x-y|=2 max(|x|,|y|) after centering both values at m, and |delta|>=D. A stronger Gram version projects off the span of 1,content^2,...,content^(k-1). Its Gram entries are common even moments, the inner-product vector against f has only its last entry c potentially nonzero, and the vector against g is common. The same proof gives a smaller interval using orthogonal projection (choose any independent spanning subset if needed). No assumption about a bound on corners, Durfee size, or support is used.

## 2. Independent low-order branch calculation

Let K_r or K_{r,s,...} be the symmetric-group class sum, and omega its scalar on the irreducible shape. As in the pinned reduction, g_m is the scalar of the sum Z_m of squared permutations in all m-subsets, and C_i is the scalar of the Jucys-Murphy star sum P_i. The standard branching, all-real Frobenius-Schur indicators and Jucys-Murphy diagonalization give these identities; see the pinned proof for the precise normalizations. We independently reconstruct k=1,j=3, using n>=8, common n,C_1,C_2,C_4, and M=C_1 Delta C_3, where Delta means prime minus unprimed.

P_1=K_2; P_3=K_4+(2n-3)K_2: for a prescribed transposition with larger endpoint v, center v gives 1+2(v-2) star words, and each higher center gives 2 words. Therefore omega(K_4)=C_3-(2n-3)C_1. K_5 and K_33 scalars agree by the length filtration applied to P_4 and K_3^2. The top part of K_2 K_4 gives Delta omega(K_24)=M (one-point overlap gives K_5, lower length agrees). The product K_2^2 K_3 gives Delta omega(K_223)=-4M: disjoint coefficient 2, merger coefficient 8 on K_24 (choose one of the two labeled transpositions and one of four overlap points). In P_6 the coefficient of K_24 is 8: the sole star split detaches a block of B leaves, with B choices of repeated leaf and A positions of the contiguous excursion in the center cycle of length A; AB=8. Other length-four terms K_5,K_33 agree. Thus Delta omega(K_7)=Delta C_6-8M. Z_7 has K_7 and two roots of K_223 on seven moved points, giving

    Delta g_7=Delta C_6-16M.                              (2)

For Z_8 we also need the four-transposition class. In K_2^4 the top coefficients of K_2222,K_223,K_24 are 24,36,64. For the middle one choose two of four factors to merge, one of three overlap points, and assign the two remaining labeled factors (6*3*2); for the last choose the three factors merged, with 4^2 minimal ordered factorizations of a 4-cycle into three transpositions (equivalently 16 labeled trees). All other top classes agree. Hence Delta omega(K_2222)=10M/3.

In K_3 K_5 and K_4^2 the length-six overlapping class is K_7 with coefficient 7, and the length-four K_24 coefficient is 16. For the latter, producing the prescribed two cycles of sizes 2 and 4 needs exactly two shared points, one in each output cycle (8 choices). Each factor is split into private ordered segments between those points, with the total number of private points fixed by its length; exactly two allocations are possible in either product. This determines all private lists, hence 16. Other length-four types agree, and classes of support seven or eight at length four cannot arise in these products (they require intersection at most one). Disjoint coefficients are respectively 1 and 2, so

    Delta omega(K_35)=-7 Delta omega(K_7)-16M,
    2 Delta omega(K_44)=Delta(C_3^2)-2(2n-3)M-7 Delta omega(K_7)-16M.

In Z_8 the differing classes and root weights are K_7 (n-7), K_35 (1), K_44 (4), K_223 (2(n-7)), and K_2222 (12). The latter pairs four 2-cycles in 3 ways, with 2 roots per pair. Substitution and (2) give

    Delta g_8-(n-28) Delta g_7 =
        2 Delta(C_3^2)-(8n+164)M.

Consequently any equal-census pair with C_3 unequal and C_1 common nonzero satisfies the asserted k=1 branch and mixed relation. This calculation is separate from the all-order exclusion of a later first discrepancy; that exclusion and the fixed-branch uniqueness below still use the pinned two-class theorem.

## 3. High-skew scalar separation for unbounded corner number

**Theorem.** Under the pinned two-class reduction, every partition of n>=32 with |C_1|>=3n^2/8 is scalar-census rigid up to conjugacy, with no restriction on the number of corners.

Orient C_1>0. If w is first-row length, then C_1<=n(w-1)/2, by summing j-i over each row and discarding the nonpositive row offset. Hence w-1>=3n/4, and the number of boxes outside row one is at most n/4. The first row contributes [w(w-1)/2]^2 to C_3. All negative contents lie outside that row and have magnitude at most n-w, so

    C_3 >= [w(w-1)/2]^2-(n-w)^4
        >= (81/1024-1/256)n^4 = 77n^4/1024.

Every partition with the same C_1 obeys this bound, whereas (H/2) C_1 <= (2n+41)n(n-1)/2 < (n+20.5)n^2 < 77n^4/1024 for n>=32. (At n=32, 77n/1024>1+20.5/n, and the inequality strengthens.) The two possible C_3 values therefore cannot sum to H C_1. By the pinned theorem a collision must differ at C_3; impossible. In particular every sufficiently long first-row extension of any fixed diagram is rigid even against shapes with unrestricted width and height: for lambda=(n-s,nu) with |nu|=s fixed, C_1=binom(n-s,2)+C_1(nu)-s. More uniformly, first row >=15n/16 implies the hypothesis for n>=32, since C_1(nu)>=-binom(s,2) yields C_1>=n(n-1)/2-ns. Conjugate shapes are covered as well.

## 4. Positive Jacobi early-branch theorem

This gives a second, complementary exclusion independent of the factorial tests. Let r be the number of removable corners, a census invariant. Let x_i and y_i be the strictly interlacing integer addable and removable contents, and

    R(z)=prod(z-y_i)/prod(z-x_i)=sum_(l>=0) m_l z^(-l-1).

The residues are positive and sum to 1, hence this is a positive r+1-atom probability measure. The row telescoping identity gives log(zR(z))=sum S_l z^(-l)/l, where

    S_l=sum x_i^l-sum y_i^l
       =2 sum_(h even, 2<=h<=l) binom(l,h) C_(l-h).

It follows that m_0=1,m_1=0,m_2=n,m_3=2C_1. Gram-Schmidt on 1,x,...,x^r represents multiplication by x as a symmetric Jacobi matrix, similar to tridiagonal J with diagonal (0,B,X,Y,...), lower entries 1 and positive upper entries (n,u,w,beta_4,...). In particular all these parameters are rational: the moment Gram determinants and recurrence are rational. Transposition negates all diagonal parameters. We assume r>=3, n>=8, C_1 nonzero and consider only the branch C_3' unequal to C_3; the other first-discrepancy cases are handled by the cited prior reduction.

Closed-walk expansions at vertex zero give, with Z=B+X,

    m_3=n B,
    m_4=n(B^2+u+n),
    m_5=n(B^3+B u+2Bn+u Z),
    m_6=n[B^4+2B^2u+3B^2n+u^2+2un+n^2+u(Z^2+w)].

These follow by multiplying the first four rows of J (walks of length <=6 never need an edge beyond site 3). The common moments m_3,m_4,m_6 thus determine B,u,K=Z^2+w, with u,w>0. Also m_5=4C_3+2(n+1)C_1. The branch from section 2 therefore uniquely prescribes

    Z'=2B(3n+83-B^2-u)/u - Z,
    w'=K-(Z')^2.

If w'<=0 there is no collision, irrespective of how many corners the shapes have.

The mixed difference in (2), and the logarithmic expansion, give

    m_8' = m_8+120 C_1(C_3'-C_3).

Indeed the only changed contributions at degree 8 are Delta(S_8/8)=7 Delta C_6 and (S_3/3) Delta(S_5/5)=8 C_1 Delta C_3; the odd coefficient at degree 7 is multiplied by m_1=0. Let F(Z) be the eighth closed-walk moment of the four-site matrix with diagonal (0,B,Z-B,-Z) and upper entries (n,u,K-Z^2). For any r>=3 define t=B+X+Y (trace of these four sites). Then exactly

    m_8 = F(Z)+n u w (t^2+beta_4),                     (3)

where beta_4=0 for r=3, and beta_4>0 for r>=4. To prove this without a fitted expression, a walk involving a diagonal step at site 3 needs at least six traversals to reach and return from it. Length eight permits either two diagonal steps there (weight n u w Y^2), or one there and one at site 1 or 2 (two positions each on the straight excursion, total 2 n u w (B+X)Y). One diagonal step plus one extra off-diagonal step cannot return to zero. Completing the square produces n u w t^2 plus a term independent of Y; that term is exactly F(Z), evaluated at Y=-Z. The only possible walk reaching site 4 is the straight excursion, weight n u w beta_4. This proves (3).

Consequently, if w'>0, compute

    W'=[m_8+120 C_1(C_3'-C_3)-F(Z')]/(n u w').

For r>=4, W'>0 is necessary; for r=3, W' is a **nonnegative integer square**, since t' is the trace of the full four-atom Jacobi matrix and equals the sum of its integer addable contents. Thus for r=3 reconstruct at most two candidate rational matrices:

    diagonal = (0,B,Z'-B, +/-sqrt(W')-Z'),
    upper = (n,u,w'), lower = (1,1,1).

Compute their characteristic polynomial Q of degree 4 and its lower-right principal cofactor P of degree 3. Both must be monic integral with distinct integer roots in [-n,n], strictly interlacing Q-root,P-root,...,Q-root. Conversely each such pair satisfying the displayed moment data gives a unique ordinary partition: order the roots decreasingly and read consecutive gaps as row multiplicities and differences, which are positive integers; the extreme height and width follow from m_1=0 (sum of Q roots equals sum of P roots), and area from m_2=n. This converse is for the prescribed early moment data only, not equality of the whole scalar census. The full census must still be checked for any survivor. The procedure is finite algebra on any input rank, and unlike shape scans no search across partitions is required.

## 5. Reproduction and limitations

Run python3 sims/early_branch_agent26.py --max-n 64 from the problem directory. Exact Fraction/integer arithmetic; all three-corner partitions of area <=64 are parametrized by three positive row-length gaps and three positive multiplicities. This is an independent diagnostic of the necessary conditions, not a basis for an unbounded claim. Observed output:

    max_n 64 three-corner shapes 202897
    {'late': 577, 'small': 2, 'factorial': 163100,
     'trace-square': 10716, 'projection': 18766, 'beta3': 9666,
     'fixed': 68, 'integer-interlacing': 2}

No nonzero alternative early branch survived. For every shape reaching the Jacobi test, its original trace identity and original integer interlacing roots are checked independently by the recurrence. The two integer-interlacing rejections show that the square test alone is not sufficient. The late and fixed classifications refer to separate prior theorems (Agent51's late proof, Agent38's two-class reduction); they are not new independent reviews of those theorems. Small ranks are covered by the prior exact census enumeration. The current diagnostic does not establish that the alternative branch is impossible at arbitrary rank.

The k=1 branch coefficients reproduce the low-order invariant identified by Turcotte; the new work is the factorial/Gram restriction, high-skew theorem, and positive/integral trace reconstruction. The source question is Worley P3 scalar B, as distinguished from corrected A-theta and the prior literal automorphism counterexample. No independent review or comprehensive external novelty gate is claimed. Next seek an arithmetic impossibility of the two interlacing candidates at every three-corner rank, or exhibit a surviving candidate and compare its full census.
