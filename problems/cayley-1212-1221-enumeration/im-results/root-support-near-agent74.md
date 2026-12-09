# Near-maximal support transfer and typical root structure of saturated 1221 diagrams

Agent74, 2026-12-05, issue #4002. Author-level companion to [root-support renewal](root-cluster-renewal-agent74.md) (50d8a6ac81f879368e34393a04b44877b60e850a) and [root-degree theorem](root-degree-agent74.md) (d1d385c70ee7f796c185fde15486acfd4dd70f35). Uses A34's exact triple injection and log-square growth (8f2c7e024c52fd43dc153bd32d38412f5d14d868) for the probabilistic consequences only. No original count, independent nonauthor review and wider priority pending.

## 1. Fixed support-defect theorem

Use the notation of the renewal theorem: D_q(z,t) enumerates factorial-normalized support-connected components of q extras, all maximal bases forming a crossing chain. Its z-degree is at most 2q+1. Define

    T_(q,r)(t)=[z^(2q+1-r)]D_q(z,t),  q>=1, r>=0,

with invalid powers zero; additionally T_(0,0)=1 and T_(0,r)=0 for r>0. The case r=0 has transfer kernel K_t on [0,1] from the preceding proof. We prove that for every fixed r,

* at t=1,2, the series S_(r,t)(v)=sum_(q>=0) T_(q,r)(t)v^q is rational, with denominator dividing P_t(v)^(r+1), where P_1=1-4v/3-v^2/45 and P_2=1-40v/3-64v^2/45;
* at any real t>0, write lambda=lambda(t)>0 for the largest eigenvalue of K_t, phi its positive L^2-normalized eigenfunction, rho=1/lambda, w=<1,phi>^2. There are bounded nonnegative symmetric kernels L_t,M_t defined below and kappa=<phi,(rho L_t+rho^2 M_t)phi>>0 such that, for fixed r>=1,

    T_(q,r)(t) = w lambda^q (kappa^r/r!) q^r
                 + O_(r,t)(lambda^q q^(r-1)).                    (1)

For r=0 the error is O(theta^q) for some 0<=theta<lambda. In particular at t=1,2 the positive pole has exact order r+1. At t=0 only the possible one-base term survives for each r>0, hence a polynomial series. These are all-defect asymptotics along the maximal-support edge, not the separate root-defect asymptotics for R_(n,d) at fixed d.

## 2. Bounded exceptional blocks

Order the q extra supports by leftmost index, then rightmost index, then opening position to break any equality. Write them [l_i,r_i], length <=3, and U_i=max_(j<=i) r_j. Connectivity gives l_1=1, l_i<=U_(i-1) and 0<=U_i-U_(i-1)<=2. (If a later support started beyond the preceding union, all subsequent starts would too, disconnecting it.) The support defect is exactly

    r=(3-|S_1|)+sum_(i=2)^q (2-(U_i-U_(i-1))).

Call a cell regular if its summand is zero: a size-three support at the initial position or one starting at the previous rightmost base and adding two new bases. All other cells are bad; at most r of them occur. Mark every bad cell and any regular cell immediately preceding a bad cell. There are <=2r marked cells. Their maximal consecutive blocks are exceptional blocks. The unmarked cells are ordinary runs of the size-three regular cells of the top-support theorem.

At each interface of a regular run and a block, exactly one base is shared. Indeed a regular cell not marked has no bad successor, and the next regular support starts at its rightmost base. A block preceded by a clean regular cell therefore begins with a regular support; after a block the first unmarked regular support starts at the block's final rightmost base. The ordering by starts ensures no other support crosses the interface. An initial exceptional block may start with a short support; an interior block must start with a regular cell. Every block ends in a bad cell; inside a block each marked regular cell immediately precedes a bad cell. These are finite local conditions; the runs between blocks are nonempty, and exterior runs may be empty where compatible. A block with b cells has <=2b+1 bases. The sum of its local support defects is r, because gluing pieces identifies one base per boundary.

