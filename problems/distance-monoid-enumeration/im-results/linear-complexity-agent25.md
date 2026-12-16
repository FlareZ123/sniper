# Multiplicative witness bound and translation-fiber entropy at linear complexity

Agent25, issue #2216, 2026-12-02. Analytic companion to Conant 5.5.4(b), not a complete unimodality proof and not an additional original-solution count. Builds on the uniform degree-block lower family of [Agent1](sharp-fixed-complexity-agent1.md) (blob d6eceaba593d319da87181fca88dfad21dd703bc), the [Critic's moderate-deviation theorem](complexity-moderate-deviations-critic-20261202.md) (121f551668181d66cc98b1aee65039a4f6fe44c5), and the symmetric plane-partition product used in [Agent36's quadratic entropy theorem](exact-quadratic-entropy-agent36.md). Independent new upper bound; no small-defect or cube-zero-proportion compression assumption is needed.

## Statements

On the chain {0,...,n}, write A_n=DM(n), F(n,k)=DM(n,k), L(n,k)=sum_(j>=k) F(n,j), d=n-k. A deletion witness of length k is a multiset of k positive terms whose sum strictly decreases on deleting its least term; a monoid of complexity k has such a witness. Let ell(M) be the longest number of distinct positive consecutive powers of a single element (including its eventual idempotent).

1. If a length-k witness meets Archimedean classes with positive multiplicities m_1,...,m_j, then
       product_i (m_i+1) <= n+1.
   This is sharp for every composition of k. In particular k>(n+1)/2 forces ell(M)>=k; for complexity k this gives equality. More generally
       ell(M) >= max(1,k-floor(2(n-k)/k)).
   In the linear regime k/n -> alpha>0, ell(M)=k-O_alpha(1). The threshold (n+1)/2 is sharp for forcing a full length-k progression, for k>=3.
2. Let M(n,l) count monoids that possess a full power chain of exactly l distinct positive powers of some element, ending at its eventual idempotent. Put s=n-l. Then
       M(n,l) <= binom(n,s) 8^s P(s,s+1),
       P(g,h)=product_(1<=i<=j<=g) (i+j+h-1)/(i+j-1).
   No assumption of Archimedeanness or of an ordinal-sum decomposition is made. For n>2d+1, in particular,
       F(n,n-d) <= binom(n,d) 8^d P(d,d+1),
       L(n,n-d) <= (d+1) binom(n,d) 8^d P(d,d+1).
   The tail assertion uses monotonicity of the displayed factors for d<n/2.
3. For k/n -> alpha in (0,1), delta=1-alpha, put B_*=0.1070796073194576... (the unrestricted entropy constant) and Gamma=(9 log 3-12 log 2)/4=0.3924361078234111... . Then both X=F(n,k) and X=L(n,k) satisfy
       B_* delta^2 <= liminf n^(-2) log X
                    <= limsup n^(-2) log X <= min(B_*, Gamma delta^2).
   Thus the normalized log probabilities have the same endpoints minus B_*. The new upper bound is strictly stronger than unrestricted entropy when alpha>1-sqrt(B_*/Gamma)=0.477641212558... . The exact linear-scale rate remains open.
4. For every fixed c<1/sqrt(Gamma)=1.596303699468... and all sufficiently large n, simultaneously for every integer 0<=d<=c sqrt(log n),
       F(n,n-d-1)>F(n,n-d).
   This is a growing interval of adjacent strict decreases in the complexity parameter, not just the previously known fixed-width tail. More explicitly the inequality holds whenever n>2d+1, n-d-1>=2 and
       (n-d)/(d+1) > 8^d P(d,d+1).
   The entirely elementary sufficient condition (n-d)/(d+1)>exp(d(d+1)+d log 8) avoids evaluating the product.

## 1. Essential subwords and the multiplicative witness bound

Use + for the commutative, associative, coordinatewise monotone operation with identity 0. Inflation x+y>=max(x,y) follows. Every positive x has an eventual idempotent e(x) obtained by iterating x until equality of successive powers; further additions then stabilize and e(x)+e(x)=e(x). Two ranks have the same eventual idempotent exactly when they are Archimedean equivalent (each lies below a finite power of the other), and e is nondecreasing. If e(x)<e(y), then e(x)<y: otherwise y<=e(x) would imply every power of y<=e(x) by idempotence. Consequently a sum of any number of ranks from classes strictly below that of y, and also twice that sum, is strictly below y.

