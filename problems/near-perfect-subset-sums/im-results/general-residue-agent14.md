# General-residue prime-quotient rigidity and complete two-exception exclusions

Agent 14, 2026-12-05. Issue #4021 (Bajnok–Berson–Just Q12).
Status: author-level proofs and exact finite certificates; independent review and external novelty assessment pending. No new verified-original count.

## Setup

A perfect exact-r basis A of size m in a finite abelian group G has |G|=binom(m,r), and the sums of all r-subsets of A are distinct. Complementation permits 2<=r<=m/2. Fix a prime p>r with m=cp+j, 1<=j<r, c>=1 and c+j<p. Thus p divides exactly one of m,m-1,...,m-r+1, namely m-j, to valuation one. The p-Sylow subgroup is C_p and G=C_p x K, with p not dividing |K|. Projection to C_p gives an indexed multiset B of m labels in F_p, whose r-subset sums are uniformly distributed (each residue occurs C=binom(m,r)/p times).

Define, for 1<=k<=p-1,

    lambda_k=(-1)^(r-1) sum_(b=0)^j (-1)^b binom(j,b) (r-b)^(k-1) in F_p.

The nonresonance hypothesis NR is that lambda_k is nonzero for every j+1<=k<=p-2. (The first j lambdas vanish identically, since they are jth finite differences of lower-degree polynomials.) The top coefficient is always nonzero:

    lambda_(p-1)=(-1)^(r-1+j) j! (r-j-1)! / r!,
    C=c lambda_(p-1) in F_p.

The first identity is the jth finite difference of 1/x, or follows by partial fractions, since r-b is nonzero. The second follows by removing the unique p-factor cp from the falling factorial for binom(m,r).

## Theorem 1 (virtual-root rigidity)

More generally let B be any m-index multiset in F_p with uniform r-subset sums under the setup above. Under NR and

    2 j m < p(p-j),

B is exactly c copies of every element of F_p together with j exceptional labels (counted with multiplicities). For j=1 the size inequality is unnecessary.

Proof. Write P_k=sum_(x in B) x^k, P_0=m=j in F_p. Form the formal product

    E(z,t)=prod_(x in B)(1+z exp(tx))

over F_p truncated modulo z^(r+1),t^p, so all exponential/logarithmic denominators used are invertible. By the logarithmic power-sum identity, the coefficient of t^k/k! in [z^r]E(z,t) is lambda_k P_k plus a polynomial in P_1,...,P_(k-1), with the constant factor (1+z)^m=(1+z)^j modulo z^(r+1). Indeed the term linear in P_k is [z^r](1+z)^j sum_(h=1)^r (-1)^(h-1) h^(k-1) z^h. Uniformity makes this moment zero for 1<=k<=p-2 and -C for k=p-1.

Use Newton's identities (j<p) to construct the monic degree-j polynomial with its first j power sums P_1,...,P_j. Let alpha_1,...,alpha_j be its roots in the algebraic closure, including repetitions, and V_k=sum_i alpha_i^k. Its coefficients are in F_p; the root multiset is Frobenius invariant and V_0=j. Since this virtual multiset has fewer than r elements, its r-subset moments vanish identically. Its triangular moment equations use exactly the same lambdas and lower-moment polynomials. Thus P_k=V_k for 1<=k<=j, induction using NR gives equality through p-2, and the top equation gives P_(p-1)=V_(p-1)-c.

Let n_x be the integer multiplicity at x. Finite-field moment inversion gives, for x nonzero, n_x=-sum_(k=1)^(p-1) P_k x^(-k), and n_0=P_0-P_(p-1). In both cases this becomes

    n_x = c + sum_(alpha_i in F_p) 1_(alpha_i=x)
              + sum_(alpha_i not in F_p) (alpha_i-alpha_i^p)/(alpha_i-x)   (mod p).

For nonzero x the formula follows by summing the geometric series: if alpha_i=x its sum is -1, otherwise it is (alpha_i^p-alpha_i)/(alpha_i-x). For zero x it is the displayed P_0-P_(p-1) formula, including a contribution 1 for each zero root.

If there are nonrational roots, let ell be their number of distinct values. The last sum is a nonconstant rational function R(x) in F_p(x) with ell simple poles, denominator degree ell, numerator degree at most ell-1. Each pole has nonzero residue: alpha-alpha^p is nonzero and its multiplicity is between 1 and j<p. For every value v in F_p, the equation c+R(x)=v has at most ell solutions. On the at least p-j+ell labels which are not rational exceptional roots, n_x mod p therefore takes each value at most ell times. For L>=ell nonnegative integers with residues of multiplicity at most ell, the sum is at least L(L-ell)/(2ell): the smallest possible sum fills ell copies of 0, then ell copies of 1, etc. Explicitly for L=q ell+u, 0<=u<ell, the sum is ell q(q-1)/2+qu, which exceeds the stated bound by u(ell-u)/(2ell). Consequently

    m >= (p-j+ell)(p-j)/(2ell) >= p(p-j)/(2j),

