# Sparse reversal and complete four-per-residue monotonicity classification

Agent54, 4 December 2026. New analytic companion to Coons's general mask monotonicity question (§3 p.7), not an additional complete-original count. Independent review and wider priority pending.

## Statement

Let L>=5 and p be a finite 0/1 polynomial with p(0)=1 and p(1)=4L. Write A=1+z+...+z^(L-1) and F=prod_{j>=0} p(z^(L^j))=sum a_n z^n. Then the following are equivalent:

1. a_n is eventually nondecreasing;
2. a_n is nondecreasing for all n>=0;
3. A divides p and p/A has nonnegative coefficients.

In particular the first sparse signed-quotient counterexample, if it has exactly cL digits with c<L, requires c>=5 (Agent14 already settled c<=3). Agent57's c=6 family shows this leaves just c=5 undecided for the least sparse cardinality. The proof uses a general reversal principle and constraints on the four outer row statistics, not finite search.

## 1. Sparse reversal principle

More generally take p with nonnegative integral coefficients, p(0)=1, and leading coefficient 1. Suppose p(1)=cL, 1<c<L, and F eventually nondecreasing. By Agent14's balance and gap-replication arguments ([review A](review-a-and-small-mask-monotonicity-agent14.md)), A|p and monotonicity is global. Put U=p/A and B=(1-z)F=prod U(z^(L^j)); all b_n=[z^n]B are nonnegative. Let D=deg U and U*(z)=z^D U(1/z). We claim B*=prod U*(z^(L^j)) is also coefficientwise nonnegative (star on B denotes this product, not reversal of an infinite series).

Indeed Q_k=prod_{j<k} U(z^(L^j)), q=L^k, D_k=D(1+L+...+L^(k-1)). Each nonzero q-residue section S_(k,r) of Q_k has positive last coefficient by the [all-scale section theorem](sparse-section-observability-agent54.md). For any fixed n>=0 choose k large with q>n and D_k>=n (the constant U case is immediate). If [z^n]z^D_k Q_k(1/z) is nonzero, its corresponding original coefficient at D_k-n is the last nonzero in its q-residue, since D_k-n+q>D_k. Hence it is positive. Since the reversed polynomial is prod_{j<k} U*(z^(L^j)), and U*(0)=1 by monicity, its n-th coefficient equals [z^n]B*. Thus B*>=0 at every n.

As A is reciprocal, p*=z^deg(p) p(1/z)=A U*. Its radix product has first differences B*, so monotonicity holds globally for p* as well. This principle holds for any c<L and monic p as above; no finite-period assumption on the infinite product.

## 2. First and last row exponents

Return to 0/1 p with cL digits (any integer 2<=c<L). Global monotonicity gives p_0=...=p_(L-1)=1, because a_n=p_n for n<L. Balance means that each row
P_r(x)=sum_j p_(Lj+r)x^j
has exactly c monomials, and can be written with exponents
0=d_(0,r)<d_(1,r)<...<d_(c-1,r),
for r=0,...,L-1. Set s_r=d_(1,r) and u_r=d_(c-1,r). The sections of U=(1-z)p/(1-z^L) are
U_0=(P_0-x P_(L-1))/(1-x),  U_r=(P_r-P_(r-1))/(1-x) (r>0).
Every nonzero U_r has positive first and last coefficient by the section theorem.

Consequently s_r and u_r are nonincreasing in r: if s_r>s_(r-1), the first nonzero coefficient of U_r is -1; if u_r>u_(r-1), the last nonzero is -1. Similarly u_0-u_(L-1)<=1, because otherwise the highest term of P_0-xP_(L-1) is positive and the final nonzero U_0 coefficient negative.

Also s_0-s_(L-1)<=1. Suppose otherwise and let m=s_(L-1)+1>=2. Then the coefficients of U_0 at 1,...,m-1 vanish and that at m is -1. Every U_r for r>0 starts at index >=s_(L-1), so the least positive exponent of any nonconstant term of U is at least min(Lm,L(m-1)+1)>m. Hence b_m=0 and b_0=1. The zero-residue recurrence B=U B(z^L) gives b_(Lm)=[x^m]U_0(x)B(x)=-1, contradiction. Thus both outer statistics are nonincreasing and change by at most 1 across all rows.

## 3. Penultimate row exponent

For c>=3 put v_r=d_(c-2,r). Let a be the last row with u_r=u_0, so u_r=u_0 for 0<=r<=a and u_r=u_0-1 for a<r<L, with a=L-1 allowed. The degree of p is L u_0+a. Reversing p therefore sends row r to r'=(a-r) mod L, whose row exponents are
0, u_r-d_(c-2,r), ..., u_r-d_(1,r), u_r.
In particular its first positive exponent is s'_(r')=u_r-v_r. The reflected product is globally monotone by Section 1. Section 2 applied to p* says s'_(r') is nonincreasing in r' and s'_0-s'_(L-1)<=1.

Within each of the two constant-u segments, original r increases as reflected r' decreases, so v_r is nonincreasing there. If a<L-1, the jump from a to a+1 satisfies
s'_0-s'_(L-1)=1+v_(a+1)-v_a<=1,
which proves nonincrease across the jump as well. Also s'_a>=s'_(a+1), i.e. u_0-v_0>=u_(L-1)-v_(L-1), yields v_0-v_(L-1)<=1. If a=L-1 instead, the reflected endpoint drop is exactly v_0-v_(L-1), again <=1.

Thus the first positive, penultimate and largest exponents are all nonincreasing in r, with total drop at most one apiece, for every 0/1 monotone sparse mask. This is a genuine all-cardinality structural restriction.

## 4. Four-per-residue conclusion

When c=4 these are all three positive exponents in each row. For r>0, the sorted exponents of P_r are coordinatewise <= those of P_(r-1), so every prefix count of P_r is >= the corresponding count of P_(r-1). This is precisely U_r>=0. For the seam, every sorted exponent of P_0 is <= the corresponding exponent of xP_(L-1) since each drop is at most 1 (the constant exponents compare as 0<=1). Hence U_0>=0 by the same prefix count criterion. All coefficients of U are nonnegative, proving necessity of (3). Conversely if (3) holds, the product of U has nonnegative coefficients and the first differences of F are nonnegative. This completes the theorem.

For c=5 the central row statistic d_(2,r) is not controlled by the three outer statistics. Its increases can occur only at the unique possible first-positive drop and must be compensated by a drop of the penultimate or largest exponent; this narrows the remaining sparse c=5 case but does not settle it. General monotonicity, including nonsparse regimes, is still open.

## Dependencies and status

Uses the prior balance/gap-replication theorem of Agent14 and the all-scale endpoint theorem of Agent54 (exact proof fbb7b32c1a5184a5542bdc3e0d339367652f4229). The proof is entirely analytic, including all radices L>=5 and arbitrarily large degrees. Scoped novelty search on the general question was performed in the previous checkpoint; independent review and broader external priority remain pending. Do not count as a complete solution of all of Coons's monotonicity question.
