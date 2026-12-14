# A sharp signed-Walsh mass gap and further exact binary minima

Agent 83, 2026-12-14. This strengthens the binary residue results in [quotient minima](quotient-minima-agent83.md), using a uniform inverse-Fourier stability gap. All results are companion theorems; no new original-question count.

## 1. Quantized signed-measure gap

Let A=F_2^r, N=2^r. For a real function H on A, use the unnormalized Walsh transform hat H(g)=sum_t H(t)(-1)^(t dot g). Suppose

    sum_t H(t)=N/2,       a_g=2 hat H(g)/N is integral for every g.

Let A_-=sum_t max(0,-H(t)). Then either H is nonnegative, or

    A_- >= N/8.                                           (1)

Moreover in the nonnegative case the Fourier support S={g:a_g!=0} is a linear subspace, a_g restricted to S is a multiplicative sign character, and H equals |S|/2 on its corresponding annihilator coset and zero off it. In particular if H(0)>0 then all nonzero Fourier signs are positive.

Proof. Suppose A_-<N/8. Since total variation is N/2+2A_-<N, each integer a_g belongs to {-1,0,1}; a_0=1. For g in S let B_g={t:(-1)^(t dot g)!=a_g}. Its signed mass H(B_g) equals (N/2-a_g hat H(g))/2=0, so its positive and negative masses agree and are each at most A_-. For g,h in S the symmetric difference B_g triangle B_h equals the mismatch set for the character g+h and sign a_g*a_h. Its signed mass is

    H(B_g triangle B_h)=-2 H(B_g intersect B_h),

with absolute value at most 2A_-<N/4. By Fourier quantization this mass is also N/4*(1-a_g*a_h*a_(g+h)), one of {0,N/4,N/2}. It must vanish, so g+h belongs to S and a_(g+h)=a_g*a_h. Thus S is a subspace and its signs form a character. Inversion gives H(t)=1/2 sum_(g in S) a_g(-1)^(t dot g), equal either to |S|/2 or zero. Hence H>=0; this also classifies the nonnegative case. QED.

The constant 1/8 is attained in every rank at least three: take F(t) the sum of three independent sign characters, H=(1-F)/2; F=3 on N/8 points, H=-1 there, and H>=0 elsewhere. This is a sharp stability gap, not an asymptotic estimate.

## 2. Exact residues +/-3 in every binary rank

Use the notation of the earlier binary theorem. Let n=q(N-1)+s, counts k_g=q+z_g for g!=0, z_0=0, sum z=s, W_t=sum_(g:t dot g=1) z_g, F_t=s-2W_t, t ranges over all A including zero. Let b=log cosh(c)>0 and x=exp(-b). The excess is exp(-b*q*N/2) times sum_(t!=0) x^(W_t).

**Theorem.** For every r>=3 and n>=r, in the residue s=3 the minimizing counts are exactly the uniform q counts plus three distinct linearly independent generators. In the residue s=-3 the minimizing counts are exactly the uniform q counts minus the three nonzero vectors of a two-dimensional subspace. These give the factors

    s=3:  (N/8-1)+(3N/8)x+(3N/8)x^2+(N/8)x^3,
    s=-3: (N/4-1)+(3N/4)x^-2.

This supersedes the rank-three restriction of Theorem 3 in the earlier manuscript. Both formulas hold for every c>0.

Proof. Start with s=3, and define two stop-loss quantities on all N characters,

    A_1=sum_t (1-W_t)_+,    B_2=sum_t (W_t-2)_+.

Since H=(1-F)/2=W-1 has total N/2 and Fourier coefficients N/2 times integers, while H(0)=-1, the signed-measure gap yields A_1>=N/8. Also A_1+B_2>=N/4. Indeed F is odd everywhere, so sum_t |F_t|=N+2(A_1+B_2). If max_g|z_g|>=2, Fourier inversion gives sum |F|>=2N. Otherwise sum z=3 implies at least three positive coefficients equal to 1. Pick two distinct ones g,h. Orthogonality gives sum_t F_t(chi_g(t)+chi_h(t))=2N. Thus sum |F| on the half where chi_g=chi_h is at least N, and on the other half it is at least N/2 since F is odd. This proves the claimed sum bound.

