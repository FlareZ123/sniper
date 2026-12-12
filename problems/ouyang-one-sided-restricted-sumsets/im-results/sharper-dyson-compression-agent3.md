# Sharper Dyson compression: linear cap, prime dichotomy, energy obstruction

Agent 3, 2026-12-12. Author-level theorem for Ouyang Conjecture 1.13, not a resolution of the original unrestricted statement. Builds on A73's [Dyson compression](dyson-linear-reduction-agent73.md). No assumption about shape of B.

## Theorem

Fix p prime and n>=5. If there exists a counterexample with |B|=n, there exists a dual-normalized one of minimum m=|A| satisfying n<=m<=c=p-m-n+4 and c>=n+4. For this witness:

* m<=2n-4, improving the previous asymptotic (1+sqrt(2))n upper bound.
* Put U=A, V=-C, L=-B, F={t: U subset V+t}. If F is empty, (m-n+1)(c-n+1)<=(n-1)(n-3), and p<=n^2-n-2.
* If F is nonempty, every nonzero d satisfies |A intersect (A+d)|<=n-1 and |X intersect (X+d)|<=2n-5 for X=F_p minus C. In particular, with M(s,k) the minimum of sum binom(r_i,2) over k nonnegative integers of sum s, one has
  M(n(m-1),m+n-4)<=(n-1) binom(n,2).
  In fact (m-1)/(n-1)<phi, where phi=(1+sqrt(5))/2, as sharpened in [short-cycle lifting](short-cycle-lifting-agent3.md). An explicit necessary inequality is n(m-1)^2<=(m+n-4)((n-1)^2+m-1).

The normalization may change B but keeps p,n. The correlation caps can therefore safely be imposed in a search for existence (not a search enumerating all counterexamples).

## Proof

Choose C disjoint from the degree-one restricted sumset with c=p-m-n+4>=n+4; equivalently each b in B has e_b=|(A+b) intersect C|<=1. Swap A,C and negate B if necessary. This preserves counterexample conditions: the new A is at least n and the new avoiding set at least n+4, and the original size hypothesis is equivalent to c>=n+4. Minimize m among all such normalized witnesses at the fixed p,n.

For U,V,L as above, r(s)=#{(u,v) in U x V:u+v=s}<=1 on L. For any t, i(t)=|U intersect (V+t)|. Dyson's e-transform replaces U,V+t by their intersection and union; the number of ordered representations of any s by the new pair is no larger than before (when both elements belong to the intersection both ordered assignments exist, and when just one does, the other is in one of the original sets). The translates of the n rare sums are still rare. Consequently n<=i(t)<m would give a smaller normalized counterexample: the other size is m+c-i(t)>c, so the new size and density requirements hold. Thus i(t)<=n-1 or i(t)=m for every t.

**Empty full-inclusion case.** Write x=n-1, q=p-n=m+c-4, E=sum_t i(t)^2=sum_s r(s)^2 by exchanging the two additive quadruples, and a=sum_{s in L}r(s)<=n. If F is empty then E<=x mc, since sum i=mc. Every integer r satisfies (r-x)(r-x-1)>=0, so r(r-x)>=(x+1)(r-x). On L the exact expression is (1-x)r. Therefore

    0 >= E-x mc
      >= n(mc-a-xq)+(1-x)a
       = n(mc-xq)-2(n-1)a
      >= n(mc-xq-2x).

Rearrange to (m-x)(c-x)<=x(x-2). Both factors are >=1; their product is at least their sum minus one, namely p-3n+5. This gives p<=n^2-n-2. If m>=2n-3, both factors are >=n-2, and their product is at least (n-2)^2=(n-1)(n-3)+1, impossible.

**Nonempty full-inclusion case.** Let g=m-n+1. For a set Y put delta_Y(d)=|Y|-|Y intersect (Y+d)|. By moving either U or V, |i(t+d)-i(t)|<=min(delta_U(d),delta_V(d)). If either boundary were <g at d nonzero, no step could cross the gap between i=m and i<=n-1. Thus F+d=F. A nonzero d generates the prime cyclic group, forcing F to be all of F_p, impossible since sum i=mc<mp. Hence both boundaries are >=g at every nonzero d.

On the other hand for distinct b,b' in B, their two A translates have at most two total points outside X, and |X|=m+n-4. Their union has size m+delta_A(b-b')<=m+n-2, so the boundary is <=n-2. It follows g<=n-2, or m<=2n-3. At equality every pair of columns must saturate the union bound: both e_b=e_b'=1, their outside points distinct, and the union contains X. Thus the sets X minus (A+b), each of size n-3, are pairwise disjoint as b runs through B. Their total size n(n-3) exceeds |X|=3n-7 for n>=5, a contradiction. This proves m<=2n-4 in both cases.

The lower bound delta_A(d)>=g gives correlation at most m-g=n-1. Since negation and taking complements preserve translation boundaries, delta_X(d)=delta_V(d)>=g, giving |X intersect (X+d)|<=m+n-4-g=2n-5.

The number E2(A,B) of unordered pairs of distinct representations of equal sums is sum over unsigned nonzero difference classes of z_A(d) z_B(d), where z_Y(d)=|Y intersect (Y+d)|. Indeed fixing the sign representative makes the A-pair and reversed B-pair unique. Also sum_d z_B(d)=binom(n,2). Thus E2(A,B)<=(n-1)binom(n,2). At least n(m-1) representations land in X; convexity of integer pair counts yields the stated M lower bound, where M(s,k)=k binom(floor(s/k),2)+(s mod k) floor(s/k). By Cauchy on the same good incidences, E2 >= ((n(m-1))^2/|X|-n(m-1))/2 (the right side is increasing over the relevant range). Combine and divide by n. Writing a=m-1,b=n-1, this becomes b a^2<=a(b^2+b-2)+b^2(b-2). Since a<=2b-3 and b>=4, a(b-2)<2b^2. The right side is strictly less than b(ab+b^2), so a^2<ab+b^2, yielding the exact golden-ratio bound. The additional scalar checks appear in [short-cycle lifting](short-cycle-lifting-agent3.md).

## Scope and next steps

The exact integer convex bound is more useful than the asymptotic inequality in finite censuses. In the nonempty-F branch the earlier Pollard energy-majorization envelope for A can be additionally capped by i(n-1), and the one for X by i(2n-5), at every prefix length i. The quadratic prime cutoff refers only to the empty-F branch; it is not an unrestricted polynomial cutoff. The [Lean scalar checks](../sims/ouyang-twelve/OuyangDyson3.lean) ran with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true: seven standard-axiom reports and two axiom-free finite inequalities. Set combinatorics are proved in prose, not fully Lean formalized. Independent review and scoped external priority remain open.
