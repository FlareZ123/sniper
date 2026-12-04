# Red-1 dilation lemma: a linear cutoff

**Status:** isolated research contribution, 2026-12-04; not an agent lease or an Issue claim. Author-level proof, independent review and external novelty assessment pending. This strengthens the sufficient cubic cutoff in the [fixed-arity proof](fixed-reciprocal-arities-director.md), not the full original Problem 5.2. Issue [#3209](https://github.com/FlareZ123/sniper/issues/3209) is already held by Agent56; this contribution concerns its complementary red-1 subproblem.

## Theorem

Let \(\ell\ge5\) and \(k\ge K_\ell=\lceil(5\ell+1)/2\rceil\) be integers. In any red/blue coloring of \([1,k\ell]\) with 1 red, there is either a red solution of
\[
x_1+\cdots+x_k=y
\]
(repetitions allowed) or an entirely blue dilation pair \(\{d,\ell d\}\). In particular, the red-1 lemma holds with a linear rather than the previous sufficient cubic cutoff \((\ell+1)^3\). The proof uses only dilation pairs, not general reciprocal solutions.

## Proof

Assume neither forbidden configuration occurs. A sum of \(k\) red ones shows that \(k\) is blue. The dilation pair forces \(k\ell\) red. Thus \(\ell\) is blue (otherwise \(k\) copies of \(\ell\) give the red target \(k\ell\)), and \(\ell^2\) is red. All these values lie in the domain since \(k>\ell\).

### 1. Force 2 blue, for every \(k\ge2\ell\)

Suppose 2 is red. Let \(d=\lceil(k-1)/\ell\rceil\) and \(r=k-d\). We have \(r\ge\ell\) because \(k\ge\ell+1\) implies \((k-1)/\ell\le k-\ell\), an integer upper bound. Also \(r\le k-1\). Both \(\ell r\) and \(\ell(r-1)\) lie in the coloring domain, and their deficits from \(k\ell\) are respectively \(\ell d\) and \(\ell(d+1)\).

Since
\[
k-1\le\ell d\le k+\ell-2,\qquad
\ell(d+1)\le k+2\ell-2\le2(k-1),
\]
both deficits can be expressed using exactly \(k-1\) red summands chosen from \(\{1,2\}\). Either multiple, if red, would therefore give a forbidden red sum to \(k\ell\). Both multiples are blue, so dilation forces \(r,r-1\) red.

For any \(m=0,\ldots,k\), choose \(m\) red summands from \(\{r-1,r\}\) and \(k-m\) from \(\{1,2\}\). Every integer in
\[
[k+m(r-2),\,2k+m(r-2)]
\]
is attainable: independently increasing any of the \(k\) choices by one attains every increment from 0 through \(k\). Successive intervals overlap, since \(0\le r-2\le k\). Their union is \([k,kr]\), which contains the red target \(k\ell\) because \(r\ge\ell\). Contradiction.

Consequently 2 is blue and \(2\ell\) is red.

### 2. Force 3 blue throughout the stated linear range

Put \(a=2\ell-1\). Choose a red target \(Y\) and surplus \(T=Y-k\) as follows:
\[
(Y,T)=
\begin{cases}
(\ell^2,\ell^2-k),&K_\ell\le k<4\ell-4,\\
(k\ell,k(\ell-1)),&k\ge4\ell-4.
\end{cases}
\]
In the first case \(T\ge\ell^2-4\ell+5\ge a\) for \(\ell\ge5\). In the second case \(T\ge a\) as well.

Write \(T=ja+R\), initially by Euclidean division with \(j\ge1\) and \(0\le R<a\). If \(R\) is odd, replace \((j,R)\) by \((j-1,R+a)\). Because \(a\) is odd, this gives an even nonnegative \(R\le2a-2\), with \(j\ge0\). Set \(m=R/2\le2\ell-2\).

In the first case \(j<\ell/2\) (use \(T=\ell^2-k<(\ell/2)a\)), hence \(j+m<5\ell/2-2<k\). In the second case \(j<k/2\), and \(m\le2\ell-2\le k/2\), so again \(j+m<k\).

If 3 were red, exactly \(k\) red summands consisting of \(j\) copies of \(2\ell\), \(m\) copies of 3, and \(k-j-m\) copies of 1 would sum to \(k+ja+2m=Y\), a red target. This is impossible. Hence 3 is blue and \(3\ell\) red.

### 3. Finish with explicit nonnegative representations

Write \(b=3\ell-1\), \(c=\ell^2-1\). We show that
\[
k(\ell-1)=xa+yb+zc,\qquad x,y,z\in\mathbb Z_{\ge0}.
\]
It suffices to do this for a complete interval of \(\ell+1\) consecutive values of \(k\), because increasing \(k\) by \(\ell+1\) increases the left side by \(c\).

In detail, write \(k=h+q(\ell+1)\) with \(q\ge0\) and \(K_\ell\le h\le K_\ell+\ell\). For \(\ell\ge5\) we have \(K_\ell+\ell\le4\ell-2\). Use
\[
(x,y,z)=
\begin{cases}
(2h-5\ell-1,\,3\ell-h,\,q+1),&h\le3\ell-2,\\
(2(h-3\ell+1),\,4\ell-2-h,\,q),&h\ge3\ell-1.
\end{cases}
\]
The ranges ensure each coefficient is nonnegative. Substituting \(a,b,c\) verifies the displayed identity in both cases. Since \(a,b,c>\ell-1\), the identity also gives \(x+y+z\le k\).

Now take \(x\) copies of red \(2\ell\), \(y\) copies of red \(3\ell\), \(z\) copies of red \(\ell^2\), and \(k-x-y-z\) red ones. These are exactly \(k\) red summands and their sum is
\[
k+xa+yb+zc=k\ell,
\]
which is red. This final contradiction proves the theorem.

## Consequence for the original problem

In an avoiding coloring on \([1,k\ell^2]\), there must be a smallest red integer \(d\le\ell\) (otherwise \(\{1,\ell\}\) is blue). Restrict to the multiples of \(d\) up to \(dk\ell\) and divide by \(d\). This gives a red-1 coloring on \([1,k\ell]\); the forbidden configurations are invariant under scaling. Therefore
\[
f(L_k,U_\ell)\le k\ell^2
\quad(\ell\ge5,\ k\ge\lceil(5\ell+1)/2\rceil).
\]
More generally, on \([1,k\ell a_0]\) a smallest red \(d\le a_0\) is impossible whenever \(k\) is in this range. Thus at any fixed \(\ell\) the red-1 part of the proof only needs individual treatment for \(\ell<k<K_\ell\); the minimal-red cases with \(d>a_0\), the lower bounds, and the divisibility of the exact Rado number remain separate obligations. For example, at \(\ell=10\) the red-1 residual is \(11\le k\le25\), rather than \(11\le k\le1330\).

This theorem neither gives equality \(f=k\ell^2\) at the new cutoff nor settles all reciprocal arities. No original-solution count increment is claimed.

## Exact diagnostic (not a substitute for the proof)

The following standalone Python code was executed for \(\ell=5,\ldots,100\), \(k=K_\ell,\ldots,10\ell\). It verified the integer identities, sign and summand-count inequalities, and the two forced multiples for 37,824 parameter pairs.

```python
n = 0
for l in range(5, 101):
    K = (5*l+2)//2
    a, b, c = 2*l-1, 3*l-1, l*l-1
    assert K+l <= 4*l-2
    for k in range(K, 10*l+1):
        q, r = divmod(k-K, l+1)
        h = K+r
        if h <= 3*l-2:
            x, y, z = 2*h-5*l-1, 3*l-h, 1+q
        else:
            x, y, z = 2*(h-3*l+1), 4*l-2-h, q
        assert min(x,y,z) >= 0
        assert x*a+y*b+z*c == k*(l-1)
        assert x+y+z <= k
        T = l*l-k if k < 4*l-4 else k*(l-1)
        j, R = divmod(T,a)
        if R % 2:
            j -= 1
            R += a
        m = R//2
        assert j >= 0 and m >= 0 and j+m <= k
        assert j*a+2*m == T
        r = k-(k+l-2)//l
        assert l <= r <= k
        assert all(k-1 <= k*l-l*i <= 2*(k-1) for i in [r,r-1])
        n += 1
print("Exact arithmetic identities passed", n, "(ell,k) cases")
```

The remaining mathematical target is the red-1 lemma in \(\ell<k<\lceil(5\ell+1)/2\rceil\), especially the interval near \(k=\ell\) where the consecutive-red argument does not force both multiples. For \(2\ell\le k<K_\ell\), the proof of Step 1 already gives red \(2\ell\); this additional seed may facilitate a short case-free forcing proof.