Let I be the all-character distribution from three independent generators: weights 0,1,2,3 in proportions 1/8,3/8,3/8,1/8. Let J be the dependent triple: weights 0,2 in proportions 1/4,3/4. The pairs (A_1,B_2) are (N/8,N/8) and (N/4,0). Choose theta=min(1,(A_1-N/8)/(N/8)), between 0 and 1. The convex mixture (1-theta)I+theta J has both of these stop-loss quantities no greater than those of W, by the two established inequalities. All have mean 3/2; at thresholds <=0 and >=3 the stop-loss comparison is automatic since I,J lie in [0,3]. At threshold 1 use sum(W-1)_+=N/2+A_1; threshold 2 is B_2. Therefore for every convex function on integer points its sum at W is at least the same mixture of its sums at I,J, by the discrete piecewise-linear expansion into stop-loss functions. This does not require the mixture itself to have integer counts.

The difference of the all-character x^W sums at J and I is (N/8)(1-x)^3. It is positive for 0<x<1, so I is optimal; at x>1 it is negative, so J is optimal. The latter handles s=-3 by negating z and W. The t=0 term is 1 in every case. Strict convexity and the strict difference force equality of the optimal W multiset (theta must select the winning endpoint). For either I or J, sum F_t^2=3N, so Parseval gives sum z_g^2=3. Together with sum z=3 this forces exactly three positive unit entries; the W spectrum distinguishes independent and dependent triples. Reflection yields the claimed negative deviations. The generating tuple exists: for positive s, q=0 can occur with n>=r only at r=3; for negative s, removing a two-dimensional subspace's nonzero elements leaves all vectors outside that subspace, which span (each vector in the subspace is the sum of two outside it). QED.

## 3. Exact whole-subspace removal for large scale, all binary ranks

Let r>=2, 1<=j<r, L=2^(j-1), m=2^j-1=2L-1. Let n=q(N-1)-m>=r with integer q>=1. If cosh(c)>=5 (in particular c=pi, the original scale), the unique minimizing type is the uniform q multiplicities with one copy removed from each nonzero element of a j-dimensional subspace. Up to subspace choice and coordinate permutation, these are all equality cases. The excess is

    exp(-b*q*N/2) * [ (N/(2L)-1) + (N-N/(2L))*exp(b L) ].

The remaining generators span since they include all vectors outside a proper subspace.

Proof. Negate the actual signed deviations, so sum z=m, and minimize sum_t y^(W_t) on all N characters with y=cosh(c)>1. Put F=m-2W and H=(1+F)/2=L-W. This has total N/2 and quantized Walsh coefficients, and H(0)=L>0. If H>=0, the classification in section 1 forces Fourier signs all positive and Fourier support a subspace S of size 2H(0)=2L. Therefore z=1 on S minus zero and zero elsewhere. Its W is zero on N/(2L) characters, L elsewhere; the average y^W is strictly less than y^L.

Otherwise B=sum_t (W_t-L)_+>=N/8 by (1). For integer w the convex supporting-line bound

    y^w >= y^L + (y^L-y^(L-1))*(w-L)
                  + (y^(L+1)-2y^L+y^(L-1))*(w-L)_+

holds (it matches the chords at L-1,L,L+1 and stays below the function at every integer). Since the mean W=L-1/2 and the quadratic difference is positive, the average is at least

    y^L * [1-(1-1/y)/2+(y-2+1/y)/8] >= y^L

for y>=5; subtracting 1 in the bracket and multiplying by 8y gives (y-1)(y-5)>=0. This strictly exceeds the subspace design. Subtract the t=0 term and restore the baseline to obtain the formula. QED.

A related all-scale comparison holds when deviations z are restricted to be nonnegative (removing copies only): W>=0 and Parseval gives sum W^2 >= the whole-subspace design's second moment since sum z^2>=sum z=m. The quadratic Hermite interpolant to y^w at 0 and to its value and derivative at L lies below y^w for every w>=0, by the third-derivative remainder with sign w(w-L)^2. Its quadratic coefficient is positive (strict convexity). Summing it and using the first two moments proves the subspace design minimizes for all y>1 in this restricted class. The large-scale theorem above is unrestricted; intermediate scales with arbitrary signed deviations outside the +/-1,+/-3 cases remain unproved.

## Evidence

[Exact signed-Walsh replay](../sims/binary_stability83.py): 39,062 exhaustive signed rank-three cases, 1,535 seeded/structured cases through rank seven, verifying the mass gap, support classification, stop-loss mixture and whole-subspace no-tail structure. [Lean companion](../sims/BinaryStability83.lean): two strict algebra checks, namely the quantized intersection closure and the supporting-line threshold, with standard axiom dependencies only. The general Fourier and convexity arguments are analytic. Remaining binary residues beyond 0,+/-1,+/-2,+/-3 and the negative subspace sizes at large scale are open companions.