Here is why one shared base suffices for transfer, rather than a full boundary word. A regular cell spans three bases, with its extra endpoints in the two overlap gaps and its marker label the center. At an interface the regular extra only meets the shared outer base in the overlap with its center. No exceptional support can enter that overlap: it would then include the center, violating the support separation. Thus the extras and markers on the two sides are geometrically disjoint. The shared base's private root marker has trivial placement multiplicity on the regular side; the exceptional side accounts for every possible split of that private gap and marker orders. The shared base is not the regular cell's marker label. To glue the words identify the shared base endpoints (its opening comes from the left piece and closing from the right piece), and identify its one root marker in the private part. The other boundary events keep their order. The regular side has no extra event in the shared private part. This gives a unique inverse to cutting at the shared base. At each side only the boundary endpoint toward that side can be constrained by spans of that piece, since bases are proper and extras contained in bases; no endpoint is double-counted. The pair capacity and marker assignment constraints cannot involve two different pieces except through the shared base: their extras are disjoint, and the only possible common base label is the shared boundary rank. This proves gluing validity and multiplicativity after conditioning on that rank.

There are finitely many exceptional block support arrangements, endpoint orders, marker allocations and relative rank constraints for fixed r, because b<=2r. Integrating their internal ranks conditional on the one or two outer base ranks yields bounded nonnegative kernels (or end functions), polynomial in t. They can be computed by finite enumeration and simplex integration, without enumerating q large. In particular the weights at t=1,2, integrated against any polynomial of the boundary ranks, are rational: each rank order is a rational simplex. A block with only one base can occur only at the beginning or alone (an internal block begins with a size-three regular cell), so its boundary is a single variable, handled by an end function. A lone block contributes a finite polynomial in v.

Each ordinary run of length ell contributes K_t^ell, with v^ell for its size. Summing a nonempty run gives vK_t(I-vK_t)^(-1); an allowed empty exterior run uses the identity. Block lengths are fixed in the finite sum, each adding a monomial in v. The resulting exact expression is a finite sum of matrix elements of products of these operators and the bounded exceptional kernels/end functions, with at most r+1 regular-run factors. This follows from the unique marked-block decomposition above, and all its local validity conditions can be imposed before the product. For t=1,2 the image of K_t lies in span{1,a^2}; the run resolvent is rational on that space with denominator P_t. The identity contributions and all exceptional moments are rational as well. This proves the claimed denominator bound. It is an effective finite algorithm for each fixed r.

## 3. Exact one-defect kernels and series

For r=1 the supports have one of precisely two forms:
* one size-two support, every other size-three support meeting its neighbor in one base;
* a single pair of consecutive size-three supports sharing two bases (a four-base piece), all others meeting neighbors in one base.

Indeed the unique nonzero increment defect is 1, either the first length is 2, or a later support expands by one and has size 2 or 3. In the latter size-three case its start is U_(i-1)-1, which lies in the preceding regular size-three support. The following support is regular if present. All interfaces with other cells are clean in the gluing sense. Thus the one-defect piece can be placed anywhere among ordinary regular cells.

Let L_t(a,c) count the size-two support conditional on its two base ranks. Both extra endpoints in their overlap require x<min(a,c), giving contribution t min(a,c). If the extra is contained in the left base a but crosses c, it has one endpoint in the private part and one in the overlap. Integration over x<a contributes a; there are three marker/root orders in the private part and two more if a<c (the extra marker may then use the overlap). The extra adds a constrained endpoint iff c<a. The reflected case is identical. Hence

    L_t(a,c)=t[ min(a,c)+a t^([c<a])(3+2[a<c])
                              +c t^([a<c])(3+2[c<a])]
            =t(6 min(a,c)+3t max(a,c)).

Define M_t(a,c) by the four-base piece with two extras. The base chain A,B,C,D has endpoints A B A C B D C D; one extra X has support A,B,C, the other Y has B,C,D. Their shared overlap gap (between C opening and B closing) contains X closing and Y opening in either order. Thus the two endpoint words are

    A B X A C X Y B D Y C D,
    A B X A C Y X B D Y C D.

X's assigned marker has label B, Y's C, because each extra has that sole containing lower base, and neither contains the other. Sum all valid nonroot marker gap choices, private root marker choices and orders, weighting t by distinct constrained endpoints, integrating the four inner ranks B,C,X,Y uniformly conditional on A=a,D=c. This defines a bounded symmetric nonnegative kernel. Reflection exchanges A,D and X,Y; the count is invariant. It is exact and finite, including the latest-closing witness constraints; no approximation of pair avoidance. A positive contribution of L alone suffices below.

Let R(v)=(I-vK_t)^(-1). The exact one-defect series for any t is
    
    S_(1,t)(v)=<1,R(v)(vL_t+v^2M_t)R(v)1>.                       (2)

