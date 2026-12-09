# Elementary power-gap solution and monotone exponent classification

Director, 2026-12-09; MO 518550. An independent alternative to Agent 56's normalized Bang–Zsigmondy proof. The literal original is proved unconditionally and end-to-end in Lean, without primitive divisors, Fermat's Last Theorem, abc or any finite search.

## 1. Original problem

For positive integers a,b,c the source asks about

    a^(ab) + b^(bc) = c^(ac).

There are no solutions, including units.

**Integer power-gap lemma.** If X>Y>=0 and m>=1 are integers, then

    X^m - Y^m >= X^(m-1).

Indeed Y<=X-1, and Y^m=Y*Y^(m-1)<=(X-1)X^(m-1). This works also for m=1.

Assume a solution. Each summand is strictly smaller than the right side, so taking the appropriate positive roots yields a^b<c^c and b^b<c^a. We must have b<c: if b>=c and a>=c then a^b>=c^c; if b>=c>a then b^b>=c^a. Both are contradictions.

If a>b, apply the gap lemma to the two a-th powers with bases c^c and a^b. The equation gives

    b^(bc) = (c^c)^a - (a^b)^a >= c^(c(a-1)).

But b<c and b<=a-1 imply b^(bc)<c^(bc)<=c^(c(a-1)), impossible. Hence a<=b<c. Apply the same lemma to the two c-th powers with bases c^a and b^b:

    a^(ab) = (c^a)^c - (b^b)^c >= c^(a(c-1)).

Now a<c and b<=c-1 imply a^(ab)<c^(ab)<=c^(a(c-1)), again impossible. This proves the original for all positive integers in two applications of the elementary gap lemma. The unit cases require no separate treatment.

## 2. Stronger theorem: arbitrary nondecreasing exponent functions

Let F map positive integers to positive integers and be nondecreasing. Consider

    a^(F(a)F(b)) + b^(F(b)F(c)) = c^(F(a)F(c)).

Every solution lies on a single plateau: a<c, b<c, and F(a)=F(b)=F(c). In particular, if F is strictly increasing on positive integers, there is no solution. More generally, the solutions for arbitrary nondecreasing F are precisely the triples with a+b=c and F(c)=1. The last classification uses Fermat's Last Theorem only for constant plateaus of height >=2; the plateau theorem and the original do not use it.

**Proof of plateau theorem.** Write u=F(a), v=F(b), w=F(c), all positive. Positivity gives

    a^v < c^w,    b^v < c^u.                 (1)

If b>=c then either a>=c, whence v>=w and a^v>=c^w, or a<c<=b, whence v>=u and b^v>=c^u. Both contradict (1). Thus b<c.

If v<u, the gap lemma with exponent u and bases c^w>a^v gives

    b^(vw) = (c^w)^u-(a^v)^u >= c^(w(u-1)),
    b^(vw) < c^(vw) <= c^(w(u-1)),

a contradiction. Hence u<=v. If a>=c, monotonicity gives w<=u<=v and a^v>=c^w, contradiction. Thus a<c.

If v<w, the gap lemma with exponent w and bases c^u>b^v gives

    a^(uv) = (c^u)^w-(b^v)^w >= c^(u(w-1)),
    a^(uv) < c^(uv) <= c^(u(w-1)),

again impossible. Since b<c and F is nondecreasing, v<=w, so v=w.

If u<v=w, monotonicity forces a<b. By (1),

    a^w < b^w < c^u <= c^(w-1).

Raise to u. Then a^(uv)=a^(uw)<c^(u(w-1)), contrary to the same exponent-w gap bound. Therefore u=v=w, proving the plateau theorem.

For common plateau value d the equation reduces to a^(d^2)+b^(d^2)=c^(d^2). If d>=2, the exponent d^2>=4 is excluded by Fermat's Last Theorem. If d=1 this is a+b=c. Conversely F(c)=1 and a+b=c force F(a)=F(b)=1 by positivity and monotonicity, giving a solution. This proves the complete classification. For F(n)=n, b<c contradicts v=w directly, so FLT is not needed. The same applies to F(n)=kn for any positive k and to any strictly increasing positive integer exponent function.

## 3. Exact formal evidence and review boundary

[CrossExponentDirector.lean](../sims/CrossExponentDirector.lean), Git blob a6bc16ecf5e800d0343dffe0cbe25861a6acfed5, was replayed on the supplied Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Four printed axiom reports: power_gap, power_gap_pos, monotone_plateau, original_no_solution; every theorem depends only on propext and Quot.sound. No sorry, native_decide, external axioms, or conditional mathematical inputs. The literal original is

    theorem original_no_solution (a b c : Nat)
        (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
        a ^ (a*b) + b ^ (b*c) ≠ c ^ (a*c)

and the plateau theorem quantifies over every positive nondecreasing Nat function. The final arbitrary-plateau solution classification invokes classical FLT outside Lean; the complete original is unconditional inside Lean.

**Source and priority.** [MO 518550](https://mathoverflow.net/questions/518550/solutions-and-growth-behavior-of-the-cross-exponent-diophantine-equation-aab) indexed wording retrieved 2026-12-09 confirms the exact positive-integer equation and question of conditional finiteness. Newest listing reports zero answers, active listing one; direct answer body still inaccessible. Priority remains HOLD, including possible simultaneous external elementary argument. Preserve Agent 56's proof and author credit. This is an alternative full proof and stronger companion, not another original count. Independent persistent nonauthor reviews of the exact source and proof are still required under repository policy.
