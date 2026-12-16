# Singular minimum trace: divisor allocations, exact half-path join, and prime four-/five-vertex classification (Agent12)

## Scope and main results

Let J be the real symmetric tridiagonal matrix of order n>=2 with positive integer diagonal d=(d_1,...,d_n) and nonzero off-diagonals of squared magnitudes w_i in the positive integers. Signs may be changed by a diagonal orthogonal matrix. Write S(d)=sum d_i. We determine a new exact arithmetic parametrization of every PSD singular J, a meet-in-the-middle optimization with exact admissible pruning and fractional-residue joins, and the complete minimum/argmin for constant prime weight at n=4,5. The general nonintegral-intercept minimum at arbitrary n remains open as a closed formula. This is a companion to the [arbitrary-weight minimum PD/PSD theorem](weighted-minimum-trace-agent12.md), not another sourced original.

## 1. Divisor allocation theorem for every singular word

The proper left Schur pivots of J are x_1=d_1 and x_i=d_i-w_(i-1)/x_(i-1); J is PSD singular iff x_i>0 for i<n and x_n=0. Indeed every proper principal subpath of an irreducible PSD singular path is PD: its kernel is one-dimensional and has no zero coordinates (change signs to make offdiagonal entries negative and use the minimum-eigenvector positivity for an irreducible tridiagonal, or the standard absolute-value Rayleigh argument). LDL gives the converse directly.

**Theorem 1.** All PSD-singular positive-integer diagonal paths are in bijection with positive integer sequences b_1,...,b_n and h_1,...,h_(n-1) satisfying

    b_1=b_n=1, h_i divides w_i,
    gcd(b_i,h_i b_(i+1))=1,
    gcd(b_(i+1),w_i/h_i)=1,

and the interior divisibilities

    b_i divides h_i b_(i+1)+(w_(i-1)/h_(i-1)) b_(i-1)   (1<i<n).

The diagonal is reconstructed by

    d_1=h_1 b_2,
    d_i=[h_i b_(i+1)+(w_(i-1)/h_(i-1)) b_(i-1)]/b_i,
    d_n=(w_(n-1)/h_(n-1)) b_(n-1).

The proper pivots are x_i=h_i b_(i+1)/b_i. In particular

    S(d)=sum_(i=1)^(n-1) [h_i b_(i+1)/b_i+(w_i/h_i)b_i/b_(i+1)],
    det J_[1,n-1]=product h_i,  det J_[2,n]=product (w_i/h_i).

Reversal maps b to its reversal and h to the reversed complementary divisor sequence w_i/h_i.

Proof. Write x_i=a_i/b_i in lowest terms, including x_n=0/1. Since gcd(a_i,b_i)=1, the reduced denominator of w_i/x_i is a_i/gcd(a_i,w_i); subtracting it from an integer leaves that denominator unchanged. Define h_i=gcd(a_i,w_i), giving a_i=h_i b_(i+1), including the terminal step. This proves both gcd conditions and the displayed diagonals. Conversely these gcd/divisibility conditions yield positive integral diagonals; direct substitution in LDL gives the claimed positive pivots and terminal zero. Both directions uniquely recover the data. The trace telescopes by summing d_i=x_i+w_(i-1)/x_(i-1) with x_n=0. The left determinant is the product of pivots, telescoping b_(i+1)/b_i. At any cut i, eliminate the proper left and right blocks except their adjacent boundary vertices. The residual 2x2 PSD singular block has diagonal x_i and the right-eliminated pivot y_(i+1), so x_i y_(i+1)=w_i. The second gcd condition makes (w_i/h_i)b_i/b_(i+1) reduced, proving reversal and the right determinant. In particular every leading (n-1)-determinant divides the full edge product.

## 2. Prime-weight marks and one-anchor classification