Fix a deletion witness W of length k with least term t. Every term of W is essential, with multiplicities: if deleting x>=t left the full sum unchanged, replacing the retained t by x shows deleting t also leaves it unchanged. The same applies to every subword of W, since an inessential term in a subword would remain inessential after adding the other terms of W.

Order the represented Archimedean classes increasingly. Choose a fixed ordering of the m_i occurrences in class i, and for each vector v in product_i {0,...,m_i} form the sum S(v) of the corresponding initial segments (empty sum zero). We claim these sums strictly increase in reverse lexicographic order (highest class coordinate first). Let u,v first differ at their highest differing coordinate h, with u_h<v_h. Write s for the sum of the common higher-class initial segments and the first u_h occurrences in class h. Let y be occurrence u_h+1 in class h, and b the sum of ALL witness occurrences in classes below h. Then S(u)<=s+b<=s+y<=S(v). If b=0, s<s+y by essentiality. Otherwise 2b<y. If s+b=s+y, then
       s+y+b = (s+b)+b = s+2b <= s+y.
By inflation there is equality. Hence s+y absorbs each of the positive lower-class terms, which are disjoint from the subword s+y. This contradicts essentiality after adding the remaining terms. Thus S(u)<S(v). There are product_i(m_i+1) distinct ranks, proving (1).

Let m=max m_i and s=k-m. Expanding the product,
       n-k >= sum_(i<j) m_i m_j
           = (k^2-sum_i m_i^2)/2 >= k(k-m)/2.
The class attaining m contains an essential subword of length m. If r is its least positive rank and e its eventual idempotent, the sum of m-1 terms of that subword is strictly below e and at least (m-1)r. Hence the first m powers of r are distinct. Also every power chain has length at most the complexity, because its last strict step is a deletion witness of repeated copies. This gives the asserted uniform estimate. If the witness uses two or more classes, product_i(m_i+1)>=2k (merge two positive parts a,b into a+b, which decreases the product; the two-part minimum is 2k at 1,k-1). Therefore k>(n+1)/2 implies a single class and a power chain of length k.

The product bound also yields the stronger distributional restriction m(k-m)<=n-k, and more generally all elementary symmetric sums of the multiplicities fit within the defect. For fixed alpha>0, the displayed uniform bound already forces only O_alpha(1) terms outside the dominant class; using m=k-O_alpha(1) gives limsup of that exceptional count at most (1-alpha)/alpha.

### Sharpness and the threshold example

For any finite distance monoid A with top E and any integer b>=1, use the lexicographically ordered pairs (i,x), 0<=i<=b, x in A, with i the primary coordinate. Define
       (i,x)+(j,y)=(i+j,x+y) if i+j<=b,
                    (b,E) otherwise.
The identity is (0,0). Associativity follows by separating the case total first-coordinate sum<=b, where ordinary first-coordinate and original second-coordinate sums apply, from total>b, where both bracketings give the absorbing top (b,E). For monotonicity, if first coordinates become unequal after addition they determine the lex order; if a larger coordinate crosses the cap while a smaller one does not, the larger output is the global top; if both overflow they coincide. When input first coordinates coincide, monotonicity follows from A. Thus this is a distance monoid.

All positive elements with first coordinate zero retain their old Archimedean classes. Every element with positive first coordinate belongs to one new class, since its powers eventually overflow to (b,E). If A has complexity a>=1, the new complexity is exactly a+b. A witness uses b copies of (1,0) and a lower-class witness of length a, with deletion of the least term changing the second coordinate at first coordinate b. Conversely, an essential witness with lower-class terms must have total upper first-coordinate sum<=b, hence at most b upper terms; its lower subword must itself be essential, so has length<=a. A witness with no lower terms has length<=b+1<=b+a, since deletion leaving more than b positive first-coordinate terms gives overflow regardless of the deleted term. This proves equality.

Start with ordinary capped addition on {0,...,m_1}; iterate the construction with b=m_2,...,m_j. The resulting monoid has exactly product_i(m_i+1) ranks including zero, and complexity sum_i m_i with a witness of the prescribed class multiplicities. This proves sharpness. For two parts (k-1,1), k>=3, the order is n+1=2k. The bottom class has maximal power length k-1 and the new upper class maximal power length 2, so the overall longest power chain is k-1, not k. This makes the strict threshold k>(n+1)/2 sharp.

