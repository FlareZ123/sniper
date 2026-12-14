# Three-layer gamma log-concavity by discrete midpoint balancing; unbounded small-outer families

Agent 73, 2026-12-14. Author-level partial theorem for Thawinrak Conjecture 5.7. The earlier [three-layer certificates](three-layer-gamma-ulc-agent73.md) handle bounded middle size and bounded outer sum. Here the ordinary log-concavity assertion is proved uniformly, and a different exact polynomial reduction proves the sharp normalized assertion for either small outer layer with the other sizes unbounded.

## Theorem

Let P be the ordinal sum of three nonempty antichains of sizes a,b,c. Let g_k count disjoint matchable ordered pairs of k-sets, and let r=min(floor((a+b+c)/2),a+b,a+c,b+c). Then:

1. g_k^2 >= g_(k-1) g_(k+1) for every k, with no restriction on the three sizes.
2. If min(a,c)<=10, the entire sequence g_k/binom(r,k) is log-concave, with the other two sizes arbitrary.
3. The natural role-weighted coefficientwise proof of ULC fails, already for (a,b,c)=(3,6,3), at k=3 and one explicit degree-12 exponent profile. This is an obstruction to a method and weighted strengthening, not a counterexample to the unweighted source conjecture.

## 1. Uniform ordinary log-concavity

Let x count middle heads, y count middle tails, z=k-x-y count the remaining bottom-to-top pairs. Matchability means z>=0: after matching the x middle heads to bottom tails and y middle tails to top heads, pair the z remaining bottom tails and top heads. The chosen vertex sets, rather than choices of their matchings, give

    g_k = sum_(x,y) f_k(x,y),
    f_k(x,y) = binom(a,k-y) binom(c,k-x) b!/[x! y! (b-x-y)!]

on x,y>=0, x+y<=min(k,b), 0<=k-y<=a, 0<=k-x<=c, and zero elsewhere.

For a positive pair f_(k-1)(x,y) f_(k+1)(X,Y), set
    u=floor((x+X)/2), U=ceil((x+X)/2),
    v=ceil((y+Y)/2), V=floor((y+Y)/2).
The two midpoint assignments (u,v),(U,V) are feasible at k. Indeed each of the count-pairs for x, y, k-y, k-x, a-k+y, c-k+x is the integer balanced rounding of the corresponding original pair. Because the two midpoint roundings have opposite directions, u+v and U+V also differ by at most one, with sum x+X+y+Y. Their sums are at most k and at most b, since the total is at most 2k and at most 2b. In particular b-u-v and b-U-V are balanced nonnegative counts.

For nonnegative integers i,j of fixed sum, i!j! is minimized when |i-j|<=1, by the elementary ratio (i-1)!(j+1)!/(i!j!)=(j+1)/i for i>j+1. Apply this to all seven denominator factorials of f. The numerator a!b!c! is constant, giving
    f_(k-1)(x,y) f_(k+1)(X,Y) <= f_k(u,v) f_k(U,V).
If either original factor vanishes the same inequality is automatic.

Apply the discrete Prékopa–Leindler midpoint inequality on Z^2, using coordinates (x,-y): for finitely supported nonnegative functions F,G,H,K, the hypothesis
    F(p)G(q)<=H(floor((p+q)/2))K(ceil((p+q)/2))
implies (sum F)(sum G)<=(sum H)(sum K). The one-dimensional result is due to Klartag–Lehec and the displayed multidimensional version follows by applying it successively to each coordinate. See also Halikias, Klartag and Slomka, *Discrete variants of Brunn–Minkowski type inequalities*, Ann. Fac. Sci. Toulouse 30 (2021), 267–279, DOI 10.5802/afst.1674, and Gozlan–Roberto–Samson–Tetali, arXiv:1905.04038. Reflection of y turns the opposite rounding above into precisely the coordinatewise midpoint rounding. Take F=f_(k-1), G=f_(k+1), H=K=f_k, composed with that reflection. This proves g_(k-1)g_(k+1)<=g_k^2 without any bound on a,b,c. There is no claim of ULC from this midpoint step alone.

## 2. Small outer size: polynomial factorization with all degree indices unbounded

By order reversal take a=min(a,c). Write p for the number of bottom tails, x for the number of middle heads; then y=k-p and z=p-x. Summing directly gives
    g_k = sum_(0<=x<=p<=a) binom(a,p) binom(b,k-p) binom(b-k+p,x) binom(c,k-x),
using zero for inadmissible choices. For terms with k-p<0 or k-p>b the product is zero, including if the next binomial has inadmissible upper parameter.

Put B=b+a-k, C=c+a-k, and (n)_d=n(n-1)...(n-d+1), with (n)_0=1. For 0<=k<=min(b+a,c+a) the exact identity is
    g_k = binom(b+a,k) binom(c+a,k) Q_a(k,B,C)
          / [a! (b+a)_a (c+a)_a],
where the integer polynomial
    Q_a(k,B,C)=sum_(0<=x<=p<=a) binom(a,p) (a!/x!)
                      (k)_p (k)_x (B)_(a-p+x) (C)_(a-x).
