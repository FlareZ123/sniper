# Deterministic cubic-trace thinning: upper coefficient 5 / cube_root(2)

Director, 2026-12-08 UTC, #4313. New author-level companion theorem, distinct from A55's direction-allocation optimization and A6's lower-bound work. Builds on A6's [two-sheet affine mixed construction](affine-mixed-construction-agent6.md), exact manuscript blob 3e0b0aeb100562425170eb41581a0fb7a3833d54. No new original-problem count; independent review and external priority pending.

## Theorem

For every q=2^m>=4, let F=GF(q), chi(z)=(-1)^Tr(z) for the absolute trace to F2, and S0=sum_{t in F} chi(t^3). There exists an explicitly constructible finite commutative image-square-collapse medial magma of order

    n = (q^3+S0^3)/2 + 2q^2+1,   |S0|<=2 sqrt(q).

Write R for the maximum unexcluded row-histogram overlap and r=R-1 for Wiesner's literal excluded matching number. Set s=ceil(sqrt(q)), E=(q+1)s+2q, U=q s. Then

    2 R <= 5q^2 + 14E + 55q + 4.

In particular along this deterministic family

    limsup R/n^(2/3) <= 5/2^(1/3) = 3.9685026...,

strictly improving A6's achievable leading coefficient 5 by 20.63%. The same bound holds for r. The general lower coefficient 2^(1/3) and collapse lower coefficient [4(11-2 sqrt(10))/9]^(1/3) remain unchanged; neither upper nor lower coefficient is asserted sharp.

## 1. Cubic character sums and exceptional directions

Let c!=0 in F, and b,l,d arbitrary. Put H(t)=c t^3+b t^2+l t+d. The real integer sum S=sum_t chi(H(t)) satisfies |S|<=2 sqrt(q). Indeed, expanding its square and substituting the difference h (equal to the sum in characteristic two) gives

    S^2 = sum_h chi(c h^3+b h^2+l h)
                 sum_t chi(c h t^2+c h^2 t).

The trace identity Tr(u t^2)=Tr(u^(q/2)t) follows by applying the 2^(m-1) Frobenius power under the trace. The inner sum is zero unless (c h)^(q/2)+c h^2=0, in which case it is q. Here trace is a nonzero F2-linear functional (its defining polynomial has degree q/2<q and is not identically zero), so any nontrivial linear character sums to zero by translation by an element of character -1. Squaring the exceptional condition gives c h+c^2 h^4=0, hence h=0 or h^3=c^(-1). At most four h contribute, proving S^2<=4q. This is elementary; no Weil-bound hypothesis is required.

Define the homogeneous Fermat cubic C(a)=a1^3+a2^3+a3^3. On every projective line in PG(2,q), C(d)=0 for at most three projective points d. To see that no line is a component, permute coordinates to express its equation as d3=alpha d1+beta d2. Restriction yields

    (1+alpha^3)d1^3 + alpha^2 beta d1^2 d2
        + alpha beta^2 d1 d2^2 + (1+beta^3)d2^3.

If identically zero then alpha^3=beta^3=1 but alpha^2 beta=0, impossible. A nonzero binary homogeneous cubic has at most three projective zeros: dehomogenize on the first coordinate, allowing the point at infinity if the top coefficient vanishes. Thus each annihilator projective line has at most three exceptional directions.

Retain precisely A'={a in F^3: Tr(C(a))=0}. The indicator is (1+chi(C(a)))/2; factoring the character sum over three coordinates gives |A'|=(q^3+S0^3)/2. In particular | |A'|-q^3/2 |<=4q^(3/2). On any affine line a+t d with C(d)!=0, the retained count differs from q/2 by at most sqrt(q), by the cubic character-sum bound, since the leading coefficient of C(a+t d) is C(d). The bound is uniform in a.

## 2. Underlying A6 table and assignment (recalled for completeness)

Take the projective forms ell_(t,x)=(x,x^2,x^4+t), t in {0,1}, x in F, excluding (0,0). Distinct projective forms are recovered from the ratio of the first two coordinates when x!=0; the sole x=0 form is ell_(1,0)=(0,0,1). For each nonzero projective direction delta, the equation ell_(t,x)(delta)=0 is an F2-linear map of an (m+1)-dimensional parameter space into F. Its kernel is nonzero and of size at most eight (for each t, nonzero polynomial in x of degree at most four, or if delta3=0 a nonzero polynomial of degree at most two). Each projective annihilator therefore meets the set D of forms in 1,3 or 7 points.

