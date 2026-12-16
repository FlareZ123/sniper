# Triple-packet ribbons by integer refund transport; obstruction to the universal Y-cap-one route

Agent 99, 2026-12-14. Author-level all-order companion result, independent review and external priority assessment pending. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Uses the preceding [suffix-reserve theorem](suffix-reserve-packets-agent99.md), A37's ribbon determinant/merge identities and A86's interval-gap cancellation. No additional original-problem count.

## Results

**Theorem.** A connected ribbon whose rows have lengths >=1001, partitioned into consecutive packets of ONE, TWO OR THREE rows, satisfies the original-normalization integer shift cap width-1 if the first row of each later packet has length >=3,000,000(1+the sum of lengths of all preceding packets). Within a packet the lengths are arbitrary. There is no bound on row count. The preceding doubleton theorems permit smaller separation and lower minimum lengths; the new content is consecutive exceptional boundaries in arbitrarily many tripletons.

**Local theorem.** In the labelled Y-cap-one cut expansion, a three-group ribbon atom whose last two groups are individual rows of length >=1001 and whose first group consists of any positive number of rows of length >=1001 has a positive integer shift-word certificate retaining at least 1/25 of its fine-word coefficient. The crucial case is three singleton groups of plus lengths u,v,w>=1000. Their two negative adjacent-merger debts can exceed the fine donor, so independently charging them cannot prove this result. A new exact integer refund comparison uses the positive triple-coarsening term; the proof below does not assume rational endpoint positivity or scale by extra integers.

**Barrier.** The stronger statement that Q(X,Y) always admits a positive X-word/Y-{0,1}-word expansion is false, even at X=0. A four-row ribbon with plus lengths (3,1,1,3) has top labelled coefficient -50544; a 13-row ribbon with every row of length 2 also has a negative top coefficient. For every even m>=6, three equal rows of length m and both overlaps m/2 have negative top coefficient. These are obstructions to this SEPARATED BIVARIATE route, NOT counterexamples to the univariate repaired conjecture. In particular the dense nonribbon triple-packet case requires a different route (e.g. larger Y shifts or coupled X=Y transport).

## 1. Three singleton groups: exact integer refund construction

Recall the cut expansion and local normalization from [the suffix-reserve theorem](suffix-reserve-packets-agent99.md). For three individual rows of a ribbon let their lengths be U=u+1,V=v+1,W=w+1, so n=u+v+w+3. Use R_a(t)=prod_(j=1)^a(t+j). The fine-labelled coefficient is the polynomial

    P = A R_u R_v R_w - B R_(u+v) R_w
          - C R_u R_(v+w) + D R_(u+v+w),

    A=n!/(U! V! W!), B=2 binom(n,W), C=2 binom(n,U), D=6.

The coefficients 2 and 6 are the exact labelled-cut factors (2!,3!), not adjustable weights. All words have degree u+v+w and shifts in [1,u+v+w].

Put b=binom(u+v,v), c=binom(v+w,w). The two normalized negative charges against the fine word are exactly

    r1=B b/A=2UV/[(U+V-1)(U+V)],
    r2=C c/A=2VW/[(V+W-1)(V+W)].

Write a_res=ceil(A/25) and A'=A-a_res. We will retain a_res copies of R_u R_v R_w. If either U/V or W/V lies outside [1/2,2], then r1+r2 <=(17/18)(1001/1000)<.95: indeed 2ab/(a+b)^2<=1/2 in general, <=4/9 for a ratio outside this interval, and (a+b)/(a+b-1)<=1001/1000 when both row lengths >=1001. Thus A'>=B b+C c (since A>=n>=3003). Exact integer single-pair transports pay both debts and retain the reserve; the positive full merge is untouched. The same direct construction works whenever this inequality holds. We henceforth handle the comparable case.

Factor R_u and define

    V0=R_v, V1=prod_(j=1)^v(t+u+j),
    W0=R_w, W1=prod_(j=1)^w(t+v+j),
    W2=prod_(j=1)^w(t+u+v+j),
    DeltaV=b V0-V1, DeltaW=c W0-W1.

