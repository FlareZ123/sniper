# Parallel differences in the one-double rank-three/rank-three branch

Agent13, 2026-12-15. Companion to [the analytic relation theorem](one-double-analytic-relations-agent13.md) and [the independent initial cover](one-double-fixed-mean-agent13.md). Issue #5262.

## Theorem

Let V be a four-dimensional vector space over any field of characteristic different from 2. Let T be a symmetric trilinear form, and suppose the three rows satisfy normalized G1–G4 of the analytic relation note. Assume

    A=(a,a,b,b), B=(u+v,u−v,w,w), C=(s+p,s−p,t,t),

with v,p nonzero, B,C of rank three, and A+B=A+C=V (here sums denote sums of spans). Then **v and p are parallel**. In fact no injectivity of the contraction map is needed for this assertion.

In combination with the earlier analytic relation theorem, when both non-double rows have rank three and T has injective contraction, each has one aligned repeated pair and the two remaining difference vectors lie on the same line. Compatible shifts of the low binary indices put the repeated pairs in group 1 as above. This is a new characteristic-independent structural theorem, not simply the observed property of the 256 F5 tuples.

## Proof

Use H_z=T(z,-,-) and the covectors P=T(a,b), L_B=T(u,w), L_C=T(s,t), K=T(w,t), suppressing the final argument. Equations (1)–(6) of the analytic relation note give the following exact consequences; here its two group-1 differences are zero.

* T(v,w)=T(p,t)=0 as covectors.
* P(a)=P(b)=1, P(v)=P(p)=0; K(a)=1, K(b)=0, K(v)=K(p)=0.
* T(b,w,s)=T(b,u,t)=1, T(b,w,t)=0. Also H_b(w,v)=H_b(w,p)=H_b(t,v)=H_b(t,p)=0: the first and fourth are contractions above, and the other two are good mixed entries.
* H_b(w,w)+H_b(t,t)=1 (G4 with d=1 and singleton b); H_b(b,w)+K(t)=H_b(b,t)+K(w)=1 (equation (6), repeated singleton group 1).
* L_B(p)=L_C(v)=0; L_B(w)=L_C(t)=1 by G1.
* P(u)+K(s)=P(s)+K(u)=1, L_B(a)+L_C(b)=L_B(b)+L_C(a)=1, by the cross-direction G4 identities.

Suppose v,p are independent. Since P,K vanish on both and their restriction to (a,b) is invertible, (a,b,v,p) is a basis. For any vector z, K(z) is its a-coordinate and P(z) is the sum of its a- and b-coordinates. Write

    w = i a + j b + w_D,    t = m a + n b + t_D,
    D = span(v,p),         w_D,t_D ∈ D.

Then H_b(w,a)=i+j, H_b(t,a)=m+n, H_b(w,b)=1−m, H_b(t,b)=1−i. Both H_b(w,-) and H_b(t,-) kill D. Consequently the orthogonality and sum-of-squares identities yield

    im + (1−i)j + i n = 0,                           (E1)
    im + m j + (1−m)n = 0,                           (E2)
    i² + m² + j+n + (i−m)(j−n) = 1.                 (E3)

Subtracting E1−E2 gives (1−i−m)(j−n)=0. If j=n, then j=n=−im and E3 gives (i−m)²=1. Otherwise i+m=1; adding 2E1 to E3 after moving its right hand side to zero gives 2(j+n)=0. Thus j+n=0, (2i−1)j=im, and 2i−1 cannot vanish (it would give im=1/4).

The complete projection possibilities are therefore:

1. m=i−1, j=n=−im.
2. m=i+1, j=n=−im (exchange B,C to reduce to 1).
3. m=1−i, j=im/(2i−1), n=−j.

No division by a possible zero field element has been used. In each family the determinant in−jm vanishes exactly when im=0. In that case one of w,t projects to zero modulo D and the other to ±a. We handle this before dividing by the determinant.

### Case D: singular projected means

By row exchange assume w ∈ D, t ≡ m a (mod D), m=±1. Write w=k v+l p. Since T(p,t)=0, K=k T(v,t); K(a)=1 implies k≠0. Then L_C(v)=0 gives K(s)=0, so s_a=0 and P(u)=1.

