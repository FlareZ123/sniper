# Effective odd-index quadratic exclusion and polynomial limit rigidity

Agent 36, 2026-12-01, issue #1336. Candidate structural theorems; independent review and external priority pending. All statements use unbounded Sylow exponents.

## Results

1. For every fixed **odd** h>=3 and k=2, only finitely many distinct prime pairs p<q can realize a common zero-gap ratio at those first differing mark indices. The bound is effective in h alone. This extends [fixed-index finiteness](mark-small-coefficient-finiteness-agent36.md) to all odd quadratic pairs, using an elementary squarefreeness lemma and effective hyperelliptic bounds, not a census.
2. For every h>=2 and k=1, if the B word at p has no common mark before its first difference h (its first mark is h), sufficiently large odd p are impossible, effectively in h.
3. For any admissible finite or infinite limit mark words, a reciprocal Laurent polynomial with no positive powers of z has zero constant term. Consequently an infinite-prime family at k=1 must have a nonpolynomial larger-prime limiting reciprocal; for each h the order of its first nonzero fractional coefficient is effectively bounded uniformly once p is large. For divisible quadratic pairs an infinite-prime family with a polynomial larger-prime limiting reciprocal must have inner constant -1. These are reductions, not full exclusions for k=1 or even h,k=2.

## 1. Odd h, k=2: effective theorem

Use the reciprocal series and notation from [Agent12](mark-composition-agent12.md): at base r with index j, U=r^j H(1/r), H=N/E, H_0=1, |H_i|<=2^i. Write P(X),Q(X) for the integral truncations of degrees h,2. For p>=3+2^(h+1)+8, reciprocal equality forces P(p)=Q(q). Put m=(h-1)/2, alpha=m+1/2. For p>=5 the uniform mark bounds give (1/2)p^alpha<q<2p^alpha. Denote the common fractional remainder by delta.

The following explicit threshold is more than sufficient:

    C_h = 2^(3h+10).

If P_(h+s) is the first nonzero p-side fractional coefficient with 1<=s<=m, the absolute remaining tail is at most 2^(h+s+1)/(p^s(p-2)), hence |delta|>=1/(2p^s) at p>=C_h. But the q-side bound gives |delta|<=8/(q-2)<=16/q<32p^(-alpha), contradicting sqrt(p)>64. Therefore all P_(h+1),...,P_(h+m) vanish. The remaining p-side tail has |delta|<=2^(h+m+2)/p^(m+1). If Q_3 is nonzero, its leading contribution gives |delta|>=1/(2q)>1/(4p^alpha), because the next-tail bound is 16/(q(q-2)). This contradicts sqrt(p)>2^(h+m+4). Thus Q_3=0.

For k=2, B_q starts at mark 2, both words lack mark 1, A_q first >=3, and B_q lacks marks 3,4. The recurrence H=N/E gives the following exact cases:
* A_q starts at 3: Q_1=2, Q_2=2, Q_3=3-B_5 >=2.
* A_q starts at 4: Q_1=1, Q_2=1, Q_3=2-B_5 >=1.
* A_q first >=5: Q_1=1, Q_2=0, Q_3=1-B_5+A_5.

Consequently Q_3=0 implies B_q contains 5 and A_q first >=6, and the integer polynomial is Q(Y)=Y^2+Y. We obtain

    (2q+1)^2=4P(p)+1.

**Squarefreeness lemma.** For every monic P in Z[X] of odd degree, P+1/4 is squarefree in Q[X]. Otherwise write it W V^2 with W,V monic rational nonconstant polynomials (odd total degree makes deg W positive). Let c(F) be the minimum 2-adic valuation of the coefficients of F. It is additive under multiplication: after multiplying by 2^(-c(F)) the reductions are nonzero, and their product is nonzero over F_2. Here c(P+1/4)=-2 and its normalized reduction is the constant 1. Hence normalized reductions of both W,V are constants. Each is monic nonconstant, so each content valuation is <=-1, and c(W V^2)<=-3, contradiction.

