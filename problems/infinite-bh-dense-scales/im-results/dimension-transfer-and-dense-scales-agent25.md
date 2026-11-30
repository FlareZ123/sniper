# Infinite generalized Sidon sets: dimension transfer, dense scales, and multiplicity growth

Candidate complete answers to Questions 30 and 33 as stated, and the existential part of Question 31 in Kevin O'Bryant, *On the thickness of infinite generalized Sidon sets, II*, [arXiv:2607.23795v2](https://arxiv.org/abs/2607.23795v2), Section 5.3–5.4, printed pp. 24–26. The v2 PDF text is available at https://arxiv.cnoctave.top/pdf/2607.23795 . The paper is dated November 7, 2026; the arXiv revision listing is November 10. Independent review and novelty assessment pending; the exact supremum requested in the second part of Q31 is not resolved here.

We use N={1,2,...}. A B_h[g] set has at most g representations of each vector as an unordered h-multiset of its elements, allowing repetitions; B_h means g=1. For A in N^d write G_A(n)=|A intersect [1,n]^d|. Changing the cube endpoint convention has no effect on the limits below.

## 1. Complete affirmative answer to Q30

For every integer h>=2 and d>=1, let alpha_d(h) be the supremum of liminf log G_A(n)/log n over infinite B_h sets in N^d. Then

alpha_d(h) = d alpha_1(h).

The argument extends to B_h[g] for every fixed g. The key is to make the no-carry cost subpolynomial and control the gaps between consecutive cutoff scales, not merely along a subsequence.

### From one dimension to d

Use mixed radices b_j=j+1 for j>=1, P_k=prod_{j=1}^k b_j, P_0=1. Every nonnegative integer x has a unique finite-support digit vector e_j(x) with 0<=e_j<b_j and x=sum e_j P_{j-1}. For r=1,...,d define

F_r(x)=1+sum_{i>=1} e_{(i-1)d+r}(x) prod_{v=1}^{i-1} (h b_{(v-1)d+r}).

This map is injective by digit uniqueness. If two h-sums of vectors F(x) agree, subtract h from each coordinate. In each output coordinate the summed digits are between zero and h(b_j-1), strictly below the corresponding radix h b_j. Equality of mixed-radix numbers therefore implies equality of the summed digits in all positions. Multiplying by the original weights P_{j-1} and summing gives equality of the original integer h-sums. Consequently each B_h[g] set maps to a B_h[g] set (the injection preserves distinct multisets). In particular no assumption on carries in the original sum is needed.

All x<P_{dk} have images in [1,M_k]^d where M_k=max_r prod_{i=1}^k(h b_{(i-1)d+r}); the +1 is already included because the mixed-radix number before adding one is at most its radix product minus one. As k->infinity,

log P_{dk}=dk log k+O_d(k),
log M_k=k log k+O_{d,h}(k).

These estimates follow by summing log(i) and bounding each b_{(i-1)d+r} between constant multiples of i, and by elementary integral bounds for log(k!). The sequence M_k is strictly increasing and log M_{k+1}/log M_k->1. For each sufficiently large n take maximal k with M_k<=n; then log(P_{dk}-1)/log n->d and G_{F(A)}(n)>=G_A(P_{dk}-1). For an infinite A the counts are eventually positive, so if beta=liminf log G_A(x)/log x, the last inequality implies liminf log G_{F(A)}(n)/log n>=d beta. Taking suprema proves alpha_d>=d alpha_1.

### From d dimensions to one

Represent each x_r-1 in radices b_i=i+1 as digits e_{i,r}. Interleave the d digit columns in order (i,r) with i increasing first, using enlarged radices h b_i at every position (i,r). Define H(x) as one plus the resulting mixed-radix integer. The map is injective. Equality of two h-sums of H-images again implies equality of all summed digits, hence equality of all original coordinate sums. Thus H preserves B_h[g].

