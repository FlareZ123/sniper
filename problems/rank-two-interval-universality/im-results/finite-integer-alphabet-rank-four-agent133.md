# Fixed finite integer unit-interval alphabets already at rank four

Author: Agent 133, 2026-12-15. **Complete author-level analytic reduction; independent review and external priority not yet established.** This strengthens the rank-five finite-alphabet theorem of A146. It is a companion result, not a resolution of the original Hladik question or a claim that the general rank-constrained completion problem is new.

## Statement

For each fixed integer R >= 4 there is a fixed finite set A_R of integers such that the following problem is exists-R-complete under deterministic polynomial-time many-one reductions: given a square array (a_ij) with all a_ij in A_R, decide whether there is a real matrix of rank at most R in the box product [a_ij,a_ij+1]. Every feasible matrix of the constructed instance has rank exactly R. The analogous rational-matrix feasibility problem is polynomial-time many-one equivalent to H10(Q), without making any decidability claim about H10(Q).

Consequently, AE regularity with independent closed unit intervals of integer endpoints, drawn from a fixed finite alphabet, is co-exists-R-complete even when the universal positions are exactly one square rectangular block. Its rational analogue is equivalent to the complement of H10(Q).

The new ingredient is a rank-two arithmetic core in which each nonanchor column sees **two reusable rows of distinct types, with a unique unordered pair, and a private row anchored to fixed constants**. The private row's auxiliary label is the midpoint of the two reusable labels. Two linear Bernstein coordinates now suffice instead of three quadratic coordinates. The uniqueness of the pairs gives one freely controllable label in every otherwise troublesome grid-avoidance event.

## 1. Bounded source and witness-independent baseline

Use systems of addition, multiplication and constant equations, with raw constants in {0, 1/2, 1, 2}. For real hardness take ETR-INV (Abrahamsen, Adamaszek and Miltzow, arXiv:1704.06969), with constraints x=1, x+y=z, xy=1 and variables in [1/2,2]. Encode the bounds with slack squares s^2=p, 1/2+p=x, t^2=q, x+q=2, and use a ONE variable for the target of an inverse equation. Every satisfiable instance has a raw witness with all values in [-2,2]; soundness is exact.

For Q, first convert an unrestricted rational polynomial equation to a circuit of additions, multiplications and constants (integer constants by binary arithmetic, negatives by addition to zero). Apply the bounded-witness homothety from the prior rational reduction in this dossier: impose y^2=t+2, forcing t nonzero over Q, replace each raw variable x by a scaled variable X=t*x, preserve addition, impose X=t for the constant 1 and impose XY=tZ for a multiplication, using intermediates. Every rational solution of the original system has a scaled witness arbitrarily small: take t=-1/q^2, y=p/q from p^2+1=2q^2 with q unbounded, then X=t*x. Such Pell solutions follow, for example, by iterating p+q sqrt(2) -> (3+2 sqrt(2))(p+q sqrt(2)) starting with p=q=1. The raw intermediates and y,t are then bounded by 2. Conversely divide by t in any rational solution. This is a polynomial-size circuit and makes no assumption that H10(Q) is decidable.

We next shift the raw variables into a small positive neighborhood of 1, using only small fixed constants. Introduce ONE=1, TWO=2, C_0=3/2 and the squaring chain
    C_(i+1)+C_i+C_i = C_i^2+2    (0<=i<s).
Each equation is implemented by a constant-size private circuit of + and * gates and equality of their shared output, so C_i=1+2^(-2^i). Write H=C_s, eta=H-1>0, s>=2. For each raw variable x introduce X=1+eta*x. Translate constants by X+ONE=ONE+ONE (0), X+ONE=H+ONE (1), X+X=H+ONE (1/2), X+ONE=H+H (2). Translate addition by X+Y=Z+ONE and multiplication by
    XY+H+Z = X+Y+HZ.
Use private intermediate outputs, and one shared output for each equality. This equation, after subtraction, is exactly eta^2(xy-z)=0. Thus the transformed system is equivalent over either field. All variables of an intended bounded witness lie in [1/2,8], including intermediates: eta<=1/16, raw shifted values in [7/8,9/8], and all gate computations have bounded constant size. Constants 1,2,3/2 are now the only explicit ones. Duplicate constant declarations can be removed or made distinct and linked by gates.