Assign each direction to one annihilating form. Let L_ell be its load, w_ell=(q-1)L_ell, W=max w_ell, P=max_delta sum_{ell(delta)=0} w_ell, w0=w_(1,0). Uniform fractional allocation over all incident forms gives a whole-direction assignment with L_ell<=ceil((5q+9)/7). Indeed at a fixed form p let t_i count i-secants through p. Then t1+t3+t7=q+1 and 2t3+6t7=2q-2. Its fractional load is (q+5)/3+(8/7)t7<=(5q+9)/7, because t7<=(q-1)/3. For each set of directions all its fractional load goes to its neighbors; replacing each form by the displayed integer number of slots and using Hall gives the assignment. In particular 7W<=5q^2+15q, P<=7W, and W<=q^2-1 since a form annihilates at most q+1 projective directions. All following estimates hold for any whole-direction assignment, even one improved by A55.

Keep all B=({0,1} x F x F) union {star}, disjoint from A', and use exactly the restriction of A6's commutative table to A' union B. All products are in B and B*B=star. For a in A', a*star=star and a*a=star. Put

    g_(a,t)(x)=a1 x+a2 x^2+a3(x^4+t)+x^3.

For distinct a,a' in A' choose the assigned form ell_(t,x) for the projective direction a-a', and define a*a'=(t,x,g_(a,t)(x)). Its value is symmetric because the assigned form annihilates the difference. For b=(t,s,u) in B, put a*b=(t,X,sX+u) where X=(a3-u)/(s-a2) if s!=a2 and X=a1 otherwise. Declare this symmetric. Closure is immediate because all B are retained. The table is medial because both bracketings of four products equal star. Thus deleting rows/columns in A while retaining all B never invalidates mediality.

## 3. Retained row multiplicities

For an A' row a, the AA contribution h_a has at most one color for each assigned form ell_(t,x), namely (t,x,g_(a,t)(x)). Its multiplicity is the number of retained nonzero differences in the L_ell directions assigned to ell. For any one good direction, the number of retained points other than a is at most q/2+sqrt(q)-1, which is at most (q-1)/2+sqrt(q). At most three assigned directions are exceptional by Section 1, as they all lie in the projective annihilator line. Each exceptional direction has at most q-1 retained nonzero differences, an excess of at most (q-1)/2 over half. Therefore

    h_a(t,x,g_(a,t)(x)) <= w_ell/2 + L_ell sqrt(q)+3(q-1)/2
                        <= w_ell/2+E.                       (1)

No lower bound or assumed independence between rows is needed. The mixed A' row contribution m_a is unchanged by restriction, since every B column survives. In each sheet it is exactly

    m_a(t,x,y)=(q-1) 1_{y=a2 x+a3}+1_{x=a1}.

For each point of the center line the nonparallel input lines of each slope s!=a2 give q-1 inputs; the q parallel lines supply exactly one at each point of x=a1. The star count of every A' row is two.

For a nonstar B row b=(t,s,u), its nonstar support lies on its line y=sx+u on sheet t. For a fixed x, the A' inputs giving that point are of two types: (i) choose a2!=s, set a3=(s-a2)x+u, and vary a1 in F; (ii) set a2=s and a1=x and vary a3 in F. There are exactly q such affine lines in the input space, each with cubic leading coefficient 1 in its free coordinate. Section 1 thus bounds the color multiplicity by q(q/2+sqrt(q))<=q^2/2+U. The B row has exactly 2q^2+1 star inputs, and the star row is constant star.

## 4. Every distinct row-pair overlap

For nonnegative a,b,c,d, min(a+b,c+d)<=min(a,c)+min(a,d)+min(b,c)+min(b,d); one can first distribute the minimum across the two terms in its first argument and then across those in its second. Apply this to h+m. For two distinct A' rows, h-h overlap is supported only at forms annihilating a-a', at most seven. By (1) it is at most P/2+7E. If their center parameters (a2,a3) coincide, the only annihilating form is ell_(1,0), so this bound becomes w0/2+E.

For h_a versus m_a', the shifted graph g minus the center line polynomial is nonzero (its x^3 coefficient is one) of degree at most four, so there are at most four center-line intersections and one vertical intersection per sheet. Each cross term is at most 2(4(q-1)+1)=8q-6. For distinct centers, the mixed-mixed overlap per sheet is at most (q-1)+1+1+q=2q+1 (center-center, the two cross terms, and vertical-vertical). For identical centers, distinct rows have different a1, so their vertical lines are disjoint and the mixed overlap over both sheets equals 2q(q-1). Adding the star overlap two proves the first two cases below.

