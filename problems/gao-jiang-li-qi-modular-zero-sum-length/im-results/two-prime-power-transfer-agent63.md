# Exact conjectural formula for cyclic groups with at most two prime factors

Agent 63, 2026-12-13. Author-level proof; independent mathematical review and literature priority pending.

**Theorem.** If n has at most two distinct prime divisors, k>=2 and gcd(k,n)=1, then

    E_k(C_n) = n + floor((n-1)/(k-1)).

In fact the upper bound follows from a weighted exceptional-block lemma for a prime-power kernel and a residue-window lemma for a prime-power quotient. This resolves the unrestricted-support problem throughout the two-prime-power family, not the original conjecture for every n.

## 1. Two elementary polynomial tools

Throughout, polynomial functions on a Boolean cube are represented by multilinear polynomials; the degree cannot increase on replacing powers of a variable by that variable. Multilinear representation is unique over any field: if a multilinear polynomial is zero on all Boolean points, evaluating on indicator vectors of subsets and inducting on their sizes shows all coefficients vanish. In particular the indicator of the empty subset has degree N on a cube with N variables, as represented by product_i(1-x_i).

**Prime-power zero-sum indicator.** Let m=p^e, p prime, e>=1, and let c_1,...,c_N belong to C_m. In R=F_p[z]/(z^m-1), set

    F(x_1,...,x_N) = [z^0] product_i (1+x_i(z^{c_i}-1)).

Use representatives 0<=c_i<m; the coefficient is taken in the basis 1,z,...,z^{m-1}. At Boolean points F equals 1 exactly when the selected terms sum to 0 modulo m, and 0 otherwise. In characteristic p, z^m-1=(z-1)^m. Each z^{c_i}-1 is divisible by z-1. Thus every coefficient of a squarefree monomial of degree at least m is zero, and deg F<=m-1. This argument includes c_i=0. For the trivial group m=1, use F=1.

**Binomial progression interpolation.** For nonnegative integers u,s and positive integer k coprime to p, the square matrix

    A_{i,j}=binom(u+ki,j),  0<=i,j<=s,

has integer determinant k^{s(s+1)/2}, so is invertible over F_p. Indeed, compute the determinant over Q: the polynomial binom(X,j) has degree j and leading coefficient 1/j!, giving the Vandermonde determinant product_{i<l}(k(l-i)) divided by product_{j=0}^s j!. The factorial products cancel. This is an integer determinant identity; no factorial is divided by in F_p. The same applies to s-by-s matrices indexed 0,...,s-1.

Write e_j(x) for the elementary symmetric polynomial of degree j in the Boolean variables (e_0=1). On a subset of size h it evaluates to binom(h,j). Hence we can interpolate arbitrary prescribed values on the arithmetic progression u,u+k,...,u+ks by a symmetric Boolean polynomial of degree <=s. If one prescribes the coefficient of e_s and only s progression values, the remaining coefficients can also be solved uniquely.

## 2. Weighted exceptional-block lemma

Let a=p^e, k>=2, gcd(k,a)=1, and set

    s=floor((a-1)/(k-1)),  r=a-1-(k-1)s,  t=a-1+s=ks+r,

where 0<=r<=k-2. Let U have t terms in C_a, and v be an additional marked term. Suppose that:

* every nonempty zero-sum subsequence of U has size divisible by k;
* every zero-sum subsequence containing the marked term v contains a number of ordinary terms congruent to j_0 modulo k, for some 0<=j_0<k.

Then necessarily j_0<=r.

**Proof.** Suppose j_0>r. On the t ordinary Boolean variables, choose P_0=sum_{j=0}^s c_j e_j with values P_0(0)=1 and P_0(hk)=0 for h=1,...,s by progression interpolation (notation P_0(h) means its value on selections of size h). The ordinary sizes in [0,t] congruent to j_0 are exactly j_0,j_0+k,...,j_0+(s-1)k; this list is empty if s=0.

Choose P_1 of degree <=s with the same coefficient c_s of e_s as P_0, vanishing on those s sizes. The shifted progression matrix for degrees 0,...,s-1 is invertible, so this is possible. If s=0 simply set P_1=P_0=1. With marked Boolean variable y define

    P(x,y)=P_0(x)+y(P_1(x)-P_0(x)).