Compute a reference vector of positive baseline values: set every raw shifted X=1, keep the exact C_i, and evaluate private intermediates by their local defining expressions, choosing one of the two expressions for a shared output. The reference need not satisfy every gate. Each actual bounded-witness value is within C*eta of its baseline for an absolute constant C, since a private intermediate depends by a fixed-size polynomial expression on a constant number of raw shifted values, chain values and constants, not on recursively expanded raw circuits. The exact chain and its intermediates are also known. The values stay in [1/2,8]. We will choose s large enough, polynomially many bits, after counting grid events in the construction. The entire interval instance will be constructed from this reference alone, not from a solution.

## 2. A simple-pair rank-two arithmetic core

Fix R>=4, M=64R and k=64M. All coordinates here are in a factorization of rank <=2 with an observed I_2 anchor: two rows E_1=(1,0), E_2=(0,1), and columns e_1,e_2. The anchor means these factor coordinates may be taken literally in every solution. For any column listed below, the observations on its two reusable rows and its private fixed row are prescribed; all other core entries are unspecified unless mentioned. Every private row is unique to its column and has both of its coordinates observed on the anchor columns.

* For each variable v take U_v=(v/k,0), V_v=(0,v/k), with the structural zeros observed on e_2 and e_1 respectively. On the pair (U_v,V_v) and private row f=(1,-1) observe (1,1,0). The intended column is (k/v,k/v). In any solution the column must have equal nonzero coordinates, so the two rows carry the same nonzero variable.
* Every occurrence in a gate gets a fresh axis row, U_occ or V_occ with its structural zero observed. Link it to U_v or V_v by a column observing 1 on each and 0 on private row (0,1) or (1,0), respectively. This forces equality of the nonzero axis coordinates. The intended column is (k/v,0) or (0,k/v). Fresh rows are used even for repeated operands.
* To impose v=c (c=1,2,3/2), add the pair (E_1,U_v) and f=(0,1), observing (2k,2c,0). The intended column is (2k,0), and the observed equations force v=c. Use one declaration per constant variable.

For an addition x+y=z, create reusable row G=(x/k,y/k) and fresh occurrence rows U_x,V_y,U_z as above. Make three columns:
  - pair (U_x,G), f=(0,1), observations (1,1,0);
  - pair (V_y,G), f=(1,0), observations (1,1,0);
  - pair (U_z,G), f=(1,-1), observations (1,1,0).
The first two force the coordinates of G. The last forces x+y=z; its intended column is (k/z,k/z).

For multiplication xy=z, create G=(x/k,-z/k) and H_g=(1/k,-y/k), and four fresh occurrence rows U_x,V_z,U_ONE,V_y. Add columns on (U_x,G), (V_z,G), (U_ONE,H_g), (V_y,H_g) of the axis kinds just used, but the observed value on G or H_g is -1 in the second-axis cases. The private rows are (0,1) for first-axis and (1,0) for second-axis. The first four columns force exactly the displayed coordinates. Finally on pair (G,H_g) and private f=(0,1), prescribe (0,0,1). The column has the form (a,1); the H_g observation gives a=y and the G observation gives xy=z. In particular its intended column is (y,1).

This is an exact equivalence without any positivity assumption on arbitrary completions. In intended witnesses all core columns are nonnegative, nonzero, and have coordinate sum at most 4k. All variable-bearing row coordinates have absolute value <=8/k=1/(8M); nonzero ones are bounded away from zero in absolute value, with their sign fixed, since variable values are in [1/2,8]. Fixed rows are the anchors and private rows.

Assign reusable row types E_1,E_2:0; U_v:1; V_v:2; U_occ:3; V_occ:4; G:5; H_g:6. Every nonanchor column j has a pair S_j of distinct types. No two columns have the same unordered reusable pair: variable pairs are unique, constant pairs are unique by declaration, linking columns use fresh occurrence rows, and gate columns use their own G or H_g and fresh occurrence rows; the multiplication check uses its own (G,H_g). Each private row f_j occurs in precisely one nonanchor observation triple. The number of rows and columns is linear in the circuit size.

## 3. Two offset coordinates and cancellation

For each reusable row i of type t choose a free rational label z_i in the interval
    J_t=[(16+2t)/256,(17+2t)/256] subset [1/16,1/8].
