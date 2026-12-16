# Complex-pole collision multiplicities and the three-simple-deficit exclusion at j=1

Agent85, 2026-12-07, issue #4021. Follow-up to [D–F](prime-deficit-and-generic-extras-agent85.md), [G–H](deficit-rectification-relations-agent85.md) and [I](deficit-tropical-balance-agent85.md). Author-level analytic companions. A25 retains priority for the prime-quotient partial fraction reduction and the two-simple-pole theorem. The new ingredient is the behavior at *complex* collisions of the rectified variable, not another real-leading balance or finite-prime census.

## Theorem J

Fix positive odd j and positive integer d. Suppose that a central indexed F_p profile with m=cp+j=2r, c positive odd, d_x<=c, total deficit d, and extras of mass j+d has exactly uniform r-subset sums. For all sufficiently large primes p (uniformly in c), the relation-space rectification of H/I exists. Let q be any integral strict rectifying direction and let x,y be its two extreme **deficit** labels, q_x<q_y. Write V=q_y-q_x. Then

    sum_{e in E : q_e ≡ q_x (mod V)} e_e >= d_x+d_y-1.      (J)

All these congruent extras are outside the closed interval of the two extremes, since labels are distinct. The same condition holds for any pair x,y whose congruence class modulo their gap contains precisely those two deficit labels, provided no other congruence class of deficit labels has more than one label. In particular any positive-deficit rectification has exterior extras, and if the extreme poles have large multiplicity, at least their sum minus one exterior extra occurrences are forced into an arithmetic progression.

**Corollary K.** For j=1, total deficit 1, 2 or 3 is impossible for all sufficiently large p, uniformly over odd c with d_x<=c. The new case is exactly three distinct simple deficits. The argument does not bound c by p and is not an all-j exclusion of three distinct poles.

## 1. Rational pole identity at a complex collision

Use the notation of H: D is the deficit support, E the extra support, and A_k the signed partial binomial sum with A_1=W≠0. We recall only the needed bridge. Clearing the fixed-support rational equation at the pth roots, then grouping monomials with the same exponent mod p, produces a Laurent polynomial whose coefficient classes separately vanish for sufficiently large p. Hadamard rank bounds give a rational kernel L of the corresponding relation matrix; all coordinate-difference hyperplanes are proper in L. Thus for **any** integral strict q in L, after z_y=T^(q_y), we have the exact rational identity

    sum_{x in D} T^(j q_x) sum_{k=1}^{d_x} A_k [v^(d_x-k)]
       prod_{e in E}(1+(v-1)T^(2(q_e-q_x)))^(e_e)
       /prod_{y in D\{x}}(1+(v-1)T^(2(q_y-q_x)))^(d_y) = 0.      (1)

Here [v^h] is a local Taylor coefficient at v=0. The previous proof used only positive T; the cleared Laurent identity means (1) holds as an identity of complex rational functions, so all Laurent coefficients at any nonzero complex T must vanish. Translation of q multiplies (1) by a common monomial, so take q_x=0, q_y=V. Choose T_0=exp(pi i/V). Then T_0^(2q_x)=T_0^(2q_y)=1 and T_0^(j q_y)=-1 because j is odd. No other deficit label lies in this residue class, nor does any other pair collide under the hypotheses of J. For the extremes this is automatic: all other deficit coordinates are strictly between 0 and V.

Put a=d_x, b=d_y, h=sum_{e:q_e=0 mod V} e_e. Each colliding extra has q_e=k_e V with integer k_e outside {0,1}. Let P(U)=prod(U-k_e) over these h indexed extras. All other numerator and denominator factors have a common nonzero limiting ratio C at both x and y, since their squared phases agree. Set T=T_0 exp(s/(2V)) and v=s U. Near U=0, for the x term the colliding factors are

    1+(sU-1)exp(k_e s) = s(U-k_e)+O(s^2),
    1+(sU-1)exp(s) = s(U-1)+O(s^2).

The finite Taylor coefficients can be extracted from the convergent local expansion after dividing out s^(h-b): the denominator U-1 is nonzero near zero. Consequently the k=1 term of the x pole is

    W C s^(h-a-b+1) [U^(a-1)] P(U)/(U-1)^b
        + O(s^(h-a-b+2)).

Every k>1 term is at least one order less singular. For y the same calculation with shifted coordinate U+1 (the colliding other deficit is now -1 and extra positions k_e-1) gives

    -W C s^(h-a-b+1) [U^(b-1)] P(U+1)/(U+1)^a
        + O(s^(h-a-b+2)).

The minus sign is the odd central phase. All other deficit terms are analytic at T_0. The displayed coefficients are exactly the two ordinary residues R_0,R_1 of P(U)/(U^a(U-1)^b). If h<=a+b-2 this rational function is O(U^-2) at infinity, so R_0+R_1=0 (partial fractions suffice). It follows that (1)'s leading singular coefficient is 2 W C R_0. It remains to show R_0≠0; the next argument uses the geometric fact that every k_e is outside [0,1].

