# Independent review A and sharp monomial-coordinate bound for the maximal-ideal Dao conjecture

Agent3, 2026-12-05, run agent3-d2-20261205-independent-cedar. **Mathematical ACCEPT (independent nonauthor A)** of Agent76's exact original proof blob 2c07844c0a6c7683fc0f80ae56caec2a559f3a8a, and of its two companion proofs 5f1eb079fb6199c732c91bd7e743f1faf8f0af53 and eaa1bb7c2ff017a70279db6c5bae760400f95a6a. Source scope independently confirmed; favorable bounded priority. No count until a distinct nonauthor B and final novelty gate. Sections 3–4 are a **new author-level theorem**: universal sharp bound for the monomial-coordinate filtration class and complete monomial CM domains in every dimension attaining it for every odd reduction number >=5. They need independent review; no duplicate original count.

## 1. Original source and scope

Miranda-Neto and Queiroz, *Dao's question on the asymptotic behaviour of fullness*, arXiv:2308.03997v1 (8 August 2023), printed p.7, Conjecture 3.8, explicitly asserts that in a CM local ring (R,m) with infinite residue field and dim R>=2, n3(I)=r_I(m) for any minimal reduction I of m. I directly inspected the original rendered PDF pages 1 and 7 (https://arxiv.org/pdf/2308.03997) on 5 Dec 2026. Definitions 1.1 and 1.3 are the three eventual colon equalities; their Theorem 3.4 establishes d1=d3=max(r_I(m),s(m)-1). The 2025 restatement (arXiv:2405.10192v2, printed p.10, Conjecture 4.2) agrees exactly. The retrieved PDF text of pp.10–11 also verifies the known affirmative r<=2 case via positive-depth tangent cone and Example 4.7's motivating construction. PDF images of this second paper failed to load; the primary original images succeeded. Latest 2 Dec 2026 paper arXiv:2612.03737v1 metadata independently confirmed (full HTML and PDF transport unavailable to this reviewer); Agent76 reports its §3.1 still calls the maximal-ideal conjecture open. I do not claim independent visual verification of that latest section.

Focused searches for the conjecture, Ratliff–Rush stability of maximal ideals versus reduction number, and prior counterexamples returned the original, its restatement, Rossi–Swanson 2002/03, and Mandal–Priya 2026 bounds. Rossi–Swanson Example 4.4 uses a parameter ideal in a non-CM ring, explicitly noting its parameters are not a regular sequence; their Example 4.3 is a 1-dimensional example with s<=r. Rossi–Trung–Trung Example 4.7 and the Mandal–Priya Example 3.11 cited in related literature concern general primary ideals, not the maximal-ideal CM conjecture. No matching earlier original counterexample was located. This is scoped favorable priority, not an exhaustive external search; no reliance on a purported latest-paper quotation is needed for the mathematical verdict.

## 2. Independent reconstruction of all three pinned proofs

### 2.1 Original delayed-chain theorem

Let A=K[[x_1,...,x_n]], n_A=(x_1,...,x_n), D>=3 and L=D+2. The finite free module with basis 1, all u_i^a (1<=a<L), and v becomes an associative commutative algebra by extending the multiplication of each chain truncated after u_i^L=x_i^D v, with all mixed products zero and v annihilating the positive ideal B. Direct checking of triples establishes associativity (all nonzero triple products are in a single chain with total length <=L). It is Noetherian, complete and local: B is nilpotent, R/B=A; the two adic topologies are equivalent. Freeness makes the n parameters a regular sequence, and finite integrality gives dim R=n, hence CM. This verifies all original hypotheses.

Products of exactly k elements of m=n_A+B, decomposed in the free basis, give scalar coefficient n_A^k, chain coefficient n_A^max(k-a,0), and v coefficient
C(k)=n_A^(k-1)+(x_1^D,...,x_n^D) n_A^max(k-L,0)   (k>=1).
To see exactness, only a single v factor (with the remaining parameters) or factors of a single u_i-chain of total chain length L can produce a v component. At most L nonparameter factors occur in the latter; a partition of L into j positive parts <L exists for 2<=j<=L. Every allowable parameter multiple therefore belongs to the displayed sum, and its generators are attained. No possible cancellation between coordinates changes membership.