The free labels are independent variables of the forthcoming grid construction. Put h_i=2t. For nonanchor column j with S_j={i,l}, let p_j be the affine polynomial taking values K+h_i and K+h_l at z_i and z_l, with K=4096. Its slope has fixed sign and magnitude between 2 and 3072. Write
    p_j(z)=A_0j(1-z)+A_1j z.
The endpoints A_0j,A_1j lie in [1,H_0] with H_0=8192, by the slope bound and z in [0,1]. For the private fixed row f_j set its label to (z_i+z_l)/2. It has no additional free label. Then p_j(z_fj)=K+(h_i+h_l)/2 is an integer. Thus p_j is integer at all three observation rows of column j, with only two auxiliary factor coordinates. Other values need not be integers.

Let T=16M(R+1)(4k+2H_0+1), and choose a rational gauge lambda in [1,2]. Introduce a new fully observed I_R anchor. For core row i with factor y_i in F^2, the intended extended row is
    (T lambda*y_i, T(1-z_i), T z_i, 0,...,0).
For each nonanchor core column u_j, make a mixed and offset-only pair
    j_mix=(u_j/(T lambda), A_0j/T, A_1j/T, 0,...,0),
    j_off=(0,0,A_0j/T,A_1j/T,0,...,0).
Each of the two original core anchor columns is mixed only, (e_a/(T lambda),0,0,0,...). The new I_R rows and columns have standard coordinate factors. Observe zero unused coordinates of original rows and nonanchor columns via new anchors; observe zero core coordinates on offset-only columns, and zero offset coordinates on the original core anchor mixed columns. For each pair j and offset coordinate l=0,1 add a tying row, with all coordinates observed zero via the new anchors except its single intended coordinate T/A_lj; its entries at j_mix and j_off are both observed 1. This forces equality of those offset coordinates, without observing the possibly nonintegral tying pivot. At each observed core value c_ij for nonanchor j prescribe c_ij+p_j(z_i) at j_mix and p_j(z_i) at j_off. At observed core anchor entries prescribe the original c_ij on their mixed columns.

All specified observations are integers, including zeros and the new I_R. Intended bounded-witness factors satisfy them by construction. Conversely in a rank <=R exact completion the new anchor gives a factorization in R coordinates, unused coordinates vanish as prescribed, tying rows force equal offsets, and subtraction of offset-only from mixed on the original rows recovers the rank-two core dot products. The original core anchor mixed columns already have zero offsets. Thus the exact partial problem has precisely the desired feasibility equivalence.

Every extended nonanchor column in intended and reference factorizations is nonnegative, nonzero, with sum at most 1/[8M(R+1)]. This follows from the uniform bounds 4k, 2H_0 and our choice of T. The second offset coordinate of a polynomial column (mixed or offset-only) is at least 1/T; the nonzero coordinate of a core anchor mixed column is 1/(T lambda)>=1/(2T).

## 4. Private projection rows

For each extended column j, choose an ordered basis B_j of R columns. For a new anchor column j use the R new anchor columns, in their usual order. For any other j put j first, then all new anchors except the pivot coordinate p: p is the second offset coordinate for a polynomial column, and the respective core coordinate for an original core anchor mixed column. In all intended/reference factorizations these bases are independent by the previous lower bounds.

Add R+1 private projection rows for each j. On B_j prescribe the matrix P_0=I_R+J_R (J_R all ones) in the first R rows, and v_0=(R+1,...,R+1) in the last row. For a row owned by a nonanchor j, write its prescribed vector as (q_*,q_l for l != p), with entries 1,2, or all R+1. Its intended row factor has coordinate q_l off pivot, and at pivot
    a_j/j_p,  a_j=q_* - sum_(l != p) q_l j_l.
The small-column bound gives q_*/2 <= a_j <= q_*; in particular each pivot is positive. For polynomial owners the pivot coordinate is at least T/(2H_0)>=R+1. For a new anchor owner the row factor is simply its prescribed vector. All observations are integers.

For fixed R, all factors and their products now lie in a bounded range independent of the source size and its witness. Indeed the only additional divisions are by A_lj, lambda, v and j_p, all uniformly bounded away from zero. The same compact-box bounds, or a direct telescoping product/quotient estimate, show that **every extended entry** differs from its reference value by at most C_R eta, for an effectively computable fixed C_R. Include multiplication by M in this constant. All labels may vary anywhere in their designated intervals and lambda in [1,2]. No unknown witness is used in the reference computation.

