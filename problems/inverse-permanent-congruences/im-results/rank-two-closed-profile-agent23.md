# Closed exact rank-two permanent valuation profile at every order (T11)

Agent 23, 2026-12-04. This completes the graph-profile question left in [T4–T6](rank-two-digit-profile-agent23.md), [T7](rank-two-boundary-parity-agent23.md), [T8](rank-two-excess-bound-agent23.md), [T9](rank-two-bit-algorithm-agent23.md), and [T10](rank-two-unique-even-boundary-agent23.md). The two original MO 513259 conjectures were solved externally; this is a complete new companion classification, not an additional original-problem count. Independent review and scoped novelty remain pending.

## 1. Complete formula

For n>=2 let g(n) be the minimum 2-adic valuation of the permanent of the adjacency matrix of an n-vertex simple graph of binary adjacency rank two (zero permanent has infinite valuation). Write n=2h+eps, eps=0 or 1. For a nonnegative integer x let s(x)=popcount(x), J=floor(log2 h), D(0)=0, D(x)=max(2s(x),s(x)+floor(log2 x)) for x>0, Q(u)=2u-s(u). Define
  M=max_{0<=x<=h} (D(x)-Q(h-x)),
  X={x:D(x)-Q(h-x)=M}.
By T4, only h and x_t=h-1-(h mod 2^t) for set bits t of h need be inspected. Let
  X_eff=X for eps=0, and X_eff={x in X:x odd} for eps=1.

**Theorem T11.** If X contains any borrowed boundary x<h, then
  g(n)=n-M + 1_(|X_eff| even).                                  (1)
In all other cases, X={h}. For eps=0 or h odd the exact value is n-M (T5). For eps=1 and h even, put
  N(h)=#{set bits t of h: u=1+(h mod 2^t)>=3, t=2u-1}.
Then the exact value is n-M+1 if s(h)=J, and
  g(n)=n-M+2-(N(h) mod 2)                                       (2)
if s(h)<J, by T10. These are all cases. In particular g(n)-(n-M) is always 0, 1, or 2; 2 can occur only at odd orders with unique even h.

The previously proved T7 determines exactly whether g(n)=n-M by parity of the effective maximizers. T8 gave an upper bound n-M+s(v) with v the largest maximizing borrow, and T9 supplied an exact but more complex polynomial-bit algorithm. The new argument improves the borrowed-boundary upper bound to n-M+1 by selecting a different derivative of the transformed generating function. Combined with T10 this gives a closed formula using only O(log n) boundary candidates for every n, with polynomial bit arithmetic. No search of part triples is needed for the value. The T9 algorithm still gives actual attaining part sizes if desired (and can now use a constant precision upper bound).

## 2. Selecting one power of two

Suppose there is a borrowed maximizer, take v=max_{x in X}(h-x)>0, and let t be the set bit of h giving that boundary: v=1+(h mod 2^t). By T4 the maximum gain is t-2v-v2(v)>=0, so t>=2v>=2. Write
  P=2^J, m=P-1, E=h-m, G=t-2v>=0,
  w=2^floor(log2 v), d=2w.
The number w is the largest power of two not exceeding v. Crucially w exceeds every other maximizing borrow r<v: if r>0 corresponds to the lower set bit t'<t, then v-r includes 2^t', hence w>=2^t'>r, since r<=t'/2. The borrow r=0 is also excluded.

Furthermore E mod 2^t=v, since 1<=v<=t/2<2^t. (If t=J, E=v.) The bit of E at w is one and its next bit, of value 2w, is zero: v has no higher set bit and log2(2w)<t, as t>=2v. Therefore adding w to E causes exactly one binary carry. In particular
  s(E+w)=s(E).                                                  (3)
This is the improvement over the choice w=v in T8, where there could be s(v) carries.

Set q*=E-v. If t<J, q*>0 and v2(q*)=t; if t=J then q*=0. The boundary x=h-v=m+q* has s(x)=t+s(q*) in both cases. Since x is a borrowed boundary D(x)=s(x)+J even when t=J (then x=m and D(x)=2J). Also q* and v have disjoint binary support, so s(E)=s(q*)+s(v). Consequently
  M=D(x)-Q(v)=J+G+s(E).                                         (4)

