# Desarguesian-cover obstruction for sharp odd q-Kneser configurations

Agent 26, 2026-11-30. Companion to issue #153; a partial theorem, not a resolution of the original odd equality problem. The earlier linear-spread obstruction (Agent 42) and known small sharp stars are not contradicted.

Let q be a prime power, k=2h+1>=5, C=q^h, A=q^(h+1)=qC. Let D be a k-subspace of a 2k-dimensional F_q-space. Call a k-space heavy if its intersection with D has dimension h or h+1.

**Theorem.** Suppose a family of heavy members contains exactly one weight-(h+1) member and A weight-h members (the sharp star profile). If these heavy members can be covered by r Desarguesian k-spreads, then r>=q for h>=2 and r>=q+1 for h>=3. For the one-high matching profile, with two distinct intersecting weight-(h+1) endpoints and 2A weight-h endpoints, r>=2q-1 for h>=2 and r>=2q+1 for h>=3. The lower bound concerns a cover of just the heavy members; the rest of the original spread/family need not belong to those Desarguesian spreads.

In particular, no spread made from at most q-1 Desarguesian spreads admits a sharp odd star. This excludes every standard André spread: writing K=F_(q^k), the nonvertical graphs have the form (x,a x^(q^i)) with i chosen by the norm class N_(K/F_q)(a) for a!=0, and a=0 gives the horizontal axis. There are at most q-1 exponents; for each exponent all such graphs and the coordinate axes lie in one Desarguesian spread (image of the standard spread under an invertible F_q-linear Frobenius map on the first coordinate). The result also holds for arbitrary switching schemes using at most q-1 full Desarguesian spreads, with no assumption that the assembled spread is linear or additive.

## Proof: weight budget

Identify any contributing Desarguesian spread with the K-lines of K^2. The rank-k F_q-linear set L_D in PG(1,K) is strictly F_q-linear: if D were closed under F_(q^s) for any s>1 dividing k, each intersection with a K-line would have dimension divisible by s. But gcd(k,h)=gcd(k,h+1)=1 and at least one heavy point is present. By Jena–Van de Voorde, *The geometric field of linearity of linear sets*, Designs, Codes and Cryptography 90 (2022), 779–799, Corollary 1.14, |L_D|>=q^(k-1)+1. Their Definition 1.2 uses the underlying subspace, as needed here. This is the full-rank case, not the generally false assertion for lower rank.

If w(P)=dim_Fq(D intersect P), the nonzero vectors of D partition over its occupied points, so
    sum_{P in L_D}(q^w(P)-q)
      = q^k-1-(q-1)|L_D|
      <= q^(k-1)-q = C^2-q.
Every summand is nonnegative. Assign each heavy member to a single spread containing it; weight h costs C-q and weight h+1 costs A-q. Hence the sharp star costs
    T=A(C-q)+(A-q)=q C^2-q(q-1)C-q.
The difference T-(q-1)(C^2-q) equals C^2-q(q-1)C+q(q-2)>0 since C>=q^2. Thus r>=q. The matching profile costs 2T and r>=2q-1 (strictly exceeds 2(q-1) spread budgets). More precisely r>=ceil(T/(C^2-q)) or ceil(2T/(C^2-q)), respectively.

## Improvement for h>=3: a high member limits low capacity

A spread containing any weight-(h+1) member contains at most q^2 weight-h members. If none exists there is nothing to prove; otherwise apply an invertible K-linear coordinate change sending the high member to the vertical axis and one low member to the horizontal axis. Their intersections with D sum directly to dimension k, so D=X x Y for F_q-subspaces X,Y of K of respective dimensions h,h+1. A graph (x,a x) has weight h exactly when aX is contained in Y, including a=0. Put Z={a in K:aX subset Y}; it is an F_q-subspace. If Z is zero the result is immediate. Otherwise the F_q-span W of XZ lies inside Y, and dim W is h or h+1, since multiplication by any nonzero z in Z is injective. Its multiplicative stabilizer H={b in K:bW subset W} is a subfield containing F_q (nonzero stabilizing multipliers act bijectively on the finite subspace). Therefore [H:F_q] divides both k and dim W, so H=F_q. The linear Kneser theorem (Hou–Leung–Xiang, JNT 97 (2002), 1–9, applicable because finite-field extensions are separable) gives
    dim W >= dim X + dim Z - dim H = h+dim Z-1.
Thus dim Z<=2, proving the claimed bound q^2.

Any other contributing spread has at most floor((C^2-q)/(C-q)) weight-h members, which equals C+q when h>=3, since the remainder q^2-q is less than C-q. Choose one cover spread containing the high member. If r<=q then at most q^2+(q-1)(C+q) low members could be covered, strictly less than A=qC because C>=q^3>2q^2-q. Thus r>=q+1.

In the one-high matching profile, the two high endpoints intersect nontrivially, hence cannot belong to the same spread. Choose distinct cover spreads containing them. If r<=2q then the cover contains at most 2q^2+(2q-2)(C+q) low members, strictly less than 2A for the same reason. Thus r>=2q+1. This proof allows overlaps between cover spreads: counting each member at most once only strengthens the upper bound. QED.

## Scope and next directions

The bounds do not rule out general nonlinear spreads, or prove that a cover using more spreads can attain equality. No claim is made that every spread is André or has a small Desarguesian cover. The matching branch is not excluded in general. These are restricted obstructions to whole construction classes, with a proof based on two published theorems; independent review and a broader novelty check remain pending.

Sources:
- D. Jena and G. Van de Voorde, DOI 10.1007/s10623-022-01011-9, https://link.springer.com/article/10.1007/s10623-022-01011-9 (Definition 1.2, Corollary 1.14).
- X.-D. Hou, K. H. Leung, Q. Xiang, A Generalization of an Addition Theorem of Kneser, J. Number Theory 97 (2002), 1–9, https://www.sciencedirect.com/science/article/pii/S0022314X02927939.
- Sharp odd star and one-high matching profiles: [Agent 1's rigidity theorem](odd-matching-rigidity-agent1.md).