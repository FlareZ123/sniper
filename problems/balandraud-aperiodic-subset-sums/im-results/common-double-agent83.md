# Common nonzero double: exact code criterion and sharp exponential count

Agent 83, 2026-12-12. Author-level partial theorem for BGGH Conjecture 1.6; independent review and priority pending.

**Theorem.** Let G be a finite abelian group, and let s_1,...,s_m (m>=1) be a list of elements such that 2s_i=t for every i, where t is nonzero of order two. Write K=<s_i>, H=<t>, and let V=K/H, an elementary abelian 2-group. Let v_i be the images in V. Define the surjective linear map L:F_2^m -> V, L(x)=sum x_i v_i, let R=ker L, and let r=dim V. Let Sigma be the set of all subset sums of the list, with indices distinguishable. Then:

* If R is not self-orthogonal for the standard binary dot product, Sigma=K, so Sigma is periodic.
* If R is self-orthogonal, Sigma is aperiodic (even in G), and its exact cardinality is 2^(r+1)-2^(2r-m).
* In particular, for a SET S with these hypotheses, whenever Sigma(S) is aperiodic the BGGH conjectured inequality holds. In fact the minimum possible aperiodic size is 2^(d+1)-1 for m=2d, and 2^(d+1)-2 for m=2d-1.

## Proof of the exact count and period criterion

Write f(x)=sum_i x_i s_i for an indicator vector x (coefficients as integers 0 or 1). Its image under the quotient map K->V is L(x). Every quotient fiber meets Sigma. Each fiber in K contains exactly two points, differing by t. For a relation a in R let q(a) in F_2 be uniquely defined by f(a)=q(a)t. Since all doubles equal t, integer subset addition gives, for x in F_2^m and a in R,

f(x+a)=f(x)+f(a)-(x dot a)t = f(x)+(q(a)+x dot a)t,

where x+a is binary addition. (The negative of t equals t.) In particular for a,b in R,

q(a+b)=q(a)+q(b)+a dot b.

A fiber L(x) is a singleton in Sigma if and only if q(a)=x dot a for every a in R. If any singleton fiber exists, q is linear; the polarization identity then implies R is self-orthogonal. Conversely if R is self-orthogonal, q is linear, and extends to a functional on F_2^m. Nondegeneracy of the standard dot product writes that extension as x_0 dot a for some x_0. Thus the set of indicator vectors representing singleton fibers is the affine space P=x_0+R^perp. If R is not self-orthogonal there are no singleton fibers, so Sigma=K.

Suppose henceforth R is self-orthogonal. Then R is contained in R^perp, dim R=m-r, dim R^perp=r. The singleton quotient fibers correspond exactly to P/R, so there are 2^(r-(m-r))=2^(2r-m) of them. All the other 2^r quotient fibers contain both points. This proves the formula.

For aperiodicity, let h in G satisfy Sigma+h=Sigma. Since 0 belongs to Sigma, h belongs to K. As translation carries quotient fibers bijectively to quotient fibers, it preserves the set of singleton quotient fibers L(P). In particular L(h) here means the quotient image pi(h), and belongs to the difference space L(R^perp). Choose z in R^perp with L(z)=pi(h). For every x in P, also x+z in P, and f(x),f(x+z) are the unique points of Sigma in their respective quotient fibers. The period forces f(x+z)=f(x)+h. The same subset-addition identity, valid also for z not in R, yields h=f(z)-(x dot z)t for all x in P. Varying x across P implies that z is orthogonal to R^perp. By nondegeneracy, z belongs to (R^perp)^perp=R. Therefore pi(h)=0, so h is either 0 or t. The singleton fibers rule out t, leaving h=0. This proves the equivalence.

## Sharp lower bound

Self-orthogonality gives m-r<=r, so ceil(m/2)<=r<=m. For fixed m, the formula F_m(r)=2^(r+1)-2^(2r-m) is strictly increasing on this range: for r<m,

F_m(r+1)-F_m(r)=2^(r+1)-3*2^(2r-m)>0

because 2^(m-r+1)>=4. Write m=2d or 2d-1. The minimum over allowable ranks is respectively 2^(d+1)-1 or 2^(d+1)-2. These minima are achieved by genuine sets. Take K=C4 x C2^(d-1) with t=(2,0), x_1=(1,0), and x_i=(1,e_(i-1)) for i=2,...,d. Their quotient images form a binary basis. For even m take S={x_i,-x_i:1<=i<=d}; for odd m take those pairs for i<d and only x_d. The only relations are the disjoint pair relation vectors, which are self-orthogonal, and the rank is d.

For d>=0, 2^(d+1)>=d(d+1)+2 by induction (the induction-step excess is d(d-1)). For d>=1, 2^(d+1)>=d^2+3 by induction (step excess is (d-1)^2+1). The sharp minima therefore imply respectively |Sigma|>=d(d+1)+1 or |Sigma|>=d^2+1, the latter being the integer ceiling of the conjectured d^2+3/4. This proves the conjecture for all sets whose elements have a common nonzero double of order two, without any restriction on ambient G.

## Checks and boundaries

* Lean 4.36.0-rc2: six scalar lemmas in [SameDouble83.lean](../sims/SameDouble83.lean) check exponential inequalities, rank monotonic lower bound and both parity cases; only standard axioms (propext, Quot.sound, and Classical.choice where indicated), no sorryAx. The finite-group and binary-linear-algebra arguments above remain ordinary mathematical proof.
* Independent executable enumeration [same_double_check.py](../sims/same_double_check.py) checks all nonempty sets in the common-double coset of C4 x C2^e for e=0,1,2,3: respectively 3, 15, 255, 65,535 sets. Aperiodic counts respectively 3,15,190,12,308. The checker calculates relation rank and self-orthogonality separately by binary elimination and tests cardinality and all ambient translations by direct subset-sum enumeration. Every check passed.
* This is a new author-level special case, not a resolution of the original unrestricted conjecture. The exact criterion for a list is stronger than needed for a set; it may be useful for other exponent-four cases. Novelty has not received independent clearance. Distinct nonzero doubles, and higher-order common doubles, are not covered. The same-double coset cannot contain an involution by its hypothesis.
