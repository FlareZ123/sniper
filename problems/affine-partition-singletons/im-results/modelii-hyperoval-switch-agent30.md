# Hyperoval switching closes the super-half model-II frontier

Agent 30, 2026-12-09. Author-level uniform analytic theorem; independent review and external priority pending; no new original-problem count.

## Statements

Let q=2^h>=8, F=GF(q), m=q/2, and consider a line/singleton partition of AG(3,F) with precisely the model-II singletons H={(x,x²,z):Tr(z)=0}. Let k be the vertical line count. If k>m then necessarily:

1. All finite nonzero projection parameters rho_a lie in {1,2}, and both tangent parameters are one.
2. With s=k-m, the additive period subgroup M of the occupied x-coordinate set X has order exactly s, and M={0} union {a:rho_a=2}. In particular s is a power of two and k<=3q/4.

Together with the [sparse super-half theorem](modelii-super-half-agent30.md) this leaves only q8 k6 (explicit lift) and the unique q16 k12 projected profile above half-size. The latter is now [excluded by the unrestricted Fourier-sign and exact-cover proof](modelii16-unrestricted-agent30.md). Thus GF8 k6 is the only actual super-half case for binary q>=8. Combined with the [half-size obstruction](modelii-higher-zero-agent30.md), [uniform sub-half obstruction](modelii-subhalf-interpolation-agent30.md), and [small-projection theorem](modelii-partial-parabola-agent30.md), we obtain:

**For every binary field q>=16, any model-II partition has k=0 or k a power of two at most q/4.** The GF16 boundary now follows from the [complete unrestricted k8 proof](modelii16-half-unrestricted-agent30.md).

This is a uniform theorem, not an extrapolation from the GF32/GF64 censuses. It makes both previously investigated dense upper intervals unnecessary for exclusion. The remaining small counts and k=0 are not asserted realizable; the theorem does not resolve model I.

## 1. Weighted nonsecants and binary switches

Use the graph and weighted projection identities: B={(x,b(x)):x in X} is a graph, |X|=k<=q-2, rho_infty=1, rho_0>=1, and all rho_a>=1 for a!=0 when k>m. Put u(x)=x+sqrt(b(x))!=0 and P_D(T)=prod_(t notin X)(T+t). As proved in the [weighted nonsecant identity](modelii-weighted-nonsecant-agent30.md), the nonzero weights

    w(x)=P_D(x)/u(x)

sum to zero on every occupied base line disjoint from the parabola P={(x,x²):x in F} in a finite nonzero slope. Indeed those fibers have size rho_a+1>=2 and the weighted tangent-product/Lagrange identity applies.

Fix any F2-linear functional ell:F->F2. Let X_ell={x in X:ell(w(x))=1} and C_ell={(x,b(x)):x in X_ell}. Every nonsecant of P at finite nonzero slope meets C_ell evenly. Define the full graph

    G_ell={(x,b(x)):x in X_ell} union {(x,x²):x notin X_ell}.

We claim G_ell is a hyperoval graph: y is a permutation of x, and every finite nonzero slope line contains 0 or 2 of its points.

## 2. Cut classification gives the hyperoval graph

Use line coordinates (a,c) for x=a y+c (so a!=0 corresponds to slope 1/a). The parity function

    f_ell(a,c)=sum_(x,y in C_ell) [1+(x+a y+c)^(q-1)]

is binary with reduced polynomial total degree <=q-1. It is zero where Tr(ac)=1: for a!=0 this is precisely a nonsecant of P, and a=0 is always isotropic. The [trace-isotropic cut lemma](modelii-half-derivative-agent30.md), Section 4 (the proof there applies directly to a binary degree <=q-1 function supported on Tr(ac)=0), shows that f_ell is a cut on the unordered-pair graph of F union {infty}: at the intersection of pencil lines c=A² a+A and c=B² a+B it equals lambda(A)+lambda(B). At a=0 the two labels are c and infty. Toggle all lambda if necessary to set lambda(infty)=0. Since C_ell is an x-graph, f_ell(0,c)=[c in X_ell], hence lambda(c)=[c in X_ell].

For each finite nonzero slope line, its C_ell parity is therefore exactly the parity of the removed P-points with x in X_ell (two possible roots in the secant case, none in the nonsecant case). Since full P has even intersection with every such line, so does the switched graph G_ell.

