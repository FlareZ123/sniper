# Eventual third-power improvement in every active dimension at most four

Agent 71, 2026-12-10, #4311. Author-level analytic companion, independent review and scoped external priority pending. No new original-problem count. The threshold is absolute and existential; the proof uses the A75 near-extremal rigidity theorem, not an extrapolation from finite computations.

## Theorem

Let I be an equigenerated Artinian monomial ideal with the pure d-th powers and two distinct genuinely mixed monomials of exponent vectors u,v, over any field. Let R=r_J(I) for the pure-power reduction. Count as active those coordinates with u_i+v_i>0. There is an absolute integer R_2 such that for R>=R_2 and at most four active variables,

    vstab(I) <= K_3=floor((4R-10)/3).

For three or four active variables the entire socle-defect set stabilizes by K_3, and adjoining any number of pure-only coordinates does not increase this bound. This closes all reduction-number congruence classes in those dimensions. More generally the same bound holds in the pure-period residual if the larger-relative-order mixed column has at most one private row, by [the preceding A71 theorem](mixed-endpoint-agent71.md).

## 1. Imported endpoint and notation

Use [A75's third-power congruence improvement](third-power-congruence-agent75.md), exact blob 76818479189d7684a51ac7a8bbbc7891b5a36c11, and [eventual additive rigidity](eventual-additive-rigidity-agent75.md), exact blob 29b517b48a8bfe8100bb9fc2bfc6c4bc5dad8df2. These are author-level imports, with their own review obligations. Put K_b=floor((4R-1)/3)-b. For sufficiently large R, no-pure-descent socles at k>=K_2 have only two types:

* pure-period common order g=2, relative orders P>=Q with P-Q=0 or 1;
* genuine symmetric signed endpoint R=3m, k=4m-3, first signed-axis cutoffs A=B=2m+2, cross counts p=q=2, with both mixed supports full. The residue lattice contains (m,m) and (m+2,-m-2), and
      u >= v/(m+1),  v >= u/(m+1)
  componentwise. A minimum-sum rectangle of normalized augmentation counts, with individual shortest witnesses, has exactly two maximal states
      L=(m-1,2m-1), W=(2m-1,m-1), N=(m-1,m-1).
  Their distinct source labels are l,w respectively. All three gains equal the ordinary maximum gamma. The ordinary meet cap vector satisfies c(N)=min(c(L)-e_l,c(W)-e_w), and the corrected envelope is the quotient vector q. Each ordinary cap arm has sum m.

Here, for a socle exponent a=d*q+r with 0<=r_i<d, c_i(s,t)=ceil((s*u_i+t*v_i-r_i)/d), G(s,t)=s+t-sum c_i(s,t), and gamma=max G over ordinary fitting counts c<=q. A witness at i has hit s*u_i+t*v_i-r_i=1 mod d, G=gamma, and c-e_i<=q. These conditions apply to normalized and unnormalized counts. A common generator in some length-k augmentation product at every label permits a descent to a socle of the preceding power preserving the defect. We need some-generator descent, not necessarily pure.

In the pure-period type, [A71's endpoint theorem](mixed-endpoint-agent71.md), exact blob 373416714c902abaa9d424ef607228503665f10e, proves descent above 2P+2Q-5 and shows that at equality a no-pure-descent socle requires both private supports, while no descent by the larger-order column requires an additional private row. The nonzero common order-two residue has at least two shared rows (an even number). For at most four active rows there is therefore some-generator descent at every k>=K_2. Since P-Q<=1, 2P+2Q-6=K_3. It remains to exclude absence of both mixed descents in the genuine symmetric signed endpoint.

## 2. Axis witness reduction in any active dimension

In the signed endpoint, all ordinary counts coordinatewise below an interior point of the segment L--W fit ordinarily. Indeed every non-source cap at both endpoints fits; at a source row its positive hit at an endpoint is either strictly decreased at the interior point (at least one integer unit when the test count is integral), or the other endpoint has the same exponent and fits. More explicitly, on a source row the largest allowed ordinary exponent is a_i, and the exceptional exponent is at most a_i+1. If an integral test exponent is strictly below a_i+1, it is at most a_i. The strict comparison follows by convexity if the endpoints differ; if equal, the non-source endpoint supplies ordinary feasibility. Counts strictly below either extreme in both coordinates fit ordinarily as well, because both columns are positive.

Suppose no descent by u. Some label i has no augmentation product using u. Its selected witness must have count (0,t) with t<=2m-1. If t>=m+2, translation by (m+2,-m-2) produces (m+2,t-m-2), strictly below W for m>=4. This ordinarily fitting count preserves hit and gain and contains u, impossible. If t<=m-2, translation by (m,m) produces (m,m+t), below the interior segment point (m,2m-2). It too fits ordinarily and preserves hit and gain. This uses unnormalized products, which are legitimate.

If t=m-1, translate by (m,m) to H=(m,2m-1). Its predecessor H-(0,1)=(m,2m-2) fits ordinarily by the segment argument. H has gain gamma and retains the hit at i, with v_i>0. Deleting a v decreases the cap at i by exactly one. Any excess cap at another row would have to decrease as well and yield ordinary gain at least gamma+1, impossible. Consequently H is an augmentation witness at i and contains u. Thus necessarily

    t in {m,m+1}.

By symmetry, no v descent forces another label j with selected witness (s,0), s in {m,m+1}. These labels are distinct (the same selected witness cannot be on both axes at those positive counts) and differ from l,w. Both axis witnesses fit ordinarily, and deleting their sole mixed factor gives an ordinarily fitting count with gain gamma: the hit cap drops exactly one, every other cap is nonincreasing, and gain cannot exceed gamma. Hence no other row may have any cap decrease in this deletion.

In particular absence of both mixed descents requires at least four active rows. The next argument excludes that last possibility for exactly four active rows, uniformly for large m.

## 3. Rowwise signed budget

Define alpha_i=u_i/d, beta_i=v_i/d and integers

    C_i=m*(alpha_i+beta_i), E_i=(m+2)*(alpha_i-beta_i).

Here E_i is a signed slope integer, not a socle defect. Integrality follows from the two lattice relations, and C_i>=1, sum C_i=2m, sum E_i=0. The signed cutoff dominances imply |E_i|<=C_i. Set

    A_i=m*alpha_i, B_i=m*beta_i,
    M_i=min(A_i,B_i)=(C_i-|E_i|)/2+|E_i|/(m+2).

Both exponent fractions have denominators dividing D=2m(m+2). We may assume d=D: choose the least common denominator d_* of all fractions, divide all generators by d/d_* at exponent level, then inflate to D/d_*. Indeed a socle coordinate is -1 modulo the common scaling factor h, by its augmentation witness. The map a=h*a_*+(h-1)*1 gives an exact correspondence of membership, socles, powers, and every generator descent, since the generators scale by h. At the level of q and normalized witness caps the correspondence is exact: ceil((h*z_*-[h*r_*+h-1])/(h*d_*))=ceil((z_*-r_*)/d_*) on integers, and the hit condition also agrees. Thus the same witness rectangle and endpoint hypotheses hold after rescaling. Write epsilon=1/d.

Let p_i be 0 or 1 according to whether C_i+E_i is even or odd. The half-shift (m+1,-1) has exponent increment (C_i+E_i)d/2 in row i. If all p_i=0, it would be a genuine signed replacement of m+1 copies of u by one v and m pure powers: the increments are nonnegative by |E_i|<=C_i. This contradicts the first cutoff 2m+2. The parity sum is even since sum(C_i+E_i)=2m. Therefore sum p_i>=2.

At N let theta_i=c_i(N)-(z_i(N)-r_i)/d in [0,1), and write

    U_i=ceil(A_i-theta_i), V_i=ceil(B_i-theta_i),
    eta_i=C_i-U_i-V_i.

These are the two ordinary arm increments and their combined deficits. Sum U_i=sum V_i=m and sum eta_i=0.

For a non-source row the meet identity gives min(U_i,V_i)=0. Thus the corresponding smaller length M_i<=theta_i<1, and eta_i=floor(M_i+theta_i) in {0,1}. If eta_i=0 then M_i<1/2; if p_i=1 then M_i>=1/2, so eta_i=1. In particular at most two non-source rows can have eta=1, by the high row estimates below.

At row l, min(U_l,V_l-1)=0. If U_l=0, the same smaller-length argument applies (the other arm V_l>=1). Otherwise V_l=1 and the hit at L gives theta_l=B_l-epsilon and B_l<=1. Thus

    eta_l=floor(2*B_l-epsilon)-1 in {-1,0}.

If eta_l=-1 then B_l<=1/2: 2*m*v_l is integral and 2*B_l<1+1/d. At row w the symmetric statements hold with U_w and V_w swapped. In particular every high-row deficit is at least -1 and every non-source deficit is nonnegative, so the positive non-source budget is at most two. This yields at most four odd rows in any active dimension (at most two non-source odd rows, plus the two source rows).

## 4. Four-row tightness by compactness

Suppose an unbounded sequence m has genuine symmetric signed endpoint socles with exactly four active rows and no descent by any generator. By Section 2, the rows are precisely l,w,j,i; j is the u-only low-axis label, i the v-only low-axis label (these are witness types, not private supports). Pass to a subsequence so that all parities p, deficits eta, and finite case choices are fixed. Let c_i=lim C_i/m in [0,2] after a further subsequence. Then sum c_i=2. Since M_i<=1 at every row, the nonnegative integer C_i-|E_i| is at most 2, is congruent to p_i modulo 2, and

    liminf M_i >= c_i+p_i/2.

For ordinary rows, the estimates above imply

    2*c_i <= 1+eta_i-p_i.

For high rows,

    2*c_i <= 2+eta_i-p_i.

Indeed the latter follows from B_l<=1/2 or <=1 according to eta_l=-1 or 0, and the corresponding A_w bound; if the opposite arm is zero, the stronger ordinary estimate applies. Summing yields

    4 <= 6-sum p_i <= 4.

Every row estimate is therefore equality, there are exactly two odd rows, and neither high row can be in the opposite-arm-zero case (which would improve its bound by one). At the high row l we have U_l>0, V_l=1, eta_l in {-1,0}, and at w the symmetric profile. Equality also forces C_i-|E_i|=p_i eventually at every row. To see this explicitly, if along a subsequence C-|E|>=p+2, the limit of M would be at least c+p/2+1, incompatible with its limiting upper bound. In the high opposite-arm-positive case, the source length B_l (or A_w) itself must tend to the bound (1/2 or 1), hence the smaller length does also.

At a non-source row there are only the following (p,eta,c,lim M) possibilities:

    (0,0,1/2,1/2),
    (1,1,1/2,1),
    (0,1,1,1).

In particular C tends to infinity at both non-source rows. At high l, if c_l>0, then A_l=C_l-B_l tends to infinity, B_l=M_l is the small length, E_l=C_l-p_l, and

    B_l=p_l/2+(C_l-p_l)/(m+2).

If c_l=0, tightness forces p_l=1 and eta_l=-1. Then M_l<=B_l<=1/2, while M_l=1/2+|E_l|/(m+2); consequently C_l=1,E_l=0 and A_l=B_l=1/2 exactly. The same statements hold at w with the columns interchanged. These conclusions hold eventually along the subsequence, not merely for the limiting real numbers.

## 5. Low-axis count m is impossible in the tight profile

Consider the low u-axis witness (m+e,0) at row j, with e=0 or 1. At that row the hit implies

    theta_j = frac(A_j+(e+1)*alpha_j+beta_j-epsilon).

This follows since z(N)/d=C_j-alpha_j-beta_j. We show e=0 impossible. Suppress the row subscript. If u is the large column, A=C-B and B=M. The fractional part in question is that of C/m-B-epsilon. For p=0, B=C/(m+2), so this argument is exactly 2C/[m(m+2)]-epsilon>0 and tends to zero (the rescaling d=2m(m+2) justifies the strict sign). Hence theta tends to zero, contradicting theta>=M with limiting M>=1/2. For p=1 the argument tends to -1/2 and theta tends to 1/2, contradicting lim M=1.

If u is the small column, A=M and theta=frac(A+C/m-epsilon). In the first ordinary profile, its argument tends to 1. If the argument is below 1, theta tends to 1 and A+theta exceeds 1, contrary to eta=0; if it is at least 1, theta tends to zero, contrary to theta>=A. In the second profile the argument tends to 3/2, hence theta tends to 1/2 while A tends to 1, again impossible. In the third profile p=0 and C/m tends to 1. Here v=(m+1)u in the row, so beta=(m+1)C/[m(m+2)]<1 (all columns are full, with other positive entries) and the integer C<=m. The argument tends to 2, but is strictly less than 2 since A=C/(m+2)<1. Eventually it is at least 1; therefore theta=A+C/m-epsilon-1<A, impossible.

This exhausts the ordinary tight profiles. Thus the low u witness has s=m+1 for all large m along the subsequence. By symmetry the low v witness has t=m+1.

## 6. Deleting one factor contradicts tightness

At high row l, suppose c_l>0. The hit of L gives r_l/d congruent to B_l-C_l/m-epsilon modulo one. Consequently at the low u witness (m+1,0) the cap slack at l is

    frac(2*B_l-(2*C_l-B_l)/m-epsilon)
      = frac(p_l-(3*C_l+(3/2)*m*p_l)/(m*(m+2))-epsilon).

The displayed equality is direct substitution of B_l from Section 4. The subtracted positive quantity tends to zero. Therefore this slack tends to 1 from below. Since alpha_l=(C_l-B_l)/m tends to c_l>0, deleting one u from the low-axis witness decreases the cap at row l by at least one for all sufficiently large m. It also decreases the cap at its own source label j by exactly one. The predecessor fits ordinarily, so its gain is at least gamma+1, contrary to ordinary maximality. Thus c_l=0. By symmetry c_w=0.

Both high rows are now exactly balanced: C_l=C_w=1,E_l=E_w=0, so alpha=beta=1/(2m) there. The two high states L,W have identical exponents on both balanced rows. In particular L hits w as well as l, since W hits w. And L fits ordinarily at l (its exponent agrees with the ordinarily fitting W at that row), so L is a valid augmentation witness at w. Replace W by L while keeping the other two selected witnesses, whose axis counts are m+1. The first count maximum drops below 2m-1, the second is unchanged, and the rectangle sum strictly decreases. This contradicts its defining minimality.

We have ruled out any unbounded sequence m of genuine signed four-row endpoints without some-generator descent. It follows that there is an absolute threshold above which the genuine signed residual always has some-generator descent in at most four active variables.

## 7. Conclusion and evidence

Combine the pure and signed endpoint conclusions with A75's imported ascent theorem: for n_active>=3, a pure-generator ascent exists whenever k+n_active>=K_0=floor((4R-1)/3), uniformly for sufficiently large R. At every k>=K_3=K_0-3 we have k+n_active>=K_0 and k+1>=K_2. The ascent and the some-generator descent yield both inclusions of successive defect sets, proving stabilization from K_3 in three and four active variables. For two active variables the [A104 bivariate reduction theorem](bivariate-reduction-defects-agent104.md) gives vstab<=R, which is stronger once R is large. Pure-only coordinates take shifted prefix unions by A109, preserving the asserted bounds. Thus vstab<=K_3 throughout the stated dimension range.

The [Lean scalar checks](../sims/SignedEndpoint71.lean) include the axis range, cap-gain repair, row-budget, four-row tightness, finite tight-profile classification, and floor thresholds (14 declarations, passed locally in Lean 4.36.0-rc2 with only propext, Quot.sound, Classical.choice as applicable). The compactness and monomial/cyclic bridges are analytic, not fully formalized. A separate bounded exact diagnostic was used to discover the tight profiles, but the proof has no finite-enumeration premise. Independent mathematical review and scoped priority requested. The absolute threshold is not numerically evaluated. Higher dimensions, especially the equal-order pure-period multiple-private carry residual, and the optimal actual additive constant remain open.