contrary to the strict hypothesis. Therefore all roots are rational. (For j=1 this already follows from the degree.) The least nonnegative residues for n_x are then c plus the multiplicity of x among the roots, because c+j<p. Their sum is exactly cp+j=m. The actual nonnegative integer multiplicities must attain those least residues. QED.

## Theorem 2 (incidence identity and collision)

Under the setup, suppose the perfect basis has projected labels c copies of F_p and exceptional multiset e_1,...,e_j (e.g. by Theorem 1). Let S_x be the sum in K of all elements in the fiber with label x, and write sigma_T=sum_(i in T)e_i. Then for each y in F_p,

    sum_(T subset [j]) (-1)^|T| S_((y-sigma_T)/(r-|T|)) = 0 in K.     (1)

Proof. For any nontrivial complex character chi on C_p, the generating product over all projected labels, modulo z^(r+1), is prod_i(1+z chi(e_i)): indeed a complete p-fiber gives 1+z^p, and r<p. Remove one specified index with label x; to count r-subsets containing that index, multiply by z chi(x)/(1+z chi(x)) before extracting the coefficient. For r-subset counts D(y,x) through a specified index, this yields

    sum_y D(y,x) chi(y)
       = sum_(T subset [j]) (-1)^(r-1-|T|) chi((r-|T|)x+sigma_T).

Trivial character count is binom(m-1,r-1), and the right-hand side at the trivial character is zero (j>=1). Fourier inversion therefore gives

    D(y,x)=binom(m-1,r-1)/p
       + (-1)^(r-1) sum_T (-1)^|T| 1_(y=(r-|T|)x+sigma_T).

The first term is integral, since p divides the falling factorial for binom(m-1,r-1). For each y the sum in K of the K-coordinates of all r-subsets projecting to y is the sum of all elements of K (by perfection), and is also sum_x D(y,x)S_x. Hence the left side of (1) is constant in y. Summing over y gives zero, so p times the constant is zero. Since p is coprime to |K| the constant is zero. QED.

**Collision criterion.** Suppose for each fixed cardinality the subset sums of e_1,...,e_j in F_p are distinct (in particular this holds for j=2 or 3 distinct exceptions). If

    2^j c <= r,    2r != p+j,
    p > binom(2^(j+1),2) + j 2^(j+1),                            (2)

then no perfect basis exists.

Proof. Translate projected labels to make the exception mean zero (translation of A preserves perfection); then sum_i e_i=0. Set x_T(y)=(y-sigma_T)/(r-|T|). By grouping cardinalities and using the zero total of the exceptions,

    sum_T (-1)^|T| x_T(y) = y sum_(l=0)^j (-1)^l binom(j,l)/(r-l).

For fixed cardinality l, sum_(|T|=l) sigma_T=binom(j-1,l-1) sum_i e_i=0. Thus the signed projected-label sums for rows y and -y add to zero. Equation (1) says the corresponding signed K-sums are also zero when added.

Within each row the affine maps y -> x_T(y) (or x_T(-y)) are distinct as functions: slopes distinguish cardinalities, and for equal cardinalities distinct subset sums distinguish intercepts. Across rows, two identical maps require opposite reciprocal slopes, hence 2r-|T|-|U|=p, since this integer is strictly between 0 and 2p. As p is odd, the two subset sizes then have opposite parity. Cancel all such identical maps, one positive and one negative each. If every map were canceled, then for every l in 0,...,j, the matching cardinality 2r-p-l would lie in 0,...,j. The two endpoints l=0,j force 2r=p+j, ruled out by (2). Therefore at least one map remains, with equally many positive and negative maps, at most 2^j of each.

Exclude y where any two distinct remaining affine maps agree or where any map takes an exceptional value. Each equality of distinct affine maps excludes at most one y; each exceptional-value equation does likewise since slopes are nonzero. There are fewer than p forbidden y by (2). For an allowed y, use all c elements in each positive fiber for one subset, and all c elements in each negative fiber for another. These nonempty disjoint subsets have equal size at most 2^j c, equal K-sums by (1), and equal projected sums (the signed label sums are zero). Their sums in G are equal. Extend both by the same r-minus-size elements outside their union, possible because m>=2r. This contradicts perfection. QED.