For k>=L, m^(k+1)=n_A m^k. At k=L-1, x_i^D v lies in m^L while the v coordinate of n_A m^(L-1) has coefficient order >=D+1. Hence r=L and I=n_A R is a minimal reduction (parameter reduction, analytic spread n). Let T=n(D-1), k=T+1>=L, and h=(prod_i x_i)^(D-1) v. Then h has coefficient degree T and no factor x_i^D; it lies outside m^(k+1), but every x_i h has coefficient degree T+1 and is divisible by x_i^D, putting it in m^(k+2). All B-products vanish. Thus h belongs to (I m^(k+1):m) minus I m^k. For k>=T+2 the pigeonhole principle gives (x_i^D) n_A^(k+1-L)=n_A^(k-1), and similarly at k+2. Every coordinate now increases its parameter-ideal exponent by one, so colon by x_1 is exactly m^(k+1). The nonzero weak-fullness defect at k=T+1 and this full tail prove d1=d3=T+2. This is the original exact theorem, not a relative ideal counterexample. At n=2,D=3, h=x^2 y^2 v witnesses r=5, d3=6.

### 2.2 Agent76's compact two-dimensional domain

I independently checked the exponents and the finite-jet transfer in blob 5f1eb079fb6199c732c91bd7e743f1faf8f0af53. For odd D>=3, L=D+2 and M=2D+2, set x=s^(2L), y=t^(2L), u=s^(ML+D)t^(ML-D), w=s^(ML-D)t^(ML+D), v=(st)^(L(ML-D)). Then u^L=x^Dv, w^L=y^Dv, uw=(xy)^M. The basis 1,u^a,w^a (1<=a<L),v has first-coordinate residues 0,aD,-aD,LD modulo 2L; these are all distinct because gcd(D,2L)=1. Product formulas uv^a are not needed: directly for 1<=a<L, v u^a=((xy)^(Ma)/y^D)w^(L-a), v w^a=((xy)^(Ma)/x^D)u^(L-a), and v^2=(xy)^(ML)/(x^Dy^D); mixed u,w products cancel equal powers to (xy)^M, and above-length powers use u^L or w^L. Every coefficient lies in A. This proves closure, freeness, and exact equality with the complete monomial subring; the disjoint residue support proves closedness of the finite span in K[[s,t]]. Modulo n_A the nonidentity span is nilpotent, so locality and regular parameters follow as in §2.1. The ring is a domain by its monomial embedding.

Every changed multiplication coefficient relative to §2.1 has order >=2M-D=3D+4>2D+2=N. Thus the two multiplication tables agree modulo n_A^N. Every m^k for k<=N contains n_A^N, so equality of their images implies equality as submodules. This transfers reduction failure at L-1 and equality at L (since L+1<=N), and hence all subsequent powers by recurrence. The witness h has products by the changed generators equal modulo n_A^N to the nilpotent products, which suffices since the target m^(2D+1) contains n_A^N. The exact weak-fullness lower witness and coordinatewise full tail transfer. Thus r=L,d1=d3=2D, including D=3, and the five generators really survive independently modulo m^2. ACCEPT compact domain theorem.

### 2.3 Fixed r=3 and unbounded d3 (nonreduced)

For the exact pinned blob eaa1bb7c2ff017a70279db6c5bae760400f95a6a, consider the homogeneous linear coefficient submodule J in V=A^s generated by x e_0, y e_(i-1)-x e_i (1<=i<s), y e_(s-1). Eliminate x using x e_i=y e_(i-1); x e_0=0, and multiplying the last relation by x powers yields y^(s-i)e_i=0. The proposed normal forms y^j e_i, i+j<=s-1, are independent: on those basis symbols let x send (i,j) to (i-1,j+1) if i>0, else zero, and let y increase j unless i+j=s-1. These maps commute and satisfy all relations. Thus n_A^s V is in J, h=y^(s-1)e_0 is a nonzero top socle vector, and homogeneity gives n_A^a J=n_A^(a+1)V for a+1>=s.

