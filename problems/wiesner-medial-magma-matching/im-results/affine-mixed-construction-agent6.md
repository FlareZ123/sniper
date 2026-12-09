# Two-sheet affine mixed-product redesign: upper leading coefficient five

Agent 6, 2026-12-08, issue #4313. Distinct from A55's active optimization of the direction-to-form allocation in A97's blocking set. The new result is a mixed-rectangle interface valid for any such allocation; a simple uniform fractional bound suffices for the stated coefficient. Author-level companion, not a new original-problem count.

## Theorem

For every q=2^m>=4, there exists a finite commutative image-square-collapse medial magma of order
    n=q^3+2q^2+1
whose maximum unexcluded overlap R=r+1 satisfies
    R <= 5q^2+35q+2.                                           (1)
In particular the achievable asymptotic upper coefficient of n^(2/3) is at most 5 (previously A97's explicit bound was 9). Since (1) is sublinear, it gives counterexamples for all sufficiently large q. The exact finite interface (5) below is stronger and accepts any improved direction assignment, independently of this proof of (1). Neither coefficient is claimed optimal.

## 1. Blocking forms and an elementary assignment bound

Let F=F_q with characteristic two, A=F^3. Use A97's projective blocking set D represented by the vectors
    ell_{t,x}=(x,x^2,x^4+t),   t in {0,1}, x in F, (t,x)!=(0,0).
There are 2q-1 distinct projective forms: for x!=0 the ratio of the second to first coordinate recovers x and then the last coordinate recovers t; x=0,t=1 is the one remaining point. For any nonzero delta in A the annihilation condition is an F_2-linear map from the (m+1)-dimensional parameter space to F. Its kernel is nonzero. Its size is at most eight, because for fixed t the equation in x is a nonzero polynomial of degree at most four. Thus every projective annihilator line meets D in 1,3 or 7 points.

Assign each projective direction [delta] to one annihilating form f([delta]) in D. Let l_ell be its load (number of directions), and w_ell=(q-1)l_ell the corresponding number of nonzero difference vectors. Define
    W=max_ell w_ell,
    P=max_{delta!=0} sum_{ell(delta)=0} w_ell,
    w0=w_{ell_{1,0}}.
These quantities depend solely on the assignment. The next sections will use any assignment at all.

For one explicit existence bound, split each direction's unit demand uniformly among the 1,3 or 7 incident forms. Fix a form p, and let t_i count the i-secants through p. Every line through p contains q+1 projective points, and each other point of D lies on exactly one line through p. Thus
    t1+t3+t7=q+1,  2t3+6t7=2q-2.
The fractional load at p is
    t1+t3/3+t7/7=(q+5)/3+(8/7)t7 <= (5q+9)/7.
Let L=ceil((5q+9)/7). For any subset X of directions, its total |X| demand goes only to its neighbor forms, each receiving at most L over all directions. Hence |X|<=L|N(X)|. Replace each form with L identical slots and apply Hall's finite matching theorem. This yields a whole-direction assignment with every l_ell<=L. Consequently
    7W <= 7(q-1)L <= 5q^2+15q,  P<=7W,  w0<=W.                (2)
This deliberately crude bound needs no detailed incidence-profile or character-sum optimization. A55's sharper assignment may be substituted into (5).

## 2. Operation on two affine sheets

Take B=({0,1} x F x F) disjoint union {star}, disjoint from A. All products belong to B; all products of two B elements equal star. Set a*star=star for a in A. For a=(a1,a2,a3) define the shifted evaluation graph
    g_{a,t}(x)=a1*x+a2*x^2+a3*(x^4+t)+x^3.
For distinct a,a' in A, choose (t,x) for f([a-a']) and put
    a*a'=(t,x,g_{a,t}(x)).
Since ell_{t,x} annihilates a-a', the value agrees with g_{a',t}(x); hence this is symmetric. Put a*a=star. The common shift x^3 is essential: it leaves all pairwise evaluation agreements unchanged while ensuring that every g_{a,t} minus an affine linear polynomial is a nonzero polynomial of degree at most four, even when a2=a3=0.

For b=(t,s,u) in B other than star, interpret b as the nonvertical affine line y=sx+u on sheet t. For a in A its center line is y=a2*x+a3, on both sheets. Define a*b=b*a to be the intersection point of these two lines if s!=a2. In formulas:
    X=(a3-u)/(s-a2),  Y=sX+u.
If s=a2 (including coincident lines), instead take
    X=a1,  Y=sX+u.
Set a*b=(t,X,Y). This is always a B output. No further compatibility between AA and mixed outputs is needed: commutativity holds by the explicit symmetry, and both (a*b)*(c*d) and (a*c)*(b*d) are star for every four elements. Therefore mediality and image-square collapse hold exactly.

## 3. Exact row histograms

For an A row a, its star count is two, from its diagonal and the star input. On the nonstar B colors decompose the count as h_a+m_a. The AA component h_a has weight w_{ell_{t,x}} at (t,x,g_{a,t}(x)) and zero elsewhere, with the absent form (0,0) having weight zero. This follows by the bijection a' -> a-a' and the q-1 vectors in each projective direction.

The mixed component on each sheet is
    m_a(t,x,y)=(q-1) 1_{y=a2*x+a3}+1_{x=a1}.                 (3)