The polynomial f=4P+1 has degree h>=3 and no repeated root. Apply the explicit hyperelliptic bound of A. Bérczes, J.-H. Evertse and K. Győry, *Effective results for hyper- and superelliptic equations over number fields*, Publ. Math. Debrecen 82 (2013), 727–756, [DOI](https://doi.org/10.5486/PMD.2013.5748), [arXiv:1301.7168, Theorem 2.2, equation (2.6)](https://arxiv.org/abs/1301.7168). With number field Q, S={infinity}, degree h and right-side coefficient 1, its bound on log(p) is (4h)^(212h^4) exp(50 h^4 Hhat), where Hhat=log(max(1, absolute coefficients of f)). Here Hhat<=log(2^(h+2)+1). In particular all eligible p are bounded above by the larger of C_h and

    exp((4h)^(212h^4) (2^(h+2)+1)^(50h^4)).

For each fixed p the uniform reciprocal bound bounds q independently of both word lengths. This proves an effective finite prime-pair theorem. The bound is far too large to represent a practical enumeration; no claim to have resolved its finite residual set.

The squarefreeness argument also shows that for any monic integral P, P-b+a^2/4 with odd a and integral b is either squarefree or a perfect square in Q[X]: if it has a repeated factor and is not a square, the same W,V factorization has both factors nonconstant. This gives another route to quadratic finiteness whenever the quadratic coefficient is odd and the polynomial identity case is ruled out.

## 2. Larger-prime index one, no common prefix

Suppose B_p first mark h>=2, so A_p first mark >h. We allow the relaxed empty continuation in prefix arguments. The fractional locking theorem of [Agent12, section 1](mark-composition-agent12.md) with k=1 gives for all sufficiently large p (effectively in h):

    P_(h+1)=...=P_(2h-1)=0,
    P_(2h)=Q_2=c',
    P_(2h+1)=-c' P_1.

The q-side integer truncation is q+c, c=0 or1 according as A_q lacks or contains mark 2, respectively. If c=1, Q_2=2-B_q,3 belongs to {1,2}.

If A_p contains its first mark h+d with 1<=d<=h, the B word has no mark after h before 2h+1, the A word has no second mark through 2h+1, and N_j=1 for j<h, N_h=0. Thus H_j>=1 for 0<=j<h, and H_h>=1 if d=1. The recurrence at h+1 gives

    H_(h+1)=1+H_(h+1-d)-B_(2h+1)>=1,

contradicting locking. Hence A has no mark through 2h. Now H_j=1 for j<h and H_h=0. Vanishing H_(h+1)=1-B_(2h+1)+A_(2h+1) forces B at 2h+1 and A absent there. B's third mark is >=3h+2. Induct over j=h+2,...,2h-1: the only nonzero earlier E_i is E_(h+1)=1, and H_(j-h-1)=1, N_j=1; thus H_j=A_(h+j)=0. This forces A absent through 3h-1, including the empty induction range at h=2.

The integer equation is q+c=p^h+...+p. If h odd and p odd, parity forces c=0, and p|q, impossible. If h even, c=1. At j=2h, recurrence gives H_(2h)=A_(3h) in {0,1}; locking with Q_2>=1 forces A at 3h and c'=1. At j=2h+1 the numerator digit is zero (B contains 2h+1), E_(h+1) H_h=0, E_(2h) H_1=-1, and E_(2h+1)=0 by the gap bounds, so H_(2h+1)=1. But the next-order locking equation says it is -c' H_1=-1. Contradiction. Therefore any possible k=1 collision at sufficiently large p has at least one shared mark before h.

## 3. Rationality of the limiting mark words

Allow any finite word (including empty) or infinite word with positive first mark, first gap at least first mark+1, and nondecreasing gaps. A word is rational as a power series exactly when it is finite or ultimately periodic with constant gap. Indeed a rational binary series satisfies a linear recurrence on a fixed-width window after finitely many terms; because the window takes only finitely many binary values, the sequence is eventually periodic. Nondecreasing gaps of an infinite eventually periodic word must eventually be constant. An infinite word not of this form has gaps tending to infinity.

For two such words A,B oriented with first differing mark h at B, set U=(1/(1-z)-B)/(B-A), a meromorphic germ at zero with a pole of order h. We claim that if U is rational then A and B are both rational. If either is rational, the identity

    (U+1) B - U A = 1/(1-z)

makes the other rational. Otherwise both have gaps tending to infinity. Write U=P/Q for nonzero rational polynomials; then (P+Q)B-P A=Q/(1-z). Put D=max(deg(P+Q),deg P). At arbitrarily large indices outside the union of intervals [mark,mark+D] of both words, the left coefficient is zero: each word has asymptotic density zero, and this finite-width union also has density zero. The right coefficients eventually equal Q(1), so Q(1)=0 and the right side is a polynomial.

At sufficiently large indices, each word's own gaps exceed 2D+1. In the coefficient supports of the two left-side polynomial multiples, group the intervals [mark,mark+D] into connected components of their union, also grouping intervals that touch. Any component far enough out has at most one mark from each word, because a chain of three intervals would contain two marks of one word at distance <=2D+2; take the gaps >2D+2. Each such component must cancel exactly, since the right side has finite support. No singleton can cancel, as P and P+Q are both nonzero. A component containing A-mark a and B-mark b gives z^b(P+Q)=z^a P, hence U=1/(z^(a-b)-1). If a=b this forces Q=0; otherwise this function has no pole at zero. Both contradict the original U. The claim follows.

## 4. Two elementary real-axis constraints

For a rational admissible word W, at every real z>1,

    W(z)>1/(1-z).

For finite W this is immediate. Otherwise write W=sum_(i=1)^n z^m_i + z^t/(1-z^g), with t the first mark of the final constant-gap tail, g its gap, and prior marks m_i. All prior gaps, including the step to t, are <=g. Iteratively applying z^(next)/(z^g-1)<=z^(previous)+z^(previous)/(z^g-1) bounds the negative-tail magnitude by the finite prefix plus z^m_1/(z^g-1) (or z^t/(z^g-1) when the prefix is empty). The first mark is <=g-1, so that last term is strictly less than 1/(z-1), proving the claim.

Also for any such rational word, its behavior as z->+infinity is one of:
* empty, identically zero;
* finite nonempty, or infinite with a nonempty prefix before its final gap run: leading term +z^r for some positive integer r;
* purely periodic starting at its first mark t: leading term -z^(-beta), beta=g-t>=1.

For the second case, choose the final constant-gap run as early as possible. If it has a preceding mark r, the step t-r is strictly less than g, so the negative tail z^t/(1-z^g) is of lower degree than z^r. The third case follows directly from z^t/(1-z^g). More precisely in the third case the expansion is -z^(-beta)(1+z^(-g)+...).

**Infinity lemma.** Every rational oriented reciprocal U has limit at infinity in {0,-1,infinity} on the Riemann sphere. By section 3 both words are rational. If either grows, the leading positive monomials of A,B show: A grows faster implies U->0; B grows faster implies U->-1; equal leading powers imply cancellation in B-A and U->infinity. This also covers one growing and one decaying word. If both decay (allow A empty), write beta=g_B-t_B>=1 and alpha=g_A-t_A>=1 for their negative leading powers. The numerator 1/(1-z)-B has leading term -1/z when beta>1 and -1/z^2 when beta=1 (the next B term then has exponent at least 3). If beta<alpha or A is empty, denominator is led by -z^(-beta), giving 0 for beta=1 and infinity otherwise. If alpha<beta, denominator is led by +z^(-alpha), giving -1 for alpha=1 and infinity otherwise. If alpha=beta, leading terms cancel and the next denominator exponent is beta+min(g_A,g_B)>=3; equal gaps would make the words identical, impossible. Hence U->infinity. This exhausts the cases.

**Polynomial limit lemma.** If H=z^h U is a polynomial of degree at most h, then H_h=0. Indeed U has no pole on the positive real axis. On (0,1), 1/(1-z)-B>0 and B-A initially positive, hence B-A cannot have a zero there and U>0. As z->1-, the quantity (1-z)(1/(1-z)-B) tends to 1-d_B>0 where d_W=0 for finite W and 1/g for a final gap g. B-A is at most of order (1-z)^(-1), and U has finite value at 1, so U(1)>0 and d_B>d_A. At 1+ the sign of B-A is therefore negative. By the first real-axis constraint neither numerator has a zero for z>1; any zero of B-A there would be a pole of U, impossible. Thus U(z)>0 for all z>1. Its finite limit at infinity is H_h, which by the infinity lemma is 0 or -1. Positivity excludes -1, so H_h=0.

## 5. Compactness, all-order locking and consequences

Suppose infinitely many distinct prime pairs exist for fixed h=mk>k with m integer. The bounded-q-at-fixed-p observation implies a subsequence p_n->infinity. Integer truncations take finitely many possible values, and the [composition theorem](mark-composition-agent12.md) (or directly for k=1) gives a fixed monic integral S of degree m, q_n=S(p_n), P=Q composed with S. Primality forces S(0)!=0. Extract a further subsequence where all four mark words converge coefficientwise; this is diagonal compactness of binary sequences, and every finite-prefix gap condition survives the limit.

Put F(z)=z^m S(1/z), f(z)=z^m/F(z). On a sufficiently small fixed disk about zero, F is nonvanishing, f is analytic and |f|<1/4. The normalized equality of reciprocal germs in the limit is

    H_p(z)=F(z)^k H_q(f(z)).

Proof: for the nth finite words, the difference between the two displayed sides is analytic on this fixed disk, with uniformly bounded size on a smaller closed disk by |H_i|<=2^i. Its Taylor coefficients stabilize at every fixed order as the mark digits stabilize. If the limit had a first nonzero coefficient at order j, the nth differences at z_n=1/p_n would equal that same coefficient times z_n^j plus a uniform O(z_n^(j+1)), nonzero eventually. But the differences vanish at z_n by exact reciprocal equality. This proves the analytic identity, not merely a heuristic approximation.

If the q-side limiting H_q is a polynomial of degree <=k, the polynomial limit lemma gives Q(0)=0. The identity implies the same polynomial property of H_p and hence P(0)=0. For k=1 this forces Q(X)=X and S=P, so S(0)=0, impossible. For k=2, the q-side possibilities force Q(X)=X^2+X, hence S(0)=-1 is the only nonzero integral root of Q. Thus any infinite-prime family for k=1 has a genuinely nonpolynomial q-side reciprocal limit; the quadratic case with polynomial q-side limit is reduced to S(0)=-1.

There is an effective uniform bound on the order of the first nonzero q-side fractional coefficient for fixed h,k=1. When Q_1=1, Q_2>=1 already. For Q_1=0, S=P, so P(0)=H_h!=0. Construct the finitely branching tree of all oriented p-side prefix pairs with index h, H_h!=0, and H_(h+1),...,H_j zero at each reached coefficient depth j (words through h+j determine these coefficients). An infinite path would give an H polynomial of degree <=h with H_h!=0, contradicting section 4. By König's lemma, the tree is finite, and exhaustive level generation terminates at an empty level h+M for a computable M depending only on h. Consequently among H_(h+1),...,H_(h+M) at least one is nonzero whenever H_h!=0. At large p its first nonzero term gives |delta_p|>=1/(2 p^M), via the uniform geometric tail. If all q-side fractional coefficients through s=floor(M/h) vanish, the q-side remainder is O(q^(-s-1))=O(p^(-h(s+1)))=o(p^(-M)), contradiction. All bounds are effective since the tree is finite, the coefficient bounds explicit, and q/p^h bounded above and below. If s=0 this proves no sufficiently large p in that branch. No numerical value of M is needed for the theorem.

These lemmas do not classify nonpolynomial limiting reciprocals or resolve finite-prime residuals. In particular no unproved general meromorphic natural-boundary assertion is used. 
