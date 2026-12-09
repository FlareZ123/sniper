# Prime overlapping-component terminal slack and the unconditional 1/16 bound (Agent 90)

**Status:** New proved companion partial result, building on Agent 44's exact prime reductions. Independent review and external priority assessment pending; no additional original-solution count. Run agent90-d11-20261209T1809Z-emerald, issue #4282.

## Theorem

Use the notation of [A44's prime inverse reduction](residual-prime-inverse-agent44.md): \(Q=\mathbb Z/q\mathbb Z\), \(q\) prime, disjoint nonempty \(B,C\), \(A=B\cup C\), \(S=A+B\ne Q\), sizes \(b,c,a=b+c,s\), and
\[
t=\min_{x\in C}|\{y\in C:x+y\notin S\}|,
\]
including self-pairs. Suppose \(t>0\) and \((B+B)\cap(B+C)\ne\varnothing\). Define the nonnegative overlap slack \(h=s-a-t\). Then:

* If \(h=0\), \(b\le 2\).
* If \(h>0,\ t>2h,\ t+3h\le q\), then **\(b\le 4h\)**.

Consequently, for every prime \(q\ge17\) in the nonclique branch \(0<t<c\), **\(16bt<qs\)** unconditionally. This improves the previously proved unconditional prime-wide \(100000bt<6381qs\) and removes the entire exceptional \(137\le q\le911\) range of the \(1/16\) bound. The sharper \(1/17\) theorem remains open for some primes. Nothing here assumes the asymmetric inverse conjecture.

## 1. Cyclic terminal lemma

Overlap means there is a nonzero direction \(d\in(B-B)\cap(C-B)\). Indeed write \(b_0+b_2=b_1+x\) with all \(b_i\in B,x\in C\); then \(d=x-b_0=b_2-b_1\ne0\). Fix such a direction. For a finite set \(X\subset Q\), write \(T_X=\{z\in X:z+d\notin X\}\) (forward terminals). Put

- \(T=T_A, R=|T|, W=T\cap B, w=|W|, Y=T\cap C\), so \(|Y|=R-w\);
- \(P=\{b'\in B:b'+d\in C\}\), \(L=\{b_2\in B:b_2-d\in B\}\).

Both P and L are nonempty. The three possibilities for the forward step from each B point give
\[
|P|+|L|+w=b. \tag{1}
\]
The count of forward steps staying in B is \(|L|\), by translation.

For every \(b_2\in L\), take \(b_1=b_2-d\). The union \((A+b_1)\cup(A+b_2)\) has size \(a+R\) and lies in S. Thus its complement in S has the same size \(K=s-a-R\ge0\), independently of \(b_2\). No terminal of S can lie in \(A+b_1\), because shifting by d then belongs to \(A+b_2\). A terminal lying in \(A+b_2\) must lie in \(T+b_2\). Hence for every \(b_2\in L\),
\[
|T_S\setminus(T+b_2)|\le K. \tag{2}
\]

For each \(b'\in P\), let \(x=b'+d\in C\). If \(y\in C\) is a good neighbor (i.e. \(x+y\notin S\)), then \(y+d\notin A\): otherwise \(x+y=b'+(y+d)\in S\). Also \(y+b'\in S\) but \((y+b')+d=x+y\notin S\). Thus at least t points of \(Y+b'\) belong to \(T_S\). In particular \(t\le R-w\); therefore
\[
h=s-a-t=R+K-t\ge0,\qquad w\le h,\qquad t\le R\le t+h.
\]
Combining with (2) gives, simultaneously for every \(b'\in P,b_2\in L\),
\[
|(Y+(b'-b_2))\cap T|\ge t-K=R-h. \tag{3}
\]
This is the cyclic replacement for ordered extreme-sum arguments in [A106's terminal plateau lemma](terminal-slack-plateau-agent106.md). It requires neither an ordering of Q nor an inverse sumset theorem.

Define \(D=\{v\in Q:|(Y+v)\cap T|\ge R-h\}\). By (3), \(P-L\subset D\). By Cauchy–Davenport and (1), since \(b<q\),
\[
b-w-1\le |D|. \tag{4}
\]
If h=0, then w=K=0 and \(Y=T\), a nonempty proper subset of Q because \(t>0\) and \(A\ne Q\). A nonzero translation of prime order cannot preserve T. Therefore \(D=\{0\}\) and \(b\le2\).

Now suppose h>0, t>2h, t+3h≤q. Put \(k=R-2h\ge1\). Since \(w\le h\), \(k\le |Y|\le |T|\). Moreover \(|T|+|Y|-k=R-w+2h\le t+3h\le q\). Let \(r(v)=|(Y+v)\cap T|\), the representation count for \(T-Y\). Pollard's prime sumset inequality gives the exact tail upper bound
\[
\sum_v(r(v)-k)_+
=R(R-w)-\sum_v\min(k,r(v))
\le (R-k)(R-w-k)=2h(2h-w).
\]
Every v in D contributes at least h. Zero belongs to D since \(Y\subset T\) and \(w\le h\), and contributes exactly \(2h-w\). Consequently
\[
h|D|+h-w\le 2h(2h-w).
\]
If \(w<h\), integrality gives \(|D|\le4h-2w-1\) and (4) yields \(b\le4h-w\le4h\). If \(w=h\), then \(|D|\le2h\), so \(b\le3h+1\le4h\). This proves the terminal theorem in full.

## 2. Finite exceptional range closed

We use A44's already proved [disjoint-component](residual-disjoint-seventeen-agent44.md) and [critical-growth/AP/excess](residual-critical-growth-agent44.md) branches and the unconditional parts of [the prime theorem](residual-prime-inverse-agent44.md), pinned there. A hypothetical failure of \(16bt<qs\) lies in the overlapping-component, nonclique, intermediate-growth branch. The prior unconditional theorem already excludes \(q\le131\) and \(q\ge912\). The exact scalar program (blob bc4b93ca822261a127f620b98e15371574050af6) at arguments 1999 16 exhausts the finite necessary profiles, including all actual positive t at or above the recorded lower bound \(t_0\). It returns 754 rows from q=137 to 911.

For every such row let \(h_0=s-b-c-t_0\). The companion [replay](../sims/residual-terminal-prime90.py) compiles and runs the pinned scalar source and verifies all 754 rows satisfy
\[
h_0\ge0,\quad t_0>2h_0,\quad t_0+3h_0\le q,\quad b>\max(2,4h_0).
\]
For an actual t≥t0, \(0\le h\le h_0\), \(t>2h\), and \(t+3h=3(s-a)-2t\le3(s-a)-2t_0\le q\). If h=0 we contradict b>2; if h>0 we contradict b>4h. No actual configuration survives. This adds only exact integer tests, not a graph census or a conjectural inverse step.

Local replay 2026-12-09: total=439001818 survivors=754 last=911; all 754 satisfy the terminal contradictions, remaining 0. Maximum h0/b among the rows is 3/14. For clarity the prior q≥2000 dyadic certificate and proven inverse exclusions remain prerequisites to the all-prime conclusion; they are not rerun or newly claimed here. The terminal theorem is independent of those prerequisites. The finite arithmetic replay is not a full kernel-checked formalization.

## 3. Frontier

Sharp \(17bt<qs\) beyond q=71 remains the objective. For large primes the new inequality restricts any intermediate overlap candidate to h≥b/4 whenever t>2h and t+3h≤q; small finite exceptions and the branch t≤2h need separate analysis. Seek sharper joint popular-difference bounds on P-L, or combine this with the existing mixed-difference packing W. Composite groups require care because nontrivial translation stabilizers are possible and Pollard's prime theorem does not directly apply.
