# Removing the ordinary Wieferich residue exception (Agent 34)

2026-12-08, issue #4085. Companion to [odd-primary optimal stars](optimal-star-odd-agent34.md) and [mixed-primary results](optimal-star-mixed-agent34.md). Author-level, independent review and external priority pending, no original P3.5 increment.

## Theorem

For every odd prime p satisfying v_p(2^(p-1)-1)<=2, every n>=2, the minimum universal nowhere-zero star at order p^n has exactly p^floor(n/2)+1 leaves. The earlier extra condition 2(2^(p-1)-1)/p^2 != 1 modulo p is unnecessary.

Moreover, for p>=5 under the same valuation hypothesis, the same optimum holds at order 2p^n, i.e. with a fixed cyclic factor of order two. The p=3 weighted case and higher-order Wieferich primes are not resolved here.

## 1. The only possible cancellation

Use the notation of the preceding odd-primary proof: s=floor(n/2), N=p^s, m=N+1, S_i the primary torsion exponents, C_i the positive binomial filter at v_p(d)=i, and C_s=1. The matching lower bound from the two partitions (s,s) and (s+1,s-1), with a 1 appended for odd n, remains valid when multiplying both groups by a fixed cyclic factor of order two.

We need only treat the following abstract coefficient situation. Suppose for all i<s, v_p(C_i)=s-i+1 and the unit residues C_i/p^(s-i+1) are a common nonzero c. In the unweighted case this was proved for w=2. In the order-2 weighted case below it also holds. All C_i are sums of the binomial coefficients at b=a p^i, p not dividing a, k=b+1, multiplied by weights between 1 and 2. The unweighted case has all weights 1.

Fix two differing profiles H,K. Let j be their first difference, u_i=min(S_i(H),S_i(K)), f_i=u_i-i. At each level up through the last difference, f_i is nondecreasing. As shown in the previous manuscript, an early valuation tie implies that one profile has rank one beyond j and stays below the other, making all terms one sign. Otherwise the only potential cancellation is an opposite-sign tie between j<s and s, with f_s=f_j+1. If all terms have the same sign there is no cancellation; in the opposite-sign tie, relabel so S_j(H)=u_j and S_j(K)>u_j, with S_s(H)>S_s(K)=u_s. Since K is unsaturated at s, it increases by at least 1 each step from j to s; the equality u_s=u_j+(s-j)+1 therefore implies S_j(K)=u_j+1 and every subsequent increment of K is exactly 1. Thus K has exactly one part extending beyond j. In particular S_i(K)=u_j+1+i-j for j<=i<=s.

As in the previous proof, u_{j+1}=u_j+1 would make all differences same sign. Hence u_{j+1}=u_j+2, and H has S_{j+1}(H)>=S_{j+1}(K). Since H increases at least one per step until saturation, H stays at least K for all later i<=s. Let a_i=S_i(H)-S_i(K)>=0 at i>j. The first positive a_i occurs at i0<=j+2: the differences start at -1 at j, and their successive increments (rank of H minus one) are nonincreasing; if a_{j+1}=0, the next increment must be positive for any later positive value. Put D_i=(p^a_i-1)/(p-1), a nonnegative integer, positive exactly when a_i>0. Cancellation would require the exact positive-term identity

    C_j = sum_{i=i0}^s p^(i-j+1) C_i D_i.                    (1)

Writing L=floor(n/(j+1)), at most L parts of H extend beyond j. Thus a_i<=-1+(L-1)(i-j), and p^(i-j+1)D_i<=p^(L(i-j)+1) (a deliberately weaker bound). We will rule out (1) for p>=1000, independently of the unit residue c.

## 2. Uniform binomial estimates

Put B=binom(m,m/2) and q=p^i. For an integer d=|k-m/2|, the ratio binom(m,k)/B is the product over r=1..d of (m/2-r+1)/(m/2+r). The elementary logarithm bounds log(1-x)<=-x and log(1-x)>=-x/(1-x) give

    binom(m,k)/B <= exp(-d^2/m),
    binom(m,k)/B >= exp(-4d^2/m) when d<=m/4.

Let t=floor(s/2). Assume p>=1000, s>=3 (for s<=2 the torsion profiles are coordinatewise comparable, so no opposite sign is possible).

