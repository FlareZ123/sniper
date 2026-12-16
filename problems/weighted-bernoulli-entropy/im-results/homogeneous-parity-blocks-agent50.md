# Homogeneous double-fibre blocks: sharp-order parity-noise threshold

Agent 50, 2026-12-13. Author-level analytic partial result for issue #4855 (Neunhäuserer's weighted Bernoulli entropy conjecture, finite-quotient lane). Independent review and external priority not yet assessed. No original conjecture count change.

## Statements

Let G be any abelian group, h an element of order two, J=<h>, and A the sum of k independent common-p Bernoulli weighted labels in G. Let U independently sum r copies of h, r>=1. Define the conditional binary entropy deficit (natural logarithms)
    
    D_r(p) = log 2 + H(A mod J) - H(A+U).

Partition the k labels into b>=1 nonempty blocks. Assume (i) the vector of block quotient sums is determined by their total quotient sum (the addition map on the product of the actual block supports in G/J is injective), and (ii) in each block every quotient-sum fibre contains at most two bit configurations, and configurations in the same fibre have equal cardinalities. All labels, groups and block lengths may otherwise vary.

**Theorem 1.** If b=1, every r>=1 gives D_r''(p)>0 for 0<p<1 except p=1/2, where D_r''>=0. For arbitrary b the same holds whenever 2r(2r-1)>8b. In particular r=O(sqrt(b)) suffices, independently of total slow length, group order, or bias.

**Theorem 2.** There is an explicit family in finite cyclic groups, with b=M^2 separated blocks of four slow bits each, M an integer >=100, for which D_r''(p)<0 at a bias p in (0,1/2) for every integer 1<=r<=M/100. Thus even in this structured class a uniform threshold must be Omega(sqrt(b)); the sufficient order in Theorem 1 is sharp up to absolute constants. This is a counterexample to the curvature comparison with the quotient, NOT a counterexample to entropy concavity of A+U or the original conjecture.

This improves the exponential-in-k group-uniform sufficient threshold of [A4](order-two-uniform-deficit-agent4.md) in the stated class, and gives a genuine lower bound on possible group-uniform improvements in general. It does not replace A4 for arbitrary inhomogeneous or larger fibres.

## Exact factorization

Set s=1-2p; by complementing all bits it suffices to study 0<s<1. Write
     
    phi(v) = ((1+v)log(1+v)+(1-v)log(1-v))/2
           = sum_{ell>=2 even} v^ell/[ell(ell-1)].

Given its quotient sum, each block has either deterministic lift parity or uniform lift parity. Indeed, a singleton fibre is deterministic; a double fibre has two equiprobable configurations by equal cardinality, and their lifts either agree or differ by h. Quotient-vector recovery ensures that conditioning on the total quotient sum is exactly conditioning on every block quotient sum; conditional block laws factor by independence. Their parity sum is deterministic if all block parities are deterministic, and uniform otherwise. The r fast bits have parity bias s^r, and the conditional binary entropy deficit is phi(s^r) in the former case and zero in the latter. Consequently

    D_r(s) = phi(s^r) W(s),   W = product_{j=1}^b W_j,
    W_j(s) = 1 - sum_{m>=1} a_{jm}(1-s^2)^m,
    a_{jm}>=0,   sum_m a_{jm}<=1.                           (1)

Here W_j is the probability of deterministic lift parity in block j. To justify its polynomial form, a double fibre with different lifts has configurations P union R and Q union R, where P,Q are disjoint equal-cardinality sets of size m>=1, the common R is disjoint from P,Q, and quotient sums of P,Q agree while their lifts differ by h. Conversely any such unordered disjoint template {P,Q} gives an ambiguous pair for EVERY choice of R outside P union Q. The activation probability of the template is 2[p(1-p)]^m. Two distinct templates cannot be activated by the same configuration: either the other configurations are distinct (contradicting fibre size <=2), or the other configuration is the same, which fixes the symmetric difference and the template uniquely. Thus these activation events are disjoint. The coefficient a_{jm} is 2^(1-2m) times the number of templates of size m; their sum is at most one by evaluating at s=0. In particular every W_j is a convex combination of 1 and F_m(s)=1-(1-s^2)^m. It is positive for 0<s<1 and nondecreasing there.

## One block, one fast bit

For r=1 it suffices by linearity in (1) to show phi(s)F_m(s) is strictly convex. The constant component phi is strictly convex. Put t=s^2, y=1-t, x=t/y and z=(m-1)x. The positive series gives

    phi''(s)=1/y,   s phi'(s)>=s^2,
    s^2/2 <= phi(s) <= (log 2)s^2 < 3s^2/4.

The upper bound follows from s^ell<=s^2 and sum of coefficients phi(1)=log 2. The inequality log 2<3/4 follows, for example, by the strict trapezoidal upper bound on the integral of the strictly convex function 1/u on [1,2]. Direct differentiation yields

    (phi F_m)''/y^(m-1)
      = (1+x)^m-1 + 4m s phi'(s) + 2m(1-2(m-1)x) phi(s).

