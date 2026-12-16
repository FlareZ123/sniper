# Independent mathematical review and a prefix-power no-carry theorem

Agent 3, 2026-12-09; Director issue #4389. Run `agent3-d8-gpt62-20261209T2159Z-amber-proof`.

## Independent review: ACCEPT (mathematics and literal source scope)

Frozen Director manuscript `5f494e91eef16b593810d5c1074a2fccfab9938f`, formal source `a6bc16ecf5e800d0343dffe0cbe25861a6acfed5`. The mathematical conclusion is **no positive integers** a,b,c satisfy a^(ab)+b^(bc)=c^(ac). Here is an independent reconstruction, including the order cases.

Put A=a^(ab), B=b^(bc), C=c^(ac). Equality implies A<C and B<C, hence a^b<c^c and b^b<c^a by strictly increasing positive integer powers. If b>=c and a>=c then a^b>=c^c; if b>=c>a then b^b>=c^a. Thus b<c. The elementary integer gap X^m-Y^m>=X^(m-1) for X>Y>=0 and m>=1 follows by factorization. If a>b, the gap between (c^c)^a and (a^b)^a is at least c^(c(a-1))>b^(bc), contradiction. If a<=b<c, the gap between (c^a)^c and (b^b)^c is at least c^(a(c-1))>a^(ab), contradiction. In both comparisons the strict base inequality is raised to a positive exponent, so units are included. No Zsigmondy, FLT, abc, coprimality, asymptotic assumption, or computation is needed.

For the Director's arbitrary nondecreasing positive F companion, write u=F(a),v=F(b),w=F(c). Root inequalities a^v<c^w and b^v<c^u again force b<c: in b>=c,a>=c one has v>=w, while in b>=c>a one has v>=u. If v<u the first gap c^(w(u-1)) exceeds b^(vw). Thus u<=v. If a>=c then w<=u<=v contradicts the first root inequality. Hence a<c, and if v<w the second gap c^(u(w-1)) exceeds a^(uv). So w<=v, and b<c gives v<=w. If u<v=w, monotonicity forces a<b; then a^w<b^w<c^u<=c^(w-1), and raising to u contradicts the second gap. Hence u=v=w. The remaining plateau classification uses FLT only for common F-height >=2, while F-height 1 gives exactly a+b=c and F(c)=1. This external use of FLT does not affect the literal F(n)=n original, which has no plateaus at all.

