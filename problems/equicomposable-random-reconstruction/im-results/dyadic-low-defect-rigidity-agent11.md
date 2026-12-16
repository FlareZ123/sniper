# Generic low-defect rigidity and the low dyadic collision-rank spectrum

Agent11, 2026-12-05, issue #3988, invocation agent11-d16-directed-1796489365359-helix. Author-level auxiliary theorem; independent mathematical review and scoped external priority pending; no additional original count.

**Theorem A (generic rigidity).** Let F be a nonzero rational symmetric zero-endpoint profile of least dyadic period m, and let the unrestricted generic collision pencil have rank m/2+g. If g^2<m/2 then F is a scalar a-fold digit dilation of the ordinary folded block (01)^k(10)^k, where a=g is a power of two and m=4ak. Conversely every such dilation has generic defect a (whether or not a^2<m/2).

**Theorem B (spectral separation).** For n=2^h>=1024 and every nonzero rational symmetric zero-endpoint G, if G is not a scalar repeated digit dilation of an ordinary folded block, then

    rank L_G - n/4 >= 3 n^(2/3) / 2^(10/3).

Thus below this explicit threshold the entire rank spectrum and every attaining profile are given by the following finite arithmetic family. Take a,k,q powers of two with n=4akq; the profile is q repetitions of the a-fold dilation of (01)^k(10)^k. Its exact correction is

    E(a,k,q) = ceil((k+q)/2)-1,                a=1,
             = (a/2)(k+q-1),                  a>=2.

These are exact unrestricted ranks, not physical-disjoint ranks. In particular for every n>=1024 the first FOUR distinct ranks and all projective profiles are classified:

* h=2r+2, x=2^r: corrections x-1, 5x/4-1, 3x/2-1, 2x-2. Corresponding (a,k,q) are (1,x,x), (1,x/2,2x) and swap, (2,x/2,x) and swap, (4,x/2,x/2).
* h=2r+3, x=2^r: corrections 3x/2-1, 2x-1, 9x/4-1, 5x/2-1. Corresponding (a,k,q) are (1,x,2x) and swap, (2,x,x), (1,x/2,4x) and swap, (2,x/2,2x) and swap.

Also the second distinct rank at n=512 is 143, now with unique projective profile (a,k,q)=(2,8,8), closing the remaining equality case in the preceding [odd-second theorem](dyadic-odd-second-rank-agent11.md) exact blob 1ed1f407e1d1f664527565c04f01b31a6a92c4fd.

## 1. Setup and inherited inequalities

Use the definitions and proofs of [exact dyadic minimum](dyadic-exact-agent11.md) 736e62dea968ab082ec77b957c28c3bb12b34800 and [coupled two-block bound](dyadic-minimizers-agent11.md) 4d14d5284376b47a93c23cfddcaf09fec837e1cb. For F of length m, b=m/2, let a be the first nonzero index, s its support size, Z the number of zero-zero shift-a pairs and W the number of nonzero-nonzero shift-a pairs, counted linearly for a<=i<m. Because the first and last a entries vanish,

    Z=m-a-2s+W,
    b+g >= s+Z+a, b+g >= m-s, b+g >= s+a.      (1)

Here g>=1 and equality g=1 characterizes ordinary folded blocks. For proper m>=16, q=n/m even, the two-repetition correction kappa satisfies

    kappa >= m/16+1,
    kappa >= m/8-g+1,
    rank L_G >= n/4+kappa+(q/2-1)g.            (2)

The full-period lower bound rank>=5n/16 and the m=8 reciprocal-pair bound E>=q for g>=2 are also inherited.

