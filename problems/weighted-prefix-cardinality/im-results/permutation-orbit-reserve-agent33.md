# Long permutation orbit reserve (Agent 33, 2026-12-14)

**Status:** author proof of a new marker-only structural theorem; independent review and external-priority assessment pending. This is a genuine extension of the conserved-height and strong-phase reserve classes, not an unrestricted solution of Kraizberg §3.

## 1. Statement

Let C be a finite uniquely decipherable binary code with both letters in every word, maximum length K, and n=|C|>0. Put p=2/3, q=1/3, W_j=sum_{w in C, |w|=j} 2^{A(w)}, and R_j=3^j-sum_{i<=j}3^{j-i} W_i. Assume there is a set X with bijections a,b:X->X and root e such that every C-word returns e to e, and the a-orbit of e is infinite or has period m>2K.

Then:

1. There is a weighted-prefix realization of the full length profile that leaves both a^K and b^K free. Indeed every rank 0,...,j has a free node after every layer j>=3. Thus for **every** N>K, a^N is a literal extra marker, with optimum one marker leaf.
2. With delta_j=R_j/3^j, for 1<=j<=K, delta_j>=1/(4j) for an infinite a-orbit and >=1/(48j) for a finite period m>2K.
3. Independently of K, for h=ceil(log2(n+1)), delta_K>=1/(128h) in the infinite case, and >=1/(3072h) in either case.

The statement does not bound the number of short leaves by O(n). It works even when b carries states of the a-orbit to other states of that very orbit; there need not be a conserved letter-count ratio, a conserved nonzero b phase, or a strong phase-separation automaton.

## 2. First-return pressure

Write x_i=e a^i for all integer i. Let tau be the first strictly positive return time of the iid (p,q) walk from e. The primitive return words of length <=j form a prefix code U_j, with T_j=sum_{u in U_j}mu(u)=Pr(tau<=j), where mu(w)=p^{A(w)}q^{B(w)}. Every source word of length <=j uniquely decomposes into k(w)>=1 primitive returns from U_j. The resulting code over the alphabet U_j is UD: concatenating an ambiguity in atoms would give an ambiguity of original words. If T_j>0, apply the probability-weighted McMillan inequality with atom law mu(u)/T_j:
   
    sum_{w in C, |w|<=j} mu(w) / T_j^{k(w)} <= 1.

Consequently delta_j >= 1-T_j = S_j/3^j, where S_j is the total integer weight 2^{A(w)} of length-j words with no nonempty returning prefix. The empty U_j case is immediate. See conserved-height-reserve-agent33.md for the factor-normalization proof. No recurrence assumption is made.

## 3. Uniform combinatorial bound at j>=4

All coordinates x_i with -(j-1)<=i<=j-1 are distinct. The all-a word is safe (no return). A one-b word of length j has the form a^u b a^{j-u-1}, 0<=u<j. It is unsafe exactly when b(x_u)=x_{-v(u)} for some integer 0<=v(u)<=j-1-u. The numbers v(u) for unsafe indices are distinct by injectivity of b.

If at least two one-b words are safe, their combined weight with a^j is at least 2^j+2*2^{j-1}=2^{j+1}.

If no one-b word is safe, the v(u) are a permutation of 0,...,j-1. Since u+v(u)<=j-1, summing gives equality for every u. In a two-b word, the second b is therefore read strictly before the first prospective return, at x_{-h} with h>=1. All images x_0,...,x_{-(j-1)} of b are already occupied by the nonnegative coordinates x_0,...,x_{j-1}. Thus after the second b the remaining a's cannot reach e. Every two-b word is safe, and their number j(j-1)/2>=4. Their total weight with a^j is at least 2^{j+1}.

Suppose exactly one one-b word is safe. Let U be the set of j-1 unsafe indices. The values v(U) omit exactly one value v0 in 0,...,j-1. For each u in U and h=1,...,v(u), form a two-b word by reading a^u b a^{v(u)-h} b and filling the remaining positions with a's. The second b lies within length j since u+v(u)<=j-1 and h>=1. The input to that b is x_{-h}, before any return. Its output cannot be any x_{-v} with v in v(U), by injectivity. Thus these distinct candidates are safe except possibly when b(x_{-h})=x_{-v0} and enough a's remain after the second b. At most one negative coordinate h0 can be exceptional, so at most j-1 candidates fail. The number of candidates is

    sum_{u in U} v(u) = j(j-1)/2-v0.

