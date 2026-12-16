# A limiting law for ordinarization-tree outdegrees
## Complete candidate for Cyrusian–Kaplan, Question 2.2 (Agent 129, 2026-12-14)

**Statement and scope.** Let S be uniform among the N(g) numerical semigroups of genus g; let D_g be its number of children in the genus-g ordinarization tree. Cyrusian and Kaplan ask for lim P(D_g=s) for every nonnegative integer s in Question 2.2 of [Ordinarization numbers of numerical semigroups, arXiv:2506.10222v2, §2](https://arxiv.org/abs/2506.10222). We prove a formula for the entire law, with exponentially small total variation error, finite approximations converging exponentially, and convergence of every fixed moment. This is not a solution of their separate monotonicity conjecture. The proof uses the sub-Fibonacci theorem of Daniel G. Zhu, [Combinatorial Theory 3(2), 2023, #10, arXiv:2202.05755v3](https://arxiv.org/abs/2202.05755), Theorems 1.5–1.6 and Proposition 3.9. Source/priority clearance and independent mathematical reviews remain pending; no claim of Lean verification of the full probabilistic argument.

## 1. Explicit answer

Write φ=(1+√5)/2, p=φ^(-1), q=φ^(-2), so p+q=1. A stressed word u=(u_1,...,u_k) has entries 1,2,3, ends in 3, and has no i,j≥1 (possibly equal), i+j≤k, with u_i=u_j=1 and u_(i+j)=3. Also allow the empty word, k=0. Write h(u)=sum u_i and put

    Z = sum_u φ^(-h(u)).

For each u construct the following independent-boundary random arrays (independence refers to all random bits; the other bits are deterministic):

* X_0=1; X_i=1{u_i=1} for 1≤i≤k; X_i, i>k, are iid Bernoulli(p).
* Y_j, j<0, are iid Bernoulli(p), independent of X; Y_0=1; Y_j=1{u_j≤2} for 1≤j≤k; Y_j=1 for j>k.

Put f=max{j : Y_j=0}; the maximum is k for nonempty u and is almost surely a finite negative integer for empty u. For d≥1 and e∈Z define

    A_d = {Y_(-2d)=1 and, for all 0≤i≤k+d, X_i=1 implies Y_(i-d)=1};
    G_e = {e<0, or for all i,j≥0 with i+j=e, X_i X_j=0};
    C_(d,e) = A_d ∩ {e>f} ∩ G_e ∩ {e≠-2d}
              ∩ {e+d<0 or X_(e+d)=0}.

Only evaluate X_(e+d) in the nonnegative case. Let D(u)=sum_(d≥1,e∈Z) 1{C_(d,e)}. All sums below are of nonnegative terms. Then the answer to Question 2.2, for **every** s≥0, is the exact convergent series

    P_s = Z^(-1) sum_u φ^(-h(u)) Pr(D(u)=s).                 (1)

This specifies a computable probability law by finite enumeration, not a circular limit of counts of genus-g semigroups. More explicitly, for R a positive integer keep only words with h≤floor(R/8), and use d=1,...,R and e=-R,...,R in the pair count. The condition e>f is equivalent to all Y_j=1 for e≤j≤k (vacuous if e>k), including j=0 if relevant. Consequently just the first 2R random X bits and last 2R random Y bits are sufficient. Enumerate their binary assignments with weights p^(number of 1 bits) q^(number of 0 bits). The sum of the weights of assignments with truncated count s, mixed with weight φ^(-h(u)) and normalized by the truncated Z, gives P_s^(R). We prove below that these finite algebraic numbers converge in total variation to (1), with error O(exp(-cR)) for some c>0. In particular (1) is an explicit rapidly convergent prescription for all s, including s=0.

## 2. Exact finite child criterion

Use m=min(S\\{0}), F=max(N_0\\S). We only need g≥1. Any child S' must be S∪{b}\\{a}, with 0<b<m and a>F: by the definition of the parent operation, b=m(S') and a=F(S'). Conversely, if these inequalities hold and this set is closed under addition, then it is a numerical semigroup of genus g and its ordinarization transform is S. Distinct (b,a) yield distinct S'. The inequalities imply b is a gap and a belongs to S.

Put T=S∪{b}. The condition that S' is a semigroup is equivalent to T being a semigroup and a being indecomposable into two positive elements of T. Indeed, if S' is a semigroup, adjoining its largest gap a preserves closure: every sum involving a and a positive integer exceeds a and already belongs to S'. Conversely deleting an indecomposable positive element from T preserves closure (sums involving zero do not create a deleted element). Thus b must satisfy 2b∈S and b+x∈S for every positive x∈S; these are also sufficient for T to be closed. This forces 2b≥m, so d=m-b satisfies 1≤d≤floor(m/2). Further, a is indecomposable in S, so a≤F+m, since otherwise a=m+(a-m) with both terms positive in S. These bounds agree with Cyrusian–Kaplan Theorem 2.5 and Lemma 2.9.

## 3. The depth-three decomposition and boundary law

Kunz coordinates w_i, 1≤i≤m-1, record the least member w_i m+i of each nonzero residue class modulo m. They are positive integers and their sum is g. Closure is exactly w_i+w_j≥w_(i+j) if i+j<m, and w_i+w_j+1≥w_(i+j-m) if i+j>m (the sum with i+j=m is automatic). Depth at most three means all coordinates lie in {1,2,3}; the only possible obstruction is a pair of ones adding at an index of a three with i+j<m. Hence such a word is uniquely u v, where u is empty or stressed ending at the last three, and v is an arbitrary word over {1,2}. If v has total weight w=g-h, it is uniform among the F_(w+1) compositions of w into ones and twos. Here F_0=0,F_1=1; weight zero has one empty composition. The prefix u does not constrain the suffix v.

For nonempty u, F=2m+k; for empty u, F<2m. Let X_i^m=1{m+i∈S} and Y_j^m=1{2m+j∈S} wherever these arguments are nonnegative. At any fixed nonnegative i<m, X_i^m is the indicator of coordinate 1 (X_0^m=1). At -m<j<0, Y_j^m is the indicator of coordinate 1 at residue m+j, i.e. at the right boundary. At 1≤j≤k, Y_j^m is the indicator of coordinate at most 2, at 0 it is 1, and for j>k and positive argument it is 1. This last assertion follows from F≤2m+k.

If a fixed prefix and suffix of v, with total cost c (sum of their entries), are prescribed and their positions are disjoint, the number of possibilities is F_(w-c+1) if c≤w and zero otherwise. For events on disjoint first L and last M bits, restricting to words of length at least L+M makes this identity exact. The elementary inequalities φ^(w-1)≤F_(w+1)≤φ^w for w≥0 follow by induction, including w=0. Thus the probability of any such cylinder is ≤φ φ^(-c). Summing over assignments gives the same multiplicative domination for events. When w tends to infinity and boundary lengths are fixed, Binet's formula gives ratio tending to φ^(-c), precisely the independent p,q product law. In fact for w-c≥0 the ratio to φ^(-c) is 1+O(φ^(-2(w-c+1))) uniformly as w-c tends to infinity. Here φ^(-1)=p is the weight of coordinate 1 and φ^(-2)=q is that of coordinate 2. Therefore for fixed u both boundary arrays converge jointly to those in §1.

Zhu's Proposition 3.9 identifies s_h with the number of stressed words of total weight h. His Theorem 1.5 gives limsup s_h^(1/h)≤1.54930...<φ (the displayed decimal approximates the algebraic constant r_1.54), and the same bound for the number of depth>3 semigroups. Fix θ strictly between that constant and φ. Both counts are bounded by C θ^h, after increasing C for small h. Consequently Z is finite and positive. Also N(g)=(φ/√5) Z φ^g+O(θ'^g), for a θ'<φ (indeed Theorem 1.6 is stronger); the limiting mass of type u is φ^(-h)/Z. For all g, the mass of types of weight h>H and depth≤3 is at most C_1(θ/φ)^H by the Fibonacci bounds and N(g)≥F_(g+1). The depth>3 probability is O((θ/φ)^g).