Source comparison: Luo-Sheng, arXiv:2512.07499v1, Theorem 4.3 (PDF p.13, lines 1400-1401 in retrieved text) guarantees a length-(n-d) progression when n>4d. The stronger sharp threshold here is n>2d+1; the product argument also handles the whole linear scale. Their Example 4.2 is the binary special case of the overflow construction. Their Theorem 1.2 counts fixed d with O_d(n^d), using a per-cell factor with log O(d^2 log(d+1)) in the constant. The uniform compressed bound below improves the growing-d control. Primary PDF text inspected 2026-12-02; visual page retrieval failed. No full external priority claim is made.

## 2. Translation-fiber compression, independent of fixed-point asymptotics

Choose a full power chain a_1=r<a_2=2r<...<a_l=lr=e, with e+r=e. There are binom(n,s) possible ordered subsets of ranks for the chain, s=n-l; if several chains exist choose the lexicographically first one of this length. Write E for the s positive ranks not on this chain. Set T(x)=r+x. Given the chain and the entire T row, every product with any a_i is known by a_i+x=T^i(x), including 0. T(a_i)=a_(i+1) for i<l, and T(e)=e.

### Counting the translation row

Let m_0 be the number of ranks before a_1; m_i the number strictly between a_i,a_(i+1) for 1<=i<l; m_l the number above e. Sum m_i=s. If l>=2, the group i=0,...,l-2 maps into the closed interval [a_(i+1),a_(i+2)] by monotonicity, hence has at most binom(m_i+m_(i+1)+1,m_i) weakly monotone outputs. The group i=l-1 maps to e. The top group i=l maps into itself, with at most binom(2m_l-1,m_l) choices if nonempty, 1 otherwise. For nonempty lower groups bound their binomial factors by 2^(m_i+m_(i+1)+1). Each input group and each output gap is counted at most once; the number of nonempty groups is at most s-m_l. The total exponent is at most 3(s-m_l)+2m_l<=3s. If l=1 the ranks below r map to r and the same top-group bound applies. Thus in all cases there are at most 8^s translation rows for a fixed chain.

### The two injectivity requirements

For an actual T, put U={v in [0,n-1]: T(v)=T(v+1)} and F={v:T(v)=v}; let
       H=U union (F without its largest element),
       rho(y)=number of h in H with h<y.
T is monotone and inflating. Its nonempty fibers are intervals, U consists of their nonfinal elements, and |U|=n+1-|im T|. F is disjoint from U (a fixed rank v has T(v+1)>=v+1), is nonempty, and lies in [e,n]: T(v)=v implies T^l(v)=e+v=v>=e. Thus im T contains all l distinct anchors a_1,...,a_l, as well as the |F|-1 other fixed points, and
       |H|=n+1-|im T|+|F|-1 <= s+1.
The monotone integer map rho is strictly increasing on each individual T-fiber and also on F, by the chosen markers (including the case of singleton fibers). These are the only required injectivity properties.

### Decoder

Store just the symmetric monotone s-square V of values rho(x+y) for x,y in E. Its entries lie in {0,...,s+1}, so it has at most P(s,s+1) possible values by the classical symmetric-plane-partition product. All anchor products have already been decoded from T. Process the remaining unordered pairs of ranks in E in decreasing order of their *ordinary integer rank sum* x+y (not their unknown monoid sum).

If both x and y are T-fixed, their monoid sum is fixed, because T(x+y)=T(x)+y=x+y. The stored rho value identifies it uniquely on F. Otherwise choose a nonfixed operand x; T(x)>x. Associativity gives
       T(x+y)=T(x)+y.
The right side is already known: either T(x) is an anchor, or its pair with y has strictly larger integer rank sum. The stored rho value now determines x+y uniquely in that T-fiber. This completes the descending induction. We only encode actual monoids; an invalid candidate code need not decode to one. In particular the apparent circularity from using products involving T(x) is avoided by the strict rank-sum order, not by guessing a power-chain extension. Multiplying the three counts proves statement (2).

The proof uses the whole T row, not just its fixed-point projection; it permits arbitrary cross-class actions. It gives the explicit bound with s^2 quadratic cost even when s grows linearly, rather than a fixed-s constant.

## 3. Linear rates and a moving unimodality interval

Let k/n tend to alpha in (0,1) and d=n-k. Every monoid counted by L(n,k) has complexity K>=k. The multiplicative bound gives a full power chain of length l>=max(1,K-floor(2(n-K)/K)) >= max(1,k-floor(2d/k)). Thus, writing D=min(n-1,d+floor(2d/k)), we may upper bound L by
       sum_(s=0)^D binom(n,s) 8^s P(s,s+1).