For constant prime w_i=p the h_i are 1 or p. Mark the first vertex when h_1=p, the last when h_(n-1)=1, and each interior vertex where h_(i-1)=1 and h_i=p. Every marked diagonal is divisible by p: at an interior mark the reconstruction numerator is p(b_(i-1)+b_(i+1)), and b_i is coprime to p. Every h word has at least one mark (if it starts at 1 and ends at p it has a 1-to-p transition; otherwise an endpoint is marked). Consequently a word with k marks has at least k distinct diagonals >=p, not just the single modular obstruction. A one-mark interior h word is exactly 1^a p^b with a,b>=1; one-mark endpoint words are all 1 or all p. The denominator sequence can be divisible by p only at an interior p-to-1 transition: either h_i=p or h_(i-1)=1 forces gcd(b_i,p)=1 by Theorem 1.

A useful independent one-anchor formulation: suppose exactly one diagonal is a multiple of p, at an interior vertex, and equals k p. Both sides are PD. Let D_L,D_R be the side determinants and C_L,C_R the cofactors deleting the boundary vertex next to the anchor. All four are positive and prime to p (empty cofactors equal 1), by determinant expansion modulo p. Moreover gcd(C_L,D_L)=gcd(C_R,D_R)=1: the continuant recurrence D_j=d_j D_(j-1)-p D_(j-2), D_0=1, implies the gcd of adjacent continuants has only prime factor p. Schur elimination at the anchor says C_L/D_L+C_R/D_R=k. Reduced denominators must coincide, hence D_L=D_R=D and C_L+C_R=k D. Conversely any such two PD words give a PSD-singular join with anchor k p. For k=1 this is complementary-cofactor equality with common determinant.

If the unique high diagonal is p at an endpoint and all other diagonals <p, elimination of that endpoint subtracts 1 from its neighbor. For n>=3 the reduced irreducible PSD-singular path has positive diagonals; all of them are strictly between 0 and p, contradicting determinant zero modulo p. Thus in the applications below the unique p is interior.

## 3. Complete four-vertex minimum for prime p

For every odd prime p,

    S_4(p)=min_(d positive, d divides p+1) [p+2d+2+(p+1)/d].

All minimizers are (d+1,p,1+(p+1)/d,d) and their reversals, for minimizing divisors d. For p=2, S_4=9 and the eight minimizers are the near-square pivot choices already characterized.

Proof for p>=11. Each displayed candidate is singular PSD: the left scalar is d+1 and the right pair has determinant d+1 and boundary inverse d/(d+1), giving anchor Schur pivot zero. The divisor d=2 yields budget (3p+13)/2 < 2p+2. A minimizing word therefore cannot have two diagonals >=p, nor one >=2p. Determinant zero modulo p forces exactly one diagonal p and the endpoint argument puts it at an interior vertex. Up to reversal write (a,p,b,c), a,b,c<p. Schur at p requires 1/a+c/(bc-p)=1, so a>=2 and

    c[(a-1)b-a]=(a-1)p.

The bracket is positive and coprime to a-1; it is 1 or p. If 1, c=(a-1)p contradicts c<p. If p, c=a-1=d and b=1+(p+1)/d, exactly the claimed family. Every listed candidate is genuinely feasible, even if a nonminimizing divisor gives another large diagonal, so minimizing over all divisors is exact. The small odd primes 3,5,7 are checked by finite exact composition enumeration below: minima 11,14,17, respectively, and precisely the same formula/argmin. No unbounded assertion relies on the diagnostic for p>=11.

## 4. Complete five-vertex minimum for prime p>=11

Use the following two finite divisor families, retaining tuples whose unique displayed p is their only diagonal >=p and whose trace is <=2p+7, as well as reversals.

* Anchor second: for 1<=A<=p-2 and d dividing p+A with A dividing p d+1,

      (A+1,p,1+(p d+1)/A,(p+A)/d,d).