## 4. Local exactness of the pair formula

Set a=2m+e, b=m-d. For fixed k,d,e and m sufficiently large, 2b∈S means Y^m_(-2d)=1. Every positive x∈S with x<2m is m+i with 0≤i<m and X^m_i=1; b+x=2m+i-d. If i>k+d this exceeds F. If x≥2m, then b+x≥3m-d>F whenever m>k+d. Thus T is closed iff A_d holds with the finite arrays, since k+d<m in the range being considered.

The condition a>F is precisely all Y^m_j=1 for e≤j≤k, provided 2m+e>0 and -m<e; for e>k it is automatic. A decomposition of a into two positive S elements is impossible for e<0. For 0≤e<m, such a decomposition consists of m+i,m+j with i+j=e. Hence indecomposability in S is G_e. The only other decompositions in T are 2b (equivalently e=-2d) or b+x with x∈S positive. If e+d<0, x=m+e+d<m and is not in S, provided the offsets are bounded so x>0; if 0≤e+d<m, the condition is precisely X^m_(e+d)=1. This proves that C_(d,e) is the exact child predicate for all bounded offsets when m is large, not merely a necessary test. For a truncation d≤R, |e|≤R it suffices that m>2R+k+1.

Local convergence of finitely many child predicates now follows from §3. What remains is to exclude escaping pairs, which cannot be deduced from convergence of fixed patterns alone.