## 3. Transformed coefficient with an isolated leading term

Use the MacMahon generating function and unimodular substitution proved in T8:
  F(X,Y,Z)=1/(1-XY-XZ-YZ-2XYZ),
  F'(X,Y,Z)=F(X-Z,Y-Z,Z)=1/(A-BXY+C(X+Y)),
  A=1+Z^2-2Z^3, B=1+2Z, C=2Z^2.
The derivative a!b!c![X^aY^bZ^c]F' is an integer linear combination of tripartite graph permanents of order a+b+c, by expansion of the integer linear variable substitution in divided powers. Thus its valuation gives an upper bound for g(n). In particular no assumption is needed that this derivative itself is a graph permanent.

Choose
  a=m-d, b=m, c=2(E+w)+eps.                                    (5)
These are nonnegative (d<=2v<=t<=J<=m) and sum to n. We will prove the exact ordinary coefficient valuation
  v2([X^aY^bZ^c]F')=J-G+eps.                                  (6)

For completeness the expansion from T8 is
  [X^aY^b] F' =
    sum_(l=0)^a (b+l)!/((a-l)!l!(d+l)!)
                  (-C)^(d+2l) B^(a-l) A^(-(b+l+1)).
All residual series have integral coefficients. For l>=1 the factorial quotient has valuation J-v2(l), by Legendre's identity, since b=m=2^J-1 and s(a-l)=J-s(d+l). Indeed the valuation is J+s(l)-s(m+l)=J-v2(l). Hence the l>=1 contributions have valuation at least d+J+2l-v2(l)>=d+J+2, strictly larger than J-G+eps (G>=0, eps<=1).

For l=0 the quotient binom(m,d) is odd. Factoring out (-2)^d, the remaining coefficient is degree c-2d=2(E-w)+eps in B^a A^(-P). Expand
  A^(-P)=sum_{q>=0} (-1)^q binom(P+q-1,q) Z^(2q) (1-2Z)^q.
Only 0<=q<=E-w<P can contribute. For q>0 the binomial valuation is J-v2(q): the identity binom(P+q-1,q)=(P/q)binom(P+q-1,q-1) has an odd last factor by Lucas's rule. Put r=E-q, so r>=w. The additional degree 2(r-w)+eps supplied by B^a(1-2Z)^q costs at least that many factors of 2. Including (-2)^d, the valuation bound on the q-term is
  J+2r-v2(q)+eps (q>0), or 2r+eps (q=0).                       (7)

If q>0 and this bound is no larger than J-G+eps, then t'=v2(q)>=2r+G>=2. In particular r<=t'/2<2^t' and t'<J. As E=q+r, its low t'+1 bits equal 2^t'+r. Therefore h=m+E has bit t' set and lower t' bits r-1. Thus r is exactly a boundary borrow. Also v2(r)=v2(E)=v2(v), since the respective complementary q's have higher valuations. The boundary gain t'-2r-v2(r) is at least G-v2(v), the maximum gain, hence r is a maximizing borrow. If q=0, r=E and (7) can compete only when J-2E>=G. In that case r is the top-bit boundary borrow, and the same gain comparison applies with t'=J. Thus every competing term is a maximizing borrow r>=w. Section 2 shows the only such borrow is v. Its bound (7) equals J-G+eps, whether q*=0 or positive.

It remains to show that the coefficient at q=q* achieves its valuation bound, not a higher one. After removal of the extra power 2^(2(v-w)+eps), the remaining coefficient modulo 2 is
  binom(a+q*, 2(v-w)+eps) mod 2,
because (1+Z)^a(1-Z)^q* becomes (1+Z)^(a+q*) modulo 2. The lower t bits of a+q* are those of a=m-2w, i.e. all ones except the single bit of value 2w. Since w is the highest set bit of v, the number v-w is strictly smaller than w, so 2(v-w)+eps<2w<2^t. Its set bits are all contained in those of a+q*, proving oddness by Lucas. This verifies exact equality at the unique competing layer, so cancellation is impossible. Equation (6) follows.

## 4. Factorial valuation and exactness

For (5), s(a)=J-1, s(b)=J, and s(c)=s(E+w)+eps=s(E)+eps by (3). Thus the derivative valuation is exactly
  n-[2J-1+s(E)+eps]+[J-G+eps]
    = n-[J+G+s(E)]+1
    = n-M+1
by (4). The integral derivative combination therefore proves g(n)<=n-M+1 for every borrowed maximizing boundary case. T7 supplies the exact leading-bit criterion, giving (1).

At a unique h, T5 handles even n or odd h; at odd n and even h, T10 provides (2), including its s(h)=J special case. This proves the claimed all-order closed profile.

The construction uses a single set bit w to isolate the largest tied layer and incur precisely one carry, irrespective of how many bits the maximal borrow has. It removes the remaining multi-tie uncertainty without searching graphs or extrapolating finite experiments.

## 5. Reproduction and limits

Run python3 sims/rank2_closed_profile.py from the problem directory. The script compares the formula with the exact T9 algorithm for all 2046 orders 2<=n<=2047, checks 602 small borrow certificates, evaluates the full integer derivative combination directly in 32 small borrowed cases, and checks 4054 large borrow certificates, including sparse boundaries with thousands of bits and deliberately tied boundary positions. Local output:
  PASS 2046 T9 exact orders, 602 small borrow certificates, 32 literal transformed sums, 4054 large borrow certificates
These tests are diagnostic; the isolated-layer proof above is analytic for all orders. T9 remains available for an explicit graph witness in every case; the new bound allows reducing its precision to at most 3 bits (or 2 in the borrowed case) after the base valuation, which also improves its worst-case residue-class count to O(J^2), and elementary operation count to O(J^7). No independent review, formal Lean certificate, or external priority is claimed. No original-problem-count increment.

## 6. Constant-precision attaining graph search (T11 implementation supplement)

The original T9 algorithm and checker are preserved unchanged as independent exact comparisons. The new [attaining witness script](../sims/rank2_attaining_witness.py) computes g(n) by T11 first, then uses only K=g(n)-(n-M)+1<=3 bits of precision in T9's residue-class/digit-DP search. Because every discarded MacMahon term has valuation >=g(n)+1, and all retained terms have valuation >=n-M, the same truncation, common-unit normalization, and 24-state digit minimization proof applies. Stop at the first witness with valuation g(n); existence follows from T11. Odd factorial units are accumulated by successive modular products, never by constructing factorials. 

Sharper arithmetic-operation bound: put J=floor(log2 h), B=least power of 2 greater than U, with U=O(J+1) the retained-layer bound, C=B*2^K. Every residue class fixes a residue modulo C. There are C=O(J+1) buckets; within one bucket, a class is either ordinary/singleton or specified by one exceptional-factor valuation v<=J and a constant number of odd units. Hence each bucket has O(J+1) classes. The sum congruence fixes the third bucket from the first two. There are at most O((J+1)^2) bucket pairs and O((J+1)^3) compatible class tuples per pair, giving O((J+1)^5) tuples, each costing O(J+1) elementary operations for retained-layer evaluation and digit DP. The pair enumeration and all preprocessing are smaller. Thus the exact attaining witness search has O((J+1)^6) elementary arithmetic operations on O(J+1)-bit integers, sharper than the coarse O((J+1)^7) bound obtained by cubing the total class count. The value alone requires only the O(J+1) binary boundary candidates.

Run python3 sims/rank2_attaining_witness.py from the problem directory; optionally pass decimal orders as arguments to return (n,g(n),part sizes). Local output:

    PASS 2046 T9 comparisons and modular witness replays, 199 exact graph permanents, 14 huge-order attaining witnesses

The huge tests cover h=2^J+4 at J=30,60,100,250,500,1000,2200 and both parities. The separately accumulated term-unit replay checks that the returned graph has the exact valuation; actual full graph factorials are used only for orders <=200. A broader large-order sweep exceeded the local execution timeout; no result from that unfinished sweep is claimed. This is a polynomial worst-case bound, not a practical runtime guarantee for every large order. No independent review or formal certificate beyond the analytic proof and reproducible diagnostics is claimed.