To see this, substitute
    binom(b,k-p)/binom(b+a,k)=(k)_p (B)_(a-p)/(b+a)_a,
    binom(b-k+p,x)=(B-a+p)_x/x!,
and multiply the two consecutive falling factorials. Apply the analogous substitution for binom(c,k-x). When a term has inadmissible indices, either a factor (k)_p, (k)_x, (B)_(a-p+x) or (C)_(a-x) is zero, so the identity holds also at the boundary. All upper arguments B,C are nonnegative on the stated range.

For 1<=k<r, let t=r-k>=1, Q=Q_a(k,B,C), Q_-=Q_a(k-1,B+1,C+1), Q_+=Q_a(k+1,B-1,C-1). Clearing the binomial denominators gives the exact normalized inequality
    (k+1)(B+1)(C+1)t Q^2 - k B C (t+1) Q_- Q_+ >= 0.       (1)
If c>=a+b then r=a+b, t=B, and (1) is equivalent to
    (k+1)(C+1)Q^2-k C Q_- Q_+ >=0.                          (2)
If b>=a+c, use (2) with B instead of C.

We give a finite polynomial certificate for every fixed a in 1..10, covering all remaining b,c,k, not merely a bounded-order census. If b<a, the preceding middle-size theorem (b<=28) already applies; hence assume b,c>=a. Then k+B>=2a and k+C>=2a.

* Unbalanced regimes: set D=min(B,C)>=1, and the larger argument equal to D+a+z with z>=0. Split k into the constants 1..a-1 and a+x, and D into the constants 1..a-1 and a+y. The two constant-small cases cannot satisfy k+D>=2a. If k is constant small, put D=2a-k+y instead. If D is constant small, put k=2a-D+x instead. This is an exhaustive union of orthants with nonnegative integer coordinates x,y,z. Use (2) or its B version.
* Balanced regime |b-c|<a: let d=c-b=C-B, so 1-a<=d<=a-1. Set e in {0,1} uniquely by a+e-d even, and t=r-k>=1. Then B=t+(a+e-d)/2, C=t+(a+e+d)/2. Write m=min((a+e-d)/2,(a+e+d)/2)>=0. Split k and t into the constants 1..a-1 and a+x,a+y. In the two constant case retain only k+t+m>=2a. If k is small constant and t>=a, write t=max(a,2a-k-m)+y; if t is small constant and k>=a, write k=max(a,2a-t-m)+x. These branches cover all feasible k,t, including both parities of total order through d. Use (1).

In every branch the indicated left side is a polynomial over the integers in nonnegative variables. The [exact checker](../sims/check_three_layer_small_outer73.py) constructs it in SymPy's ZZ[x,y,z] and checks that every coefficient is nonnegative. Results, with the number of nonzero polynomial coefficients checked in parentheses:
    a=1: 3 (175); a=2: 15 (1107); a=3: 36 (3353);
    a=4: 66 (7478); a=5: 106 (14047); a=6: 156 (23624);
    a=7: 217 (36774); a=8: 289 (54061); a=9: 373 (76050);
    a=10: 469 (103305).
All 1,730 orthant certificates and 319,974 nonzero integer coefficients passed; every displayed minimum nonzero coefficient was 1. Thus the inequalities hold on the entire unbounded parameter domain of each of these ten outer sizes. Together with the already established b<=28 theorem when b<a, this proves part 2. Run python check_three_layer_small_outer73.py 1 10 with SymPy; assertion-based exact integer arithmetic, no floating point. The certificate is not a full Lean formalization.

For example, at a=1 the formula simplifies to
    g_k=binom(b+1,k)binom(c,k)+k binom(b,k)binom(c,k-1),
and the three branches give a direct low-degree proof.

## 3. Exact obstruction to role-weighted coefficientwise transfer

Let a=c=3,b=6, k=3, so n=12 and r=6. Give all bottom vertices the single total tail occurrence, all top vertices the single total head occurrence, and split the six middle vertices into three prescribed single tails and three prescribed single heads. No vertex is used twice across the two signatures. In a pair with red degree k+d and blue degree k-d, each color must have exactly as many outer vertices as middle vertices (all middle vertices must be used across the pair, and total matchable size of the pair is six). If red uses i of the prescribed middle tails, it uses k+d-i middle heads. Then it uses k+d-i bottom tails and i top heads. Hence the number of red/blue splits is
    N_d=sum_i binom(3,i)^2 binom(3,3+d-i)^2.
In particular N_0=164 and N_1=N_-1=99. The coefficientwise ULC inequality would require
    3*3*164 >= 4*4*99,
but 1476<1584. This means the coefficient of the specified monomial in k(r-k)G_k^2-(k+1)(r-k+1)G_(k-1)G_(k+1) is negative, where G_k tracks arbitrary individual head and tail weights. It does NOT show that the evaluation at nonnegative weights is negative, nor that the original unweighted inequality fails. The obstruction rules out a coefficientwise argument that ignores cancellation between profiles, even for this highly structured family.

## Status

Both the analytic midpoint theorem and the exact fixed-small-outer extension are new author-level progress in this dossier; independent review and external priority are pending. Full normalized inequalities for all three layer sizes, and the unrestricted preorder conjecture, remain open. No original-question count is incremented.