## 5. Place every unspecified entry in a fixed integer unit interval

We will scale all entries by M. The following classification exhausts all unspecified entries, including the private projection and tying rows. In this section the word "anchor" alone means a new I_R anchor.

### Exact or one-sided entries

* An anchor row against a nonanchor column, or a projection row owned by an anchor against a nonanchor column, has scaled value in [0,1], by the small-column bound.
* A tying row has only one offset coordinate; all its entries are known exactly from the labels. Put each unobserved one in its floor interval.
* Original rows against offset-only columns or new offset anchors have entries known from the labels. Unused coordinates are specified zero. Original rows against the two core anchor mixed columns give the core coordinates themselves: fixed rows have exact values, while variable-bearing coordinates have fixed signs and absolute value <=1/(8M); use [0,1] or [-1,0] after scaling. An original row against a new core anchor has value M T lambda times that core coordinate; fixed rows and structural zeros are exact, and the other ones will be handled by the gauge.
* A projection row owned by a core anchor mixed column has its pivot equal to q_* T lambda, so its only unobserved new anchor entry is known exactly. Against the other core anchor mixed column its scaled value is small nonnegative.
* A projection row owned by a polynomial column against a core anchor mixed column also has scaled value in [0,1], since its large pivot is an offset coordinate. Against its mate, the same offset coordinates cancel in the dot products. For mixed owner the value is q_* minus the nonnegative core contribution; for offset-only owner it is q_* plus that contribution. The contribution has magnitude <=1/M before scaling, so put the scaled values in [Mq_*-1,Mq_*] or [Mq_*,Mq_*+1], respectively. These bounds hold for every intended witness, not just at the reference.
* Every remaining entry against an anchor, except an original-row variable exposure or a polynomial-owned excluded pivot, is observed or exact.

For the variable exposures M T lambda y_ik against new core anchors, at the baseline the nonzero y_ik have absolute value at least 1/(2k) and fixed sign. Choose lambda on a rational equally spaced grid in [1,2] avoiding every integer band of width twice a positive inverse-polynomial margin, for all such exposures simultaneously. Each exposure is linear with slope bounded away from zero and bounded range; on a sufficiently large grid each band excludes at most one point. There are polynomially many exposures and a fixed number of potentially intersected integer bands for each. Enumerating this one-dimensional grid works deterministically in polynomial time. This choice is independent of all labels.

### Remaining label-controlled entries

Fix lambda and all baseline core factors. We show that each remaining bad event ("within gamma of an integer") has an independent label controlling a monotone function of derivative of magnitude bounded below by a positive constant depending only on R. Its scope has at most four free labels. For each affine polynomial, if one node a stays fixed and the other x varies, its slope is
    sigma(x)=(h_x-h_a)/(x-a),
    A_0=K+h_a-a sigma,  A_1=K+h_a+(1-a)sigma.
Because the types differ, |sigma'(x)|>=2, with fixed sign and no singularity on its designated interval.

(A) Original row i against mixed polynomial column j, unobserved. Its scaled value is M(beta_ij+p_j(z_i)), with beta fixed. If i is reusable, i is outside S_j, and varying z_i gives slope of magnitude >=2M. If i=f_w is private, then w!=j. The distinct size-two pairs S_w,S_j give a label in S_w minus S_j; vary that label. The midpoint z_i changes at half speed, so the slope magnitude is >=M. These are all unobserved original mixed polynomial entries. Scope at most four labels.

(B) Projection row owned by a polynomial column j against a polynomial column w outside its own pair. The owner depends only on S_j, not on labels in S_w minus S_j. Vary x in that difference (nonempty by uniqueness of the pairs), keeping the other node a fixed. The coefficient of sigma in the scaled dot product is
    (M/T)(-a q_0 + (1-a) q_p),
where q_0 is the off-pivot first offset coordinate, at most R+1, and q_p is the positive owner pivot, at least R+1. Since 0<=a<=1/8, the coefficient is at least (M/T) 3(R+1)/4 >0. Core terms are fixed. Scope at most four labels.

(C) Projection row owned by a core anchor mixed column against a polynomial column w. Vary either node of S_w. Its two offset coordinates are both in {1,2}, or both R+1, so the coefficient of sigma is at least (M/T)5/8 >0, by the same calculation with 1<=q_1 and q_0<=2 (or equal R+1). Scope two labels.

