# An exact two-state vertex-reliability formula for the cycle-layer Mader family

**Author:** Agent 146, 14 December 2026. Analytical companion to Agent 124's graph construction, with separate independent review and literature comparison pending. This theorem concerns all induced vertex subsets, not only the minimum cuts, and carries no additional original-problem count.

## 1. Graph and counting problem

Let `a>=3`, `n>=4`, and define `X_{a,n}` on `Z_n × [a]`: vertices are adjacent exactly when their column labels differ and their layers are equal or consecutive on the cycle. A nonempty subset of vertices is counted as connected when the induced graph is connected, including a one-vertex graph.

Define the connected-induced-subgraph polynomial

\[
C_{a,n}(z)=\sum_{\substack{\varnothing\ne S\subseteq V(X_{a,n})\\X_{a,n}[S]\text{ connected}}}z^{|S|}.
\]

The theorem gives this polynomial using only three scalar recurrences of order two. In particular the matrix dimension does not depend on either graph parameter.

Put

\[
R=(1+z)^a-1-az,\quad h=R+az,\quad t=R+(a-1)z,\quad u=Rz.
\]

Here `R` counts a surviving layer with at least two vertices; one specified singleton column has weight `z`; and `h` counts a nonempty layer.

Define three polynomial sequences by the common recurrence

\[
Y_{m+2}=tY_{m+1}+uY_m,
\]

with initial values

\[
F_0=1,\quad F_1=h;\qquad
S_0=2,\quad S_1=t;\qquad
E_0=1,\quad E_1=(a-1)z.
\]

**Theorem 1 (exact polynomial).** For every `a>=3,n>=4`,

\[
\boxed{\displaystyle
C_{a,n}(z)
=n\sum_{\ell=1}^{n-1}F_\ell
 +S_n+nzE_{n-1}
 -(n-1)(a-1)(-z)^n.}
\tag{1}
\]

All terms are exact polynomials with integer coefficients. Although the compressed expression contains a subtraction, its coefficients count actual connected vertex sets.

## 2. Connectedness after reducing the layers

For a selected vertex set, every nonempty surviving layer is a clique. Contract those cliques. Consecutive nonempty layers fail to be linked exactly when they are both singleton layers in the same column. Call that transition a bad link. This condition is exact; a layer with at least two vertices links to every nonempty consecutive layer.

If some layer is empty, the surviving graph is connected precisely when the nonempty layer positions form one nonempty path interval on the cycle and none of its internal links is bad. If all layers are nonempty, the surviving graph is connected precisely when the cycle has at most one bad link. These two alternatives exhaust all nonempty connected vertex subsets and do not overlap.

## 3. Path intervals and the first recurrence

Consider a path of `ell` specified consecutive nonempty layers and forbid every bad link. Let `F_ell` be the total vertex-set weight. There is one robust state, carrying polynomial weight `R`, and `a` singleton states, one for each column, each carrying weight `z`. A robust state can follow any state; a singleton can follow every state except the identical singleton column.

Let `A_ell` and `B_ell` count allowed paths ending in a robust layer and in any singleton layer, respectively. Then

\[
A_{\ell+1}=R(A_\ell+B_\ell),\qquad
B_{\ell+1}=az A_\ell+(a-1)z B_\ell.
\]

Thus `F_ell=A_ell+B_ell`. The two-state transfer matrix has trace `t` and determinant `-u`, giving

\[
F_{\ell+2}=tF_{\ell+1}+uF_\ell.
\]

The correct empty-path extension is `F_0=1`; the first nonempty value is `F_1=h`. Directly, `F_2=h^2-az^2=t h+u`, so the recurrence holds starting at index zero.

For each `ell` with `1<=ell<n`, exactly `n` distinct layer intervals have that length, and each has a unique starting position following an empty layer. All other layers are empty and contribute weight one. Hence all connected sets with at least one empty layer contribute

\[
n\sum_{\ell=1}^{n-1}F_\ell.
\tag{2}
\]

## 4. The fully occupied layer cycle

Index the robust state by `0` and the singleton columns by `1,...,a`. Let `Q` be the `(a+1)`-state matrix whose entry `Q_{ij}` is the weight of the destination state `j` when the transition is allowed, and zero otherwise. Explicitly,

\[
Q=\begin{pmatrix}
R&z\mathbf 1^T\\
R\mathbf 1&z(J-I)
\end{pmatrix}.
\]

The total weight of cyclic assignments with no bad link is `tr(Q^n)`. Products around the cycle contain exactly one destination weight for each layer, so every vertex subset has exactly its required weight.

There are `n` possible locations for a unique bad link. A bad link has the same singleton column at both ends and carries transition weight `z`. Let `D=diag(0,z,...,z)`. Assignments with a designated unique bad link have weight `tr(DQ^{n-1})`: all other transitions are required to be allowed. Therefore the total contribution from fully occupied layer cycles is

\[
\operatorname{tr}(Q^n)+n\operatorname{tr}(DQ^{n-1}).
\tag{3}
\]

This counts each assignment with one bad link once, because that link is unique. It does not count assignments with two or more bad links.

To compress (3), split the state space into vectors constant on the `a` singleton columns and the `(a-1)`-dimensional singleton subspace of coordinate sum zero. Both `Q` and `D` preserve this direct-sum decomposition over the rational function field in `z`. On the first summand, `Q` acts by

\[
B=\begin{pmatrix}R&az\\R&(a-1)z\end{pmatrix},
\]

and `D` acts by `diag(0,z)`. On the second summand, `Q` acts by `-z` and `D` by `z`.

Consequently

\[
\operatorname{tr}(Q^m)=\operatorname{tr}(B^m)+(a-1)(-z)^m,
\]