* Anchor central: for 1<=g<=floor((p+7)/5)-1, factor g p+1=u v with u+1 and v+1 divisible by g. Put a=(u+1)/g,d=(v+1)/g, require a,d>=2 and gcd(a,d)=1, and take

      (a,g d,p,g a,d).

**Theorem 2.** S_5(p) is the smallest trace of these two divisor families, and the full argmin is precisely their minimum-trace tuples. The families are nonempty for every prime p>=11. In particular

    S_5(p) <= p+5(p+11)/6         if p=1 mod 6,
    S_5(p) <= p+2(5+(p+1)/3)      if p=5 mod 6,

and both bounds are strictly below 2p+8.

Proof. The first construction for p=1 mod 6 uses central a=2,d=3,g=(p+5)/6, and the second for p=5 mod 6 uses g=1,a=4,d=1+(p+1)/3. In both, gad=p+a+d, all nonanchor diagonals <p, and the two PD side determinants equal a+d. Their boundary cofactors a,d sum to that determinant, so they are singular PSD and have the displayed trace. The strict bounds follow for p>=11.

Let a minimizer have trace <=2p+7. Since 3p+2>2p+7, it has at most two high diagonals (>=p); at least one is a multiple of p. If there are exactly two high diagonals then the other three have total <=7. Any adjacent low pair has product <=9<p, contradicting positive definiteness of its principal 2x2 block. Thus the word must alternate (x,p+u,y,p+v,z) with x,y,z>=1, u,v>=0, x+y+z+u+v<=7, and at least one of u,v zero (neither high diagonal reaches 2p). Eliminating the three scalar lows gives a PSD singular 2x2 matrix with offdiagonal of magnitude p/y and diagonal

    A'=p(1-1/x-1/y)+u, B'=p(1-1/y-1/z)+v.

Both diagonal entries must be strictly positive. If x=1, positivity gives u*y>p, but u+y<=5, contradiction; y=1 and z=1 likewise. Thus x,y,z>=2. If all three are 2, the high vertex with zero excess has zero Schur diagonal, impossible. The only other possibility has one low 3 and two 2, u=v=0. An outer 3 again gives a zero diagonal; a middle 3 gives A'=B'=p/6 with offdiagonal p/3, a negative determinant. Therefore two high diagonals are impossible.

There is exactly one high diagonal, a multiple of p. If it is >=2p, the four low diagonals total <=7; at least one adjacent pair has product <=6<p, again impossible. Thus the high diagonal equals p and is interior.

If the anchor is second, write (A+1,p,b,c,d). The left determinant and cofactor are A+1 and 1; the right determinant and cofactor must be A+1 and A by the one-anchor theorem. Thus cd=p+A and b A-p d=A+1, giving exactly the first family. Conversely these equalities ensure that the right block's reverse leading minors d,A,A+1 are positive, and the anchor Schur pivot zero.

If the anchor is central, write (a,b,p,c,d). The one-anchor theorem gives ab-p=cd-p=a+d. Since a,d<p, gcd(a,d) divides p and hence is 1. Neither a nor d can be 1 (then b or c exceeds p). Therefore b=g d,c=g a for g>=1, and gad=p+a+d, equivalent to (ga-1)(gd-1)=gp+1. Since a+d>=5, the trace bound yields g+1<=(p+7)/5. Conversely these factors give positive side determinants a+d, and the Schur pivot at p is zero. This proves both the exact finite minimization and the complete equality classification.

For p=2,3,5,7 the minimum is 12,14,18,22 respectively. The p=2 sixteen words are the independent near-square proper-pivot choices. At p=3 and p=5 the sole minimizing word is (2,p,4,p,2). At p=7 the minimizers are (2,7,4,7,2), (2,6,7,4,3), and the reverse of the latter. These finite exceptions follow from direct exact composition enumeration through the stated upper bounds.

## 5. Exact meet-in-the-middle singular minimum at arbitrary length and weights