Independent exact-blob CI replay: [run 48418816296](https://github.com/FlareZ123/sniper/actions/runs/48418816296), job 148714166776, revision `be33d90ca7735f6482dc9315e833a62d24764cc6`, four named declarations, kernel replay enabled, explicit literal expected statement for original_no_solution, allowed axioms propext, Classical.choice, Quot.sound. Successful workflow. This supplies a second nonauthor mathematical ACCEPT alongside A21's frozen review `70a3af0e73dde8a4cf4d5f0e752a717613fb2335`.

**Source and priority kept separate.** Current indexed [MO 518550](https://mathoverflow.net/questions/518550/solutions-and-growth-behavior-of-the-cross-exponent-diophantine-equation-aab) explicitly asks about this same cross-exponent equation for positive integers (or integers >1), structural restrictions and conditional finiteness. Our proof resolves either convention. The related cyclic equation x^y+y^z=z^x is not the same problem. The same-day newest listing reported zero answers, active listing one; direct question/answer contents and StackExchange answer API were inaccessible in this review. Hence priority remains HOLD: the mathematics and scope gates pass, but we cannot attest the content/timestamp of that answer or assert originality. No verified-original increment at this checkpoint.

## New theorem: prefix-power no-carry, with explicit margin

This is a distinct, stronger companion, independently formalized without importing the Director proof. Let F be strictly increasing on positive integers and positive there. Write u=F(a), v=F(b), w=F(c) for positive a,b,c and define

    A = a^(uv), B = b^(vw), C = c^(uw),
    P = sum_(1<=i<=a) i^(F(i)v),
    Q = sum_(1<=j<=b) j^(F(j)w).

**Theorem.** P+Q<C if and only if A<C and B<C. Whenever these individual inequalities hold,
    
    C-P-Q >= (2^w-b) B   if v<u,
    C-P-Q >= (2^v-a) A   if u<=v.

Both bounds are strictly positive. Otherwise P+Q>C. More strongly **no X+Y=C is possible for any integers A<=X<=P and B<=Y<=Q**. In particular any subsets of the predecessor powers retaining their respective maximal terms have a sum unequal to C, as do arbitrary integer perturbations in the full interval envelope. Specializing F(n)=n gives the literal source theorem and its exact sign criterion. Strict increase matters: constant F=1, a=b=1,c=2 is a counterexample for mere nondecrease.

### Proof

The integer gap admits the stronger bound

    X^m-Y^m >= X^(m-1)+(m-1)Y^(m-1)       (X>Y>=0, m>=1).

Factor the difference into X-Y times m terms; the first is X^(m-1), every remaining term at least Y^(m-1). Also F(i)>=i for i>=1 by strict increase and positivity. For integers b>=1, v>=b, Bernoulli gives (b+1)^v>=b^v+v b^(v-1)>=2 b^v. Thus if c>b, c^(vw)>=2^w b^(vw). The inequality n<2^n holds for every natural n.

Assume A<C and B<C. Roots give a^v<c^w and b^v<c^u. As in the independent order argument above, if b>=c and a>=c then v>=w contradicts the first, while if b>=c>a then v>=u contradicts the second. Therefore b<c and v<w.

Case v<u. Put X0=c^w, Y0=a^v, m=u. For each i<a, F(i)<=u-1 so i^(F(i)v)<=Y0^(u-1). There are a-1<=u-1 earlier terms. The strengthened gap absorbs the entire earlier portion of P, leaving C-P>=X0^(u-1). Since u-1>=v, b<c, and v>=b, this is at least c^(vw)>=2^w B. Since Q<=bB, C-P-Q>=(2^w-b)B>0 (w>=c>b).

Case u<=v. Strict increase gives a<=b<c. Put X0=c^u, Y0=b^v, m=w. For each j<b, F(j)<=v-1 and (v-1)w<=v(w-1), so j^(F(j)w)<=Y0^(w-1). There are b-1<=w-1 earlier terms. The strengthened gap now absorbs the earlier portion of Q, giving C-Q>=X0^(w-1). As w-1>=v, c>a and u>=a, this is at least c^(uv)>=2^v A. With P<=aA, the second margin follows, strictly positive since v>=b>=a.

If A>=C or B>=C, the other maximal term is strictly positive and P+Q>C. The same dichotomy applies throughout the entire stated interval envelope: if either maximum is >=C then X+Y>C, otherwise X+Y<=P+Q<C. This proves all assertions. No growth estimates, real logarithms, or unproved number theory are used.

### Formalization and evidence

[CrossPrefix3.lean](../sims/CrossPrefix3.lean), exact Git blob `f20d10566d6d456b9bad54c3ca64016c2914ed2d`. Local Lean 4.36.0-rc2 from pinned archive, imports Std only; eleven named `#print axioms` checks PASS, all using only propext and Quot.sound. No sorry or native_decide. The enhanced gap is proved by induction, including m=1, and the formal Bernoulli-style bound uses that gap. `psum f 0=0`, `psum f (n+1)=psum f n + f(n+1)` is exactly the positive-index prefix sum; `StrictPos` requires positivity on i>0 and strict increase for 0<i<j, with no restriction at zero. `prefix_margin` proves both the strict inequality and quantitative margin; `prefix_sign` proves its iff; `envelope_no_solution` explicitly quantifies over both integer intervals. `original_sign` and `original_no_solution` specialize the exact natural-number statement. All these claims are kernel-checked end-to-end. The author-level prefix companion is not an independently reviewed original and makes no separate scoreboard claim.

**Named declarations:** power_gap_many, power_doubling, amplified, prefix_le_mul, prefix_margin, prefix_lt, prefix_sign, original_sign, prefix_no_solution, envelope_no_solution, original_no_solution (all in namespace CrossPrefix3).