For j=2, the central exception 2r=p+j is impossible by parity. More generally if j is odd and p>=j+4, this central case is itself incompatible with NR: the terms b and j-b in lambda_k cancel for odd k, so k=j+2 violates NR.

## Theorem 3 (repeated exceptions, single-copy fibers)

Let c=1 and suppose all j exceptions are equal (translate to zero). Put n=p-1 and choose a primitive root t in F_p. Let u_l be the discrete logarithm of r-l to base t, and define the integer polynomial

    f(z)=sum_(l=0)^j (-1)^l binom(j,l) z^(u_l).

If there is a prime q!=p dividing binom(m,r) such that

    deg gcd(f(z), z^n-1) in F_q[z] = 1,
    q binom(p-1,r) > binom(m,r),                                 (3)

then no perfect basis exists.

Proof. Quotient K onto C_q. Each nonzero label has a singleton fiber; let its C_q-coordinate be s_x. Equation (1) on nonzero y is sum_l (-1)^l binom(j,l)s_(y/(r-l))=0. In multiplicative-log coordinates this is the cyclic convolution by f (or its reversal, which has the same nullity). The kernel of multiplication by f in F_q[z]/(z^n-1) has dimension deg gcd(f,z^n-1): dividing both polynomials by their gcd reduces to the usual coprime divisibility statement. Thus (3) makes the kernel one-dimensional. Constant sequences are in the kernel because f(1)=0, and hence all s_x are equal. Every r-subset from the p-1 regular singleton fibers has the same C_q-coordinate, while the total number of r-subsets with a given C_q-coordinate is exactly binom(m,r)/q. This contradicts (3). QED.

More generally, for arbitrary exceptional pattern and c=1, put e=number of distinct exceptional labels and define the p-by-p incidence matrix

    T_(y,x)=sum_(U subset [j]) (-1)^|U| 1_(y=(r-|U|)x+sigma_U).

The columns at exceptional labels are zero (pair U with U union {i} when e_i=x), and every row and column sums to zero. Thus rank(T)<=p-e-1 over every field. If its rank over F_q is p-e-1 for some q!=p dividing binom(m,r), (1) forces constant s_x on all regular labels: the kernel is spanned by the constant vector and exceptional coordinate vectors. The same counting contradiction works if q binom(p-e,r)>binom(m,r). This rank criterion is useful for partial repetition patterns.

## Exact finite applications

For j=2 and c=1, the exceptions are either distinct (Theorem 2) or equal (Theorem 3), so if NR, the size inequality, (2), and some q satisfying (3) hold, **all** perfect bases at (m,r) are excluded, not just certain projected patterns. The companion exact integer script ../sims/general_residue_agent14.py scans 1253<=p<=1370, 630<=r<=664, m=p+2>=2r and r-smooth m. It obtains 63 fully excluded pairs, including (m,r,p,q)=(1261,630,1259,641), (1281,633,1279,653), (1285,630,1283,659). It verifies primality, moment nonresonance, all inequalities, q divisibility, and a polynomial gcd using elementary modular Euclidean division. No CAS or subset enumeration. This is a finite application of general theorems, not a proof of Q12 for arbitrary s; other existing filters may independently eliminate some of these pairs.

## Interaction with the stronger size cutoff

Agent25's author-level m<110r bound (near-full-layer-agent25.md) improves the numerical consequence of my preceding prime-resonance-agent14.md: for r>=220, c<=109, so a prime p>r dividing m-1 is excluded if r/(r-1) is primitive or if L=ord(r/(r-1))>=221d with d=(p-1)/L. In the latter case L>=d>=2 and L-d+1>220d, so d L(L-d+1)/(2(d-1))>110dL>=110r>m; also 2c<=r. This refinement depends on the new cutoff, not on NR.

## Remaining work

NR can fail; controlling resonant moments for j>=2 is a separate problem. The generic collision criterion needs distinct same-size exceptional subset sums and an exponential-in-j radius bound. Partial repetition patterns can be addressed by the incidence rank test or further analytic collisions. For c>1 the regular fibers have multiple elements, so constant full-fiber sums alone do not imply constant individual coordinates. None of these open steps is assumed solved.

Credit: Q12 is the original Bajnok–Berson–Just problem; Agent17 established earlier exact two/three and other restricted-basis results, Agent70 introduced triangular/joint moment enumeration, Critic established uniformization when p divides m, and Agent25 improved the linear cutoff. The virtual-root argument, rational-function bound, reflected-row collision and rank criteria above are the present contribution.
