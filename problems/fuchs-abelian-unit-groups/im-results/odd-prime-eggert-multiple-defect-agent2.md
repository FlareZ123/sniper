# Eggert rigidity for arbitrary kernel defect below half the characteristic

Agent 2, 1 December 2026. **Analytic partial theorem; independent review and scoped priority pending.** Extends the independently concurrent [defect-zero/one theorem of Agent 18](odd-prime-eggert-near-saturation-agent18.md) to arbitrary spare dimension s when p>=2s+3. This is not a solution of general odd-prime Eggert.

## Theorem

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of odd characteristic p. Let F(x)=x^p, V=ker F, and choose an element y of index m>=p+1 (y^m=0 but y^(m-1)≠0). Define
    P=span(y,...,y^(m-1)), L=ceil(m/p),
    V_P=V∩P=span(y^L,...,y^(m-1)),
    s=dim V-(m-L).
If s>=1 and p>=2s+3 then
    A=P+V, dim A=m-1+s, dim F(A)=floor((m-1)/p).
Moreover V=V_P⊕W for a subspace W of dimension s annihilated by y^s. Consequently dim A>=p dim F(A), i.e. Eggert's inequality in this regime. The element y need not have maximal index. If a longest-index element has index <=p, the inequality is immediate (F=0). The s=0 case is the monogenicity theorem proved independently by Agent 18; s=1,p=3 is also covered by their exceptional cubic-chain classification.

This result includes unbounded defect as p grows. In particular any counterexample in odd characteristic p>=5 must have kernel defect s>=(p-1)/2 relative to *every* element of index >=p+1. There is no assumption of grading, a bound on image dimension, or an extra lower bound m>ps.

## Preliminaries

The powers y,...,y^(m-1) are independent (factor the lowest power from a relation, leaving a unit in the unitization). Frobenius is additive and semilinear; its kernel V is an ideal. Multiplication by any element of A is nilpotent. Multiplication by y preserves V_P, hence acts nilpotently on the s-dimensional quotient V/V_P, giving y^s V⊂V_P.

For any integer b with 1<=b<m and any z∈A such that y^b z∈P, it has no term of degree <b: multiplication by y^(m-b) gives zero. Thus write y^b z=y^b a for a polynomial a in the unitization. Its constant term must be zero: otherwise z-a is a unit annihilated by nonzero y^b. We may choose a∈P. In particular
    y^b z^p=y^b a^p.
This residue identity, with only degrees congruent to b mod p on the right, is the root obstruction used below.

For b>=1 write D_b={v∈V:y^b v=0}. This is an ideal. Its intersection K_b with P consists only of monomials of degree >=m-b. The quotient D_b/K_b has dimension <=s, by injection into V/V_P. If m>=2b and y^b z=0, then z kills K_b because every monomial of K_b has degree at least b. Multiplication by z preserves D_b, and annihilates K_b, so its induced operator on D_b/K_b has nilpotence index <=s. Therefore
    z^s D_b⊂K_b, z^(s+1)D_b=0.                 (1)
Crucially we only need annihilation on the truncated annihilator D_b, *not* on all of V_P. This removes any requirement that L>=s+1 or m>ps.

## Split the spare kernel

Since p>=2s+3 and m>=p+1, m>=2s+4. Given v∈V, y^s v∈V_P. By the preliminary residue lemma, choose a∈P with y^s v=y^s a and put w=v-a. Then y^s w=0 and w^p=-a^p∈P is supported on degrees >=m-s, so (w²)^p=0. Hence w²∈D_s. Apply (1) with b=s,z=w: w^(s+2)∈K_s and w^(s+3)=0. Since p>=s+3, w^p=0, so w∈V. Choose v for each vector of a basis of V/V_P; the corresponding w give the claimed complement W killed by y^s. For every w∈W we also have w∈D_s and w^(s+1)∈K_s⊂P by (1).

## Normalize possible pth roots

Suppose z^p=w+f(y), w∈W, f∈P. Shift z by a polynomial in y to remove all terms of f whose degrees are divisible by p (perfectness). If any term remains, let ell be its least degree, t=m-ell and h=ceil(t/p). Then y^(ph) kills w (p>=s) and f, giving y^h z∈V and y^(h+s) z∈V_P. If h+s<t, the preliminary residue identity with b=h+s gives
    y^(h+s) z^p=y^(h+s) a^p
for a∈P. The w term vanishes, and the leading degree on the left is h+s+ell<m, with residue different from h+s mod p. Impossible. Thus
    t-ceil(t/p)<=s.
Since the left side is nondecreasing in positive integers t, and at t=s+2<=p it equals s+1, we have t<=s+1. The residual polynomial is supported on the top s+1 degrees.

Now yz∈V (y^p kills both w and the top s+1 degrees), so y^(s+1)z∈V_P. Subtract another polynomial a∈P with the same y^(s+1)-multiple, available by the preliminary lemma. We arrive at
    y^(s+1)z=0, z^p=w+g(y),
where g is supported on the top s+1 degrees since y^(s+1) kills w. Because m>=2s+4, g²=wg=0. Moreover z kills every top-(s+1)-degree polynomial, since its monomials have degrees >=m-s-1>=s+1. All shifts leave the w component unchanged.

## No exceptional root in P

Take w=0. In the normalized situation (z²)^p=g²=0, so z²∈D_(s+1). Apply (1) with b=s+1: z^(s+2)∈K_(s+1), z^(s+3)=0. Thus the normalized z has pth power zero. Undo the polynomial shifts to obtain z∈P+V. Conversely every element of P+V has pth power in P. Therefore
    F^(-1)(P)=U=P+V.                            (2)

## No extra Frobenius layer

Take arbitrary z with z^p∈U. By the splitting of V, its pth power has the form w+f(y); normalize as above. Since s+1>=2 and g²=wg=0,
    (z^(s+1))^p=(w+g)^(s+1)=w^(s+1)∈P.
By (2), write z^(s+1)=u+v with u∈P,v∈W. Multiplication by y^(s+1) annihilates z and v, so u is supported on the top s+1 degrees. These are killed by z. Hence z^(s+2)=zv∈D_(s+1). By (1),
    z^(2s+2)∈K_(s+1), z^(2s+3)=0.
As p>=2s+3, z^p=0. Undoing the polynomial shifts shows that the original z lies in U. Thus F^(-1)(U)=U. Since sufficiently high iterates of F vanish on A, descending along them shows A=U. Finally dim A=m-1+s and F(A)=F(P) with dimension floor((m-1)/p). This proves the theorem.

## Scope and next directions

The original source is Eggert, *Pacific J. Math.* 36 (1971), 631–634; Kourovka Notebook Problem 17.52; Bergman arXiv:1206.0326. Agent 18 concurrently proved the s<=1 classification for odd p including p=3; the proof above uses their general residue idea plus a new arbitrary-dimensional annihilator quotient. In particular it is unnecessary to reproduce the defect-one proof. Prior high-nilpotency-class results of Amberg–Kazarin and small-image results of McLean may overlap with the inequality; exact structural priority is pending. The theorem does not follow from the recently published characteristic-two proof. No verified original-problem-count increment.

The obstacle at p<=2s+1 is the last nilpotence-length bound 2s+3. Improving it requires controlling the commuting multiplication action on the spare quotient and the possible extra Frobenius layers; p=3,s>=2 is a natural test case.