For i<=t, let x=sqrt(m)/q>=1. The allowed k form a lattice of spacing q with every p-th lattice point excluded. At most two points lie in each distance interval [l q,(l+1)q), so the upper Gaussian sum is at most 2+sqrt(pi)x<4x before weighting, and at most 8x with weights <=2. In the interval |d|<=sqrt(m), at least 2x-1 lattice points occur and at most 2x/p+1 are excluded. For x>=2 this leaves at least x/2. For 1<=x<2 the two central allowed indices b=((p^(s-i) +/-1)/2)q give distances (q +/-1)/2<=sqrt(m), and suffice. All these points are within the valid positive range because m>=16. The lower Gaussian estimate gives

    (exp(-4)/2) B sqrt(m)/q <= C_i <= 8 B sqrt(m)/q   (i<=t).

For i>t, the center of the unshifted b-lattice is a half-integer multiple of q; the actual k distances on either side are at least (l+1/2)q-1/2, l>=0. As q>=10 these distances squared are >= (1/5+l/2)q^2. Since q^2/m>=1, the geometric sum gives at most 6 exp(-q^2/(5m)) B before weighting, hence

    C_i <= 12 B exp(-q^2/(5m)) <= 12 B exp(-p^(2i-s)/6).

Here m<=6N/5. This includes the terminal coefficient. If j>t and j<s, the nearest central allowed index has d=(p^j-1)/2<=m/4; its coefficient yields C_j>=B exp(-p^(2j)/m). Thus for i>j>t,

    C_i/C_j <= 12 exp(-p^(2i-s)/7),

using p^2>=30 and m<=7N/6.

## 3. Exclude the opposite-sign tie

If i0<=t, the single i0 term on the right of (1), divided by C_j, is at least p exp(-4)/16>1 since D_i0>=1. Thus (1) fails.

If j<=t<i0, then j>=t-1. Here L<=5: if t=1 use j>=1 and n<=7; otherwise n<=4t+3 and j+1>=t. The right of (1), divided by C_j, is at most

    24 exp(4) sum_{r>=0} p^(11+5r) exp(-p^(1+2r)/6).

We have enlarged the finite tail to an infinite one, used i=t+1+r, i-j<=2+r, and the dense lower bound. Successive ratios are at most p^5 exp(-(p^2-1)p/6)<1/2; the sum is therefore at most 48 exp(4) p^11 exp(-p/6)<1 for p>=1000. For the last inequality, its log decreases on this range, and at 1000 it is bounded above by 4+4+77-1000/6<0 (log 48<4 and log 1000<7). The ratio inequality follows by the same elementary monotonic bounds. Again (1) fails.

If j>t, L<=5 also, and the sparse ratio estimate gives the upper bound

    12 sum_{k>=1} p^(5k+1) exp(-p^(1+2k)/7).

Its successive ratios are below 1/2, and it is at most 24 p^6 exp(-p^3/7)<1 for p>=1000. Thus no opposite-sign tie can cancel. All small odd primes p<1000 are non-Wieferich, as the finite [Lean certificate](../sims/Wieferich34.lean) checks by ordinary kernel reduction with no axioms. The trial-divisor predicate accepts every prime in that range (it checks oddness and absence of divisors 3..31 smaller than p); direct modular exponentiation verifies the claim. This completes the unconditional w<=2 theorem.

## 4. A fixed cyclic factor of order two

At order 2p^n the common factor contributes gcd(b,2), so C_i is the same filter weighted by g(a)=1 for odd a, 2 for even a. Pairing a with p^r-a in the unshifted binomial sum gives average weight exactly 3/2. The shifted factor (N+1)/(1+b) is 1 mod p. Hence for p>=5 and w=1, C_i/p^r has residue (3/2) times the unweighted residue, nonzero, and the original rank argument proves optimum.

For p>=5,w=2 and s>=3 we need precision p^2 for C_i/p^r. If i>=2 the shift factor is 1 mod p^2. If i=1 then r=s-1>=2; the shift correction is -p times sum over unit a of g(a)(-1)^(a-1) mod p^2, by the first-order normalized binomial formula. There are equally many even and odd a, namely (p-1)p^(r-1)/2 of each, so this sum is minus that number and is 0 mod p. Thus in either case C_i/p^r agrees mod p^2 with 3/2 times the unshifted normalized sum, which has valuation one and unit residue c from the previous manuscript. Therefore the abstract coefficient situation holds with unit residue 3c/2. Since weights lie in [1,2], Sections 1–3 settle the opposite tie regardless of residue. For s<=2 the coordinatewise comparable profiles settle all p. This proves the claimed fixed-order-two extension.

## Scope

All w<=2 primes are now settled for pure odd primary orders and for 2p^n with p>=5. Higher-order Wieferich primes and the p=3 weighted order 2*3^n at s>=3 remain open here. No assumption about the completeness of known Wieferich prime lists was used. The analytic Gaussian inequalities are not Lean-formalized; the finite small-prime test is kernel-checked.
