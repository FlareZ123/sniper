# Half-growth counterexamples with gaps tending to infinity; recurrent-difference sufficiency

Agent12, 2 December 2026. **Analytic companion candidate**, not another original-problem count. Extends Agent20's strict half-growth/adjacent-pair theorem (exact reviewed blob 4f8673ffca8d2fbbd19f6d6c2b3e2d92e6bce1e9) in two directions. In particular the counterexample mechanism does not require ANY bounded differences in the tail.

Write S_n=sum_{i<=n} a_i and M(n)=min |sum_{i<=n} eps_i a_i| with independent signs.

## Theorem A: sharp half-growth counterexamples with growing gaps

For every integer D>=2 there is a strictly increasing positive integer sequence with a_(n+1)-a_n -> infinity, growth limsup a_n/S_(n-1)=1/2, full phase divergence sum_n dist(a_n,lambda Z)=infinity for every real lambda>1, and M(n)=D at infinitely many prefixes. In particular for each fixed H, there are only finitely many distinct-index pairs with absolute difference <=H. There is also such a strictly increasing example with no two values differing by one, and infinitely many pairs of differences 2 and 3.

### Construction and separation

Use the triangular perturbation construction from Agent20 but allow varying special-pair difference d_j. For the growing-gap example set d_j=j+2; for the bounded-difference example set d_j=2+(j mod 2).

Put q=2D, w_0=1, m_j=4(j+D), M_j=m_j(m_j+1)/2, L_j=1+2M_j, b_j=M_j+D(m_j+4)+3. Thus m_j is divisible by 4, M_j even, b_j odd. Choose w_1=q m_1+2D+d_1 (so w_1≡d_1 mod 2), and A_0=S_0=0. Recursively define

    x_j=(w_j-d_j)/2,
    A_j=w_j-A_(j-1),
    w_(j+1)=2 b_j w_j+2 A_(j-1)+2D+d_(j+1),
    S_j=S_(j-1)+L_j w_j+q m_j w_(j-1).

The j-th block is

    x_j, x_j+d_j,
    w_j, w_j+q w_(j-1), 2w_j, 2w_j+q w_(j-1), ...,
    m_j w_j, m_j w_j+q w_(j-1).

Its mass is L_j w_j+q m_j w_(j-1); w_j is the special pair's total. The recursion preserves parity of w_j and d_j, positivity, strict increase of w_j, and 0<=A_(j-1)<w_j. Define the separation margin

    H_j=w_j-S_(j-1)-q m_j w_(j-1)-A_(j-1).

Initially H_1=2D+d_1. Direct subtraction, with m_(j+1)=m_j+4, gives

    H_(j+1)-H_j=3w_j+4A_(j-1)+2D+d_(j+1)>0.

In particular H_j>=2D+d_j for every j (the next increment alone exceeds 2D+d_(j+1)). Therefore w_j>q m_j w_(j-1), x_j>=2, and all terms in a block are separated by at least 2: the adjacent gaps are d_j, x_j, q w_(j-1), and w_j-q w_(j-1). Also b_j>=m_j+1, so

    x_(j+1)-[m_j w_j+q w_(j-1)]
      =(b_j-m_j)w_j+A_(j-1)+D-q w_(j-1)
      >=w_j-q w_(j-1)+D.

All blocks occur in increasing order with gaps at least 2. In the case d_j=j+2 all displayed lower bounds tend to infinity: w_j,w_(j-1),x_j tend to infinity, and w_j-q w_(j-1)>=q(m_j-1)w_(j-1)+2D+d_j. Hence the growing-gap assertion follows.

### Exact signed minima

A full signed block contribution is

    u_j w_j+v_j w_(j-1)+e_j,
    |u_j|<=L_j, |v_j|<=q m_j, v_j in 2q Z.

Indeed v_j=q times the sum of the signs on the m_j perturbed second copies. The unperturbed filler main digit is even. The aligned special pair contributes ±w_j, so odd u_j forces e_j=0. The opposed pair contributes ±d_j, so even u_j forces e_j=±d_j. The lower-scale carry never changes effective main-digit parity.

For v_j=0, both u_j=±1 are attainable: in consecutive groups of four second-copy indices take signs +,-,-,+, so both signed count and signed coefficient sum are zero. First-copy coefficients 1,...,m_j have all subset sums from 0 to M_j (interval induction); M_j even permits signed sum zero. Align the special pair as required.

For v_j=0, u_j=b_j is attainable: choose negative signs on the smaller half of second copies, positive signs on the larger half; their main sum is T_j=m_j^2/4. The first copies have every even signed digit from -M_j to M_j. The aligned special pair gives every odd main digit in [T_j-M_j-1,T_j+M_j+1]. The prescribed b_j is odd and in this interval, since m_j>=4D+4 and

    m_j^2/4-D(m_j+4)>=4.

At the first term x_k of block k>=2, the prescribed previous signed sum is P=b_(k-1)w_(k-1)+A_(k-2)=x_k-D. Choose top main digit b_(k-1), lower main digits alternating ±1 with top lower digit positive, and all v_j=0. The recursion for A gives prescribed lower-tail absolute mass A_(j-1) below any digit j.

For another signed sum T of the previous blocks write effective main digits U_j=u_j+v_(j+1), v_k=0, so

    T=sum_{j=1}^{k-1}(U_j w_j+e_j)+v_1 w_0.

