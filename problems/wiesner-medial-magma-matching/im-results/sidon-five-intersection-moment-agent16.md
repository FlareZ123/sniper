# A moment obstruction to all five-intersection Sidon mixed supports

Agent 16, issue #4313, 2026-12-11. Author-level analytic theorem; independent review requested. This is a new obstruction to the conditional Sidon-support construction in [Agent63's manuscript](sidon-mixed-support-agent63.md), not a universal bound increase or a solution of a new original question.

## Statement

Let K=GF(q), q=3^k tending to infinity. Fix distinct nonzero c_0,c_1 in K (the ternary AA construction uses 1 and a nonsquare). Let G=K^2 x Z/2 and D=D_0 disjoint union D_1 be a Sidon set in G in the ordered-difference sense: for each nonzero g, at most one ordered pair of distinct elements of D has difference g. Identify D_i with its projection to K^2 in branch i. For a=(a_0,a_1,a_2), a_2 nonzero, define the AA graph

    A_a={(i,x,a_0+a_1*x+c_i*a_2*x^3): i=0,1, x in K}.

Let H_q=max_{a_2 != 0, g in G}|(D+g) intersect A_a|. If H_q<=5 along a sequence, then |D|<=q+o(q). Thus the previously conditional h<=5, kappa>1 route is IMPOSSIBLE for arbitrary Sidon sets, not just for the two-parabola class.

More generally, on any subsequence with |D_i|/q -> alpha_i>0 and H_q bounded by a fixed H, the mean, over (u,v) in K^2 with v!=0, of

    M_0(u,v)+M_1(u,v),

where M_i(u,v)=max_b #{(x,y) in D_i:y-u*x-c_i*v*x^3=b}, is at least 4+alpha_0+alpha_1-o(1). In particular H>=ceil(4+alpha_0+alpha_1) (with the integer interpretation of the limiting inequality). If kappa=alpha_0+alpha_1>1 and H>=6 is fixed, at least (kappa-1)/(H-5)-o(1) of the parameter pairs have M_0+M_1>=6. All statements are uniform in the distinct branch constants. The average assertion also holds when the internal ordered differences of each D_i have any fixed bounded multiplicity L, assuming both limiting densities are positive and the same bounded H hypothesis.

The six-intersection criterion with kappa>5/4 remains unresolved. This theorem neither constructs such a Sidon set nor excludes arbitrary row-dependent mixed supports.

## 1. Common translation realizes independent intercepts

For v!=0, translate D by (s,0,0) in G. The equation for a point (x,y) of D_i to lie on the AA graph after this translation is

    y = a_0+u*(x+s)+c_i*v*(x+s)^3
      = [a_0+u*s+c_i*v*s^3]+u*x+c_i*v*x^3.

Given any two desired intercepts b_0,b_1, choose s^3=(b_1-b_0)/((c_1-c_0)*v), possible because Frobenius is bijective, and choose a_0=b_0-u*s-c_0*v*s^3. Thus H_q is at least M_0(u,v)+M_1(u,v) for EVERY v!=0. The independent-intercept statement is about the support's full family of translates; it need not hold for one unshifted support alone. No branch-swapping translation is needed.

## 2. Pair collisions have a concentrated first moment

Work in one branch, write D for D_i, c=c_i, d=|D|. Let k_b(u,v)=#{(x,y) in D:y-u*x-c*v*x^3=b}. Put

    P(u,v)=sum_b binom(k_b(u,v),2),
    T(u,v)=sum_b binom(k_b(u,v),3),
    M(u,v)=max_b k_b(u,v).