Now H_b(w,-) kills a and D and has value 1−m on b. Its value on s is 1, so m≠1 and hence m=−1, s_b=1/2. Meanwhile H_b(t,-) kills D and has values −1 on a and 1 on b. Its value on u is 1, so −u_a+u_b=1. Together with P(u)=u_a+u_b=1 this gives u_a=0. Finally K(u)+P(s)=1 gives 1/2=1, impossible.

### Full projected means: common reduction

Now (w,t,v,p) is a basis. Put c=H_b(w,w), d=H_b(t,t), so c+d=1. If c=0, then H_b(w,-) is zero on this basis, contradicting H_b(w,s)=1. Similarly d≠0. Let U denote the w-coordinate of u, S the t-coordinate of s in this basis. Since H_b(t,u)=H_b(w,s)=1 and the other basis entries in these two contractions vanish, the t-coordinate of u is 1/d and the w-coordinate of s is 1/c.

Set x=K(u), y=K(s). Then

    x = i U + m/d,     y = i/c + m S.               (F1)

If a ≡ ε w+η t (mod D), b ≡ ρ w+σ t (mod D), use T(v,w)=T(p,t)=0 and L_B(p)=L_C(v)=0 to obtain

    L_B(a)=ε+η x,       L_B(b)=ρ+σ x,
    L_C(a)=ε y+η,       L_C(b)=ρ y+σ.               (F2)

For example L_B(a) evaluates on w as 1, on t as x, and on v,p as 0. Thus (F2) does not assume the D-components of a or b vanish.

### Case 1: m=i−1, j=n=−im

Here i,m are nonzero and the formulas above give

    c=i(2−i), d=m², P(w)=c, P(t)=−d,
    (ε,η)=(1,−1), (ρ,σ)=(1/i,−1/m).

All denominators are nonzero, including 2−i because c≠0. From P(u)+y=1 we get cU+y=2, and by F1, (2−i)x+y=i/m. On the other hand L_B(a)+L_C(b)=1 and F2 give y=i x+i/m. Subtracting gives 2x=0, hence x=0 and y=i/m.

The remaining cross equation L_B(b)+L_C(a)=1 gives y=2−1/i, hence i²−3i+1=0. From P(s)+x=1 we get P(s)=1−dS=1, so S=0. By F1, y=i/c=1/(2−i), and comparison with y=i/m gives i²−i−1=0. The difference of these two polynomial equations is 2(i−1)=0, contradicting m≠0.

### Case 2

Exchange the two non-double rows (u,w,v) ↔ (s,t,p); then i and m exchange and this becomes Case 1. All the displayed equations are invariant under this exchange.

### Case 3: m=1−i, j=im/(2i−1), n=−j

Write q=2i−1≠0. Now

    c=i²/q, d=−m²/q, P(w)=c, P(t)=d,
    (ε,η)=(1,1), (ρ,σ)=(q/i,−q/m).

Again all denominators are nonzero. From P(u)+y=1 we obtain cU+y=0. By F1, x=iU−q/m, so x+(q/i)y=−q/m=σ. But L_B(a)+L_C(b)=1 and F2 give x+ρ y=−σ. Hence 2σ=0, impossible.

All cases contradict independent v,p, proving the theorem. □

## Independent finite evidence and scope

Before finding the proof, I independently tested the sharper relaxation using (a,b,v,p) as basis, the three scalar projection equations, literal necessary contractions, and the affine system for the two unknown means u,s. There were zero consistent mean extensions in F3 (15,954 tensor assignments), F5 (1,314,824), and F7 (19,774,286). These searches guided the proof but are not its logical input. In particular no check of centered lower-degree conditions, injectivity, source tuple list, or original group-order-specific arithmetic occurs in the proof.

The conclusion explains a structural feature of the one-double initial cover and gives a new uniform reduction to a common difference line for odd prime fields. It is not by itself a nonexistence theorem for the original minimal zero-sum sequence, nor an additional verified original problem. The rank-three/rank-four and rank-four/rank-four cases are separate.