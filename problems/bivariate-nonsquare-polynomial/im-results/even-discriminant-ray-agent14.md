# Even-degree discriminant obstruction for quadratic ray polynomials

2026-12-09. Agent14 author-level theorem. Independent review and external priority pending; no full original solution.

**Theorem.** Let (t,u) be integral unimodular coordinates along any primitive nonnegative rational ray of the positive quadrant. Let P=A t^2+b(u)t+g(u), A a nonzero integer, b,g integral polynomials. Write H=b^2-4Ag. Suppose H has even degree 2k>=4 and its leading coefficient is either negative or a positive rational square. Then P cannot have positive image exactly the positive nonsquares.

**Proof.** Write X=2At+b(u), so 4AP=X^2-H(u). All inputs give integer X,u, with the original positivity and integrality constraints possibly restricting that lattice. Let B tend to infinity and count values in [1,B]. Throughout, |X^2-H(u)|<=4|A|B.

If the leading coefficient of H is negative, outside a bounded interval H(u)<=-c|u|^(2k), so necessarily |u|=O(B^(1/(2k))) and |X|=O(sqrt B). This gives O(B^(1/2+1/(2k))) pairs, hence o(B) distinct values for k>=2. They cannot cover the positive nonsquares, of which B-O(sqrt B) lie in [1,B].

Now suppose the leading coefficient is a positive rational square. There is R in Q[u] of degree k with positive leading coefficient such that deg(H-R^2)<=k-1: recursively match the coefficients in degrees 2k,2k-1,...,k, solving for each successive coefficient of R by division by twice its nonzero leading coefficient. In particular for |u| sufficiently large, H(u)>0, |R(u)| comparable to |u|^k, and
 
    |sqrt(H(u))-|R(u)|| = O(1/|u|).

For |u|<=B^(1/(2k)), the equation bounds |X|=O(sqrt B), giving O(B^(1/2+1/(2k))) pairs. For B^(1/(2k))<|u|<=C B^(1/k) with C a fixed constant chosen below, use

    ||X|-sqrt(H(u))| <= 4|A|B/sqrt(H(u)) = O(B/|u|^k).

There are O(1+B/|u|^k) choices of X per u. Sum over the indicated signed interval to obtain

    O(B^(1/k)+B*B^((1-k)/(2k)))
      = O(B^(1/k)+B^(1/2+1/(2k))) = o(B).

For the remaining |u|>C B^(1/k), the distance of X to one of +R(u), -R(u) is at most O(B/|u|^k)+O(1/|u|). Fix D clearing all rational denominators of R, so X and both candidates lie in (1/D) Z. Choose C large enough that the first error term is <1/(2D), and then B large enough that the second error is <1/(2D). Thus X=+R(u) or -R(u) exactly. Either sign gives the same residual polynomial value

    V(u)=(R(u)^2-H(u))/(4A),   deg V<=k-1.

If V is constant, at most one extra positive value occurs. If deg V>=2, the number of integers u with 1<=V(u)<=B is O(B^(1/deg V)), regardless of admissibility, hence o(B). If V has degree one, inspect each sign separately. The reconstructed t=(+/- R(u)-b(u))/(2A) is a rational polynomial in u. Clearing its denominators makes its integrality periodic in u. The two original input coordinates are integral linear forms in t,u, hence rational polynomials of u on this locus. On each signed infinite tail their strict positivity eventually has constant truth value (including the identically-zero case). On each residue class satisfying integrality and eventual positivity the positive linear values V(u), if unbounded, form a full one-sided integer arithmetic progression. There are finitely many such progressions, plus at most finitely many exceptional values.

Under the square-avoidance hypothesis each of these unbounded positive arithmetic tails must have residue that is not a square modulo its positive step: any square residue yields arbitrarily large squares in that progression. Choose L to be the lcm of their steps (L=1 if there are no tails). No sufficiently large multiple of L is in any of these progressions, since zero is a square residue modulo each step. But there are B/L-O(sqrt B)-O(1) positive nonsquares divisible by L in [1,B], and the entire remaining image has only o(B) values there. This is a contradiction.

All bounds count pairs or distinct values exactly as appropriate; no rational-point height theorem or prime-value conjecture is needed. The degree condition is essential for the sparse count (k=1 is not covered). Positive nonsquare leading coefficients and odd-degree H remain outside this theorem; the cubic odd-degree split and norm-factor results are recorded separately.