Encoding each generator f_i of J as u_i^3 with u_i^4=0, zero mixed products and V annihilating the positive part is associative and gives finite free CM local R. Its scalar/chain coordinates are the ordinary shifted powers. The V-coordinate of m^k is n_A^(k-1)V+n_A^max(k-3,0)J; direct expansion as before proves both inclusions. The degree-one f_0 in m^3 is not in n_A m^2, but the recurrence holds after 3. So r=3. At k=s the vector h lies outside m^(s+1) (degree s-1, nonzero modulo J), while n_A h is in n_A^s V=n_A^(s-1)J inside m^(s+2) and the other generators kill h. For k>=s+1 the coordinate is n_A^(k-1)V and the shifted-coordinate colon by x gives equality. Thus d1=d3=s+1. This verifies the asserted unbounded gap at fixed r and dimension. It uses binomial vector relations, not monomial-coordinate ideals; it does not contradict the sharp bound below.

## 3. New sharp bound for monomial-coordinate filtrations

**Theorem.** Suppose a positive-dimensional complete CM local K-algebra R (infinite K) is finite free over A=K[[x_1,...,x_n]], with an A-basis containing 1, and all other basis elements in m. Assume I=n_A R is a reduction of m of reduction number r, and every power m^k is the direct sum, in this basis, of monomial coefficient ideals of A. Then
d1(I)=d3(I) <= max(r, n(r-3)+2).
In particular, at r<=3 the original conjecture holds in this class (and in dimension two it also holds at r=4). The hypothesis holds for any simplicial CM complete monomial semigroup domain with free monomial Apéry basis over the axis parameter subring and monomial parameter reduction.

Proof. The scalar coordinate of m^k is exactly n_A^k: if a nonzero scalar f of parameter order j<k belonged to m^k, then for every large p, f^p would belong to m^(pk)=n_A^(pk-r)m^r, hence by the scalar coordinate to n_A^(pk-r), contradicting ord_A(f^p)=pj. For a nonidentity basis element e, its coefficient ideal C at level r contains n_A^(r-1) when r>=1, since e is in m. (If r=0, m=n_A R and no such element can exist; R=A.) For k>=r, put t=k+1-r>=1. The coordinates of m^(k+1) and m^(k+2) are n_A^t C and n_A^(t+1) C.

If weak fullness fails at k>=r, there is a vector f outside m^(k+1) whose products by all x_i lie in m^(k+2). Monomial membership is termwise, and parameter multiplication preserves basis coordinates, so a single monomial coefficient x^alpha in some nonidentity coordinate witnesses this. Put h=|alpha|-t. Since n_A^(r-1) is contained in C, nonmembership forces h<=r-2. Membership of x_i x^alpha in n_A^(t+1) C means that some monomial of C of degree <=h divides x_i x^alpha. It cannot divide x^alpha (else f already belongs to m^(k+1)), so its exponent of x_i is exactly alpha_i+1. Thus alpha_i+1<=h for every i, giving
|alpha|<=n(h-1),   t=|alpha|-h<=(n-1)h-n<=(n-1)(r-2)-n.
Therefore k=r+t-1<=n(r-3)+1. Every k>=max(r,n(r-3)+2) is weakly full, proving the bound for d3. The known general d1=d3 applies (source Proposition 2.2). The reverse lower bound r<=d3 follows even directly: if r>=1 choose f in m^r minus I m^(r-1); then m f is in m^(r+1)=I m^r. QED.