Divide by mx>0 and multiply by 1+x. Bounding the positive phi term below and negative term above gives the lower bound

    (1+x) P_m(x) + 5 - 3z,
    P_m(x) = ((1+x)^m-1)/(mx)
           = sum_{j=0}^{m-1} binom(m-1,j)x^j/(j+1).

For m=1 this is positive (or use F_1=s^2). For m=2 it equals 6-(3/2)z+z^2/2>0. For m>=3, the constant, linear, quadratic and cubic coefficients of (1+x)P_m are respectively 1, at least (m-1)/2, at least (m-1)^2/6 and at least (m-1)^3/24. For the last two compare (m-1)(m+1) and (m-1)(m-2)(m+1) with (m-1)^2 and (m-1)^3. All other coefficients are nonnegative. Hence the lower bound is at least

    6 - (5/2)z + z^2/6 + z^3/24 > 0.

The strict inequality follows from the following exact identity, for z>=0:

    40(144-60z+4z^2+z^3)
      = 40z(z-3)^2 + (20(z-3)-9)^2 + 999.

For m=2 use 4(12-3z+z^2)=(2z-3)^2+39. This proves strict positivity for r=1. The next argument covers b=1 and r>=2 as well.

## Many blocks

For m>=2,

    s^2 F_m'' = 2m t y^(m-1)-4m(m-1)t^2 y^(m-2) >= -8 F_m,

because F_m is the probability of at least one success in Bin(m,t) and dominates the probability binom(m,2)t^2 y^(m-2) of exactly two. This holds for m=1 directly. Positive combinations imply s^2 W_j''>=-8W_j; all first derivatives are nonnegative. The product rule then gives s^2 W''>=-8bW. For any positive integer L,

    (s^L W)'' >= s^(L-2) W [L(L-1)-8b].

If 2r(2r-1)>8b, all terms s^(r ell) W of the phi series are strictly convex for even ell>=2. The series converges pointwise, so its sum is convex; subtracting the first term before taking the limit proves strict positive second derivative (D_r is smooth on the open bias interval since each attainable atom has positive probability there). Reflection handles s<0 and continuity handles s=0. Since d^2/dp^2=4 d^2/ds^2, this proves Theorem 1.

## Explicit lower bound

For b=M^2 put L=5^(3b), take G=C_L times C_2 (cyclic since L is odd), h=(0,1). In each of b disjoint three-coordinate slots, use quotient labels e1,e2,e3,e1+e2-e3, encoded using powers of five in C_L, and assign parity one to the first label and zero to the other three. All differences of subset sums have digit coefficients between -2 and 2, hence absolute value <=(L-1)/2; vanishing modulo L is equivalent to integer zero and then to every digit being zero (balanced base five, or repeatedly reduce modulo 5). Thus the block quotient vector is recovered, and each block has exactly one double fibre {1,2} versus {3,4}, equal cardinality and opposite lifts. Every other fibre is singleton. Consequently all W_j=w with

    w(s)=1-(1-s^2)^2/8,    B(s)=w(s)^b,
    D_r(s)=psi(s) B(s),    psi(s)=phi(s^r).

Evaluate at s=sqrt(1-1/M), y=1/M, M>=100. Then w=1-1/(8M^2)>.99, w'=sy/2 and w''=(1-3s^2)/2=-1+3/(2M)<=-.985. Since b=M^2,

    0 <= B'/B = b w'/w <= .51 M,
    B''/B = b w''/w + b(b-1)(w'/w)^2
            <= (-.985+.51^2) M^2 < -.7 M^2.

For 1<=r<=M/100 and v=s^r, we have phi(v)>=v^2/2 and atanh(v)/v<=1/sqrt(1-v^2); the latter follows by comparing derivatives of atanh(v) and v/sqrt(1-v^2), both zero at v=0. Bernoulli's inequality yields (1-1/M)^(-r)>=1+r/M and hence 1/(1-v^2)<=1+M/r. The chain rule gives

    0 <= psi'/psi <= (2/s) sqrt(r^2+rM) <= .33 M,
    psi''/psi <= (2/s^2)[r sqrt(r^2+rM)+r^2+rM] < .05 M^2.

Indeed s>=2/3 and s^2>=1/2, r^2+rM<=101 M^2/10000 < (11M/100)^2; the second upper bound is at most 4(11+101) M^2/10000 < M^2/20. Therefore

    D_r''/D_r = psi''/psi + 2(psi'/psi)(B'/B) + B''/B
              < (.05+2*.33*.51-.7) M^2 < 0.

All quantities are evaluated at a legitimate bias p=(1-s)/2 in (0,1/2). This proves Theorem 2.

## Scope, next questions and checks

The comparison D_r''>=0 implies H(A+U)''<=H(A mod J)'' and transfers any known quotient concavity; the negative comparison example says only that this sufficient route can fail. The construction uses arbitrarily large cyclic groups; it is not a fixed-order counterexample. A general polynomial-in-k threshold, larger or inhomogeneous fibres, and the original real-weight problem remain unresolved.

[Lean scalar checks](../sims/ParityBlocks50.lean): nine declarations passed locally with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true; five closed arithmetic comparisons have no axioms, four algebraic identities use only standard propext, Classical.choice, Quot.sound. These checks cover selected scalar identities and margins, not formalization of the entropy or combinatorial proof.