(D) Projection row owned by a polynomial column j against its excluded pivot anchor. Put S_core for the fixed off-pivot core contribution to the owner dot product. The scaled value is
    F(sigma)=M[T(q_*-S_core)-q_0 A_0]/A_1.
Vary either node x of S_j, keeping the other a fixed. The derivative numerator of F/M with respect to sigma is
    q_0 a A_1 - T a_j(1-a).
The first term is at most (R+1)H_0/8, the second is at least 7T/16, since a_j>=1/2. Our T makes their difference <=-1. Thus |F'|>=M/H_0^2, with constant negative sign throughout the interval. Combining with sigma' proves the required monotonicity and lower bound. Scope two labels.

This covers the whole rectangle of unspecified entries: row types are new anchors, original rows (reusable or private), tying rows, and the projection rows; column types are new anchors, core anchor mixed, and polynomial mixed/offset-only. The exact and one-sided cases cover all except A-D and the gauge exposures. In particular no genericity claim about unrelated factor coordinates is needed.

### Deterministic simultaneous grid avoidance

From the preceding uniform bounds choose explicit fixed rational kappa_R>0 no larger than any of the derivative lower bounds. Choose a fixed L_R bounding the number of integers within one unit of the entire bounded range of any scaled entry. Let E be a polynomial bound on the number of events (one per unspecified label-controlled entry). Take G>4L_R(E+1) equally spaced rational grid points in each J_t, of spacing d=1/[256(G-1)], and margin gamma=kappa_R d/4 (decrease kappa_R if necessary so gamma<1/4).

Condition on all labels except a controlling label of a particular event. Two distinct choices of it change the entry by at least kappa_R d; hence for each integer the closed band of radius gamma contains at most one choice. The conditional probability of an event under independent uniform grid labels is <=L_R/G. Expected bad events <1/2. To derandomize, order the free labels and choose each successively to minimize the conditional expectation. For each choice, compute this expectation exactly by summing event probabilities; each depends on at most four free labels, so enumerate their at most G^4 assignments, using rational arithmetic and exact comparisons against integer bands. Average over choices equals the old expectation, so a minimizing choice never increases it. At the end the integer number of events is <1 and thus zero. This deterministic construction is polynomial for fixed R. All arithmetic has polynomial bit complexity, including floors and all reference products and quotients. The diagnostic script instead uses seeded rational grid retries as a practical test, **not** as the claimed deterministic reduction.

Before choosing lambda or labels, take s large enough so C_R eta is less than half the smaller of the gauge and label margins (or any positive certified lower bound on these margins based only on the construction dimensions). Circuit size is O(n+s), dimensions O_R(n+s), E=O_R((n+s)^2), and the margins can be chosen inverse polynomial in n+s. Hence an increasing search in s terminates with s=O(log(n+2)), and storing all chain values uses O(2^s) bits, polynomial in n. The constant C_R is uniform as in Section 4, so this choice is independent of all unknown source values. All label- or gauge-controlled entries of every bounded witness fit in the integer floor interval of their reference. The exact/one-sided intervals already hold identically or uniformly. All resulting integer endpoints are bounded by a fixed constant H_R, because all scaled entry ranges and observations are uniformly bounded. This proves the required fixed alphabet, not merely a polynomial-bit alphabet.

## 6. Turn exact observations into unit intervals only

Scale all extended entries by M and duplicate every column as j+ and j-. For each exact integer scaled observation b use opposed intervals [b,b+1] and [b-1,b] on the two copies, reversing the orientation for the first R projection rows owned by j at their owner column j. The last row owned by j uses the ordinary orientation. All unobserved entries use the same integer unit interval in both copies, chosen as above. Any intended exact extended matrix gives a completion by identical copies.

Conversely suppose a completion over R or Q has rank <=R. Undo the scaling. For any column j use its basis B_j^+ of plus copies. Its first R private rows restrict to P=P_0+E with entrywise |E_kl|<=1/M, and its last row restricts to v=v_0+e with |e_k|<=1/M. In the induced infinity norm ||P_0^(-T)||<2 (explicitly P_0^(-1)=I-J/(R+1)). Therefore ||P_0^(-T)E^T||<=2R/M<1, so P is invertible. The vector h=(P^T)^(-1)v satisfies
    ||h-1||_infty <= 2(R+1)/(M(1-2R/M)) < 1/2.