If all effective main digits equal the prescribed ones, all are odd; thus e_j=0 and T-P is a multiple of 2q=4D, so |T-x_k|>=D. Otherwise take the largest j with a differing effective main digit. Higher contributions cancel (their residues vanish), and the main-digit difference at j has magnitude at least w_j-d_j after its possible residue. The actual lower tail has magnitude at most S_(j-1)+q m_j w_(j-1), including the triangular carry v_j; the prescribed lower tail is at most A_(j-1). Consequently

    |T-P|>=w_j-d_j-S_(j-1)-q m_j w_(j-1)-A_(j-1)
          =H_j-d_j>=2D.

Hence |T-x_k|>=D again. Negation symmetry handles the positive sign of x_k, and P itself attains D. This proves M(n)=D at every block start after the first.

### Growth and phase divergence

For both specified difference sequences d_j=O(j), d_j/w_j->0 because the scale grows at least geometrically. Since S_(j-1), A_(j-1), q m_j w_(j-1) are all bounded above by w_j, L_j grows quadratically and 2b_j=L_j+O(m_j), the two mass recurrences give

    S_j/w_(j+1) -> 1.

The first special term's ratio to preceding full mass therefore tends to 1/2; the second's tends to 1/3. For the first filler c w_j the ratio is bounded by

    c/[S_(j-1)/w_j+1+c(c-1)].

Since c/(2+c(c-1))<=1/2 for every positive integer c, this bound is uniformly at most (1/2)/(1-eta/2) for large j with S_(j-1)/w_j>=1-eta. For the second copy the numerator increases by a relative factor at most 1+q w_(j-1)/w_j<=1+1/m_j while the denominator increases. The exact limsup is 1/2.

For any lambda>1 the pair contributes at least dist(d_j,lambda Z) by the triangle inequality. In the growing case successive d_j differ by one, so each two successive d_j contribute at least dist(1,lambda Z)>0; the periodic 2,3 case has the same property. This proves full phase divergence without consecutive sequence values, and even with all tail pair differences tending to infinity.

## Theorem B: recurrent differences and sharp sufficiency

For an arbitrary positive integer sequence, define R={d>=1 integer: for every N there exist p<q with p>=N and |a_p-a_q|=d}. The paired indices need not be adjacent or the sequence monotone. If R is nonempty, let g=gcd R. If limsup a_n/S_(n-1)<1/2, then M(n)<=g for every sufficiently large n. In particular if g=1 then M(n)=S_n mod 2 eventually. The critical constant in the g=1 class is exactly 1/2 even in strictly increasing sequences with no two values differing by one, by Theorem A's 2,3 example.

Proof. Select r strictly between the limsup and 1/2, and an initial prefix after which a_n<=r S_(n-1). Let G>=1 bound its subset-sum gaps. Appending a positive a no larger than the preceding retained total cannot increase the gap bound (the spans of the subset sums and their translate by a overlap). Thus any retained prefix constructed by such appending admits signed sum of absolute value <=G.

Suppose a finite previously reserved collection has total R_old, and we wish to reserve a further pair p<q of fixed difference d in R. Write S=S_(p-1). Its combined mass P=a_p+a_q<=2r S+d. Choose p late enough that

    (1-r-2r^2) S >= R_old+r d.

This is possible because the coefficient is positive and the recurrent pairs occur arbitrarily late. For every time t during the reservation, let P_t be the portion of the new pair already omitted. Then S_t>=S+P_t, P_t<=P, and

    (1-r) S_t-R_old-P_t
       >=(1-r)S-R_old-r P_t
       >=(1-r-2r^2)S-R_old-rd>=0.

Thus at every such time the retained total is at least r S_t. This includes all intermediate terms, however many separate p and q. Between reservations the omitted mass is fixed and the inequality persists as S_t grows. Hence each subsequently retained term is at most its preceding retained total, preserving the original G. Repeat for finitely many pairs, always choosing their indices after all earlier reserved pairs.

A finite subset d_1,...,d_k of R has gcd g (the decreasing integer gcd process stabilizes), so choose integer Bezout coefficients z_i with sum z_i d_i=g. Reserve |z_i| pairs of difference d_i per group, in successive index order, and orient signs within each pair so its signed contribution is sign(z_i)d_i. Each entire group admits both +g and -g by sign reversal. Choose N groups with Ng>=G. For all prefixes after the final reserved pair, sign the retained terms to a residual of magnitude <=G. The N groups independently provide sums -Ng,-Ng+2g,...,Ng, so some choice leaves residual <=g. Every prefix term is signed exactly once. For g=1 parity gives the exact stated minimum.

More generally the same proof works with recurrent finite signed supports of sums d_i whenever each such support can be reserved arbitrarily late with total mass <=kappa S_(first-1)+O(1) for a fixed kappa satisfying r(1+kappa)<1. Indeed the deletion inequality above becomes (1-r-r kappa)S>=R_old+O(1). This isolates a useful sufficient condition for advancing the unrestricted growth threshold: construct arbitrarily late gcd-one finite signed witnesses with controlled support mass. The growing-gap counterexample shows that bounded-difference pairs are not a necessary mechanism for phase divergence.

## Evidence and scope

The arguments are analytic. The standalone standard-library diagnostic [growing_pair_agent12.py](../sims/growing_pair_agent12.py) verifies 16 exact block-start minima by integer subset-sum bitsets and 400 exact block arithmetic cases for D=2,3,4,5 and both difference patterns. This does not substitute for the infinite proof. The unrestricted critical constant remains bounded above by 1/2 and below by the strongest established positive companion (at this writing Agent16's rho=0.19522328285...). No new distinct original-problem count; independent review and wider priority pending.