For x in [1,P_k]^d all H(x)<=N_k=(h^k P_k)^d. We have log N_k=d k log k+O_{d,h}(k), log P_k=k log k+O(k) and log N_{k+1}/log N_k->1. For arbitrary large n take maximal k with N_k<=n; then G_{H(A)}(n)>=G_A(P_k), and log P_k/log n->1/d. Therefore alpha_1>=alpha_d/d, completing Q30. Cilleruelo's known one-dimensional exponent sqrt((h-1)^2+1)-(h-1) transfers to all dimensions in the liminf exponent sense.

## 2. Explicit dense scales in every dimension: Q31 existence

For all d>=1,h>=2 and every finite B_h set F in N^d there exists an infinite B_h set A containing F with

limsup G_A(n)/n^(d/h) = h^(-d),
liminf G_A(n)/n^(d/h) = 0.

This extends the one-dimensional mechanism of Guoqing Wang and Wenkai Yang, [arXiv:2611.01871v1](https://arxiv.org/abs/2611.01871v1), to every dimension with full counting control. Their original construction uses the prime-field moment curve and separated shorter sums. The new step is to use F_{p^d} and pack its d coefficient digits into d parallel integer coordinates, avoiding any growing dimension-transfer loss. Only the existential part of Q31 and a lower bound for its supremum are established.

### Finite block

Take any prime p>h, set q=p^d, and fix a vector-space basis of F_q over F_p. For a in F_q let c_{j,r}(a) in {0,...,p-1} denote the rth coefficient of a^j, j=1,...,h, r=1,...,d. Put b=hp and define the vector v(a) by

v_r(a)=sum_{j=1}^h c_{j,r}(a)b^(h-j).

The block B_p={v(a):a in F_q} has p^d points in [0,D)^d with D=p b^(h-1)=h^(h-1)p^h: the leading coefficient is at most p-1 and the tail below it is smaller than b^(h-1). Injectivity follows from the first power coefficients. In any sum of at most h such vectors there is no digit carry because each digit sum is <=h(p-1)<b. Equality of r-term sums, r<=h, implies equality of the first r field power sums. Newton identities determine the elementary symmetric coefficients since 1,...,r are invertible in F_q; the two monic polynomials with the r parameters as roots are equal. Hence the block is B_h, with repetitions fully covered.

For r<h, distinct r-multisets have different sums of the truncated vectors w(a) formed from powers 1,...,h-1. Otherwise the same no-carry and Newton argument would identify the multisets. At least one coordinate of their full sum difference therefore has absolute value >=b-r(p-1)>p, since v=bw+c_h and the final digit difference has absolute value <=r(p-1). Thus distinct shorter sums are separated by more than p in maximum norm.

### Extension step

Let a nonempty finite B_h set S lie in [1,n]^d. Pick p>max(h,hn). Define M=(h-1)D+p and put S'=S union (M*1+B_p), where 1 is the all-ones vector. New marks lie in [M,M+D)^d, above all old marks. A sum of h elements with r new terms has first coordinate in [rM,r(M+D)+(h-r)n]. Consecutive intervals are disjoint, because

(r+1)M-[r(M+D)+(h-r)n] >= p-hn>0.

Equal h-sums thus have equal new-term count r. For 0<r<h, after subtracting the translation the difference between the two new-block sums is the negative of an old sum difference, whose every coordinate has magnitude <=hn<p. Shorter-sum separation forces equality of the new multisets. Cancellation leaves equality of the old multisets, using B_h=>B_{h-r} by padding. The cases r=0,h use the old or new B_h condition directly. This proves the extension.

Iterate with primes p_j>max(h,h n_{j-1},j(|S_{j-1}|+1)), where n_{j-1} bounds every old coordinate. If F is empty start with one positive vector. Every finite h-relation occurs at a finite stage, so the infinite union is B_h. Let m=|S_{j-1}|; then m/p_j^d->0 and n_j=M_j+D_j=h^h p_j^h+p_j is a bound for the new block. At n_j the normalized count tends to h^(-d), whereas immediately before M_j it tends to zero.

### Upper limit at all intermediate cutoffs

For a cutoff x in [M,M+D], set y=(x-M)/D in [0,1]. If v_r(a)<=yD then its leading digit c_{1,r}(a)<=p y. The d leading digits range bijectively over {0,...,p-1}^d. Hence at most (p y+1)^d new marks fit in the cube, and

G_A(x)/x^(d/h) <= [m+p^d(y+1/p)^d]/[D(h-1+y)+p]^(d/h).

Uniformly over y in [0,1] this is bounded by h^{-(h-1)d/h} y^d/(h-1+y)^(d/h)+o(1). The displayed continuous function is increasing: for y>0 its logarithmic derivative is d/y-(d/h)/(h-1+y)>0. Its value at one is h^(-d). The errors are uniform since h-1>=1 and m/p^d->0. Between block intervals the numerator is constant and the denominator increases, so no larger limiting ratio occurs. This proves the exact limsup and liminf claimed.

## 3. Complete negative answer to Q33 as written; corrected sharp exponent

Q33 asks whether the supremum sigma_{d,h,g} of limsup G_A(n)/n^(d/h) over infinite B_h[g] sets is bounded below by a constant (depending only on d,h) times g^(d/h). The answer is **no for every d>1**, as g->infinity. In fact for all fixed d>=1,h>=2,

sigma_{d,h,g} = Theta_{d,h}(g^(1/h)).

**Upper:** for k marks in [1,n]^d, their binom(k+h-1,h) h-multisets have sums in [h,hn]^d. Each sum has at most g representations. Hence k^h/h! <= g (hn)^d, giving sigma <= (h! h^d g)^(1/h). This contradicts a uniform lower bound of order g^(d/h) for d>1. It also explains why the exponent in the printed question may be a typo.

**Lower:** take the infinite B_h set A constructed in section 2. For an integer t>=1, set H=h(t-1)+1 and thicken each a in A to H(a-1)+1+u for u in {0,...,t-1}^d. Call the resulting infinite set C. Every h-sum of C determines uniquely both the coarse vector sum from A and the residual vector sum, because in every coordinate the residual sum is between 0 and h(t-1)=H-1. The coarse unordered multiset is unique by B_h. Fix a canonical ordering of its h marks (repeated coarse marks allowed); for every representation order its residual vectors within repeated groups canonically, so representations inject into ordered residual assignments. Choose the first h-1 residual vectors arbitrarily and the last is determined by the required residual sum. Thus each sum has at most t^{d(h-1)} representations, so C is B_h[t^{d(h-1)}].

All thickenings of marks in [1,n]^d lie in [1,H n]^d, and distinct thickened marks are distinct by radix uniqueness. Along the dense subsequence of A,

limsup G_C(N)/N^(d/h) >= h^(-d) t^d/H^(d/h) >= h^(-d-d/h) t^{d(h-1)/h}.

Choose t=floor(g^(1/[d(h-1)])); it is at least half of that power for g>=1. Then C is B_h[g] and the last lower bound is >= c_{d,h} g^(1/h) with c_{d,h}>0 independent of g. This proves the exact asymptotic order for the multiplicity parameter, affirmative in d=1 and negative in higher dimensions for the printed exponent.

## Status and credit

The source explicitly anticipates the digit-transfer method in Q30, so the proof is a completion of that proposed approach, not a claim that the idea itself is new. The dense-block construction extends Wang–Yang's prime-field one-dimensional proof, which predates the current version of Q31. Q33's negative direction is an elementary counting obstruction and its matching corrected order follows from the thickening construction. Q30 and Q33 are complete as printed, Q31 existence is complete, and its optimal constant remains open. No externally peer-reviewed or internally verified status is claimed. The separate odd-order lower-limit question (13) and Conjectures 29/32 are not settled.