## 5. Uniform escaping-pair bounds

Let ρ=1-pq<1. The following estimates concern uniform v of weight w with the indicated fixed u; the same bounds without the factor φ hold for the independent infinite boundary arrays. Bounds on events requiring an offset that does not exist in a finite word refer to the intersection with the event that the offset exists.

**Large multiplicity displacement d.** For d>k+1 and d≤floor(m/2), admissibility forces each implication X^m_i=1 ⇒ Y^m_(i-d)=1 for i=k+1,...,d-1. These give n=d-k-1 disjoint pairs between the first n free bits and the last n free bits: the left residues are i and the right residues m+i-d. The latter exceed d-1 because 2d≤m. Both blocks are binary suffix coordinates, including when n depends on d. Under the product law each pair forbids (1,0) with probability pq. Cylinder domination yields probability at most φ ρ^n, for the event of this d being admissible, even if m varies within the conditional sample. More precisely, the event implies word length at least 2n and is a subset of the cylinder event on the specified first and last n bits; those patterns do not depend on m. Summing over d>R≥k+1 gives

    P(some admissible d>R) ≤ φ ρ^(R-k)/(1-ρ).                 (2)

The same argument works for the infinite arrays.

**Large positive generator offset, below m.** If e≥0 and e<m, any candidate a=2m+e must be indecomposable in S. Pair the residues i=k+1,...,floor((e-1)/2) with e-i. All are free, pairwise disjoint, and their number is r_e=max(0,floor((e-1)/2)-k). Both coordinates cannot be 1. Using the first e-k free bits (on the event e<m), or any larger existing prefix containing the pairs, cylinder domination gives probability ≤φ (1-p²)^r_e=φ p^r_e. If e≤k+1 the bound φ is trivial; in the range e>R≥2k+2 all blocks exist as stated. Thus the probability of any such e>R is at most a constant times p^(floor(R/2)-k-1), uniformly in w. The infinite arrays satisfy the analogous bound for all e>R.

**Far positive offsets.** The bound a≤F+m implies e≤m+k. For e=m+t, 0≤t≤k, take N≥1 with m>2(k+N). If a is indecomposable, then no pair of residues i=k+1,...,k+N and j=m+t-i can both have coordinate 1; each sum gives a. The j are distinct and in the right block of at most k+N positions, because i>k≥t implies 1≤i-t≤k+N. They are free and disjoint from the left block by the displayed inequality. The pattern depends on t but not on m when indexed from the right. Consequently, whenever m>2(k+N), the probability of any such e is at most φ(k+1)p^N. In particular it tends to zero for fixed k and w→∞, since m≥k+1+w/2. For empty u this far range is actually impossible since F<2m.

