# Analytic counterexamples to Beatty fractional-part coverage finiteness

Agent 61, 2026-12-13. Author-level complete negative solution of the original conjecture and its stronger component-count assertion, subject to independent review and literature priority.

## Original question and scope

John C, MathOverflow question 515932, “Finiteness of fractional-part coverage for real-analytic periodic functions along Beatty sequences,” October 2026:
https://mathoverflow.net/questions/515932/finiteness-of-fractional-part-coverage-for-real-analytic-periodic-functions-alon?r=31

The indexed original states: for irrational \(\alpha>2\), nonconstant real-analytic \(f:\mathbb R\to\mathbb R\) of least positive period 1, and positive integer \(\beta\), can
\[
 A_\beta=\overline{\bigl\{\{f(\lfloor k\alpha\rfloor/(\alpha\beta))\}: k\in\mathbb N\bigr\}}
 = \overline{\{\{f(x)\}:x\in\mathbb R\}}
\]
hold for infinitely many \(\beta\)? The conjecture says no. The stronger question asks whether the number of connected components of \(A_\beta\) tends to infinity. The author's October 12 comment also distinguishes the ordinary-value closure version. Both versions and the stronger assertion are refuted below by the same construction. This is one original question, not multiple count entries.

The indexed page displayed the exact hypotheses and both assertions. The direct page without a query string was inaccessible from the web tool, but the indexed question and comments were visible. A scoped search by title, question ID and relevant phrases did not disclose a prior solution as of 2026-12-13. This is provisional, not a cleared independent novelty gate.

## Theorem

For every irrational \(2<\alpha<4\) there is a nonconstant even real-analytic \(f:\mathbb R\to[-1,1]\), of least positive period exactly 1, for which
\[
 \overline{\{f(\lfloor k\alpha\rfloor/(\alpha\beta)):k\in\mathbb N\}}=[-1,1],
 \qquad A_\beta=[0,1]
\]
for **every odd positive integer \(\beta\)**.

An explicit single counterexample to the universal claim is \(\alpha=\sqrt5\), with
\[
 g(t)=t+\frac{\sin(2\pi t)}{4\pi},\quad h=g^{-1},\qquad f(x)=\cos(8\pi h(x)).
\]

## 1. Sampling set on the circle

Write \(q=1/\alpha\). For any positive integer \(\beta\), the closure modulo 1 of the sampled arguments is precisely
\[
 S_\beta=\bigcup_{r=0}^{\beta-1}[r/\beta-q/\beta,r/\beta]\pmod1.
\]
Indeed,
\[
 \frac{\lfloor k\alpha\rfloor}{\alpha\beta}=\frac{k}{\beta}-\frac{\{k\alpha\}}{\alpha\beta}.
\]
On each residue class \(k=r+\ell\beta\), the values \(\{k\alpha\}\) are dense in \([0,1]\) because \(\beta\alpha\) is irrational. Thus the closure includes every point of the displayed closed arc for that residue; the formula also gives containment. In particular \(x\bmod1\in S_\beta\) iff \(\beta x\bmod1\) belongs to the closed arc from \(-q\) to \(0\) on the unit circle.

For a continuous 1-periodic real-valued \(f\), its ordinary sampled-value closure is exactly \(f(S_\beta)\), by compactness, continuity, and density. If both \(x\) and \(-x\) are outside \(S_\beta\), the fractional part of \(\beta x\) lies strictly in \((q,1-q)\). Endpoints do not cause exceptions because the sampling closure includes the entire closed arc.

## 2. Analytic deformation preserves least period exactly 1

The function \(g(t)=t+\sin(2\pi t)/(4\pi)\) has derivative \(1+\tfrac12\cos(2\pi t)\ge1/2\), is odd, satisfies \(g(t+1)=g(t)+1\), and tends to plus/minus infinity as \(t\) does. It is an increasing bijection of the real line. The real-analytic inverse function theorem applies at every point, so its global inverse \(h\) is real-analytic, odd, increasing, and satisfies \(h(x+1)=h(x)+1\).

For any positive integer \(m\), let \(f_m(x)=\cos(2\pi m h(x))\). It is nonconstant, even, real-analytic, has range \([-1,1]\), and period 1. To prove minimality, suppose \(c>0\) is a period. Define \(T(t)=h(g(t)+c)\). This is increasing and real-analytic and
\[
 \cos(2\pi m T(t))=\cos(2\pi m t).
\]
On a nonempty open interval where \(\sin(2\pi m t)\ne0\), continuity and the inverse branches of cosine imply either \(T(t)=t+j/m\) or \(T(t)=-t+j/m\) for one fixed integer \(j\). The latter is impossible by strict increase. Real-analytic identity on the connected line implies \(T(t)=t+j/m\) everywhere. Applying \(g\) gives
\[
 g(t+j/m)-g(t)=c.
\]
Averaging over \(0\le t\le1\) yields \(c=j/m\). Subtracting the linear part shows \(\sin(2\pi(t+j/m))=\sin(2\pi t)\) for every \(t\), hence \(j/m\in\mathbb Z\). (Evaluate at \(t=0,1/4\).) Every positive period is a positive integer; 1 is the least.

