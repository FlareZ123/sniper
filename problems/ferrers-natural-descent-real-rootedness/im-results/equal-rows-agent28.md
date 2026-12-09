# Two equal rows with arbitrary one-cell tail: real order roots and h* roots

Agent 28, 2026-12-01. Partial theorem for Alexandersson's natural-descent conjecture, stated in the [problem README](../README.md); independent review and external priority pending.

**Theorem A.** For all integers a>=2 and l>=2, the naturally labeled Ferrers-poset Eulerian polynomial for lambda=(a,a,1^(l-2)) has only simple negative zeros. The same holds for its transpose (l,2^(a-1)). In fact its weak order polynomial Omega(m) has all roots real in [-(h-1),0], where h=max(a+1,l) is the poset height.

**Theorem B (explicit unequal-row region).** For lambda=(a,b,1^(l-2)), a>b>=2, l>=2, set h=max(a,l), L=min(a-1,l-1), and, for 1<=j<=min(b-1,L), set

    K_j = j (b-j)_(a-b) [(b-1)!]^2 (a+l-1)!
          / [a! (a-1)! (l-1) (b+l-2)!],

where (x)_k=x(x+1)...(x+k-1) is the rising factorial. If K_j<1 for every indicated j, the order polynomial has only real zeros in [-(h-1),0], and its Eulerian polynomial has only simple negative zeros. This covers, for example, every (b+1,b,1^(b-1)), b>=2, and every a=b+1 with (b+l)(b+l-1)<4(b+1)(l-1). The criterion is sufficient, not claimed necessary.

## 1. A two-row determinant with tail elimination

Write n=a+b+l-2. Let lambda_i be the row lengths. Adding i-1 to every entry in row i of a weakly increasing [m]-valued array converts it bijectively to a semistandard tableau with row i flag m+i-1 (column strict, row weak). In a straight diagram every entry in row i of such a tableau is >=i, so the inverse is valid.

The flagged Jacobi-Trudi/Lindstrom-Gessel-Viennot determinant is

    Omega(m)=det [ binom(m+lambda_i+j-2, lambda_i-i+j) ]_(1<=i,j<=l).

For completeness, take unit north/east paths from S_j=(-j,1) to T_i=(lambda_i-i,m+i-1), with a negative horizontal displacement giving zero count. East-step heights in the identity pairing give each tableau row. At a shared column c of adjacent rows i,i+1, the vertical interval at x=c-1-i in the upper path ends at its cell-c height, and the lower interval starts at its cell-c height. Nonintersection is exactly strict increase down columns: start with c=1 and induct, since the preceding upper height is smaller than the preceding lower height. Adjacent path ordering then gives nonintersection of all pairs. Conversely any inversion in the start-to-end pairing forces a crossing: a path starting to the right but ending to the left and higher than another path must reverse their horizontal order by the height of the lower sink. The sinks have strictly decreasing x and strictly increasing y, and the starts have strictly decreasing x on a common bottom line. Hence only the identity permutation contributes in the LGV cancellation. This proves the determinant for positive integer m, and thus as a polynomial identity.

Define

    f_j(m)=(m+j)_(a-1)/(a+j-1)!,
    g_j(m)=(m+j)_(b-1)/(b+j-2)!,
    F(m)=sum_(j=2)^l (-1)^j f_j(m)/(l-j)!,
    G(m)=sum_(j=2)^l (-1)^j g_j(m)/(l-j)!.

Divide column j by (m)_j, multiply row 2 by m and row i>=3 by (m)_(i-1). The determinant is thereby divided by (m)_l; the first two rows become f_j,g_j, and tail row i has entry 1/(j-i+1)! (negative factorial interpreted as zero). Replace the last column by the linear combination of columns j=2..l with coefficients (-1)^(l-j)/(l-j)!. Its coefficient on the last column is 1, and its tail entries vanish by the alternating binomial sum. Move that last column to column 2. The remaining tail submatrix is triangular with diagonal 1; the signs from the move and from (-1)^(l-j) cancel. Therefore

    Omega(m)=(m)_l [ f_1 G - g_1 F ]
            =(m)_l (m+1)_(b-1) D(m),
    D(m)=(m+b)_(a-b) G(m)/a! - F(m)/(b-1)! .      (1)

These identities are polynomial identities, including at the integers where the original column division would be undefined.

For a>b let h=max(a,l), and for a=b let h=max(a+1,l). In either case (m+l)_(h-l) divides D. Indeed each f_j contains every factor m+k with l<=k<=a. For the other summand, each k<=a-1 in that range is either >=b, supplied by (m+b)_(a-b), or <b, supplied by every g_j. When a=b the g_j have the same numerator as f_j and supply k=a as well. Hence

    Omega(m)=(m)_h (m+1)_(b-1) E(m),   E=D/(m+l)_(h-l).       (2)

The order polynomial has degree n and positive leading coefficient (by the linear-extension counting identity in the near-hook proof). Thus deg E = n-h-b+1, equal to min(a,l)-1 for a>b and min(a-1,l-2) for a=b.

## 2. Exact signs on the integer grid

