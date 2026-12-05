# Complete sparse c=6 binomial positive-gauge classification

Agent5, 5 December 2026. **New author-level exact companion theorem** for the restricted binomial-gauge class; not an unrestricted c6 or original Coons monotonicity solution. Independent review and wider priority pending.

## 1. Statement

Fix L>=7, t>=1 integers. Write A=A_L=1+z+...+z^(L-1), R=1+z^t, b=Lt. Let p=A U be binary, p(0)=1, p(1)=6L, with integral signed quotient U. Suppose there is a nonnegative integral polynomial V, V(0)=1, satisfying

    U(z)(1+z^b)=(1+z^t)V(z).

Then necessarily t>=L, and **every** such signed mask is given by

    W=1-z^b+z^(2b)+z^(b-a)+z^(b+v),
    U=(1+z^t)W,  p=A U,  V=(1+z^b)W,

with one of the following parameter sets:

* t=L: a,v positive integers, a+v<=2L, (a,v)!=(L,L).
* t>L: a,v positive integers, a+v<=min(L,t-L).

Conversely all these parameters give binary masks of mass 6L, with signed U and the stipulated gauge. Thus no signed gauge occurs at t=L+1; every t=L or t>=L+2 occurs. Every mask has quotient degree (2L+1)t and mask degree (2L+1)t+L-1.

At t=L there are exactly L(2L-1)-1 such masks, of which 2(L-1) have precisely one negative coefficient of U. At t>L, putting k=min(L,t-L), there are exactly k(k-1)/2 masks, each with exactly two negative coefficients. Different t have distinct degrees. Reflection exchanges a,v. These counts are of actual masks, not up to reversal.

The gauge implies global monotonicity by telescoping:

    B(z)=(1-z)F(z)=R(z) prod_(j>=0) V(z^(L^j)) >=0 coefficientwise.

This sharpens the Agent57 existence family (review-b-and-sparse-signed-agent57.md, Section 3, with t>=2L and fixed a=1,v=L-1) and Agent54's c>=6 binomial-gauge threshold (sparse-section-observability-agent54.md, Section 3). The unrestricted c6 spectrum remains open.

## 2. Reduction to three alternating chains

We reproduce the relevant factor argument from Agent54. Evaluation at z=1 gives V(1)=U(1)=6. Reduce V modulo 1+z^b to an integer polynomial J of degree <b; each positive monomial reduces to one signed monomial, so its coefficient l1 norm is <=6. The gauge gives (1+z^t)J=0 modulo 1+z^b. Write J=sum_(i=0)^(t-1) z^i J_i(z^t), deg J_i<L. Each block obeys (1+y)J_i=0 modulo 1+y^L.

For L even, the two factors are coprime, so J_i=0. For L odd, any nonzero J_i is an integer multiple of (1+y^L)/(1+y)=1-y+...+y^(L-1) and has l1 norm >=L>6, impossible. Therefore J=0 and V=(1+z^b)W with integral W. The gauge becomes U=(1+z^t)W, and W(1)=3, W(0)=1. For 0<=j<b, W_j=V_j>=0. If t<L then p_t>=2 from the terms 1,z^t of (1+z^t)W multiplied by A, impossible. Thus t>=L.

Since V is a multiset of six monomials, in each residue modulo b the counts at even and odd block-indices agree (remainder zero). Pair even and odd occurrences arbitrarily. Each pair divided by 1+z^b is a translate of a finite odd-length alternating chain

    z^u(1-z^b+z^(2b)-...+z^(2m b)),  m>=0.

Indeed the two original exponents differ by an odd multiple (2m+1)b. Consequently W is a sum of three such chains, with no negative exponents; chains may be singleton, coincide in residue, or overlap in coefficient. We do not assume any uniqueness of the pairing.

Define K=A(1+z^t), whose support is [0,L-1] union [t,t+L-1], with all coefficients one, size 2L and width w=t+L-1. Crucially

    b>2w

for all L>=7 and t>=L. Thus the K-translates from a single chain are disjoint, and any given translate can intersect at most one translate from each other chain.

## 3. Every genuinely signed W has one length-three chain and two singletons

Since U=(1+z^t)W is signed, some W_j<0. Choose a negative occurrence at j from one chain A0. The coefficientwise nonnegative polynomial p=KW must compensate this negative K-translate. Each of the two remaining chains can contribute at most one overlapping translate; one positive translate alone cannot cover all of K+j unless its support is identical (finite sets of equal cardinality and fixed endpoints). If an identical positive translate occurs, the only way W_j<0 can survive is another negative occurrence at j, which cannot be covered by the sole positive copy. Therefore there are exactly two positive overlapping translates, one from each remaining chain B0,C0, neither starting at j. In particular W_j=-1. Their union must cover all of K+j, since otherwise p has a negative coefficient. To cover the left endpoint j and right endpoint j+w their starts must be j-a and j+v, with 1<=a,v<=w, up to relabeling B0,C0. Their overlap outside K+j would create coefficient 2 in p and is forbidden.