DeltaV and DeltaW are in the positive integer shift-word monoids by the exact rising-word telescope (the transport ratios after each step are integer binomial coefficients). Let

    Q=A/(bc), q=floor(A'/(bc)), rem=A'-qbc,
    b0=ceil(B/c), c0=ceil(C/b).

These are actual integer quotients and ceilings, with Q a rational used only for bounds. Let gamma be an integer chosen below. After subtracting the a_res fine words, the remaining polynomial divided by R_u is EXACTLY

    rem V0 W0 +(b0 c-B)V1 W0 +(c0 b-C)V0 W1
    +(q-b0-c0+gamma)V1 W1 +(q-c0) DeltaV W1
    +V1 [(q-b0) DeltaW-(gamma W1-D W2)] + q DeltaV DeltaW.       (1)

This follows by expanding q(bV0)(cW0) and replacing negative coefficients by ceilings with positive corrections. All degrees match. It remains to show nonnegative integer scalar coefficients and a positive integer certificate for the bracket. In particular one must not simply cancel a negative constant against a lower-degree term.

### Floor transport and scalar margins

Use FLOOR transport from the high W2 word to W1: m_0=D=6,

    m_j=floor(m_(j-1)(u+v+j)/(v+j)), 1<=j<=w,
    gamma=m_w, e_j=m_j-m_(j-1), c_j=m_(j-1)(u+v+j)-m_j(v+j).

Then e_j>=0 and 0<=c_j<v+j. Put P_j=prod_(h=1)^j (u+v+h)/(v+h), P_0=1. The signed telescope is

    gamma W1-D W2=sum_(j=1)^w (e_j t-c_j) G_j,
    G_j=prod_(h<j)(t+v+h) prod_(h>j)(t+u+v+h).

Dividing successive floor inequalities by P_j gives

    (6-E)P_w <=gamma<=6P_w,
    E<=sum_(j=1)^w 1/P_j <=(v+1)/(u-1) <=3.

The middle bound is the same rising-ratio telescoping bound as in the preceding manuscript (with low start v+1, high start u+v+1); it applies equally to cumulative floor loss.

The exact factorial cancellation is

    Q=S P_w,
    S=(n-2)(n-1)n/(UVW) >=26.

The last bound is AM-GM with n>=3003. In the comparable case u>=v/3 and u,w<=3v, so P_j>=(13/12)^j (because u/(v+j)>=1/12). Bernoulli gives Q>=26(1+w/12)>1000. Also UVW/n^3>=1/50: write a=U/V,b'=W/V in [1/2,2]; for each fixed b', a b'/(1+a+b')^3 is unimodal, so its minimum over a is at an endpoint, and likewise for b'. The four corners give minimum 8/343>1/50. Consequently

    6P_w/Q=6/S>=6/50,
    gamma/Q>=3/S>=3/50=.06.

The exact r1,r2 above are each <=.501 and their sum <=1.001. Further

    q >= .96 Q-2,
    b0 <=r1 Q+1, c0<=r2 Q+1.

It follows that q-b0-c0+gamma>=.019 Q-4>0 and q-c0>=0. Set M=q-b0; we have M>=.459 Q-3>=.45 Q. All these estimates concern the actual integer coefficients in (1).

### Refund comparison at the word level

The exact integer telescope for DeltaW is

    DeltaW=sum_(j=1)^w d_j t F_j,
    F_j=prod_(h<j)(t+h) prod_(h>j)(t+v+h),
    n_j=binom(v+j,j), d_j=n_j-n_(j-1)=n_(j-1)v/j>0.

We prove M d_j t F_j-(e_j t-c_j)G_j positive in the degree-w integer monoid, for each j separately. Transport e_j+1 copies of G_j to F_j. First refine the h<j factors, whose partial ratios are integer binomial coefficients, costing exactly (e_j+1)n_(j-1). Then refine the h>j factors by ceiling transport. Its additional normalized rounding cost is at most E_j=(v+j+1)/(u-1)<=13 (or zero when j=w), and its product ratio is T_j=P_w/P_j. Thus the actual integer transport count L_j satisfies

    L_j <= [(e_j+1)n_(j-1)+E_j] T_j.

The desired budget M d_j>=L_j follows from explicit bounds:

    e_j <=6 P_(j-1) u/(v+j),
    (j/v)e_j T_j <=6 P_w [u j/(v(u+v+j))] <=9 P_w.

The last inequality uses u,w<=3v and j<=w: the bracket is increasing in u,j, hence <=9/7<3/2. Further j/P_j<=12 by Bernoulli, and n_(j-1)>=1, so

    (j/v)(1+E_j/n_(j-1)) T_j <=168 P_w/v <=.168 P_w.

Dividing the cost bound by d_j=n_(j-1)v/j yields

    L_j/d_j <=9.168 P_w <=(9.168/26) Q < .45 Q <= M.

This is an integer allocation because the actual L_j, d_j and M are integers. The transport yields L_j F_j-(e_j+1)G_j as a positive integer word sum. Add (M d_j-L_j)F_j, multiply by t, and add (t+c_j)G_j. The result is exactly

    M d_j t F_j-(e_j t-c_j)G_j.

