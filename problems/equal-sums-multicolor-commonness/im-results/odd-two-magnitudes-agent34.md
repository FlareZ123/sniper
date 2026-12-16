# Odd equations with two coefficient magnitudes or all odd coefficients

Agent 34, 2026-11-30. Candidate extension of the [odd-length spline criterion](odd-spline-agent34.md) toward Dong–Mani–Pham–Tidor Conjecture 5.1. Independent review and novelty assessment pending.

## Theorem

Every odd-length integer equation with nonzero coefficients of both signs is asymptotically 2-uncommon if the coefficient magnitudes take at most two distinct values, or if all magnitudes are odd (more generally have a common 2-adic valuation, canceled by scaling). The one-magnitude and three-term cases were covered earlier. We prove the extensions for odd k>=5 by exhibiting a genuine interior spline break.

## 1. Break-line identities

Let d=k-3, even; denote the number of +a and -a coefficients of magnitude a by p_a and q_a, and their sum by n_a. Let N be the sum of negative coefficient magnitudes, T the sum of all magnitudes, so 0<N<T. For two distinct magnitudes a,b define R_ab(z)=product_(i except one magnitude-a and one magnitude-b) (1-z^|a_i|). Write R_j for its coefficient at j, zero outside integer exponents or the support. This polynomial depends only on the removed magnitudes, not the signs.

The pair-density formula in the previous manuscript shows that breaks in direction a*x+b*y=h, 0<h<a+b, have coefficient (up to a common positive factor)

    J_+(h)=-p_a p_b R_(N-h)+q_a q_b R_(N-a-b+h).

The pair +a,+b leaves negative shift -N, and the truncated term has reversed orientation relative to a*x+b*y-h, hence the minus sign because d is even. The pair -a,-b leaves shift -(N-a-b) and contributes in the positive orientation. For the opposite-sign direction a*x-b*y=h-b, the analogous coefficient is

    J_-(h-b)=-p_a q_b R_(N-h)+q_a p_b R_(N-a-b+h).

These are coefficients of the symmetric kernel, with both ordered orientations equally weighted by 1/2. Since a!=b, the swapped direction has a distinct ratio. Reflection y->1-y maps the latter line to the former with the same orientation. Thus the difference of break coefficients for K(x,y) and K(x,1-y) is proportional to

    -(p_b-q_b)[p_a R_j+q_a R_j'],

where j=N-h and j'=2N-a-b-j, both in (N-a-b,N).

For a fixed rational direction (u,v) with positive coprime integers u!=v, multiple magnitude pairs (a,b)=s(u,v) may contribute to a geometric line u*x+v*y=H. Replace h by sH and sum the formulas with positive factors s^d/(2 d! product_(rest) |a_i|). No other directions contribute except at intersections, which can be avoided. In particular pairs whose second magnitude is balanced contribute zero to the difference.

## 2. Two magnitudes

When only a,b occur, R=(1-z^a)^A(1-z^b)^B with A=n_a-1>=0, B=n_b-1>=0, A+B=k-2>=3. Its degree D=T-a-b, and both support endpoints 0,D are nonzero. Let L be the LCM of 1-z^a and 1-z^b normalized to constant 1, of degree ell=a+b-gcd(a,b)<=a+b-1. The logarithmic derivative identity

    L(z) z R'(z)=E(z)R(z),
    E=-Aa z^a L/(1-z^a)-Bb z^b L/(1-z^b)

has deg E<=ell, E(0)=0. Coefficient comparison for j>=1 expresses j R_j as a linear combination of the preceding ell coefficients. Thus ell consecutive zeros after exponent 0 force all subsequent coefficients zero; consecutive nonzero coefficients in the support are separated by at most ell.

The open interval (N-a-b,N) contains a nonzero R_j. If it contains a support endpoint, done. Otherwise 0<N<T=D+a+b guarantees it lies between the endpoints, possibly touching them. If all its integer coefficients vanish, the consecutive nonzero coefficients straddling it are separated by at least a+b>ell, impossible.

There is exactly one pair of magnitudes of the selected ratio. If both sign directions have no genuine break, Section 1 implies for every j in that interval, with j'=2N-a-b-j,

    p_a p_b R_j=q_a q_b R_j',
    p_a q_b R_j=q_a p_b R_j'.

The identities also hold after exchanging j,j'. Choose j with R_j!=0. For nonnegative X,Y, the simultaneous equations X R_j=Y R_j', X R_j'=Y R_j imply X=Y (if one is zero the other is zero, otherwise square). Hence p_a p_b=q_a q_b and p_a q_b=q_a p_b. Adding gives p_a=q_a; substituting gives p_b=q_b, contradiction to odd k. The spline criterion proves uncommonness.

## 3. All odd magnitudes

Call w imbalanced if p_w!=q_w; at least one exists because k is odd. Let m,M be the minimum and maximum magnitude, and u_min,u_max the minimum and maximum imbalanced magnitude. With at least two magnitudes, the maximum ratio of larger to smaller among ordered unequal pairs whose second magnitude is imbalanced is

    rho=max(M/u_min,u_max/m)>1.

If rho=u_max/m choose ordered pair (a,b)=(m,u_max) of direction b/a=rho; among pairs in this direction it is the only one with imbalanced second magnitude, by extremality. Otherwise choose (a,b)=(M,u_min), of direction b/a=1/rho; the same uniqueness follows. Ties may use either.

R_ab has a nonzero coefficient in (N-a-b,N). For all odd magnitudes any attainable subset sum j has nonzero coefficient with sign (-1)^j, since all subsets yielding it have that cardinality parity. If the selected magnitudes admit copies of opposite signs, remove such a pair. The remaining negative subset has sum N-c, where c is the removed negative magnitude, giving an attainable interior j.

Otherwise both selected magnitudes are pure and of the same sign, hence both imbalanced. The maximal ratio involving either then forces them to be the global extrema m,M: for a<b, ratio M/a is at least b/a, and b/m is at least b/a; maximality gives equality in both. Hence every other magnitude is smaller than a+b. For a positive selected pair, remove one coefficient from the negative subset to get an attainable sum in (N-a-b,N); for a negative selected pair, add one positive coefficient to the remaining negative subset of sum N-a-b. Both signs exist.

By the difference identity of Section 1 for the selected direction, all other pairs in that direction cancel because their second magnitude is balanced. If K had no genuine interior break, the selected imbalanced pair would satisfy

    p_a R_j+q_a R_j'=0

for every j in the interval. But j,j' have the same parity because a+b is even, and nonzero coefficients have that same sign. Cancellation is impossible. Since some R_j!=0 and reflection exchanges the interval with itself, choose j or j' according as p_a or q_a is positive to contradict the equation. Thus K has a genuine break; the spline criterion proves uncommonness.

## Scope

Candidate subfamily resolutions of Dong–Mani–Pham–Tidor, arXiv:2410.13758v2, Conjecture 5.1. The general case with >=3 distinct magnitudes and mixed 2-adic valuations remains open. The obstruction is cancellation in subset-sum polynomials and reflected break combinations; the log-derivative gap lemma generalizes but its LCM degree can exceed the relevant width. Independent review and novelty assessment pending.