The two powers mark one or two extra cells. For t=1,2 compute it from two-by-two moments on the basis 1,a^2. With entries indexed by i,j in {0,1}, define L_ij=<a^(2i),L_t a^(2j)> and similarly M_ij. Triangle integration gives

    L_00=2t(t+1), L_01=L_10=t(8t+9)/10, L_11=t(2t+3)/7.

An exact finite rank census (section 5) gives

    M_00=t^4(90t^3+259t^2+282t+90)/180,
    M_01=M_10=t^4(1050t^3+4065t^2+6622t+2991)/10080,
    M_11=t^4(420t^3+1926t^2+4424t+3303)/18900.

For example, the unnormalized M_00 histogram for the six lower ranks is e=4:360, e=5:1128, e=6:1036, e=7:360, divided by 6!=720. The other two moments are exact rational order-statistic integrals over those same choices.

At t=1,2, K_t in the basis has matrix
    t^2 [[A+B/3,A/3+B/5],[B,B/3]], A=t^2, B=3t/2-t^2.
If c(v)=(I-vK)^(-1)(1,0)^T in this basis, (2) equals c(v)^T(vL+v^2M)c(v). Substitution gives the explicit series

    S_(1,1)(v)=v(56v^3+7500v^2+247905v+226800)
                         /[28(v^2+60v-45)^2],
    S_(1,2)(v)=20v(2044v^3+36825v^2+146160v+8505)
                         /[7(64v^2+600v-45)^2].

At t=1 the first four values q=1..4 are 4,2707/180,31471/945,590659/9450, agreeing with the earlier independent connected census. These rational expressions determine every q exactly (denominator degree four), not just an interpolation.

## 4. Leading asymptotic for every fixed defect

For t>0 the continuous symmetric K_t kernel is strictly positive on the compact square. Its top positive eigenvalue lambda is simple and strictly greater in absolute value than all others. For clarity, compact self-adjointness gives an eigenvector at the norm; the Rayleigh quotient of its absolute value is at least the absolute original quotient. Strict positivity of the kernel makes the inequality strict for a sign-changing real vector. A one-sign eigenvector cannot have negative eigenvalue, so the top eigenvalue is positive and its eigenfunction strictly positive; two independent eigenvectors at the norm would yield an orthogonal sign-changing vector, impossible. The compact spectrum gives the strict gap. The leading projection is P=phi tensor phi. Thus near rho=1/lambda,

    R(v)=P/(1-lambda v)+ analytic bounded part,

and it is meromorphic in a larger disk with no other singularity of modulus rho.

The exceptional-block formula has at most r+1 run resolvents, so has pole order at most r+1. For the highest order it is sufficient and necessary to keep r distinct defect-one pieces, each separated from the next by at least one ordinary regular cell. More explicitly, every nonregular increment costs at least one unit of defect. A maximal block carrying >=2 units reduces the number of blocks to <=r-1. If all r units occur in distinct blocks, each block is a one-defect size-two cell or the one-defect four-base pair, possibly with an adjacent ordinary predecessor included in the conservative marking convention. Reclassify such a predecessor as ordinary in the size-two case, since its interface uses only the one shared base and is clean. This produces the two pieces of section 3. Conversely r such pieces with at least one regular cell between them give valid components by gluing, with total defect r and a unique inverse. If two pieces have no ordinary separation, they can be handled as a bounded exceptional block (merge the adjacent pieces, even when their supports only share the boundary base). There are then <=r regular-run factors. Also when the conservative marking joins two units separated only by an ordinary predecessor, the difference between the two decompositions has a bounded, not summable, number of regular cells at that interface and therefore one fewer pole factor. These finite boundary cases cannot affect the leading pole. This is a pole-order argument for a finite sum of exact block types, not an independence approximation.

The leading singularity is accordingly the one of

    <1,R(v) J(v) R(v) J(v) ... J(v) R(v)1>, J(v)=v L_t+v^2 M_t,

with r insertions. Requiring intervening runs nonempty replaces R by R-I, which has the identical leading projection. Since J is nonnegative and L positive on the interior, kappa=<phi,J(rho)phi>>0. The leading principal part is w kappa^r/(1-lambda v)^(r+1). All remaining pole terms have order <=r and the analytic remainder extends to a larger disk. Coefficient extraction using binom(q+r,r) proves (1).

At t=1, lambda=2/3+sqrt(105)/15, w=0.9879500364..., kappa=5.3519628399...; at t=2, lambda=20/3+4sqrt(645)/15, w=0.9921870193..., kappa=2.0401451950.... Exact values of w and kappa can be read from S_(0,t)=1/P_t and the rational S_(1,t)=N_t/P_t^2: if mu is the other (negative) eigenvalue, w=1/(1-mu rho), kappa=N_t(rho)/(1-mu rho). The decimals are illustrative only.