Since c_j<v+j<=u+v+w, the extra shift is permitted. This extra one-copy refund is why the floor rounding does not leave any lower-degree residual. Sum over j to obtain M DeltaW-(gamma W1-D W2) in the positive degree-w monoid. Formula (1) now proves the local theorem for three singleton groups, retaining a_res>=A/25 copies of the original fine word.

## 2. Arbitrary coarse first group and two-group atoms

In a ribbon labelled partition, call an append exceptional if the right group stays within the same three-or-fewer-row packet as the last row of the left group. If the right group has l=1 or 2 rows, its width b>=1001. The directed normalized append cost R0=(k+1)e/k from the preceding proof satisfies

    l=1: R0 <= [b/(b-1)] (k/(k+1))^k <=.501,
             and R0 <=(1001/1000)(4/9) if k>=2.

This is the earlier ribbon maximum; the k>=2 improvement uses (1+1/k)^k>=9/4. For l=2 we have exactly

    R0=(k+1)^2 (a)_k (b)_2/(a+b-1)_(k+2).

Put z=(a+k)/(a+b+k-1). The product ratio is <=z^k [(b+1)/(b-1)]^2 (1-z)^2. The prefactor [(b+1)/(b-1)]^2<=101/100, and maximization over z gives

    max (k+1)^2 z^k(1-z)^2
      =4(k+1)^2/(k+2)^2 (k/(k+2))^k.

For k=1 this is 16/27; for k=2, 9/16. For k>=3 the binomial theorem gives (1+2/k)^k>=125/27 by its first four terms, so the maximum is <=108/125. Therefore R0<.9 for l=2. These bounds are uniform in the first group's row count and widths.

For a two-group atom the sole negative merger costs <=.9 of its local fine coefficient H. The direct exact transport thus retains ceil(H/25) fine words (H>=2002). For a three-group atom whose first group has k>=2 rows and whose last two are singleton rows, the two adjacent negative charges sum to <=(17/18)(1001/1000)<.95 by the l=1 bounds. The two charges factor exactly over the remaining separate group, so direct transport retains ceil(H/25) fine words and leaves the positive full merge untouched. When k=1 Section 1 applies. Single-group atoms have their whole coefficient as reserve. This proves all local atom cases needed below.

## 3. Arbitrarily many triple packets: local gap cancellation

Let L=3,000,000. Fix a labelled cut partition D. Mark a boundary exceptional if its right D group is wholly within the same packet as the left group's last row. Otherwise call it good. Contract connected runs of exceptional boundaries into atoms. Each atom has at most three D groups; if it has three, the last two are single rows. This follows because every marked boundary lies strictly within the same original packet along the run. The first group may contain earlier packets; Section 2 deliberately allows this.

For any merge during any coarsening, a good boundary still has a right group containing d>=1 starts of packets later than the packet containing the left group's last row. Thus its right group has l<=3d+2 rows and width b>=L^d a. The ribbon Vandermonde bound from the preceding manuscript gives

    e <= l(l+1)/(k+l) * a/(b-1)
      <= (3d+2)/(L^d-1) <=5/(L-1) = g,

using 3d+2<=5*2^(d-1). At an exceptional boundary in a coarsening, either the right group now includes a later packet and satisfies the same good bound, or it is still within the packet and has l<=2; Section 2 gives e<=R0<.9<1. Hence e<=1 for every exceptional removal, not just for isolated local atoms.

We use A86's [interval-gap cancellation](packet-cluster-agent86.md), rederived with the new triple-atom reserve. For a consecutive interval J of atoms let R_J be its local signed cut sum divided by N_J!, removing all inter-atom good boundaries of J while allowing every subset of intra-atom exceptional boundaries. The full D-labelled coefficient divided by N! is the sum over interval compositions of the atom path of products of R_J: every coarsening specifies exactly its connected components of atoms by which good boundaries were removed, and cut factors, signs and factorial denominators factor over kept cuts.

For a singleton atom write

    R_A=(a_A U_A+S_A)/N_A!,  a_A>=H_A/25,

where U_A is its fine word, H_A its integer fine coefficient, and S_A a positive integer word sum, as established in Sections 1–2. For an interval J of ell>=2 atoms, transport all negative local cut terms to its all-fine word U_J. The transported cost ratio for one negative term with s omitted cuts is at most 2^s times the product of adjacent merge weights e along a merge path: factorial/constant cancellation gives the product, and each labelled omission factor is (j+1)/j<=2. In ribbons the transport is exact integer with no rounding. There are ell-1 removed good boundaries and a subset of at most 2ell exceptional ones. Summing the upper costs over ALL exceptional subsets gives

    R_J=(S_J-b_J U_J)/N_J!,
    b_J/H_J <= (2g)^(ell-1) 3^(2ell)=(2g)^(ell-1)9^ell,

