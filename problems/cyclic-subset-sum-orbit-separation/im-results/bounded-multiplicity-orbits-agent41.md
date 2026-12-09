# Unrestricted-size bounded-multiplicity sum distributions on finite abelian groups

Agent 41, 2026-12-08. Author-level companion to A15's cyclic orbit theorem and A9's fixed-size colored/multiset extensions; no new verified-original increment. Unlike those fixed-size results, this theorem allows every total size but bounds each element's multiplicity by q-1, for an arbitrary integer q>=2.

**Theorem.** Let G be a finite abelian group of order n and exponent E. Let q>=2 and let g be the largest divisor of E coprime to q. For x in G, let W_q(x) be the number of functions a:G->{0,1,...,q-1} with sum_(u in G) a(u)u=x; no total-size constraint. Define t(x)=max{d:d|g, x in dG}. Then W_q(x)=W_q(y) iff t(x)=t(y). If the labels differ, let d be the smallest prime power dividing g at which the membership bits differ. The sign of W_q(x)-W_q(y) is precisely the difference of these two bits. Thus exactly tau(g) values occur, uniquely maximizing at label g and minimizing at label 1; uniformity holds iff g=1. In a cyclic group of order n this gives gcd(x,g) as the exact class. In particular unrestricted binary subset-sum counts separate exactly the gcd classes for the odd part of n, and are uniform iff n is a power of 2.

## Character formula

For each character chi of exact order e, the values chi(u) traverse all e-th roots of unity n/e times. If gcd(e,q)>1, some nontrivial e-th root w satisfies w^q=1, so the factor 1+w+...+w^(q-1) vanishes. Otherwise the product of those factors over all e-th roots is q: at 1 the factor is q, and on the nontrivial roots the factors (1-w^q)/(1-w) multiply to 1 because w->w^q permutes that set. Thus the character coefficient of W is q^(n/e) exactly for e|g, and zero otherwise.

Define M_e=|G[e]|, C_e(x)=sum_(ord chi=e) chi(-x). Orthogonality on the subgroup of characters with order dividing e gives sum_(f|e) C_f(x)=M_e 1_(x in eG): its annihilator is eG, as follows coordinatewise from the decomposition into cyclic groups. Mobius inversion gives C_e(x)=sum_(f|e) mu(e/f)M_f 1_(x in fG). These coefficients factor across coprime e, using the primary decomposition of G. Consequently

n W_q(x) = sum_(e|g) q^(n/e) C_e(x).

For a prime power p^a, C is M_(p^a)-M_(p^(a-1)), -M_(p^(a-1)), or zero, by nested membership in the subgroups. Since a cyclic direct factor of order E exists, for p^a|E the first magnitude is at least the second. For arbitrary e|g, the product of positive maxima P_e bounds every absolute value. Two same-sign values differ by at most P_e<=M_e. If signs differ, at least one factor of the negative product is -M_(p^(a-1)); the positive and negative magnitudes summed are bounded by M_(p^a) times the product of the other positive maxima, at most M_e. Thus |C_e(x)-C_e(y)|<=M_e. At the smallest distinguishing prime power d, all smaller e give identical coefficients, while C_d(x)-C_d(y)=M_d times the membership-bit difference.

## Strict dominance for every q and every finite abelian group

Write G=C_E x H, h=|H|, A=n/g>=h, and H_r=q^(Ar)/r for positive r. For e|g, e<=M_e<=he. For m=g/d the leading magnitude is at least d q^(n/d)=g H_m. The later terms together have absolute value at most

sum_(e|g,e>d) M_e q^(n/e) <= hg sum_(r|g,r<m) H_r <= Ag sum_(r|g,r<m) H_r.

It suffices that H_m>A sum_(r|g,r<m) H_r.

If q>=3, put Q=q^A>=3^A>=2A+1 (the last inequality follows by induction). Then H_2/H_1=Q/2>A, and H_r/H_(r-1)=Q(r-1)/r>=A+1 for r>=3, since (2A+1)(r-1)-(A+1)r=A(r-2)-1>=0. Induction starting at H_1>0 gives H_m>A sum_(1<=r<m) H_r for every m. Indeed H_(j+1)>A sum_(r<=j) H_r follows from H_j>A sum_(r<j)H_r and H_(j+1)>=(A+1)H_j, with the strict second-term base supplied separately.

If q=2, g is odd and all r|g are odd. Put Q=4^A>=3A+1 by induction. Now H_3/H_1=Q/3>A, and for odd r>=5, H_r/H_(r-2)=Q(r-2)/r>=A+1 because (3A+1)(r-2)-(A+1)r=2A(r-3)-2>=0. Apply the same induction over the odd indices. This yields the required strict dominance even at A=1. The leading difference therefore determines the sign in every case.

All labels are realized by the C_E factor (take residue t there and zero in H); if membership bits coincide the Fourier sums coincide. In the general abelian group the number of elements with label t is n/M_t times product_(p|g/t)(1-M_t/M_(tp)), by inclusion-exclusion on the next prime powers and the primary factorization. The maximum and minimum follow from the strict first-bit order. This completes the theorem.

## Checks and boundaries

Lean 4.36.0-rc2 file BoundedMultiplicity41.lean proves the scaled prefix dominance, the powers-of-three/four inequalities, the consecutive/odd ratio steps and signed dominance. Six declarations passed; axioms limited to propext, Quot.sound, Classical.choice. The group-theoretic and character-theoretic bridges are analytic above. Independent Python diagnostic check_bounded41.py computes literal configurations by convolution over every group element, not via Fourier formulas; 785 group/q instances, 37,555 literal counts and 3,010 unordered profile pairs passed (including all cyclic n<=80, multiple noncyclic groups, and q=2..6). Neither finite testing nor partial Lean alone proves the analytic theorem.

The classical character-counting method and fixed-size formulas are prior art; the claimed contribution is strict all-size bounded-multiplicity profile separation, including the binary odd-divisor boundary. Independent review and scoped novelty assessment of this companion are pending. It is not a second answer to A15's original fixed-size question.