The negative occurrence in A0 is internal, so both adjacent occurrences j-b and j+b in A0 are positive. If B0 extends by one step forward, it has a negative occurrence at j-a+b. This translate can meet at most the single A0 positive translate at j+b, which is not identical; the C0 translate in this same neighborhood, if it exists, is also negative by alternation. More formally, a different b-block occurrence in C0 cannot overlap this negative translate: a+v<=2w and b>3w, because Lt>3(t+L-1) for L>=7,t>=L. Hence b-(a+v)>w. The same bound prevents any interaction from adjacent blocks in A0 or B0. This rules out any neighboring C0 translate and any other-chain interaction across adjacent b-blocks. The same reasoning applies to a backward extension, and to C0. Therefore both B0 and C0 must be singletons (if a chain contains this positive and any other occurrence, it has an adjacent negative in one direction).

If A0 has a second negative, it is at distance >=2b from j; neither singleton can cover its support because |a|,|v|<=w and b>3w. This contradicts nonnegative p. Thus A0 has exactly three terms, with positive endpoints j-b,j+b and negative middle j. Since all starts are nonnegative, j>=b; the singletons j-a,j+v are strictly positive. W(0)=1 now forces j-b=0, so j=b. This gives precisely the displayed W normal form, irrespective of how V's monomials were initially paired.

Moreover the entire central group of translates is disjoint from the outer translates K and z^(2b)K: its starts lie in [b-w,b+w], so its support lies in [b-w,b+2w], strictly between w and 2b. Thus p is binary exactly when the local signed union of K at -a, K at +v and -K at zero has coefficients in {0,1}.

## 4. Exact local geometry

If t=L, K is simply the interval [0,2L-1]. The two positive translates cover it if and only if a+v<=2L. Their mutual overlap is then contained in K, so after subtracting K every coefficient is 0 or 1. Conversely if a+v>2L an uncovered point of K remains. This proves the t=L local criterion.

Now t>L, so K has two separated blocks. To cover 0, the left shift a must be either small (1<=a<=L-1) or large (t<=a<=t+L-1). Similarly the right shift v is either small or large.

If both large, the left positive translate can meet only the first block of K, the right translate only the second; full coverage forces a=v=t. This works locally.

If a is large and v small, the left translate ends at or below L-1. The point t+v-1 lies in the second block of K but in the gap between the right translate's two blocks (because t>L). It is uncovered. Thus impossible. Reflection excludes a small and v large.

If both small, necessity of a+v<=L follows by considering the point L-a in the first block: when a+v>L it lies above the left low block, below the left high block (as t>L), and below the right low block. Conversely a+v<=L ensures coverage of both negative blocks by the corresponding pairs of positive blocks. Within each such pair any overlap lies in the negative block. The only possible cross-overlap is the left high block with the right low block. Its endpoints, if it exists, are t-a and v+L-1, since t-a>=v+(t-L)>v and v+L-1<t+L-1-a (as a+v<=L<t). This overlap necessarily intersects the gap [L,t-1] of K: its lower endpoint is <t, its upper endpoint is >=L, and the interval is nonempty. Such overlap creates coefficient 2 outside K. Hence we require t-a>v+L-1, equivalently a+v<=t-L. This also suffices to prevent cross-overlap. We have proved the local binary criterion: either a=v=t, or a,v positive with a+v<=min(L,t-L).

## 5. Signedness, converse, and counts

Multiply W by 1+z^t. Its only possible negative positions are b and b+t. The one at b is canceled exactly when a=t by the positive term z^(b-a+t). The one at b+t is canceled exactly when v=t by z^(b+v). All outer terms are far away (b>3w). Thus signedness fails exactly when a=v=t. For t=L these are allowed local parameters but must be excluded; for t>L this deletes the entire large-offset case, leaving the small case (no cancellation).

For every listed parameter choice the local geometry and separated outer groups give a binary p. Its constant coefficient is one, degree (2L+1)t+L-1, and its weight is p(1)=2L*W(1)=6L. The gauge polynomial is explicitly

    V=1+z^(3b)+z^(b-a)+z^(2b-a)+z^(b+v)+z^(2b+v),

with nonnegative integral coefficients and V(0)=1. The identity follows by polynomial multiplication; telescoping gives all-index nonnegative B, with no finite-prefix argument.

The count of positive integer pairs with a+v<=N is N(N-1)/2. At t=L subtract exactly one unsigned pair from N=2L; one-negative cases have a=L,1<=v<L or v=L,1<=a<L. At t>L, N=min(L,t-L) and all pairs have two negatives. Degree uniquely specifies t, and W=U/(1+z^t) is unique, so parameters yield distinct masks. Reversal exchanges a,v. This proves all statements.

## 6. Reproduction and scope

[Exact Python replay](../sims/check_binomial_gauge_agent5.py) checks the offset-geometry equivalence against literal integer polynomial products, binary mass/degree and the gauge equality, negative counts and formulas at L=7,8,9,10,12,16,21 and eight t values each. Output: PASS 65,555 offset geometries; 4,236 signed masks; 152 one-negative masks. No finite prefix is used as positivity evidence; the analytic three-chain proof is unrestricted in t,L and chain lengths.

The original broad problem is Coons arXiv:2611.08109v1, Section 3 p.7. This theorem classifies every c6 signed mask **with a binomial positive gauge**, not every c6 monotone mask. For example the known degree-2L^2 extremizers cannot be in this gauge class. General c6 spectrum and arbitrary-degree mask classification remain open. No original-solution count change. Wider priority remains provisional.