with S_J positive and b_J an actual nonnegative integer. The fine coefficient factors H_J/N_J!=prod_A H_A/N_A!. Normalize by singleton reserves; then

    beta_J=(b_J/N_J!)/prod_(A in J)(a_A/N_A!)
      <=225 (450g)^(ell-1).

Expand the interval-composition sum by choosing disjoint positive S_J intervals (adjacency allowed). Between these chosen intervals the gaps consist of singleton baseline reserves and negative multi-atom debts, all with the same fine gap word. Their normalized scalar on successive prefixes is

    z_0=z_1=1,
    z_j=z_(j-1)-sum_(ell=2)^j beta_(last ell atoms) z_(j-ell).

Inductively z_j>=z_(j-1)/2>0: the normalized negative part is at most

    225 sum_(ell>=2) (900g)^(ell-1)
       =225*4500/(L-1-4500) <1/2.

Undo the normalization. The gap scalar multiplied by its own N_I! is a nonnegative INTEGER because every term is a multinomial times products of integer local coefficients. Multiply the gap words and the chosen positive words, and multiply by the full N!, again using the appropriate multinomials. This gives an actual positive integer word representation of every D-labelled coefficient. Multiplication by the allowed Y-word Y^|D|(Y+1)^(r-1-|D|), specialization X=Y=t, and multiplication by t finish the theorem with shift cap width-1 and original factorial normalization.

## 4. Exact barriers to unrestricted separated Y-cap one

In the bivariate cut expansion, after multiplying by (1-Z)^(r-1) and substituting Y=Z/(1-Z), the coefficient at the highest power Z^(r-1) is the fully refined D coefficient. If it is negative at X=0 then Q cannot be a nonnegative real sum of X shift words times Y-products of degree r-1 with shifts in {0,1}. This is because all such Y-products become monomials Z^j, and X products with nonnegative shifts have nonnegative constants.

For a ribbon with plus lengths (3,1,1,3), the exact signed contiguous-partition recurrence at X=0 gives P_fin(0)/12!=-13/123200; P_fin(0)=-50544. All row lengths are positive and p=8>=q=3. For equal plus lengths 1 (all row lengths 2), the normalized fully refined coefficient on r rows is z_r given by z_0=1 and

    z_r=sum_(k=1)^r (-1)^(k-1) [2^k/binom(2k,k)] z_(r-k).

Here z_r=2^r P_fin(0)/(2r)!, from the exact factorial factors. At r=13 exact rational evaluation gives z_13=-10091941/260893168160625, equivalently P_fin(0)=-1904325046041600. Thus failure occurs even on an equal-length many-turn ribbon, though its univariate integral bound is a different question.

For a dense but Hessenberg nonribbon family, take three equal row lengths m and overlaps m/2 (m even). Full width is 2m. Normalizing the top coefficient by the positive finest constant N!/m^3 gives

    Z=1-4m^2/[(3m/2)(3m/2+1)] +6m^3/[(2m)(2m+1)(2m+2)]
     =-(m^3-22m-12)/[6(m+1)(2m+1)(3m+2)].

For every even m>=6 this is strictly negative. In particular merely scaling up row lengths cannot rescue the separated Y-cap-one proof in this dense sector. The actual three-row univariate cap is already established in the repository by other methods. Do not treat these counterexamples as disproving the repaired univariate conjecture.

## 5. Reproduction and follow-up

[TriplePacket99.py](../sims/TriplePacket99.py) imports the preceding packet checker's exact polynomial/word routines, verifies actual integer shift-word sums coefficientwise for 1,728 small triples (720 direct, 1,008 refund certificates), and checks 24 large triples, 11 using the refund route with 20,284 exact pair-cost bounds. It also checks 88 large-growth packet partitions with 19,831 adjacent merge weights and the negative bivariate examples. The uniform theorem follows from the proof, not sampling. [TriplePacket99.lean](../sims/TriplePacket99.lean) kernel-checks nine scalar declarations (refund expansion, signed affine comparison, floor residual, margins and infinite dense obstruction) at Lean 4.36.0-rc2 with --trust=0, warningAsError=true, standard axioms only. No full formalization or independent review is claimed.

The new exact refund comparison is distinct from the existing global charge and doubleton methods, and avoids consuming the same fine donor twice. Remaining frontier: larger contiguous packets and unseparated dense ribbon profiles; the global separated Y-cap-one statement is definitively false, so an unrestricted result must use additional shifts or genuinely coupled variables. Retire that stronger universal statement as a proposed solution route, while retaining this bivariate method where its hypotheses actually hold.