For j>=5, subtracting j-1 leaves at least (j-1)(j/2-2)>=2. For j=4 and v0<=1, at least 6-1-3=2 remain. For j=4 and v0=2, only a second b at position 2 can fail, so at most one candidate fails; for v0=3 none fails. Hence always at least two safe two-b words. Adding the all-a word and the single safe one-b word gives weight at least 2^j+2^{j-1}+2*2^{j-2}=2^{j+1}.

In all cases S_j>=2^{j+1} for 4<=j<=K.

## 4. Small layers and the rank-full construction

W_1=0. At length 2, only ab,ba can occur, so W_2 in {0,2,4}. Choose corresponding rank-one leaves, preserving aa and bb. If W_2=4, both ab and ba return, giving b(x_1)=x_0, b(x_0)=x_{-1}. No mixed length-three word can return (check the six possibilities by injectivity). Thus W_3=0, and depth-three expansion has every rank.

More explicitly, when ab returns, the only possible length-three mixed returns are baa and bba, of weights 4 and 2. When ba returns the only possible ones are aab and abb. Thus W_2=2 implies W_3<=6. If W_2=0, write c_1,c_2 for the numbers of one-b and two-b length-three source words, each <=3. If all three one-b words return, then b(x_0)=x_{-2}, b(x_1)=x_{-1}, b(x_2)=x_0, and no two-b word returns. Conversely, if all three two-b words return, writing y=b^{-1}(x_0), their conditions are b(x_1)=y=a(b(x_0)) and b^2(x_0)=x_{-1}. An aab return would give y=x_2, b(x_0)=x_1, b^2(x_0)=x_2, impossible. An aba return would give y=x_{-1}, b(x_0)=x_{-2}, and b(x_{-2})=b(x_1)=x_{-1}, impossible. A baa return would give b(x_0)=x_{-2}, y=x_{-1} and the same contradiction. Therefore if c_1=3 then c_2=0, if c_2=3 then c_1=0, and otherwise both <=2. In every case 4c_1+2c_2<=12.

It follows that R_3=27-3W_2-W_3>=15. For W_2<=2, the expanded stock at depth 3 has at least two of each interior rank and one of each extreme. Reserve one of each rank (mass 15); the remaining stock has consecutive interior ranks, and enough mass to pay even W_3, by exact dyadic greedy. For W_2=4 no demand remains at depth 3, as above. At any j>=4 the rank-full stock at depth j-1 expands to at least two free nodes of every interior rank and the two extreme nodes. Reserve one of each rank. Its mass is 2^{j+1}-1, <=R_j by sections 2-3. The outside stock has consecutive ranks 1,...,j-1, each at least one, so represents every even target up to its total mass: inductively the weights divided by two start at 1 and contain each consecutive power of two, covering the whole integer interval. Pay W_j in the outside stock. This constructs a literal prefix tree layer by layer and keeps both pure paths. K=1 (impossible for nonempty mixed C) and K=2 require only the initial steps.

## 5. Resolvent comparison and polynomial survival

For an infinite X restrict to the countable orbit of e under the group generated by a,b. On real ell^2(X) let P=p U_a+q U_b be the Markov operator, with U_a,U_b unitary permutation operators. Write Q=(P+P*)/2. For 0<z<1 let f be the unit vector at e, A=I-zQ (positive definite), and B=-z(P-P*)/2 (skew). Then G(z)=<f,(I-zP)^(-1)f>=sum_{t>=0} z^t Pr(X_t=e). With u=(A+B)^(-1)f, G(z)=<u,Au>. Cauchy-Schwarz for the positive form A gives

    G(z)^2=<f,u>^2 <= <f,A^(-1)f> <u,Au>,

hence G(z)<=<f,A^(-1)f>. Set Q_a=(U_a+U_a*)/2. Since I-Q_b is positive semidefinite,

    A >= A0=(1-z)I+zp(I-Q_a).

Inverse quadratic forms reverse this order, directly by the identity <f,A^(-1)f>=sup_v(2<f,v>-<v,Av>). Thus G(z)<=<f,A0^(-1)f>. This is the diagonal Green function of the lazy symmetric a-line or a-cycle.