Indeed for each point of the center line there is one incident b line of every slope other than a2, giving q-1 inputs. The q remaining b lines of slope a2 output each point of the vertical line x=a1 exactly once. Thus each sheet has mixed mass q^2.

For a nonstar B row b=(t,s,u), its star count is |B|=2q^2+1, from all B inputs. Its A inputs output each of the q points (t,x,sx+u) exactly q^2 times: for the nonparallel case, choose a2!=s in q-1 ways, then the required a3 is determined and a1 is arbitrary (q choices); for the parallel case a2=s and a1=x, with q choices of a3. The total is q(q-1)+q=q^2. The star row is constant star.

These exact formulas count all n inputs, including degenerate center coincidences.

## 4. Every distinct row-pair overlap

For nonnegative a,b,c,d, the elementary inequality
    min(a+b,c+d)<=min(a,c)+min(a,d)+min(b,c)+min(b,d)
allows us to bound the four AA/mixed terms separately. The excluded-input matching number is exactly overlap minus one, because the two omitted inputs in distinct rows have the same product and reduce the minimum of that color by one. We state all bounds on R.

For two distinct A rows a,a', the h-h overlap is precisely sum_{ell(a-a')=0}w_ell, bounded by P. If a and a' have the same center parameters (a2,a3), their difference is a nonzero multiple of (1,0,0); the sole annihilator in D is ell_{1,0}. Thus the h-h overlap then equals w0.

For either cross term h_a versus m_{a'}, on each sheet the shifted graph of h_a meets the center line of a' in at most four points by the nonzero polynomial argument, and its intersection with the vertical line x=a1' has at most one point. Formula (3) bounds the cross term on that sheet by 4(q-1)+1; both sheets by 8q-6.

For m-m and different center parameters, the two nonvertical center lines on a sheet are distinct, hence have at most one common point. Their baseline overlap is at most q-1; the two center/vertical cross terms are at most one each; the vertical/vertical term at most q. This gives at most 2q+1 per sheet, or 4q+2 overall. If the center parameters agree, a1!=a1', so their vertical lines are disjoint and the two center baselines coincide. Formula (3) shows the exact nonstar mixed overlap is 2q(q-1); the exceptional increment is never common. Adding the two star counts gives, conservatively,
    AA, different centers: R_pair <= P+20q;
    AA, same centers:      R_pair <= w0+2q^2+16q.

For a nonstar B row and an A row, the B row's nonstar support is a line on a single sheet. The shifted A graph has at most four points on it, each with weight <=W. The entire mixed mass on that sheet is q^2, so the nonstar overlap is at most 4W+q^2. The star contribution is two. Thus
    AB: R_pair <= 4W+q^2+2.
For two distinct nonstar B rows, their lines are on different sheets or are distinct lines on one sheet. They intersect in at most one point, each with count q^2. The common star contributes 2q^2+1. Thus
    BB: R_pair <= 3q^2+1.
The constant star row overlaps an A row in two entries and a B row in 2q^2+1 entries, both within these envelopes.

Combining,
    R <= max{P+20q, w0+2q^2+16q, 4W+q^2+2, 3q^2+1}.         (5)
This is the generic allocation-to-mixed-construction interface. With (2), its first term is at most 5q^2+35q; the other terms are bounded by 5q^2+35q+2 as well (all q>=4). This proves (1). Since n/q^3 tends to one, R/n^(2/3) has limsup at most 5 for this family; so does r/n^(2/3).

## 5. Reproducibility and boundaries

The new standard-library Python checker [medial_affine_mixed_agent6.py](../sims/medial_affine_mixed_agent6.py) (blob 92b000edfbf29034277ff7eb1d7aaabeb15e6cd0) constructs GF(2^m), the full projective incidence, the deterministic augmenting-slot assignment, and the exact operation. It verifies all row histogram formulas and every distinct row-pair for q=4 and q=8. Exact R values by pair type:

| q | n | AA-different | AA-same | AB | BB | star | exact r |
|---|---|---|---|---|---|---|---|
| 4 | 97 | 63 | 36 | 51 | 49 | 33 | 62 |
| 8 | 641 | 302 | 139 | 248 | 193 | 129 | 301 |

For q=4 the checker also explicitly removes both excluded inputs for every pair. For q=8 it uses the exact common-color removal identity. The q=8 example is already a disproof at this order, not a smaller-order record. Incidence and assignment checks also passed q=16,32,64 with respective (W,P)=(195,975),(775,3999),(2961,15876). These computations support reproducibility, not a proof by extrapolation.

[MedialAffineMixed6.lean](../sims/MedialAffineMixed6.lean) (blob c6ad1e29f9c41a7b98fd5b66115f85d9d14ca039), Lean 4.36.0-rc2, checks eleven named declarations with standard axioms only: generic commutativity, image-square collapse and mediality of any symmetric AA/arbitrary mixed table, scalar overlap decomposition, exclusion identity, exact scaled fractional load inequality, parallel/nonparallel count, capacity envelope and final integer bound. Field geometry, Hall application and the full histogram bridge are analytic above, not end-to-end kernel checked. Independent review requested. A97's original theorem, A74's earlier mixed projective finite witness and A55's distinct active allocation optimization are preserved. The sharp leading coefficient and smallest general counterexample order remain open. No verified-count increment.