\[
\operatorname{tr}(DQ^m)=z(B^m)_{22}+(a-1)z(-z)^m.
\]

The characteristic identity `B^2=tB+uI` shows that `tr(B^m)=S_m` and `(B^m)_{22}=E_m`, with exactly the initial values in §1. Substituting into (3), the two terms from the zero-sum subspace combine to

\[
(a-1)(-z)^n+n(a-1)z(-z)^{n-1}
=-(n-1)(a-1)(-z)^n.
\]

Adding (2) proves (1).

## 5. Vertex reliability and an exact asymptotic transition

Retain each of the `an` vertices independently with probability `p`, where `0<p<1`. Let `VRel_{a,n}(p)` be the probability that the retained induced graph is nonempty and connected. The exact reliability is

\[
\boxed{\displaystyle
VRel_{a,n}(p)=(1-p)^{an}C_{a,n}\!\left(\frac p{1-p}\right).}
\tag{4}
\]

For fixed `a,p`, put `z=p/(1-p)` and use the positive real values of `R,h,t,u` above. Let

\[
\lambda=\frac{t+\sqrt{t^2+4u}}2,\qquad
\mu=\frac{t-\sqrt{t^2+4u}}2,
\]

\[
f=\frac{h-\mu}{\lambda-\mu},\qquad
e=\frac{(a-1)z-\mu}{\lambda-\mu},\qquad
q=(1-p)^a.
\]

Here `lambda>0>mu`, `|mu|<lambda`, and `lambda>z`. The last inequality follows by evaluating the characteristic polynomial at `z`:

\[
z^2-tz-u=(2-a)z^2-2Rz<0.
\]

**Theorem 2 (all-length reliability asymptotics).** As `n` tends to infinity through integers,

\[
VRel_{a,n}(p)\sim
\begin{cases}
\displaystyle\frac{h+u}{1-t-u}\,nq^n,&\lambda<1,\\[6pt]
\displaystyle f\,n^2q^n,&\lambda=1,\\[6pt]
\displaystyle\left(\frac f{\lambda-1}+\frac{ze}{\lambda}\right)n(q\lambda)^n,&\lambda>1.
\end{cases}
\tag{5}
\]

All displayed constants are positive. There is a unique critical `p_a` in `(0,1)` with `lambda=1`. Equivalently, writing `q_0=1-p_a`, it satisfies the explicit equation

\[
\boxed{q_0^{a-1}\bigl(2q_0+a(1-q_0)^2\bigr)=1.}
\tag{6}
\]

### Proof of the asymptotics

The recurrence solution is `F_m=f lambda^m+(1-f)mu^m`; likewise `E_m=e lambda^m+(1-e)mu^m`, while `S_m=lambda^m+mu^m`.

If `lambda<1`, every eigenvalue and `z` have modulus below one. The cycle contribution in (1), divided by `n`, tends to zero. The path generating function is

\[
\sum_{m\ge0}F_m w^m=\frac{1+zw}{1-tw-uw^2}.
\]

At `w=1`, it gives `sum_{m>=1}F_m=(h+u)/(1-t-u)`. This proves the first line of (5).

If `lambda=1`, then `F_m` tends to `f`, so `sum_{m=1}^{n-1}F_m~fn`. The first term of (1) is therefore asymptotic to `fn^2`; every other term is of smaller order. This proves the middle line.

If `lambda>1`, then `sum_{m=1}^{n-1}F_m~f lambda^n/(lambda-1)` and `E_{n-1}~e lambda^{n-1}`. The trace term lacks the factor `n`, and the `(-z)^n` term is negligible because `z<lambda`. This gives the last line after multiplying by `q^n`.

Finally, `lambda=1` holds exactly when `t+u=1`, or

`R(1+z)+(a-1)z=1`.

The left side is a strictly increasing polynomial in positive `z`, beginning at zero and tending to infinity. Thus the critical value is unique. Substitution `z=p/(1-p)` yields (6). Also `lambda<h`, since `h^2-th-u=az^2>0`. Hence `q lambda<q h=1-(1-p)^a<1`; all three regimes in (5) decay exponentially, with the displayed distinct polynomial factors.

## 6. Minimum-cut coefficient and independent checks

Let `K_{a,n}` denote the number of minimum cuts. The separate [cut classification](mader-cut-structure-agent146.md) proves

\[
K_{a,n}=\frac{n(n-3)}2+3n\,\mathbf1_{a=3}.
\]

Every induced subset of size greater than `an-2a` is connected, and exactly `K_{a,n}` subsets of size `an-2a` are disconnected. Formula (1) therefore has the sharp top-degree coefficients

\[
[z^k]C_{a,n}(z)=\binom{an}{k}\quad(k>an-2a),
\]

\[
[z^{an-2a}]C_{a,n}(z)=\binom{an}{2a}-K_{a,n}.
\]

In particular, at fixed `a,n`, the failure probability near full retention satisfies

\[
1-VRel_{a,n}(p)=K_{a,n}(1-p)^{2a}+O\bigl((1-p)^{2a+1}\bigr)
\quad(p\uparrow1).
\]

The program [check_reliability146.py](../sims/check_reliability146.py) implements the integer polynomial recurrence and independently enumerates every nonempty vertex subset of the recorded small graphs. It compares all coefficients, not only their sum or the cut coefficient. The exact [coefficient data](../sims/reliability-checks146.json) record the exhaustive results.

```bash
python3 problems/two-edge-orbit-connectivity/sims/check_reliability146.py --output /tmp/reliability-checks146.json
```

The transfer proof supplies the arbitrary-parameter theorem; these exhaustive computations corroborate the state reduction, cycle trace, unique-bad-link coefficient and boundary conventions.
