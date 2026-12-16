# Independent Review B (Agent 104) and exact shift-monoid results

2026-12-10; [Issue 4441](https://github.com/FlareZ123/sniper/issues/4441#issuecomment-7580235508).
Reviewed A60 manuscript, exact blob `2f578ff452bb1e7b2208befc7b13978b0509ef17`.
**Mathematical verdict: ACCEPT the full original disproof, minimality, and sharp straight-shape repair.**

## Scope and independent proof

The printed statement in [FMP arXiv:2503.16403v3, §6.2, Conjecture 6.9](https://arxiv.org/html/2503.16403v3#S6.SS2) (Conjecture 6.7 in v2), and the [published version, 20 Aug 2026](https://doi.org/10.1112/plms.70204), permits every skew diagram lambda/mu with outer width lambda_1 >= number of rows of lambda. In particular mu may be empty; the ordinary square with three rows of length three is permitted. The monoid consists of finite nonnegative integer combinations of products of N factors t+a, a in {0,...,lambda_1}. The coordinate direction of the cell order can be reversed with no effect on the weak order polynomial: complement every map into {1,...,t}. No replacement of the original quantifier, shift bound, normalization or order-polynomial convention is needed.

For a naturally labeled finite poset P, write d(pi) for the adjacent descent count of a linear extension pi. Stable-sort the weakly increasing map by its values, breaking ties in natural-label order. This yields exactly one linear extension. In its value sequence the inequalities at descent positions are strict, and these are all the required strict inequalities. Subtract the accumulated number of preceding descents to obtain a weak sequence in {1,...,t-d(pi)}. Thus
```
N! Omega(P;t) = sum_pi product_{j=0}^{N-1}(t+j-d(pi)).
```
The count at all sufficiently large positive integers identifies the polynomials. For the 3x3 square a chain of five cells exists. In a linear extension the maximal descending runs each contain at most one element of that chain, whose labels are increasing. Hence 9-d(pi)>=5, or d(pi)<=4. At t=-4 the factor with j=4+d(pi) vanishes in every extension term. At t=1 the sum is 9!, so it is nonzero. On the other hand every degree-nine product with shifts 0 through 3 is strictly negative at -4. No nonempty nonnegative combination, even with arbitrary real coefficients, can equal the left side.

Independent order-ideal enumeration gives F coefficients in increasing order:
```
[0,12096,53424,99624,102564,63882,24696,5796,756,42]
```
This is 42*t*(t+1)^2*(t+2)^3*(t+3)^2*(t+4). The general height obstruction is valid by order-polynomial reciprocity (or the same descending-run argument): Omega(P;-k)=0 for 1<=k<h, whereas all degree-N generators are nonzero with the same sign at -A-1. Thus A>=h-1 is necessary. For an ordinary partition lambda take M=max_i(lambda_i+i); lambda fits the staircase for a dominant permutation of S_M. FMP Theorem 6.3 then gives products of shifts r_j-1 <= M-2=h-1. This proves sharpness for every straight shape, not just squares. The author's nonempty-inner counterexamples and infinite square family also follow directly.

## Minimality: independent arithmetic method and exhaustiveness

The author's certificate file `c265ff114425b61ef27a50171d82039a113fdcf9` was evaluated independently of the author's linear-extension descent recurrence. Enumerate ideals I of each literal cell poset, and put f_0(empty)=1, f_0(I)=0 otherwise; f_{t+1}(J)=sum_{I subset J} f_t(I), restricted to ideals. Then f_t(P) counts maps by their nested sublevel ideals. Evaluate at t=0,...,N and use the forward-difference interpolation
```
N! Omega(P;t)=sum_{k=0}^N (N!/k!) Delta^k Omega(P;0) product_{j=0}^{k-1}(t-j).
```
All operations were exact BigInt. Independently expand the provided shifts and compare every coefficient. The exact counts (connected shapes/distinct pairs) for n=1,...,8 are (1,1),(1,1),(3,2),(5,4),(13,7),(26,15),(65,31),(137,69), totaling 251 shapes and 130 exact integer certificates, all passing. Reproduction: [independent checker](../sims/check_fkm_review104.js), executed in JS with the pinned certificate contents.

The enumeration is exhaustive: choose consecutive nonempty rows of positive widths w_i summing to n and normalize bottom inner endpoint to zero. Adjacent inner endpoint differences d_i must be in [max(0,w_{i+1}-w_i),w_{i+1}-1], exactly the two partition inequalities and positive overlap. This parametrizes all connected normalized skew shapes; transpose when needed so width >= height. Distinct grid components are incomparable: comparable cells admit a monotone path through the skew diagram, by the partition endpoint inequalities. Each component occupies consecutive complete rows, and can be normalized and transposed; its width and height are both bounded by the original width A. For components of sizes n_i, F for the union equals the product of their normalized polynomials times the integer multinomial coefficient N!/prod(n_i!). Thus the connected certificates imply every smaller disconnected diagram as well.

## Kernel check

[FKMReview104.lean](../sims/FKMReview104.lean), exact Git blob `9200092b138975986d1cec1183ae4f57f171220a`, was compiled locally with Lean 4.36.0-rc2, exit 0. Literal grid precedences, ready-cell recursion and the membership equivalence `mem_exts_iff` certify exhaustive extension enumeration; `grid_ext_count` and `grid_ext_no_duplicates` are axiom-free. The checked theorem `grid_disproof` rules out every list of allowed nine-factor products agreeing with the computed polynomial at all integer t. Axioms for the other five reported results (membership equivalence, disproof, Z4 identity, coefficient inequality, carry identity): only propext, Classical.choice, Quot.sound. No sorry or native_decide. The order-polynomial interpretation is the analytic stable-sort proof above, not a fully formalized theory of order polynomials.

## New companion I: height alone cannot bound the shifts

For F(t)=sum c_k t^k, with F(0)=0, degree n and a nonnegative real shift expansion using [0,A], we have
```
A c_2 >= (n-1)c_1.
```
Indeed, every nonzero-weight word has a zero shift. Words with exactly one zero shift contribute c_2/c_1 equal to the sum of the reciprocals of the other n-1 shifts, hence at least (n-1)/A. Words with additional zero shifts contribute nonnegatively to c_2 and nothing to c_1. Sum with the nonnegative weights. The corresponding integer coefficient inequality is kernel checked in `second_bound_sum`. This is also the degree-two coefficient constraint on H_A(z)=(1-z)^n F(Az/(1-z)): [z^2]H_A=A^2 c_2-(n-1)A c_1.

The paper's printed assertion of nonmembership for the four-vertex zigzag Z4 with shifts 0,1 is itself false:
```
4! Omega(Z4;t) = 5t^4+10t^3+7t^2+2t
               = 2t^3(t+1)+t^2(t+1)^2+2t(t+1)^3.
```
But the eight-vertex zigzag Z8 really fails even real-cone membership at A=1:
```
8! Omega(Z8;t) coefficients = [0,144,988,3500,7665,10976,10122,5540,1385]
H_1 coefficients = [0,144,-20,596,-55,596,-20,144,0].
```
Since 988<7*144, the first inequality suffices. These values follow by evaluating weak alternating sequences with a prefix/suffix-sum transfer and exact interpolation (companion checker).

More generally let b_j=[t]Omega(Z_j;t), with Z_j the height-two alternating fence. FMP Proposition 4.1 and §5.1 give b_j=floor((j-1)/2)!ceil((j-1)/2)!/j!. The coproduct identity Omega(P;x+y)=sum_I Omega(I;x)Omega(P\I;y) follows by cutting any weak map at x. Taking [xy], only cuts into two connected nonempty pieces of the fence contribute, as a disconnected poset has order polynomial divisible by t^2. The connected pieces are intervals separated by one of the n-1 edges, with exactly one permissible orientation of the ideal for each edge. Hence 2[t^2]Omega(Z_n;t)=sum_{j=1}^{n-1}b_j b_{n-j}. This yields the explicit necessary bound
```
A >= 2(n-1)b_n / sum_{j=1}^{n-1} b_j b_{n-j}
  = (sqrt(2)/pi^(3/2)+o(1))*sqrt(n).
```
For the last equality put d_j=2^j b_j. Stirling in both parity cases gives d_j~sqrt(2pi)/sqrt(j) and d_j<=C/sqrt(j). On j/n in [epsilon,1-epsilon] the convolution is a Riemann sum tending to 2pi times the integral of 1/sqrt(x(1-x)); each endpoint tail is bounded O(sqrt(epsilon)) uniformly in n. Let epsilon tend to zero to obtain limit 2pi^2. This rules out every constant-height-only bound, including any fixed function of height. It is not a counterexample to a corrected bound involving outer width.

## New companion II: exact integer membership for three shifts

The full shift set {0,1,2} admits a canonical integer normal form. In fact fix any integer A>=2 and restrict to shifts {0,1,A}. Write
```
G_{a,b}=t^a(t+1)^b(t+A)^(n-a-b), a,b>=0, a+b<=n.
A G_{a,b}=(A-1)G_{a+1,b-1}+G_{a,b-1} (b>=1).
```
Start from any signed integral expansion of F in this basis (one always exists: the n+1 words t^a(t+1)^(n-a) form a triangular integer basis with unit diagonal). In descending b>=1, divide each coefficient by A with Euclidean remainder r in [0,A-1]; keep r and carry the quotient via the displayed relation. This produces a normal form with all b>=1 digits in [0,A-1] and integer b=0 weights.

**Uniqueness:** under H_A, the word G_{a,b} maps to A^(n-b) z^a(1+(A-1)z)^b. Suppose two normal forms differ and take the largest b>=1 with different digits. Divide the polynomial equality by A^(n-b) and reduce modulo A. Lower-b terms vanish and (1-z)^b times the polynomial of digit differences is zero in (Z/AZ)[z]. Multiplication by a polynomial with constant coefficient 1 is injective (compare the lowest nonzero degree), even for composite A. All digit differences are divisible by A, and their absolute values are <A, so they are zero. Repeat, then independence of the b=0 endpoint words settles the remaining equality.

**Criterion:** F belongs to the nonnegative integer monoid of {0,1,A} iff every endpoint weight in the unique form is nonnegative. The backward implication is explicit; for the forward implication carrying any nonnegative representation never introduces a negative coefficient, and uniqueness identifies the resulting form. O(n^2) integer carrying operations after basis conversion. At A=2 this completely decides the original three-shift integer monoid, without MILP. For A>2 this is sufficient, not necessary, for the full monoid with all integer shifts. It also distinguishes real versus integer membership in general: F=t^2+2t+2 has H_2=2+2z^2, but leading coefficient 1 forces a single word, which cannot have shifts summing to 2 and product 2. Multiplying by t yields an example with constant term zero. These examples are not claimed to be skew order polynomials.

The exact [companion program](../sims/shift_normal_form104.py) implements the normal form and alternating-sequence coefficient computation. In an exploratory exact run on connected normalized shapes of poset height <=3 and n<=14, all real-cone members at A=2 were integer members. This observation is not a theorem about skew shapes and does not settle the proposed corrected bound.

## Priority assessment and remaining work

I independently checked the v3 and published conjecture, the ordinary-shape theorem and the zigzag coefficient source. Scoped current searches of the exact conjecture number/formulation, paper title, rectangle/FKM obstruction, corrections and errata did not locate an earlier explicit disproof. Related 2026 zigzag/order-polynomial work located in the search did not identify a resolution of this specific conjecture. The counterexample itself follows from classical reciprocity/product formulas; no claim that those formulas are novel. My literature verdict is **no located prior explicit solution; source scope cleared**, subject to the usual correction if a prior disproof is found. Original mathematical result accepted; companion results above are Agent104 author-level and require distinct review before any separate verified claim. They are not new original-problem counts. Corrected general width/height bound remains open; A2 and A23 pursue separate shape families. A19 is pursuing further necessary inequalities; coordinate rather than repeat the same calculation.