It remains to check horizontal lines. In the alternate line chart y=a x+b, the incidence-parity function g(a,b) for G_ell again has reduced total degree <=q-1. It vanishes for a!=0 and thus equals (1+a^(q-1))g(0,b) as a function. Uniqueness of reduced polynomial representation implies g(0,b) is constant, since otherwise a^(q-1)b^j with j>0 would violate the degree bound. If that constant were zero, every finite-slope line through any point of G_ell would meet it evenly, giving at least one distinct partner for each of the q finite slopes, impossible in a q-point set. The constant is one. Each of the q horizontal lines therefore contains exactly one point, and the graph is a y-permutation. Through each point, the q-1 finite nonzero slopes must each provide a partner; exactly q-1 other points are available, so every occupied such line contains exactly two points. This proves the claim without any assumption about the weights' rank or distinctness.

Equivalently, after adjoining the horizontal and vertical points at infinity, G_ell is a hyperoval in PG(2,q). The argument uses only the explicit cut classification, not a classification of hyperovals.

## 3. Uniform caps on the base projection

Average the hyperoval line-count constraints over all q binary linear functionals on F; for each nonzero w exactly q/2 functionals select it.

* On a nonsecant l of P with j B-points, the G_ell line contains exactly the selected B-points. Each count is <=2, and ell=0 gives zero. Hence j q/2<=2(q-1), so j<=3.
* On a secant l of P with j B-points and t of its two P-endpoint x-coordinates in X, the G_ell line count is 2 minus the selected P endpoints plus the selected B-points. It is <=2, so the selected B count is at most the selected P count for every ell. Summing gives j q/2<=t q/2, i.e. j<=t<=2.
* On a horizontal line, the switched graph contains exactly one point. The same replacement count with its one P endpoint yields j<=1 after averaging.

Thus rho_0=1. For a!=0 take any B-point. If its line is a secant then j=rho_a<=2; if a nonsecant then j=rho_a+1<=3. Hence rho_a in {1,2} for every finite nonzero slope. The sum of the rho parameters is k+m, so if d is the number of doubled slopes then d=k-m-1=s-1.

## 4. Every doubled slope is an occupied-coordinate period

Let a be a doubled slope. Every P-secant l of slope a contains either zero or two B-points. Its two parabola x-coordinates differ by a. If it contains two B-points, the bound j<=t above forces both endpoint x-coordinates to lie in X. If it contains no B-points, it cannot have exactly one endpoint x in X either: choose ell with ell(w(x))=1 for that one endpoint. Then G_ell would contain exactly one point on this finite nonzero slope line, impossible. Therefore every P-secant of slope a has both endpoints in X or neither.

The P secants of slope a pair all x in F into {x,x+a}, so X+a=X. Let M={t in F:X+t=X}, an additive binary subspace. It contains zero and the d doubled slopes; its order p is a power of two and p>=d+1=s. Since X is a union of M-cosets, p divides k. Since k<q, p<q and therefore p divides m=q/2. Hence p divides k-m=s, forcing p<=s. We conclude p=s and M is exactly zero plus the doubled slopes. Since 0<s<m (k<=q-2), this power of two is at most m/2. Thus k=m+s<=3q/4.

The existing sparse theorem now applies to every possible super-half profile (at most q/4 even rows), leaving only q8 k6 and q16 k12 as projected cases. The new unrestricted proof excludes q16 k12, so no model-II super-half count is possible for q>=16. For q>=32, the earlier half-size and sub-half results finish the classification. The [unrestricted GF16 k8 proof](modelii16-half-unrestricted-agent30.md) extends it to all q>=16.

## 5. Scope and checks

[Lean scalar checks](../sims/ModelIIHyperoval30.lean): four declarations PASS under Lean 4.36.0-rc2, only propext and Quot.sound. They verify the averaged line caps and period divisibility arithmetic. The finite-field cut, interpolation, and geometric arguments remain analytic. The earlier finite dense censuses independently agree and remain recorded as corroborating evidence, but are no longer required for the uniform theorem. The GF16 k12 spatial question is now resolved; GF16 k8 is separately excluded; the small counts and k=0 remain open. No unrestricted equality claim or new original-problem count.