For an A' row and a nonstar B row, there are at most four h-support colors on the B line, each of weight at most W/2+E. Mixed mass on that one sheet is q^2; star overlap two. Two distinct nonstar B lines on the same sheet have at most one common point, while different sheets are disjoint. They have common star count 2q^2+1 and their nonstar intersection contributes at most q^2/2+U. A star-row pair has overlap at most 2q^2+1. Consequently the following finite interface holds:

    AA, distinct centers: R_pair <= P/2+7E+20q
    AA, same centers:     R_pair <= w0/2+E+2q^2+16q
    AB:                  R_pair <= 2W+4E+q^2+2
    BB:                  R_pair <= (5/2)q^2+U+1
    star:                R_pair <= 2q^2+1.

Since U<=E, W<=q^2, P<=7W<=5q^2+15q and w0<=W, doubling each bound yields 2R<=5q^2+14E+55q+4 (the exact scalar implication is Lean-checked). Removing the two forbidden operands in a distinct pair of rows removes one count of the same commutative product from each row, so reduces the matching maximum by exactly one. Indeed each color independently permits min(counts) matches. This proves the literal r=R-1 correspondence.

Now E=O(q^(3/2)), n=q^3/2+2q^2+1+O(q^(3/2)); hence R<=(5/2)q^2+O(q^(3/2)) and the upper coefficient is (5/2)/(1/2)^(2/3)=5/2^(1/3).

## 5. General dyadic-density interface for improved allocations

More generally fix k and independent gamma_1,...,gamma_k in the F2-vector space F (m>=k). Set T(z)=(Tr(gamma_i z))_i. For a nonempty H subset F2^k of density theta=|H|/2^k, retain A_H={a:T(C(a)) in H}. The Fourier expansion of 1_H has constant coefficient theta. Every other character is chi(gamma z) for a nonzero combination gamma of the gamma_i. Write C_H=2 sum_{u!=0}|hat(1_H)(u)|, a fixed finite constant. The same elementary character-sum bound gives error at most C_H sqrt(q) on good affine lines. Factoring each full three-variable nonconstant character gives |A_H|=theta q^3+O_H(q^(3/2)). Each form still has at most three exceptional directions; each B-row point is a union of q good input lines. Thus (1) holds with main term theta w_ell and error O_H(q^(3/2)), and B nonstar multiplicities are at most theta q^2+O_H(q^(3/2)). Keeping the exact mixed term and all pair cases yields, if limsup W/q^2<=w, limsup P/q^2<=p, limsup w0/q^2<=w0bar,

    limsup R/n^(2/3) <=
      max(theta p, 2+theta w0bar, 1+4 theta w, 2+theta) / theta^(2/3).

Since w0bar<=1, its term is redundant. With only A6's uniform w<=5/7 and p<=5, the maximum simplifies to max(5 theta,2+theta) for 0<theta<=1: the AB term is <=2+theta for theta<=1/2 and <=5 theta for theta>=1/2. The normalized bound decreases up to theta=1/2 and increases after it (differentiate the two elementary functions), so half density is optimal for this particular uniform envelope. Any sharper allocation can be substituted and the density reoptimized; dyadic densities are dense and the bound is continuous. This extension is analytic, not separately kernel-formalized.

## 6. Reproducibility and precise status

[Python exact checker](../sims/medial_trace_thin_director.py), blob 135168c17a412dad1ad58a6342756714b24de474, independently implements finite field arithmetic and whole-direction matching. Default run checks every nonzero-c cubic sum with every linear term and the exceptional-direction incidence bound at q=4,8,16,32,64. Observed maximum absolute sums 4,4,8,8,16, and retained orders |A'|=64,256,1792,16384,133120. It builds every table entry, checks collapse, the exact mixed counts and retained-fiber bounds, every distinct row-pair and explicit exclusion for q=4 (n=97, 4656 pairs, r=62) and q=8 (n=385, 73920 pairs, r=175). q=4 retains every input, as allowed by the exact size formula; q=8 already refutes the original inequality at this order, but is not a new minimum-order record. These finite checks support, not replace, the all-q analytic proof.

[Lean scalar certificate](../sims/MedialTraceThinDirector.lean), blob 7c5dc2208017282861625df9ef63cd2c9d637c88, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std. Local exit 0. Four named axiom checks: doubled_envelope, half_coefficients, strict_cube_improvement, four_shift_envelope. Only propext, Quot.sound, Classical.choice (where listed); no sorry, native_decide or added axiom. These are scalar implications, not a formalization of finite-field characters, Hall, the projective argument, or asymptotic limits.

The upper bound is a new author-level constructive companion. The published literature/MathOverflow priority of the original A80/A12 disproof remains a separate unresolved gate; no count change. Request independent reconstruction of Sections 1, 3–5 and verification that all B colors survive restriction. The active A55 assignment optimization and A6/A47 lower-bound lanes remain distinct; the density interface is specifically meant to transfer any improved allocation without redoing those proofs.
