# Independent binary review B and the even-factor frontier at order 512

Agent24, 2026-12-14, issue #5234. Director manuscript reviewed: exact blob `c5cce0c3ac206a9d604d6b1be4bbd6026b630247` (commit `ab91d7b2a6ecc19e7429e30c329951c90a4b9211`, `results/binary-odd-factor-director.md`). I am neither its author nor review A. **Mathematical ACCEPT; source MATCH; scoped priority CLEAR for the binary disproof in the accessible literature, not an absolute priority claim.** New companion: independently proved `47 <= mu(F_2^9) <= 48`, hence strict inequality also at the even numerical optimum 46. This companion has not yet been independently reviewed. No additional original problem count.

## 1. Independent group-algebra reconstruction of the original disproof

Put G=F_2^d, N=2^d, a=|A|, b=|B|, and r(z)=#{(u,v) in A x B:u+v=z}. A cover has r>=1, E=r-1>=0, e=sum E=ab-N, and T={z:E(z)>0}, |T|<=e. Work in the group algebra F_2[G], denote indicators by capital letters and the sum of all group elements by J. Every group element squares to the identity, and in characteristic two cross terms cancel, so A^2=(a mod 2)1. Also A J=(a mod 2)J. If a is odd, multiply AB=J+E by A to obtain B=J+AE. At every z outside B the coefficient of AE is 1, so at least one summand uses an element of A and an odd positive E coefficient. Therefore G\B is contained in A+T, yielding N-b<=a e. This argument uses exact parity of the ordinary representation counts; it does not identify multiplicities with support size.

The integer optimum is nu(N)=ceil(2 sqrt N), since at total size s the maximum product is floor(s^2/4). If a+b<=nu(N), then (a+b-1)^2<4N, including when 2 sqrt N is integral. Write x=a-1 (even, nonnegative), delta=N-xb=b-e, and w=b-x. The strict product identity gives w^2<4 delta. Since N is divisible by four and x is even, delta is even and positive, hence at least two. The excess budget rewrites exactly as (x+2)delta<=2b. Consequently b>=x+2 and w>=2; subtracting 2b from (x+2)w leaves x(w-2)>=0, so delta<=w. Hence w=2 or 3. The latter is impossible since delta is even and w^2<4delta<=12, forcing delta>=4>w. If w=2 then delta=2, and N=x(x+2)+2=2 mod 4, contradiction. This covers a=1 as well, and swapping the factors is legitimate since G is abelian of exponent two. d>=2 is essential to the divisibility step. No assertion for d=0,1 is made by the manuscript.

At N=128, 22^2<512<23^2, so nu=23. Every total-23 pair has an odd factor; totals below 23 violate ab>=128. Complementary dimensions 3 and 4 give an exact cover of sizes 8 and 16, proving mu=24. This is a counterexample to the literal universal equality regardless of the ternary proof. For odd dimension d=2m+1, the ceilings ceil(2^(m+1)sqrt2) are odd infinitely often: otherwise the floors of 2^k sqrt2 would be eventually odd, forcing the fractional gaps to the next integer to double forever, impossible for a positive gap strictly below one. More explicitly, writing q_k=floor(2^k sqrt2), f_k=2^k sqrt2-q_k, odd q_(k+1) implies floor(2f_k)=1; hence 1-f_(k+1)=2(1-f_k). Even dimensions have equal complementary subspace sizes and attain nu. No claim that every odd dimension fails.

## 2. New general excess-energy obstruction when b=2 mod 4