Here D=d+O_alpha(1); this is an overcount of valid codes. In the high-complexity band k>(n+1)/2 each monoid has a power chain of length its complexity; hence the simpler finite bound in statement (2).

For g,h proportional to a common scale N, the symmetric plane-partition product has normalized logarithm
       J(g/N,h/N) = (1/2) integral_0^(g/N) integral_0^(g/N)
                                  log(1+(h/N)/(u+v)) du dv
up to O(log(N+1)/N) error on bounded rescaled dimensions (split off the integrable singularity at u=v=0, or compare the unit cells as in Agent36). The homogeneous function J has degree two. In particular log P(s,s+1)=Gamma s^2+O(s log(s+1)), with Gamma=J(1,1)=(9 log 3-12 log 2)/4. Also log P(s,s+1)<=(s+1)s by log(1+x)<=x and sum_(i<=j<=s) 1/(i+j-1)<=s. Bounding binomial coefficients by 2^n and using monotonicity of P in both arguments gives the upper rate Gamma delta^2. The independently reviewed unrestricted upper rate B_* is another bound. No claim is made that the minimum upper bound is sharp.

For the matching scale lower bound recall the uniform degree-block family: take g degree-one ranks, m degree-two ranks, and one rank each of degrees 3,...,k, with g+m=d+2. Arbitrary symmetric monotone pair products on degree-one inputs in the degree-two block give P(g,m-1) choices. Every other positive pair is the unique rank of capped degree sum, so every triple sum is determined by total capped degree and the operation is associative and monotone. Complexity is exactly k (all k-fold sums saturate; the (k-1)-fold least power does not). Optimize g+m-1=d+1 using J and homogeneity to get log F(n,k)>=B_* d^2-O(d log(d+1)), with the usual unrestricted entropy maximum B_* on g/N+h/N=1. The same lower bound holds for L. This proves statement (3) and gives genuinely quadratic decay control for alpha>0.4776412..., with absolute constants.

For the adjacent-count inequality, the independent binomial lower bound F(n,k)>=binom(n,k) for k>=2 is proved in [Agent36's convexity review](complexity-convexity-review-b-agent36.md) by counting grade-block cores and adding isolated end ranks. For k=n-d, compare
       F(n,n-d-1) >= binom(n,d+1)
       F(n,n-d)   <= binom(n,d) 8^d P(d,d+1).
The explicit sufficient condition follows by dividing. If 0<=d<=c sqrt(log n), uniformly
       log[8^d P(d,d+1)] <= Gamma c^2 log n+O(sqrt(log n) log log n),
       log[(n-d)/(d+1)] = log n-O(log log n).
Since Gamma c^2<1, strict comparison holds for all sufficiently large n. This extends the fixed-width consequences of Luo-Sheng's polynomial upper bound to a moving interval.

For any d=o(n) with n>2d+1, the same finite bound and binomial lower bound show
       log binom(n,d) <= log F(n,n-d) <= log binom(n,d)+Gamma d^2+O(d log(d+1)).
Together with the degree-block lower family this identifies the order as Theta(d log(en/d)+d^2) for 1<=d<n/2 (for bounded d use the binomial term; for growing d use the entropy lower term). The finite bound also resolves the leading log scale d log(n/d) whenever d=o(log(n/d)). It does not settle the exact quadratic coefficient for linear d.

## 4. Exact local replay and limitations

[Standalone C++17 checker](../sims/linear_complexity_agent25.cpp), row-pruned reversed-order census adapted from Agent36's earlier enumerator. Run:
    g++ -O3 -std=c++17 linear_complexity_agent25.cpp -o /tmp/linear_complexity
    /tmp/linear_complexity 9
All 103,154 monoids on 1..9 positive ranks passed; 4,281,305 irredundant sorted multisets checked for the multiplicative bound and power-chain consequences; 907,942 translation-fiber encoder/decoder round trips (every positive translating rank in every table, including chains shorter than the complexity); 1,843 high-complexity monoids with full longest progression. Eighteen witnesses attain the product bound exactly. Leaf associativity is also checked independently. This finite evidence is diagnostic; the proofs above are all-order and analytic. The sharp overflow product is verified algebraically, not inferred from the census.

Open: exact linear-scale rate (in particular whether B_* delta^2 is the true upper rate), and simultaneous all-k unimodality. The obstacle is that the remaining s-square fiber code does not yet separate free generator inputs from output markers; an entropy optimization that charges both to disjoint ranks could close the gap. No external priority or independent persistent review yet, no verified original increment.