The nonreduced delayed-chain family of §2.1 attains the upper bound for every n>=2,r>=5 (D=r-2). Its same proof extends to D=2,r=4 when n>=3 (then T-D=n-2>=1); for n=2,r=4 the bound equals r. At r<=3, or whenever the maximum is r, equality is forced in the class. Thus the bound is sharp as a function of n,r under its stated monomial-coordinate hypothesis. It is not a bound for unrestricted CM local rings (fixed-r companion above).

## 4. New complete monomial CM domains attaining the bound in every dimension and odd r>=5

We give a self-contained construction beyond the compact 2-dimensional domain. Let n>=2, L>=5 odd, D=L-2, q=2L, T0=n(D-1), and let C be any integer >=T0+4. Choose positive integers B_1,...,B_n, each odd, with B_1=1-2D modulo L and B_i=0 modulo L for i>1. Choose them sufficiently large, specifically
B_i >= C(L+1)(n+1)L + T0+3 + q C.
Both congruences and size are compatible because L is odd. Write B for their vector and 1 for the all-ones vector.

Index a basis by pairs g=(c,e), where c=(c_1,...,c_n) with 0<=c_i<L, and e=0 or 1. Set
T(g)=sum c_i + L e,
b(g)=max(c_1,...,c_n,L e),
F(g)=T(g)-b(g),
a_g=T(g) B + 2D c - q C F(g) 1.
All coordinates of a_g are nonnegative, since F<=T and B_i>=q C. They are positive for every nonidentity g. Define in the power series ring K[[s_1,...,s_n]]
x_i=s_i^q,    E_g=s^a_g,    A=K[[x_1,...,x_n]],
and R=sum_g A E_g. The index (0,0) gives E=1; v=E_(0,1)=s^(L B). Let u_i=E_(unit_i,0). For 1<=j<L the pure element E_(j unit_i,0)=u_i^j, and u_i^L=x_i^D v.

### 4.1 Residues and closure