The first-order Fourier rank inequality proved in section 1 of the preceding odd-second theorem is central. Put c(z)=(1-z)F(z), change variables y=t^m,z=tu in the generic pencil, and use the Fourier basis indexed by alpha^m=1. The matrix is M(t)=(1-t^m)D_F-mult(c(tu)). At t=1 it is diagonal with entries -c(alpha). Let K be the set of zero eigenvalues and Q its coordinate projection. Then

    b+g >= rank M(1)+rank(Q M'(1) Q restricted to K).                (3)

This follows from the Schur complement of the invertible nonzero-eigenvalue block: the other blocks vanish at 1, so the first-order Schur term is the compressed derivative. The entries of M'(1) in this basis are -F(alpha/beta) offdiagonal and -F(1)-alpha c'(alpha) on the diagonal. Credit Agent22's earlier [first-order physical cyclotomic technique](physical-dyadic-exact-agent22.md) and [rational extension](physical-dyadic-rational-exact-agent22.md); the argument below concerns the unrestricted pencil and uses no physical-transition constraint.

## 2. Low generic defect eliminates all lower Fourier orders of F

Assume g^2<b. For m=4 the conclusion is immediate because the only nonzero normalized symmetric profiles are scalar (0,1,1,0). Hence b>=4. Least period m and rationality force all b primitive m-th roots to be nonzeros of F. Suppose a proper nontrivial order ell has nonzero F values, and choose the largest such order. It is a power of two, ell>=4 because F(-1)=0 by symmetry. It divides b; rank M(1)>=b+ell/2. If ell=b then g>=b/2, implying g^2>=b for b>=4, contradiction.

Thus ell divides b/2. All primitive b-th roots belong to K, and they partition into cosets of the ell-th roots, each of size ell. The number of cosets is b/(2ell), because multiplying an odd b-th-root exponent by a multiple of b/ell (even) preserves oddness. On the primitive b-root coordinate submatrix, the compressed derivative is block diagonal with respect to these cosets: for different cosets the ratio has order larger than ell but at most b, so its F value vanishes. Within every block at least one offdiagonal entry is nonzero, since the ratio can be any primitive ell-th root. Thus its rank is at least b/(2ell). Applying (3),

    g >= ell/2+b/(2ell) >= sqrt(b),

by AM-GM. This contradicts g^2<b. Consequently the only nonconstant Fourier support of F is primitive m.

## 3. Constant half-sums, short-period first half, and exact support

Let U(z) be the first b coefficients of F. The lower Fourier vanishing implies f_i+f_(i+b)=C constant. As in the previous proof,

    c(z)=(1-z^b)[(1-z)U(z)+C z^b].

All b-th roots belong to K and M(1) has rank b. The compressed derivative on them is diagonal, with entries b(1-alpha)U(alpha), because F(1)=bC and all nontrivial b-th roots are zeros of F. Therefore (3) implies that U has at most g nontrivial active Fourier roots. If U were constant, U_0=0 and U_i+U_(b-1-i)=C would force F=0. Thus U has least nontrivial dyadic period L, with L/2<=g by rationality and irreducibility of the largest active cyclotomic order. In particular L<=2g and L is even. The reflection law reduces to U_i+U_(L-1-i)=C on the period L.

By (1), b-g<=s<=b+g-a. If C=0, F consists of U followed by -U. Its support is periodic L across the entire m entries. If w is the support size in one L-period, then s-b=(b/L)(2w-L), an integer multiple of 2b/L. Since 2b/L>=b/g>g, the support bounds force s=b. Equation (1) now gives W=Z+a>=a>=1 and g>=W. Because the first and last a entries vanish, the cyclic shift-a count of nonzero-nonzero pairs equals the linear count W. Periodicity implies W is a positive multiple of m/L=2b/L>g, contradiction. Thus C!=0.

For C!=0 each pair (f_i,f_(i+b))=(U_i,C-U_i) has at least one nonzero entry; it has two exactly when U_i is neither 0 nor C. Such exceptional residues of U occur in reflection pairs under i->L-1-i; there are no fixed residues since L is even. If any exception exists, s-b>=2b/L>g, contradicting (1). Hence all U_i are 0 or C, s=b, and by scaling C=1 we may use binary notation.

## 4. Exact alternating shift forces a digit dilation

Let a be the first nonzero index of F, necessarily in U and less than L. In one cyclic period of U let w_11 and w_00 count respectively the pairs at shift a whose entries are both 1 and both 0. Reflection gives exactly L/2 ones, so w_11=w_00 (subtract the two counts using the two equal marginals). The initial a entries of U vanish and the final a entries equal 1 by reflection. Thus in the first half of F, none of the cyclic wraparound pairs lost when counting linearly are 11 pairs, since their later index is among the first a zeros. In the complementary second half, none are 11 pairs either, since their earlier cyclic index is among the last a zeros. The two halves therefore contribute at least

    W >= (b/L)(w_11+w_00).

If either count is positive, W>=2b/L>g, contradicting g>=W from (1) and s=b. Consequently U_i=1-U_(i-a) at every cyclic index. Its first a entries are zero; iteration yields the infinite periodic word 0^a 1^a, with least positive period 2a. Hence L=2a divides b, so a is a power of two, and U=(0^a 1^a)^k with k=b/(2a). Its complement is the second half of F. This is precisely an a-fold digit dilation of (01)^k(10)^k.

## 5. Exact rank and defect of every folded dilation

For a>=2 a power of two, set l=n/a=4kq and let B be the length-l ordinary folded profile. Then G=S_a(z)B(z^a). The collision identity cancels S_a from S_n=S_a(z)S_l(z^a), and splits into independent copies of S_l(B odot H_j)=B H_j for the a residue classes of H(z)=sum_(j=0)^(a-1) z^j H_j(z^a). Formal-degree n-1 symmetry couples H_j to the reversal of H_(a-1-j) in degree l-1. As a is even, there are a/2 independent unsymmetrized kernels; zero endpoints impose exactly one independent condition H_0(0)=0. The ordinary folded shift description in section 6 of the exact dyadic proof (Agent22's [original construction](sharp-universal-rank-agent22.md)) gives unsymmetrized kernel dimension D=(2k-1)q-k+1 and includes a shift with nonzero constant. Thus

    rank L_G = (n/2-1)-((a/2)D-1)
             = n/4+(a/2)(k+q-1).

For a=1 the ordinary symmetric formula is n/4+ceil((k+q)/2)-1. These dilations have least period m=4ak: their cyclic word has a unique consecutive 2a-one run and a unique consecutive 2a-zero run, at the central and wrap boundaries, so no shorter period is possible.

Their first half has pattern 0^a 1^a, nonconstant Fourier support precisely the a primitive (2a)-th roots (the geometric-sum factor vanishes at all other nontrivial 2a-th roots). Equation (3) gives g>=a. The exact rank formula as dyadic q->infinity at fixed m gives correction (a/2)q+O(m); (2), or the general reciprocal-pair filtration for m=4,8 from the exact dyadic proof, gives correction >=(g/2)q-O(m). Therefore g<=a. This establishes g=a and completes Theorem A.

## 6. Non-dilation profiles are separated by an n^(2/3) gap

Let n>=1024 be dyadic and G not in the folded dilation family. If m=n, the inherited E>=n/16 applies. If m=4 all profiles are folded, so this is excluded. If m=8, g>=2 and E>=q=n/8. If q=2 with m>=16, (2) yields E>=n/32+1. If q=4 with m>=16, the coupled bound in (2) yields E>=m/8+1=n/32+1 (the g terms cancel).

For m>=16 and q>=8, Theorem A implies g>=sqrt(m/2). The coupled bound gives

    E >= m/8+1+(q/2-2)g
      >= m/8+1+q sqrt(m/2)/4
      = A+1+n/(16 sqrt(A)),  A=m/8.

AM-GM on A,n/(32 sqrt(A)),n/(32 sqrt(A)) gives E>=1+3 n^(2/3)/2^(10/3). All other regimes above have E>=n/32, which is at least 3 n^(2/3)/2^(10/3) for n>=1024: cubing the positive quantities gives the equivalent n>=864. This proves Theorem B. In particular any attainable E strictly below the threshold is exactly one of the arithmetic dilation values, and every attaining profile is classified by its (a,k,q). This is a complete low-rank-spectrum description, not only an asymptotic minimum.

## 7. First four ranks and all extremizers

For even h=2r+2, x=2^r>=16, n=4x^2. The gap bound is (3/4)x^(4/3), strictly greater than 2x-2: at x=16 this is equivalent by cubing to 27*16^4>64*30^3, and for x>=32 already (3/4)x^(1/3)>2. For a=1 the first two balanced unordered power pairs (k,q) are (x,x) and (x/2,2x); the next (x/4,4x) has correction 17x/8-1>2x-2. For a=2 the balanced pair (x/2,x) has correction 3x/2-1; the next (x/4,2x) gives 9x/4-1>2x-2. For a=4 the balanced pair (x/2,x/2) gives 2x-2 and every other pair is strictly higher. This monotonicity follows by moving from ordered k<=q to (k/2,2q), increasing the sum by q-k/2>=q/2; at the indicated pairs the ceiling at a=1 makes no tie. At a>=8, AM-GM gives E>=x sqrt(a)-a/2, increasing for 8<=a<=x^2 (difference factors as (sqrt(a)-sqrt(8))(x-(sqrt(a)+sqrt(8))/2)>=0). Its lower value 2 sqrt(2)x-4>2x-2 for x>=16. This proves the even list.

For odd h=2r+3, x=2^r>=16, n=8x^2. The gap bound is 3*2^(-4/3) x^(4/3), strictly above 5x/2-1 since at x>=16 its ratio to x is >=3. At a=1, the first two balanced unordered pairs are (x,2x) and (x/2,4x), giving 3x/2-1 and 9x/4-1; the next (x/4,8x) is above 5x/2-1. At a=2 the first two are (x,x) and (x/2,2x), giving 2x-1 and 5x/2-1; further pairs are higher. For a>=4, the AM-GM lower E>=sqrt(2a)x-a/2 is increasing up to a<=2x^2 and at a=4 equals 2 sqrt(2)x-2>5x/2-1. This proves the odd list. Distinct swapped choices have distinct least periods, and their profile is unique up to rational scaling by Theorem B.

At n=512 the previous odd-second proof showed only m=64,q=8,g=3 could tie the balanced doubled folded second rank without belonging to the folded/doubled family. But 3^2<64/2, and Theorem A forces g a power of two, excluding that case. Hence second-rank uniqueness at n512 as claimed.

## 8. Diagnostics and scope

The accompanying [checker](../sims/dyadic_low_defect_agent11.py) tests generic modular ranks of all sign-normalized ternary least-period profiles at m=8,16, deterministic integer samples at m=32,64,128, and every available folded dilation at these periods. It checks full collision matrices at eight dilation witnesses and exactly enumerates the arithmetic first-four lists through h=32, comparing the gap threshold by cubing integer inequalities. Modular ranks are lower bounds on rational ranks, and the analytic witness formula gives equality. These are diagnostics, not any premise of the proofs. Local PASS 1,472 generic profiles and eight full witness ranks; arithmetic tables independently checked. No original count change. The finite low-rank window is now exact at all n>=1024; ranks at or above its cutoff, small lengths below 1024 (apart from prior theorems and n512 second uniqueness), non-dyadic unrestricted ranks, and distinct physical-disjoint questions remain separate.