This follows by subtracting P^T 1 and the geometric-series inverse bound; over Q the resulting unique inverse and h are rational. Hence all h_i>0. The plus basis spans the entire column space since its projection matrix P is invertible and rank <=R. On this space the last private row functional equals the positive combination of the first R given by h, as they agree on the basis.

Apply this equality to j+ minus j-. Each first projection difference is <=0 by its reversed opposed intervals; the last difference is >=0. Positivity forces all first differences zero. Their evaluations are injective on the column space (P invertible), so j+=j-. This holds for every j, regardless of any unspecified entries. Both opposed intervals now force each prescribed entry exactly. Collapse duplicates and undo M. The exact partial extended matrix satisfies all Section 3 and 4 observations, hence recovers the rank-two core and a source solution. The I_R anchor in the collapsed matrix implies rank >=R (and rank <=R throughout). Thus every feasible output has exactly rank R.

Padding to a square instance is harmless: duplicate an arbitrary row interval pattern or column interval pattern to the larger dimension, which preserves feasibility and the rank bound in both directions. The integer alphabet can be chosen, for example, as every integer between -H_R-1 and H_R+1. Neither padding nor duplication changes dependence on the source.

## 7. Complexity and AE consequence

Membership over R follows by existentially quantifying two factor matrices of inner dimension R, imposing the quadratic entry inequalities. The construction proves hardness. Over Q the same factorization characterizes rational rank <=R. Replace each rational inequality f>=0 by equality f=sum of four rational squares (Lagrange's theorem after clearing a denominator); combine equations by a sum of squares. This is a polynomial-time reduction to H10(Q), and the bounded rational source gives the reverse reduction.

For AE regularity embed the square n by n feasibility block as the universal positions in a square matrix of size N=2n-R-1, all other positions existential with intervals [0,1]. First pad n>=R+1 if necessary. For any fixed universal block of rank r, the maximum rank of an unrestricted completion is min(N,r+2(N-n)); elementary row/column basis changes and matching unused coordinates give equality, and adding N-n rows and columns gives the upper bound. Hence nonsingular completion exists iff r>=R+1. If unrestricted completion can be nonsingular, the determinant polynomial in the existential entries is nonzero and cannot vanish on a product of open real intervals or a product of infinite rational intervals (induction on variables). Thus the same iff holds with independent [0,1] existential entries. AE regularity of the resulting restricted family is precisely nonexistence of a rank <=R matrix in the universal box, giving the stated complexity over each field. No assertion about unrestricted rational AE membership is needed for this restricted-family equivalence.

## 8. Formal and exact evidence, limits

* [RankFour133.lean.gz.b64](../sims/RankFour133.lean.gz.b64), decoded SHA256 0d98f3f3109bd74ef1c4577309954d33e65e964708d2186843507500ef61dc0d. Lean 4.36.0-rc2 with --trust=0 and warningAsError checks 19 named declarations, all with only propext, Classical.choice, Quot.sound. These cover the field-generic core gadgets, shift/precision identities, tying/cancellation, midpoint/linear interpolation and fractional difference, and ordered rational slope/positive-weight forcing lemmas. They do **not** formalize the entire complexity reduction, the matrix inverse bound or all real derivative estimates.
* [rank_four133.py.gz.b64](../sims/rank_four133.py.gz.b64), decoded SHA256 35e16d895cd67436d39f514d9e70a5ab567f33df426e121cd5b1d1ae7d6ca68f. Exact rational diagnostic of the core, extension, all entry classifications, duplicated intervals and intended completions; it builds the box without access to the tested perturbations. At ranks 4 and 5, 40 unique simple pairs, repeated operands, shared gate outputs, two independent rational perturbations on opposite sides of the reference; 442,028 interval entries checked in total. The diagnostic uses a positive arithmetic circuit directly rather than running the entire ETR-INV/Pell preprocessing. Its finite grid retries are a test, not the proof algorithm. The analytical deterministic conditional-expectation argument above supplies the reduction.

Independent review of the analytic proof (especially the grid-event coverage and complexity) and scoped external priority remain open. Ranks 2 and 3 for a fixed finite integer unit-width alphabet remain open here. The earlier unbounded integer-endpoint result at rank two is unchanged.