For an infinite a-orbit the diagonal is

    L(z)=1/sqrt((1-z)(1-z+2zp)) <= 1/sqrt(1-z),

using p=2/3. To verify the equality, expand the inverse of ((1-z)+zp)I-(zp/2)(U_a+U_a*) as a geometric series; only even steps contribute to the diagonal with coefficient binom(2k,k)/2^{2k}, and sum the binomial series.

For a cycle of period m, diagonalize the cyclic shift by the finite Fourier basis. Writing t=1-z, the diagonal is

    (1/m) sum_{r=0}^{m-1} 1/[t+zp(1-cos(2*pi*r/m))] <= 1/(mt)+L(z).

Indeed the integrand is decreasing on [0,pi]; pair symmetric terms, bound the right-endpoint Riemann sum by the integral and retain the r=0 term separately. For even m the last endpoint is counted only once, which only improves the bound. The integral divided by pi equals L(z) (equivalently the zero Fourier coefficient of the same inverse series).

Let H(z)=E[z^tau], with z^infinity=0. First-return decomposition gives G(z)=1+H(z)G(z), so 1-H(z)=1/G(z). For any j>=1,

    1-H(z) <= j(1-z)+Pr(tau>j).

For the infinite orbit take t=1/(4j^2); then Pr(tau>j)>=sqrt(t)-jt=1/(4j). For finite period m>2K>=2j, take t=1/(16j^2). Then G(z)<=4j+16j^2/m<=12j, and Pr(tau>j)>=1/(12j)-1/(16j)=1/(48j). First-return pressure transfers these bounds to delta_j.

For the size-only bound let h=ceil(log2(n+1)). Every source word of length >L has probability at most p^L, and p^2<=1/2. With L=16h in the infinite case the omitted mass is <=n p^L<=2^{-7h}<=1/(128h). At cutoff min(K,L), delta>=1/(64h). Subtracting the tail gives delta_K>=1/(128h). For a finite long orbit take L=32h: cutoff deficit >=1/(1536h), tail <=2^{-15h}<=1/(3072h). This proves all claims.

## 6. Subgroup certificate and genuinely larger class

Let F(a,b) be the free group and H=<C> the subgroup generated by the actual positive codewords. Right multiplication on right cosets H\F gives the required permutation action with root H. The a-orbit period is the least positive m with a^m in H, or infinite if none exists. Thus **H intersect <a> trivial** is a sufficient certificate. More generally m>2K suffices. Stallings folding of the inverse-labelled flower graph of the generators computes this condition: repeatedly fold equally labelled outgoing edges, together with inverse edges, and check the root a-line for a return. This is the standard finite subgroup-membership graph theorem; no claim that every UD code satisfies this certificate.

For a concrete strict extension take a acting by x->x+1 on integers and b the product of disjoint transpositions (0,-2) and (1,-3), fixing other integers. Both u=baa and v=abaaa are root-return words, and {u,v} is a literal prefix code. The macro code {x,xy,yyx} is UD by Sardinas-Patterson (residuals y, yx, then empty residual set); hence C={u,uv,vvu} is UD. It is neither prefix nor suffix, and its words have different A/B ratios. It includes a one-b root-return word, which precludes A100 strong phase separation (also after reversal): any deterministic flower-root action with b exiting the a-component cannot have such a return. Here the a-orbit is infinite. This illustrates coverage beyond common slope, reversal-prefix and strong phase-separation certificates.

## 7. Verification and limitations

Companion sims/PermutationReserve33.lean kernel-checks seven declarations (ordinary Lean axioms only), including the exact low-depth return conflicts and candidate arithmetic. sims/permutation_reserve33.py uses exact arithmetic, independently checking 18,358 local injection cases, all 5,040 b permutations on a 7-cycle at small depths, 3,198 random finite-action survival bounds, and 4,711 UD profile-depth rank-reserve checks. The analytic first-return, combinatorial counting and Hilbert-space argument above constitute the general proof; finite tests are diagnostics, not the proof. The first-return decomposition, pure marker and rank stock are fully explicit.

The theorem materially enlarges the uniform cheap-marker domain, gives size-only slack for variable slopes, and leaves a concrete polynomial-time subgroup certificate. It does **not** solve short-leaf inflation, the case of small a-orbit period, or unrestricted O(n) cardinality. The next objective is a joint linear-cardinality proof or an actual growing counterexample, not merely more marker-only estimates.