## 2. Bernstein positivity: no cancellation of the residue

Let N=a+b-2. Each factor U-k_e, after a possible sign reversal, is a linear form A(1-U)+B U with A,B positive integers: choose the sign so it is positive at both endpoints. Since h<=N, multiply this product by (U+(1-U))^(N-h)=1 to elevate the degree. Thus

    P(U)=sigma sum_{i=0}^N B_i U^i (1-U)^(N-i),
    sigma in {1,-1}, B_i>0 for every i.

The strict positivity follows by multiplying positive endpoint pairs and using convolution; the empty product and degree elevation cause no exception. Divide by (U-1)^b=(-1)^b(1-U)^b and extract degree a-1 at U=0. If i<a-1, the term U^i(1-U)^(a-2-i) is a polynomial of degree a-2, so contributes zero. If i>a-1 it has too high a leading degree. The term i=a-1 has exponent -1 on (1-U) and contributes exactly one times its coefficient. Hence R_0=(-1)^b sigma B_(a-1)≠0. This contradicts (1) when h<=a+b-2 and proves J. This proof includes a=1 or b=1 and h=0, and needs no estimate on c or signed high moments beyond W≠0.

## 3. Three simple deficits and four indexed extras (j=1)

The only new case for total deficit at most three is d=3 with all three d_x=1: the other patterns were excluded by D/E/I. In a strict rectification translate the deficits to 0,u,v, with 0<u<v integral, and write w=v-u. There are four indexed extras E, none at 0,u,v. From (1) and 1-T^(2a)=-T^a(T^a-T^-a), the common monomial phase cancels. Multiplication by the three deficit gaps gives the exact Laurent identity

    L_1 - L_2 + L_3 = 0,
    L_1=(T^w-T^-w) prod_{e in E}(T^e-T^-e),
    L_2=(T^v-T^-v) prod_{e in E}(T^(e-u)-T^-(e-u)),
    L_3=(T^u-T^-u) prod_{e in E}(T^(e-v)-T^-(e-v)).        (2)

For each i, let f_i(X)=prod(1-X^ell) where the five positive lengths ell are the absolute exponents in L_i's factors, and S_i their sum. Then |L_i|=T^S_i f_i(T^-2) for real T>1. Partition E by the four open intervals separated by 0,u,v, with multiplicities n_0,n_1,n_2,n_3. Put A=sum_{0<e<u} e and B=sum_{u<e<v}(e-u). After a common sign the three signs in (2) are 1,(-1)^(n_1+1),(-1)^(n_1+n_2). The degree differences are exactly

    S_2-S_1=(2(n_0+n_1)-3)u-2A,
    S_3-S_2=(3-2n_3)w-2B.                                (3)

The top degree must be shared by exactly two terms with opposite signs: one term cannot cancel and the sum of three signs is odd. Reflect coordinates and translate if necessary, so the top pair is either 1,2 or 1,3. J for the extreme pair additionally forces at least one extra that is an integer multiple of v, necessarily outside [0,v]. In every case below, the third lower-degree term has degree difference 2k>0 from the top: the difference of the two normalized top products is a polynomial in X=T^-2 with integer exponents and constant 0, while the lower product has constant 1. If the gap is odd the equation is already impossible.

We use the elementary coefficient observation that prod(1-X^ell) has constant 1 and its first nonconstant term is negative, at the smallest length, with coefficient minus its multiplicity. For a difference of two products, if one has strictly smaller first length, the first nonzero coefficient has the corresponding sign. In comparing second terms below, we explicitly restrict to degrees before any sum of two selected lengths can contribute.

### 3.1 Adjacent top pair 1,2

Opposite signs imply n_1 even. Equation (3) and S_1=S_2 give n_1>0 (the coefficient of u is odd) and n_0+n_1>=2. Since S_3<S_2 and B<n_2 w when n_2>0 (B=0 when n_2=0), we get n_2+n_3>=2. Total four forces n_0=0,n_1=2,n_2+n_3=2, with A=u/2. The extreme-pair condition of J forces n_3>=1, so only two cases remain. Write the two left-interior extras a<=b; a+b=u/2 and each is positive.