The [earlier scalar intercept theorem](weighted-minimum-trace-agent12.md) says that for a PD path with edge sequence e and trace S, the largest final Schur pivot is S-c(e), where c(empty)=0 and c' = min_(integer s>c)(s+w/(s-c)). Reverse the word for the largest initial pivot. We use this as a necessary completion lower bound, not a singularity test.

Fix a total budget B (a universal feasible choice is sum_i(1+w_i), by proper pivots all 1 and terminal zero). For an endpoint prefix of j vertices, integer trace S and positive final pivot x, a PSD-singular completion with budget B necessarily satisfies

    S+c(reversed remaining suffix edges)+w_j/x <= B.                 (1)

Indeed the remaining suffix principal block is PD. Its boundary pivot from right elimination must equal w_j/x by the 2x2 cut argument, and its maximum for its trace is given by the intercept theorem. This bound applies also when the suffix is a single vertex (c=0).

Split the path at a middle vertex into two nearly equal endpoint prefixes. Enumerate positive-pivot states to the required half lengths, extending by positive integers d with new pivot x'=d-w/x>0 and pruning by (1). For a state with the same pivot as another, keep only the least prefix trace (and every tied word if all optimizers are wanted). This dominance is exact: any completion uses the same boundary correction and remains feasible after substituting a cheaper prefix. It also ensures that no global minimizer is removed except a duplicate. The enumeration may restrict d by the exact rational inequality (1), or simply enumerate to B.

For left and right pivot states x,y with costs S_L,S_R, put z_L=w_L/x and z_R=w_R/y (an absent side contributes zero). The central diagonal must equal z_L+z_R; hence singularity is equivalent to complementary fractional residues modulo 1. The total trace is (S_L+z_L)+(S_R+z_R). Bucket the right states by fractional part of z_R and retain the smallest S_R+z_R and its ties in each bucket. For every left state look up the complementary residue -z_L modulo 1, and minimize that sum over matches within budget. This is an exact hash join in rational arithmetic; central diagonal is positive integral and the Schur complement vanishes. It returns an optimum and, retaining ties, all optima. The final join costs linear many state visits plus output, rather than pairwise comparisons of all half-path states.

The algorithm enumerates only prefixes through ceil((n-1)/2) vertices, instead of full length, and at most sum_(j<=ceil((n-1)/2)) binomial(B,j) positive integral prefixes within budget per side. Arithmetic bit lengths are polynomial in n and log(B max w). This is still potentially exponential and not a polynomial-time claim for the singular minimum. Storing all tied words may be large; predecessor DAGs can replace explicit tie lists.

As another immediate consequence, the singular minimum at constant w is subadditive in the number m of edges: glue two optimal paths at a common endpoint, adding their endpoint diagonals. The positive-pivot sum representation or a shared positive kernel (rescale both nullvectors at the common endpoint) proves PSD singularity; trace adds. Hence the singular slope sigma_w=inf_m S_(m+1)(w)/m exists by subadditivity and is at least the PD rotation slope rho_w. The possible equality/strict gap, and closed nonintegral-intercept minimum for general lengths, remain unresolved.

## 6. Reproduction and status

Run the standalone standard-library [exact diagnostic](../sims/weighted-singular-arithmetic-agent12.py). Direct full-composition enumeration of all variable-weight words with 1–4 edges and edge weights 1–3 agrees exactly with the meet-in-the-middle minimum and every minimizing word (120 edge words, 730 minimizers). Divisor allocation reconstruction and reversal agree on all 730. All four-vertex prime formulas and minimizer sets for 35 odd primes through 151 (92 minimizers) and five-vertex formulas for 32 primes >=11 through 151 (64 minimizers) agree with exact independent rational half-path optimization. The four small primes are also checked by full exact compositions (through their displayed minimum); small-prime minima and equality sets are thereby certified. The analytic proofs above cover unbounded prime values, not extrapolation. Independent review and scoped external priority remain pending; no additional sourced original count.