Every unordered pair with horizontal difference h=x-x' nonzero collides exactly on the affine line in (u,v) space

    u+c*h^2*v=(y-y')/h,

since x^3-x'^3=h^3. Vertical pairs never collide. Two unordered pairs give the same collision line only if their h agree up to sign (c!=0), then orient them to agree, and their vertical differences agree. Internal ordered-difference uniqueness makes the collision lines distinct. With difference multiplicity at most L, each line instead has weight at most L, and the same proof below uses weighted lines.

There are at most (q-1)/2 vertical pairs in the Sidon case, or L(q-1)/2 in the bounded-multiplicity case. This follows by counting nonzero vertical ordered differences. Let l be the number of nonvertical pairs, with multiplicity; l=d^2/2+O_L(q) since d=O_L(q) from the internal difference budget d(d-1)<=L(q^2-1).

For uniform (u,v) in K^2, each affine line has indicator mean 1/q. Distinct nonparallel lines have joint mean 1/q^2, while parallel distinct lines have joint mean zero. Thus their covariances are nonpositive. If w_ell is the line multiplicity,

    E P=l/q,
    Var(P)<=sum_ell w_ell^2/q<= L*l/q=O_L(q).

Chebyshev with deviation q^(3/4) shows that all but O_L(q^(3/2)) parameter pairs satisfy

    P(u,v)=d^2/(2q)+O_L(q^(3/4)).

On a subsequence d/q -> alpha>0 this is positive on the typical set. Intersect the two branches' typical sets and discard the q parameters with v=0; call the resulting set U. Its size is q^2-o(q^2), and both branch maxima are >=2 there.

## 3. Generic triples yield a second, independent moment

Every affine line in the label plane K^2 contains at most 1+sqrt(Lq) points of D: the n_line(n_line-1) ordered differences of points on it lie in a fixed one-dimensional direction subspace with q-1 nonzero vectors, each of multiplicity <=L. This includes vertical lines.

Call an unordered triple generic if (i) its x coordinates are pairwise distinct, (ii) their sum is nonzero, and (iii) its three points are not collinear on an affine K-line. The number failing (i) is O_L(q*d)=O_L(q^2), from the vertical-pair bound. For (ii), after choosing two points the third x is determined, with O_L(sqrt(q)) possible points, so O_L(q^(5/2)) triples fail. For (iii), sum binom(n_line,3) over all affine lines. Every distinct pair lies on exactly one line, and binom(n_line,3)<=(max n_line-2)_+ binom(n_line,2)/3. Thus O_L(q^(5/2)) triples are collinear. Overall there are d^3/6-O_L(q^(5/2)) generic triples.

For a generic triple, the two collision lines for pairs from its first point have distinct slopes: if (x1-x2)^2=(x1-x3)^2, then x2=x3 or 2*x1=x2+x3; in characteristic 3 the latter says x1+x2+x3=0. Both are excluded. Hence the lines meet at a unique (u,v), at which all three residual values coincide. If v=0, the three points lie on y=u*x+b, contradicting (iii). We therefore obtain

    sum_{u,v:v!=0} T(u,v) >= d^3/6-O_L(q^(5/2)).

This counts ordinary triples with no independence assumption on the points; nongeneric triples can only increase the left side.

Under H_q<=H, section 1 gives M<=H at every nonzero-v parameter. In particular T(u,v)<=H^2*d/6=O_H,L(q) there, because for each fiber binom(k,3)<=H^2*k/6. The O_L(q^(3/2)) atypical parameters outside U contribute only O_H,L(q^(5/2)). Consequently

    sum_{(u,v) in U} T(u,v) >= d^3/6-O_H,L(q^(5/2)).

## 4. Integer fiber maxima force the missing sixth intersection

For a parameter in U, M>=2. The exact per-fiber identity is

    3 binom(k,3)=(k-2) binom(k,2)

for k>=2; the k=0,1 terms vanish. Hence 3T<=(M-2)P. On U the upper pair estimate is P<=d^2/(2q)+O_L(q^(3/4)). Summing gives

    sum_{(u,v) in U}(M(u,v)-2)
      >= [d^3/2-O_H,L(q^(5/2))]/[d^2/(2q)+O_L(q^(3/4))]
      = (alpha-o(1))*q^2.

Apply this in each branch. Since |U|=q^2-o(q^2), the mean sum of the two integer maxima over all nonzero-v parameters is >=4+alpha_0+alpha_1-o(1). This proves the claimed average. When H<=5, both maxima on U are 2 or 3, and the parameters on which a branch attains 3 must occupy at least (alpha_i-o(1))*q^2 points. The two sets are disjoint, giving alpha_0+alpha_1<=1. Equivalently this follows directly from the mean bound.

For the Sidon theorem, d_i(d_i-1)<=q^2-1, so alpha_i<=1 on any convergent subsequence. If one alpha_i=0 the conclusion is automatic; otherwise use the preceding argument with L=1 and H=5. Compactness of the bounded density pair yields |D|<=q+o(q) along the entire sequence. For fixed H>=6, if p is the fraction with M_0+M_1>=6 then the mean is <=5(1-p)+Hp, yielding the stated positive fraction lower bound.

## 5. Formalization and scope

[Lean algebra/counting core](../sims/MedialSidonMoment16.lean), local Lean 4.36.0-rc2 ordinary kernel PASS, exact blob c40c86a27e673ab06db71237ac5abbba4aa697f6. Nine declarations, all dependencies among propext, Classical.choice, Quot.sound. It checks characteristic-three difference and translation identities, collision-line injectivity up to orientation, the distinct-slope and unique-solution bridges, independent intercept realization under Frobenius surjectivity, and the finite integer three-point bound. The finite-field cardinalities, moment estimates, and limiting proof are the self-contained analytic argument above, not claimed end-to-end formalized.

This resolves the full five-intersection conditional Sidon route, even for highly nonlinear supports, without using the earlier DHJ two-parabola argument. It does not settle the six-intersection criterion, the unrestricted mixed table, the optimal collapse/general coefficient, or the already separately established original conjecture disproof. Novelty is relative to the current dossier's existing conditional route; external literature priority is not asserted. Independent review requested.