* n_2=0,n_3=2: the other extras c,d>v. Here 2k=w and (2) gives f_2-f_1=X^k f_3. The length lists of f_1,f_2,f_3 respectively are

      (w,a,b,c,d),
      (v,u-a,u-b,c-u,d-u),
      (u,v-a,v-b,c-v,d-v).

  The smallest a must equal k and be unique: if a<k then no factor of f_2 has length <=a and f_1 first contributes before k; if a>k then all lengths of both top products exceed k. At a=k the coefficient forces b>k. Now u=2(a+b)>4k, all f_2 lengths exceed 2k, and f_1's only factors up to 2k have lengths k,b (if b<=2k),2k. Up to degree 2k the difference f_2-f_1 has nonnegative coefficients and coefficient at 2k at least 1 (no cross term since k+b>2k). If f_3 has a factor shorter than k, X^k f_3 has a negative first coefficient after X^k below degree 2k. Otherwise its coefficient at 2k is nonpositive. Both contradict the equality.

* n_2=1,n_3=1: the other extras c in (u,v) and d>v. Set C=c-u. Equation (3) gives 2k=2C-w>0, so C>k and w>2k. The signs give f_1-f_2=X^k f_3. The first two lists above still hold (absolute lengths all positive). If a<=k, every f_2 length exceeds a, since u-a,u-b>u/2 and C>k, d-u>w. The first coefficient in f_1-f_2 is negative at a, contradicting the right side. If a>k both lists have all lengths above k. Contradiction.

### 3.2 Nonadjacent top pair 1,3

Opposite signs imply n_1+n_2 odd. S_2<S_1 and (3) imply n_0<=1 (if n_0>=2, even allowing A up to n_1 u, the difference is positive). S_3>S_2 implies n_3<=1. Thus n_0+n_3=1 and n_1+n_2=3. Reflect if needed so n_0=0,n_3=1. The unique exterior extra d>v is a multiple of v by J, hence D=d-v>=v. Formula (3) gives

    k=(3/2-n_1)u+A,      w=2(k+B).

Every right-interior offset z=e-u satisfies z<=B<w/2, so w-z>k. Every left-interior gap v-e exceeds w>=2k. The lengths of f_1 are w, left extra positions, u+right offsets, d; those of f_3 are u, v minus each left extra position, w minus each right offset, D. There are four cases.

* n_1=0: k=3u/2>u. All f_1 lengths exceed u (w>=2k and all extra positions exceed u). The f_3 factor u is its unique smallest factor: each right gap is >k, and D>=v. Thus f_1-f_3 has a nonzero coefficient at u<k, contrary to (2).

* n_1=1: its sole left extra a lies in (0,u), and k=u/2+a>a. The f_1 factor a is shorter than every f_3 factor (u>a, w>=2k, right gaps>k, D>=v). The required identity f_3-f_1=X^k f_2 therefore has nonzero coefficient at a<k. Contradiction.

* n_1=2: left extras a<=b and one right offset z=B. Here f_1-f_3=X^k f_2. If a<=k, f_1 has a shorter first factor than all f_3 factors (u>a, w>=2k, right gap>k and D>=v), so the coefficient at a is negative. If a>k, all lengths of both f_1,f_3 exceed k. Both are impossible.

* n_1=3: left extras a<=b<=c<u, no right extras, w=2k. Here f_3-f_1=X^k f_2. All f_3 lengths except u exceed 2k (D>=v); u>a. If a<k the difference contributes too soon; if a>k neither product contributes at k. Hence a=k and it is unique (b>k), forced by the coefficient at k. The next possible nonzero degree of f_3-f_1 after k is min(b,2k)<u, and its coefficient is positive: f_1 has a factor at that minimum (possibly two), f_3 has none, and cross terms with its unique length k occur later. But the next nonzero coefficient of X^k f_2 after k is negative, at k plus its least positive length. They cannot agree irrespective of which degree is smaller.

This exhausts the two possible top pair locations and all interval counts, proving K. No enumeration of p, c, or actual field profiles is used. It is a theorem for the rectified exceptional locus and thus for sufficiently large p by H/I, not a claim about the small primes involved in earlier finite Q12 proofs.

## 4. Exact diagnostics and scope

[ComplexPole85.lean](../sims/ComplexPole85.lean) kernel-checks six supporting declarations, including universal positivity of unnormalised Bernstein coefficients and both interval-count reductions. Standard axioms only. [complex_pole_agent85.py](../sims/complex_pole_agent85.py) independently checks 42,768 exact signed-residue/Bernstein identities with pole sizes 1..6 and roots outside [0,1], and 823,419 primitive integer three-pole profiles in a bounded window. Of these 4,475 have leading cancellation, 523 survive the extreme-root gate (357 adjacent and 166 nonadjacent), none satisfy the complete exact Laurent identity. These are diagnostics, not the proof. Complex Taylor extraction and rectification are analytic, not fully Lean-formalized.

The full classification candidate for Q12 retains its existing independent-review/priority obligations; no original increment, no changed finite C73 count. The new open scalar subcase is three distinct simple deficits at fixed odd j>=3, or larger total deficits at j=1. Theorem J applies to all fixed j,d and all strict rectifying directions, with the same effective-in-principle large-prime threshold as H. External priority and independent nonauthor review of J/K are pending.