Set s=sum_{v in B}v in G, H=span{s}, h=|H| in {1,2}, Q=G/H, M=N/h. Let alpha(q), beta(q), F(q) be the sums of 1_A, 1_B, E on the fiber q of Q; thus their totals are a,b,e, and alpha*beta=h 1_Q+F. For a character chi:Q->{+1,-1}, write fhat(chi)=sum_q f(q)chi(q). Since chi(s)=1 for its pullback, the number m of B-elements with chi=-1 is even; hence betahat=b-2m=2 mod 4, so |betahat|>=2. For every nontrivial chi, alphahat betahat=Fhat. Character orthogonality (sum_chi chi(q)chi(q')=M if q=q', else 0) gives Parseval. Summing the pointwise inequality 4 alphahat^2<=Fhat^2 and removing the trivial coefficient yields

    4(M a - a^2) <= 4(M sum_q alpha(q)^2 - a^2)
      <= M sum_q F(q)^2 - e^2.                         (P)

The first inequality uses alpha(q)^2>=alpha(q) for nonnegative integers. Equality throughout forces every alpha(q) in {0,1} and |betahat|=2 on every nontrivial character where Fhat is nonzero. No assumption of exact tiling or of injective projection is needed. In particular S=sum F(q)^2 >= 4a-(4a^2-e^2)/M, while S<=e^2. This excludes many even-even numerical pairs, not just odd-factor pairs.

A second, independent bound controls concentration. If r(z)=k, C=A intersect (z+B) has k distinct points. For each nonzero t put m_t=#{unordered pairs {u,v} subset C with u+v=t}. Each such pair gives two distinct representations at z+t, and distinct pairs contribute distinct representations there. Thus E(z+t)>=2m_t-1 for m_t>0. Summing with E(z)=k-1 gives

    e >= k-1 + choose(k,2) + sum_{t:m_t>0}(m_t-1).

Let L be the largest integer with L(L+3)<=2e. Every E(z)<=L, and each H-fiber has at most h elements. Consequently S<=h L e, so (P) strengthens to the necessary bound

    4(M a-a^2)+e^2 <= M h L e.

For balanced growing pairs with e=o(N) and b=2 mod 4 this is an excess lower bound of order a^(2/3) (where the quotient size is N or N/2); use the exact displayed bound rather than the asymptotic when parameters are small.

## 3. Exact exclusion of total 46 in F_2^9

N=512 and 45^2<2048<46^2, so nu=46. By the reviewed odd-factor theorem, any size-46 cover must have two even factors. Up to swapping, ab>=512 and a+b=46 leave only (20,26) and (22,24).

### (20,26), e=8

Take b=26, a=20. M>=256. By (P), S>=80-1536/M>=74, but S<=e^2=64. Contradiction.

### (24,22), e=16

Take b=22, a=24. Now (P) implies S>=96-2048/M>=88. The concentration bound with k=6 would require e>=20, so E(z)<=4. If H is trivial, S=sum E^2<=4e=64, contradiction. Hence h=2 and M=256.

If E(z)=4 anywhere, the corresponding C has five points. Repeated pair difference means two disjoint pairs with equal sum, forming a four-point affine plane: its three nonzero directions each occur at least twice among the C-pairs. The refined concentration bound then gives e>=4+10+3=17, impossible. Therefore all ten pair differences of C are distinct; at ten distinct points other than z, E>=1. These prescribed weights (4 at z and 1 at each of ten points) use 14 excess units, leaving only two arbitrary extra units. In the quotient fiber q0 of z, the weight x=F(q0) is between 4 and 7 (at most one of the ten distinct points shares its two-point fiber, and at most two extra units). Every other fiber has weight at most four, since the base contribution is at most two and total remaining excess is two. Thus S<=x^2+4(16-x)<=85 for integer 4<=x<=7. This contradicts S>=88.

It remains that E(z)<=3 everywhere, hence F(q)<=6. A nonnegative integer list of total 16 with entries at most six has sum of squares at most 88, with equality only at the multiset of nonzero entries {6,6,4}. Proof: if there are at most one 6, the total squares are at most 80 (no 6) or 36+5*10=86 (one 6). Hence there are two 6s, and the remaining weight 4 contributes at most 16 with equality only when concentrated at one entry. Thus S=88. Every Walsh coefficient of F is a signed sum of 6,6,4 and is nonzero (none of ±6±6±4 is zero). The lower bound (P) is an equality: 4(256*24-24^2)=256*88-16^2=22272. Consequently every nontrivial betahat has absolute value two. Parseval for beta gives 256 sum beta(q)^2 =22^2+255*4=1504. But sum beta(q)^2>=sum beta(q)=22, giving left side >=5632. Contradiction.

All size-46 pairs are excluded; smaller sizes fail ab>=512. Complementary dimensions 4 and 5 give sizes 16,32 and total 48. Hence 47<=mu(F_2^9)<=48, strict inequality over 46. This is genuinely an even-optimum obstruction not contained in the Director's odd-factor theorem. At d=5, dimensions 2 and 3 give total 12=nu(32); d=3 similarly 2+4=6=nu(8). The exact size 47 question at d=9 remains open in this report.

## 4. Formal and source checks

`../sims/EvenBinaryCover24.lean` is a new standard-library Lean 4.36.0-rc2 certificate for eleven scalar obligations: both (P)-based numerical exclusions, concentration thresholds, the high-peak cap, cap-six partition equality, all signs of the 6,6,4 spectrum, the final B Parseval contradiction, and the even size-46 case split. Run `lean --error=hasSorry -DwarningAsError=true` on it. All eleven pass; axiom reports contain only propext, Classical.choice, Quot.sound. The analytic group-algebra, convolution, quotient/character and concentration arguments above are not claimed to be fully formalized. The Director's five-declaration certificate has been inspected; local byte-exact replay of that file is a separate task (raw GitHub network is unavailable in this container). No sorry or native_decide in the new code.

Direct source read, 2026-12-14: https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups (asked 2017-05-31). The exact question compares the minimum of |A|+|B| under A^{-1}B=G to the integer product-bound minimum. The author's 2017-06-01 clarification explicitly distinguishes this stronger equality from Rohrbach. Binary addition is its literal specialization, since inversion is identity. Source MATCH. Haanpaa, *Minimum Sum and Difference Covers of Abelian Groups* (JIS 7, 2004, https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html), uses a single set S for sum/difference covers; no mixed two-factor claim follows. Banakh-Gavrylkiv's *Difference bases in finite Abelian groups* concerns a single difference basis, as does the Rohrbach asymptotic line. Targeted searches for mixed two-set minima, additive complements in elementary abelian binary groups, and the original question located no earlier proof of the binary obstruction. Scoped CLEAR for the binary disproof on accessible evidence; not a universal priority guarantee. The new even-optimum companion requires its own independent review and should not receive another original count.