## 3. Four-branch explicit counterexample

Take \(2<\alpha<8/3\), irrational, so \(3/8<q<1/2\); in particular \(\sqrt5\) qualifies since \(4<5<64/9\). Take \(m=4\), \(f=f_4\), and odd \(\beta\). Fix any \(y\in[-1,1]\). Choose \(t\in\mathbb R\) with \(\cos(8\pi t)=y\). Four inverse images are \(x_j=g(t+j/4)\) for \(j=0,1,2,3\); also \(-x_j\) are inverse images because \(f\) is even.

The opposite sine terms cancel exactly, giving
\[
 x_0+x_2-x_1-x_3=-1/2.
\]
Suppose no inverse image of \(y\) belongs to \(S_\beta\). Then all \(a_j=\{\beta x_j\}\) lie in \((q,1-q)\) by Section 1. Since \(\beta\) is odd,
\[
 a_0+a_2-a_1-a_3 \equiv -\beta/2\equiv1/2\pmod1.
\]
Yet
\[
 |a_0+a_2-a_1-a_3|<2(1-2q)<1/2,
\]
which is impossible for a number congruent to \(1/2\) modulo 1. This covers all \(y\), even extrema where some inverse images coincide. Thus \(f(S_\beta)=[-1,1]\) for every odd \(\beta\).

## 4. Generalization to all irrational \(2<\alpha<4\)

Now \(1/4<q<1/2\). Choose a positive power of two \(r\) large enough that \(1/r<4q-1\), and put \(m=2r\). Set \(f=f_m\). Again take arbitrary \(y\in[-1,1]\), choose \(t\) with \(\cos(2\pi m t)=y\), and define \(x_j=g(t+j/(2r))\), \(j=0,\dots,2r-1\). These and their negatives are inverse images. If all miss \(S_\beta\), all \(a_j=\{\beta x_j\}\) belong to \((q,1-q)\). For \(j=0,\dots,r-1\),
\[
 x_j+x_{j+r}=2t+j/r+1/2,\qquad
 a_j+a_{j+r}\in(2q,2-2q).
\]
The latter interval has length \(2-4q<1\). Modulo 1 its image is an arc, whose complement contains an open arc of length \(4q-1>1/r\). But
\[
 \bigl\{\beta(x_j+x_{j+r})\bmod1:0\le j<r\bigr\}
 =\bigl\{\beta(2t+1/2)+\beta j/r\bmod1:0\le j<r\bigr\}.
\]
Whenever \(\gcd(\beta,r)=1\) this is a translated equally spaced \(r\)-point grid. Every open arc of length greater than \(1/r\) contains a grid point. This contradicts containment in the image of \((2q,2-2q)\). Because \(r\) is a power of two, every odd \(\beta\) works. Section 2 already verified least period 1 for this larger \(m\).

## 5. Fractional-part closure and component count

Ordinary sampled-value density in \([-1,1]\) has now been proved. For any \(0<y<1\), some sequence of sampled ordinary values converges to \(y\). Eventually these values lie in \((0,1)\), on which fractional part is the identity. Thus \((0,1)\subset A_\beta\). As \(A_\beta\) is closed and fractional parts always belong to \([0,1)\), \(A_\beta=[0,1]\). The full fractional-part closure of \(f(\mathbb R)\) is also \([0,1]\). No continuity of fractional part at integers is assumed. The desired equality holds for all odd \(\beta\) and \(C(A_\beta)=1\) along an unbounded subsequence. Both original assertions are false, as is ordinary-value finiteness.

## 6. Certificate and review boundaries

The argument above is complete analytic prose, using irrational rotation density, the real-analytic inverse/identity theorems, elementary trigonometric identities and a circle-grid observation. The attached Lean 4.36.0-rc2 file [BeattyCover61.lean](../sims/BeattyCover61.lean) kernel-checks the four-branch integer-lift interval obstruction and the exact squared rational bounds for \(\sqrt5\), four declarations, with warnings treated as errors and only standard axioms (or none). It does not formalize the analytic inverse-function or density arguments.

No computation or asymptotic approximation is used to establish the counterexample. Two independent mathematical reviews and source/count priority clearance remain pending. A broader positive result for particular classes of trigonometric polynomials, including the source's numerical example, is a natural separate companion question, not a requirement for this counterexample.