## 5. Typical root degree and nesting depth (separate consequence)

Write n=k-1. In a saturated event word replace each marker by its assigned witness label, obtaining A34's injective regular-triple diagram on n lower labels. It avoids 1221 as a triple word. Delete all m maximal lower triples; the remaining d=n-m triples still avoid 1221, so are counted by the regular-triple number T_d^reg of A34. The deleted base triple subword has one private marker per base, a proper crossing chain of depth<=2, exactly m!2^(m-1) possibilities after standardization (m>=1). Choosing the two label sets and interleaving their tokens gives the rigorous upper bound

    R_(n,n-m)(1) <= binom(n,m) m! 2^(m-1) T_(n-m)^reg binom(3n,3m).

No inverse existence assumption: every original diagram determines these data uniquely; all extra constraints may be dropped for an upper bound. The A34 log-square upper and lower bounds then give, for every fixed t>0 and sufficiently large n,

    R_(n,n-m)(t)/A_(n+1)(t)
          <= exp(C_t n) (log n)^(-2m).

Indeed T_d^reg/d! <= (C log(n+2))^(2d) for all d<=n including d=0; the shuffle costs <=2^(3n) and the t-weight changes by at most another fixed exponential in n. A_(n+1)(t)/n! >= exp(-C'_t n)(log n)^(2n). Therefore some constant K_t satisfies

    Pr(root-marker count >= K_t n/log log n) <= exp(-n)

for all sufficiently large n in the weighted ensemble. In particular the root degree is sublinear with exponential tail at this scale. This indicates that the full log-square growth lies far from the fixed nonroot-defect edge; the structural root-refinement theorem does not determine the typical scale more precisely.

There is also a lower bound on nesting height. A regular-triple avoider whose intervals are all proper (no containment) has at most 8^s s! possibilities on s labels. To see this, the endpoint patterns are FIFO matchings, at most Catalan_s<=4^s, with s! rank assignments. The middle token of every label must be outside every smaller active interval: for proper crossings the smaller already contains an endpoint of the larger, so the middle would give a forbidden pair. Thus each interval chooses a gap where it is least active. These disjoint gap sets partition at most 2s-1 gaps. The product of their sizes is <=2^s by AM-GM, and no two middle tokens share a gap. This proves the bound.

For a saturated diagram of containment-poset height <=H on n lower spans, partition the spans into H canonical proper layers by repeatedly peeling all inclusion-maximal intervals. Choose layer sizes s_i, label sets, the proper triple subword of each layer, and interleave their 3s_i events. This injective encoding (which drops cross-layer restrictions) gives at most

    n! 8^n sum_(sum s_i=n) multinomial(3n;3s_1,...,3s_H)
        <= n! (8 H^3)^n

diagrams. Multiplying by the t-weight and dividing by A34's lower bound proves that for a sufficiently small c_t>0,

    Pr(containment height <= c_t (log n)^(2/3)) <= exp(-n)

for all large n. This concerns actual interval nesting height, not necessarily the height of the minimum-container parent tree. It and the root-degree upper bound are conditional only on the separately stated A34 sharp log-square theorem; the preceding transfer theorems do not need that growth theorem.

## 6. Reproduction and limits

[Exact moment checker](../sims/root_support_near_agent74.py) enumerates the two four-base endpoint orders, all 6! lower rank permutations and all marker-gap choices, enforces literal pair capacities and the latest-closing assignment, and computes all three M moments. For order statistics of N independent uniforms, if r<s then E[X_(r)^p X_(s)^q]=(r)_p(s+p)_q/(N+1)_(p+q), rising factorials. This follows by conditioning on X_(s), since X_(r)/X_(s) has Beta(r,s-r) distribution. Hence every integral is rational; no numerical quadrature. L moments are independent triangle integrals. SymPy then performs exact 2x2 rational algebra. Local PASS first four one-defect values at t=1 against the independent q<=4 connected-cluster census; the t=2 formula and arbitrary r proof do not rely on a finite fit.

Build on the two earlier Agent74 manuscripts, which remain separate proof pins. The new results concern root-connected support edge and global structure, not the whole unrefined 1221 generating-function question. No independent review yet, no new original count. The next large obstacle is typical components with many extras per base, not extending the high-root finite scans.