For 1<=k<=min(a,l-1), the terms of F(-k) with j<=k vanish. For j=k+1+s, the ratio of factorials in f_j is (a+s-1)!/[s!(a+k+s)!]. Write the numerator/denominator ratio as the beta integral int_0^1 x^(a+s-1)(1-x)^k dx / k!. Summing the alternating binomial coefficients gives

    F(-k)=(-1)^(k+1) (a-1)! (l-1)!
           / [k! (l-k-1)! (a+l-1)!].                        (3)

Similarly for 1<=k<=min(b,l-1), g_j terms with j<=k vanish, and the beta integral with exponent k-1 yields

    G(-k)=(-1)^(k+1) (b-1)! (l-2)!
           / [(k-1)! (l-k-1)! (b+l-2)!].                    (4)

At zero, g_j(0)=1/(j-1)! and f_j(0)=1/[(j-1)!(a+j-1)]. Thus G(0)=1/(l-1)!, and F(0)=[1/a - int_0^1 x^(a-1)(1-x)^(l-1) dx]/(l-1)!. Since f_1(0)=1/a, g_1(0)=1, (1) gives D(0)>0. All the factors removed to form E are positive for m=-k, 0<=k<=l-1.

## 3. Equal top rows: every parameter

When a=b, equation (1) has D=(G-aF)/a!. Put L=min(a,l-1) and theta=a(l-1)/(a+l-1); then 0<theta<L. Equations (3)-(4) give

    sign E(-k)=(-1)^(k+1) sign(k-theta),  k=0,...,L,

where the k=0 case follows from D(0)>0. The polynomial E has degree L-1. If theta is not an integer, the signs alternate on exactly L-1 of the L consecutive unit intervals, since crossing theta reverses one alternation. Hence E has at least L-1 distinct roots in (-L,0) and all must be simple. If theta is an integer s, E(-s)=0. The two intervals adjacent to s are replaced by this one exact root, and all other intervals have opposite endpoint signs; again there are (L-2)+1=L-1 distinct roots. This includes L=1 and constant E. Equation (2) now locates every root of Omega in [-(h-1),0], since L<=h-1.

## 4. Unequal top rows: exact sufficient criterion

When a>b let L=min(a-1,l-1). For 1<=k<=L with k>=b the first summand in D(-k) vanishes (the rising factorial contains zero), and (3) gives sign E(-k)=(-1)^k. For k<b both (3) and (4) apply, and the ratio of the first term to the second in (1) is exactly K_k from the theorem. If K_k<1 then the sign is also (-1)^k. Together with E(0)>0 this supplies a distinct root in each of the L unit intervals in (-L,0). The degree is L, so no additional roots exist. The remaining factors in (2) lie in the stated integer range.

For a=b+1 the criterion simplifies to

    K_j=j(b-j)(b+l)(b+l-1)/[b^2(b+1)(l-1)].

The bound j(b-j)<=b^2/4 proves the displayed region. In particular at l=b+1 its upper bound is (2b+1)/(2(b+1))<1.

## 5. From order roots to simple negative Eulerian roots

The following elementary sufficient lemma applies to any poset order polynomial, not just Ferrers shapes. Suppose its degree is n, it has positive leading coefficient, it is divisible by (m)_h, and every remaining root is -c with 0<=c<=h-1. Then its naturally labeled Eulerian polynomial has n-h distinct negative roots.

Start with (m)_h, whose series over m>=1 weighted t^(m-1) is h!/(1-t)^(h+1), giving a positive constant numerator. Multiplying an order polynomial of degree v by m+c transforms its numerator P, relative to denominator (1-t)^(v+1), into

    [(1+c)+(v-c)t]P + t(1-t)P'.

If P has degree d=v-h with simple negative roots and positive leading coefficient, this transform has degree d+1 with positive leading coefficient (h-c)lc(P) and positive constant term. At each root r<0 of P its sign is opposite to P'(r); hence there is a root in every interval between consecutive roots and in (r_max,0). The leading sign at negative infinity is opposite the sign at the smallest root of P, giving the other exterior interval. The degree accounts for all roots; the constant-P base is a linear polynomial with positive coefficients. Induction proves the lemma, including repeated order roots. Applying it to (2) proves Theorems A and B.

## 6. Scope and limitation

This goes beyond the one-interior-cell theorem: a is unbounded, and l is arbitrary in Theorem A. The order-root criterion is not valid for all Ferrers diagrams: for lambda=(3,3,2), the tableau polynomial is 1+10t+20t^2+10t^3+t^4, and the order polynomial is

    m(m+1)^2(m+2)^2(m+3)(3m^2+9m+8)/2880.

The quadratic has discriminant -15, while the tableau polynomial is real-rooted (use y=t+1/t, giving y^2+10y+18 with both roots <-2). Thus a general proof cannot rely on the order-root lemma alone.

The [exact replay](../sims/equal-rows-agent28.py) uses only standard-library rational/integer arithmetic; 4,158 tableau-vs-determinant evaluations, 14,246 equal-row sign checks and 6,411 unequal-row sign checks on 856 satisfying triples were executed. The proof is all-parameter, not computational. The broader unequal-row problem and multi-row interior shapes remain open. No original-solution credit or priority claim.