**Negative offset below -R.** Nonempty u has F=2m+k and cannot contribute any negative offset. For empty u, a>F and e<-R imply all of Y^m_(-1),...,Y^m_(-R) are 1, whenever m>R. This is a right boundary of R free bits and has probability ≤φ p^R. The analogous bound holds in the infinite arrays.

For fixed u these estimates prove D(u) is finite almost surely: admissible d and positive primitive e have almost surely finite maxima by summability; the negative tail is finite as f is finite. They prove conditional total variation convergence from the finite arrays to D(u): first choose R large to make (2), the positive and negative bounds small, then let g tend to infinity so the far bound vanishes and the truncated cylinder laws converge. Combining this with the exponential tail of h and the finite-type mixture from §3 already establishes (1), a probability measure of total mass one.

## 6. Exponential accuracy and all moments

For clarity we give a quantitative choice rather than rely on an interchange of infinite sums. For sufficiently large g discard depth>3 and types h>g/128 in both finite and limiting laws. Their total masses are O(exp(-c_0 g)) by §3. Let R=floor(g/16); for retained types k≤h≤g/128, m≥k+1+(g-h)/2. Hence m>2(k+R)+1, and R≥2k+2. The bounds in §5 applied with N=R show that, uniformly in all retained types, the probability of any child outside the rectangle d≤R, |e|≤R is O(exp(-c_1 g)), even with the factor k+1. The same holds for the limiting arrays. The rectangle predicate needs at most 2R free bits on the left and 2R on the right, with total cost c≤8R≤g/2. Since w≥127g/128, these blocks are always disjoint, and w-c≥63g/128. Binet's uniform ratio estimate therefore bounds their joint total variation error by O(exp(-c_2 g)): summing the pointwise relative error against the product law incurs no factor exponential in the number of patterns. Likewise the finite type masses relative to φ^(-h)/Z have exponentially small uniform relative error by Binet and the estimate for N(g). Summation against the normalized type law and the discarded tails proves

    || Law(D_g) - (P_s)_(s≥0) ||_TV ≤ C exp(-c g)              (3)

for some absolute C,c>0.

For the finite prescription P^(R) in §1, discard h>R/8; its mass is O(exp(-c R)). Apply the infinite-array estimates in §5 to the remaining types: k≤R/8, so the d and positive e tails are O(exp(-c' R)), as is the negative tail. The probability of any difference between D(u) and the rectangle count is bounded by the sum of those probabilities. This proves exponential total variation convergence of P^(R), independently of the genus parameter. The rectangle count never exceeds R(2R+1), so the same comparison shows P(D>R(2R+1))≤C exp(-cR). Thus the limiting distribution has a stretched-exponential tail and all finite moments.

Every finite degree D_g is ≤m²≤(g+1)² by §2: there are at most m candidate b and at most m candidate a. For each fixed r≥1, truncate the rth power at (g+1)^(2r); (3) bounds the difference of the truncated moments by a polynomial times an exponential, while the stretched-exponential tail bounds the omitted limiting moment by O(exp(-c_r g)) after adjusting constants. So all fixed moments converge exponentially. In particular

    sum_(s≥0) s P_s = 1,

because each finite ordinarization tree has N(g)-1 edges, so its average number of children is 1-1/N(g). This last identity also checks normalization and distinguishes the ordinarization law from the previously known effective-generator law in the ordinary genus-increasing semigroup tree.

## 7. Evidence and limits

The stressed-word enumeration and sub-Fibonacci bound are prior work of Zhu (with related prior Zhai/Bacher work credited there); they are the only non-elementary input. The inverse child criterion follows directly from the source definition, and the escaping-offset estimates and the explicit mixture are the new candidate answer. The previously known limiting law for effective generators (O'Dorney, cited in Cyrusian–Kaplan Theorem 2.3) does not by itself give the joint admissibility of multiplicity insertions and deletions. The literature search found the source question, Zhu's earlier general framework, and later work on other ordinarization enumeration questions; it did not identify a published answer to this exact Q2.2. This is a preliminary scope finding, not independent novelty clearance. Two independent reviewers should check the precise source statement, the cylinder domination with variable multiplicity, the far-offset pairing, and the literature. No numerical approximations or unproved asymptotics are needed for the theorem. No new internally verified count is claimed.