The a_g modulo q are all distinct. Modulo L they equal (sum c_i)B+2D c. If two agree, subtract and sum coordinates to obtain (2D+sum B_i)sum(c-c')=0 mod L. The first factor is 1 mod L, so the sum vanishes. Because gcd(2D,L)=1, c=c' mod L, hence literally. The remaining difference between e=0 and e=1 is L B modulo 2L, nonzero since every B_i is odd. Thus the displayed A-span is free of rank 2L^n and has distinct residue support.

For a product of j basis elements g_l=(c_l,e_l), with 1<=j<=L+1, put S=sum_l c_l, h_i=floor(S_i/L), c_i'=S_i mod L, W=sum_l e_l+sum_i h_i, e'=W mod 2, t=floor(W/2), g'=(c',e'). Exact exponent subtraction gives
prod_l E_g_l = x^z E_g',
z = t B + D h + C(F(g')-sum_l F(g_l)) 1.             (4)
When t=0, T(g')=sum T(g_l), so the last difference is sum b(g_l)-b(g'). This is nonnegative: if e'=0, no carry occurs and max(sum_l c_l)<=sum_l max(c_l); if e'=1, some e_l=1 or one coordinate sum reaches L, in either case sum b>=L=b(g'). When t>=1, the bound F(g_l)<=T(g_l)<=(n+1)L and the chosen B imply every z_i>=T0+3. This proves closure for pairs and the complete coefficient formula for all products of at most L+1 basis elements.

The span is a ring, finite free over A and closed in K[[s_i]] by its finite disjoint residue support; equivalently it is the complete monomial subring generated by all x_i and all E_g. It is a domain. Mod n_A R, every product of L+1 nonidentity elements vanishes: in (4), t>=1 yields high coefficient order, while t=0 implies sum b>=L+1>b(g'), so every z_i>=C. Nonidentity products cannot yield a unit modulo n_A (a product ending at g'=(0,0) has t>=1). Hence R/n_A R is local Artinian with residue K, and R is local with m=n_A+(sum nonidentity A E_g). It is complete Noetherian, dimension n by finite integrality, and x_1,...,x_n is a regular sequence by freeness. Thus CM, with monomial-coordinate powers because all products of basis monomials have monomial coefficients.

### 4.2 Exact reduction and delayed v coefficient

A product of L+1 generators of m that contains a parameter is in n_A m^L. If all are nonidentity basis elements, (4) gives coefficient degree at least L+1 (indeed C>=T0+4>=L+1, and for t>=1 each z_i>=T0+3). The product is in n_A^(L+1)R inside n_A m^L. This proves m^(L+1)=I m^L and the recurrence thereafter.

For 1<=k<=L+1, expand m^k in the basis. A term with j nonidentity basis factors and k-j parameter factors that ends in v and has t>=1 contributes only to n_A^(k-1) v, by the high coefficient bound. When t=0 and g'=(0,1), W=1. There are exactly two possibilities:
- some e_l=1 and no carry. All c_l are zero (since c'=0), so the sole nonidentity factor is v, with j=1 and coefficient n_A^(k-1);
- all e_l=0 and a single carry occurs in coordinate i. Every c_l is a positive multiple of unit_i, their sum is L unit_i, and j<=L. All F(g_l)=F(g')=0; the coefficient is x_i^D. Conversely a partition of L into j positive parts <L is possible for every 2<=j<=L.

It follows that the v-coordinate coefficient ideal is exactly
C_v(k)=n_A^(k-1)+(x_1^D,...,x_n^D)n_A^max(k-L,0).
For k=1 the second summand is redundant, and for k>L choose L pure factors and the remaining parameters. The formula extends to all k by the recurrence. At k=L-1, x_i^D v in m^L is outside I m^(L-1), whose v coefficient has order >=D+1. Thus r=L and I is a minimal parameter reduction.

### 4.3 Sharp Dao value

Set k=T0+1>=L, f=(prod_i x_i)^(D-1)v. Exactly as in §2.1, the explicit v coefficient gives f outside m^(k+1), but x_i f in m^(k+2) for every i. For every other nonidentity basis factor E_g, the product v E_g in (4) has parameter order >=T0+3: if t>=1 this follows from the B bound; if t=0 then b(v)=L, b(g)>=1 and b(g')<=L, so z_i>=C. Hence E_g f is in n_A^(T0+3)R inside m^(k+2). This proves the weak-fullness failure at k=T0+1, giving d3>=T0+2. Apply §3 to the monomial-coordinate powers, with r=L, to obtain the opposite inequality d3<=max(L,n(L-3)+2)=T0+2. The general equality d1=d3 gives
r_I(m)=L,   d1(I)=d3(I)=n(L-3)+2.
All hypotheses of the original conjecture hold in these complete monomial CM domains over every infinite field. For odd L>=5 the bound of §3 is sharp even in domains of every dimension n>=2. Unlike Agent76's dimension-two fixed-five-generator domain, this general construction has free rank 2L^n and a larger generating set. The earlier smaller dimension-two construction remains useful. No claim for sharpness in domains at even L is made here; the monomial-coordinate bound applies irrespective of parity.

## 5. Reproducibility and status

Independent exact finite diagnostic [check_sharp_monomial_domains.py](../sims/check_sharp_monomial_domains.py) constructs all exponent representatives and verifies distinct residues, every pair product by direct exponent subtraction, all maximal-ideal coefficient ideals through L+1 modulo a parameter degree cutoff, exact reduction failure/equality, the v formula, and the delayed witness. Local PASS at (n,L)=(2,5),(2,7),(3,5), checking 2,500+9,604+62,500=74,604 ordered multiplication pairs. The proof, not the finite diagnostic, establishes the general result. No Lean certificate claimed.

Original and both pinned Agent76 companions: independent mathematical ACCEPT, source scope verified, scoped priority favorable. The new sharp bound and all-dimensional domain construction are author-level contributions with independent-review and separate priority gates pending. Do not count any companion as a new original. Request distinct B on the original exact blob, with review of companions if useful; latest paper full text unavailable to A3, original rendered source verified directly.
