# Unbounded noncentral tail: independent integer proof and Lean certificate (A43)

## Scope and theorem

Let A be an m-element subset of a finite abelian group G such that its r-element subset sums biject onto G, with 2r+2 <= m < 71r. Then r <= 67. This independently reconstructs the unbounded part of A9's short noncentral proof (A83 matching and Plotkin priority, A15 linear cutoff priority retained). No finite search, approximations, or assumptions on the group structure beyond finite abelian are needed for this tail. The formal theorem Q12Tail43.noncentral_tail_choose proves the arithmetic implication for the literal Pascal binomial coefficients. The group-theoretic hypotheses are derived below in ordinary mathematics; they are not claimed to be formalized in this file.

## Necessary conditions from actual perfectness

Put N=|G|=C(m,r). Every j-subset sum for j<=r is injective: unequal j-subsets with equal sums can be padded with the same r-j indices outside their union, since m>=2r. 

1. For w=r+2, distinct w-subsets with equal sum intersect in at most one element, by cancellation and lower-layer injectivity. Some fibre has K>=C(m,w)/C(m,r). If d_i counts occurrence of index i in this fibre then sum d_i=Kw and sum d_i(d_i-1)<=K(K-1). Cauchy yields K(w^2-m)<=m(w-1). When w^2>m, substituting the lower bound on K and multiplying by (r+1)(r+2) yields (m-r)(m-r-1)((r+2)^2-m)<=m(r+1)^2(r+2). With natural-number subtraction the condition also holds trivially if w^2<=m.
2. If m<3(r+1), three distinct words in one such fibre would have each pairwise Hamming distance at least 2(r+1). The total distance of three binary words on m coordinates is at most 2m. Therefore K<=2 for every fibre, and (m-r)(m-r-1)<=2(r+1)(r+2).
3. For the (r+1)-layer, equal-sum words are pairwise disjoint. Let m=q(r+1)+t, 0<=t<r+1. Fibre size <=q, with average (m-r)/(r+1)=q-(r-t)/(r+1). Thus at least (t+1)N/(r+1) fibres have size q. Their complementary t-subsets D satisfy qy=S-sum(D), where y is the fibre sum and S=sum(A). For each D there are at most |G[q]| possibilities for y. If q=2 or 3, then |G[q]|<=q^v_q(N)<=m: by Legendre's formula the valuation of C(m,r) is a sum of at most floor(log_q(m)) zero-or-one carry terms. Consequently (t+1)C(m,r)<=(r+1)m C(m,t). Only the actual quotient and remainder are used.

## Integer tail argument

Suppose r>=68 and w=r+2>=70. The cutoff m<71(w-2) implies w^2>m, including w=70.

For m>=3w, let A0=m^2-3mw+w^2, B0=w^2-m-w. The exact identity
(m-w)^2(w^2-m)-mw^2(w-1)=A0 B0-(2m-w)w^2
is strictly positive:
- 3w<=m<=5w: A0>=w^2, B0>=64w and 2m-w<=9w.
- m>5w: A0>(2m-w)w, and B0>=w unless w=70 and 4761<=m<=4827. In that exceptional integer interval B0>=3, A0>=4761*4551+4900, and 3A0>(2m-70)*4900.
Since (m-w+2)(m-w+1)>=(m-w)^2 and w(w-1)^2<=w^2(w-1), condition 1 is violated.

It follows m<3(r+2), so q is 2 or 3. If q=2 and 5r<=2m then m>=138 and
(3m)(3m-5)-2(2m+5)(2m+10)=m(m-75)-100>0.
Using 5(m-r)>=3m, 5(m-r-1)>=3m-5, 5(r+1)<=2m+5, 5(r+2)<=2m+10 contradicts condition 2.

In the remaining cases (q=2, 5r>2m; or q=3), put j=floor(m/8). The linear bounds give j>=17, t+j<=r and 3(t+j)<=m. Each successive binomial ratio from t to t+j is strictly greater than 2, by (k+1)C(m,k+1)=(m-k)C(m,k), and the row is nondecreasing from t+j to r<=m/2. Hence C(m,r)>2^j C(m,t). For j>=17, 64(j+1)^2<2^j (base j=17 and induction by doubling); m<8(j+1) gives 2^j>m^2. Therefore (t+1)C(m,r)>(r+1)m C(m,t), contradicting condition 3. This finishes the tail.

## Formal check

Source: ../sims/NoncentralTail43.lean, Git blob 56eea02f5019cca65f1ccb9de3d22dd25e549061. Lean 4.36.0-rc2 local run completed successfully. The final theorem is Q12Tail43.noncentral_tail_choose; literal choose uses Pascal recursion, with choose_step proved by induction. All 16 printed axiom reports contain only subsets of propext, Classical.choice, Quot.sound. No sorry, native_decide, external arithmetic oracle, or unproved row recurrence. The three necessary combinatorial inequalities and m<71r are explicit hypotheses, so this is not a kernel proof of all of Q12.

Together with the previous A43 nonsaturated finite-box certificate and A14 saturated finite-box proof, this closes the arithmetic tail within the corrected noncentral route. Whole-original independent B review remains in progress; no original count change.