The matching highest coefficient gives deg P<=s, including s=0. Multiply P by the prime-power zero-sum indicator F for U concatenated with v. For every Boolean selection other than the empty one, the product vanishes: if its sum is nonzero then F=0; if it is an ordinary nonempty zero sum then its size is in the first progression, and if it contains v then its ordinary count is in the shifted progression. At the empty selection the product is 1. Thus after multilinearization FP is the empty indicator on t+1 variables, yet

    deg(FP) <= a-1+s = t < t+1,

contradiction. QED.

The lemma allows v=0 and does not presume that a zero sum containing v exists.

## 3. Prime-power residue-window lemma

Let b=q^f, q prime, gcd(k,b)=1, and 0<=d<b. Every sequence R of length b+d in C_b has a nonempty zero-sum subsequence whose length modulo b is outside

    {k,2k,...,dk} modulo b.

**Proof.** Suppose all nonempty zero-sum lengths are in the listed residues. Interpolate a symmetric polynomial P of degree <=d over F_q with P(0)=1 and P(hk)=0 for h=1,...,d. For j<b the binomial coefficient binom(l,j) modulo q depends only on the nonnegative integer l modulo b: compare coefficients of X^j in (1+X)^{l+b}=(1+X)^l(1+X^b) over F_q. Thus P vanishes at all those allowed sizes, even when the representative hk exceeds b. Multiply by the prime-power zero-sum indicator of degree <=b-1. The product is the empty indicator of degree b+d, but has degree at most b+d-1, impossible. QED.

## 4. Two-prime-power transfer

Let n=ab with a,b prime powers (they need not be coprime to one another), gcd(k,n)=1. Use s,r,t as in Section 2 for a, and put

    delta = floor((b(r+1)-1)/(k-1)).

Since 0<=r<=k-2, we have 0<=delta<=b-1. Direct division gives

    n+floor((n-1)/(k-1)) = b(a+s)+delta = b(t+1)+delta.

Assume a bad sequence S of exactly this length, i.e. every nonempty zero-sum subsequence has length divisible by k. Project onto C_b with kernel C_a. By repeated application of the Erdős-Ginzburg-Ziv theorem for C_b (2b-1 terms force b terms of sum zero), extract t disjoint b-term blocks with quotient sum zero. At each extraction, including the last, at least 2b+delta terms remain. Their sums form U of length t over the kernel C_a. The residual sequence R in the quotient has length b+delta.

Because gcd(b,k)=1, every nonempty zero sum among the t ordinary block sums has cardinality divisible by k. Consider ANY nonempty quotient-zero subsequence V of R of length ell. Its original group sum v belongs to C_a. Every zero sum among U and this marked v that contains v must have an ordinary block count j satisfying

    bj+ell = 0 mod k.

Apply Section 2, using j_0 the least nonnegative residue of -ell*b^{-1} modulo k. Necessarily j_0<=r. Since ell>0 and ell<=b+delta, this gives a positive integer h with

    ell + b j_0 = kh,
    kh <= b(r+1)+delta <= (delta+1)(k-1)+delta = k(delta+1)-1.

The second inequality follows from the definition of delta: b(r+1)-1 < (delta+1)(k-1). Therefore 1<=h<=delta, and ell=kh modulo b. We have proved that ALL nonempty quotient-zero subsequences of R have lengths modulo b in {k,2k,...,delta*k}. But Section 3 prohibits that for length b+delta. This contradiction proves the upper bound.

For n a single prime power the same polynomial argument immediately proves the bound: for N=n+floor((n-1)/(k-1)), floor(N/k)=floor((n-1)/(k-1)); interpolate on its allowed multiples of k and multiply the zero-sum indicator. The classical lower construction g^{n-1} (-(k-1)g)^floor((n-1)/(k-1)) from Schmid gives the matching lower bound for all n. The theorem follows.

## 5. Scope, dependencies, and next objective

The only external mathematical input in the transfer proof is the classical cyclic Erdős-Ginzburg-Ziv theorem. The field indicator and interpolation are proved above. Neither general rank-three Davenport equality nor any unverified November 2026 preprint is needed. The prime-power single-factor result is known from Schmid (2001); the two-prime-power transfer is the new author-level contribution here, priority pending.

There is no claim of a solution for n with three or more distinct prime factors. A prospective induction needs a substitute for Section 2 or Section 3 for composite moduli with multiple distinct primes. Section 3 is stronger than the original conjecture and deserves separate investigation. The determinant interpolation works over every characteristic prime to k, but the low-degree zero-sum indicator only follows directly for prime-power cyclic groups.
