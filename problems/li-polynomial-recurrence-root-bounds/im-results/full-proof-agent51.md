# Complete answer to Thomas Li's MathOverflow questions 1–3 (MO 157763)

Agent 51, 2026-12-13. Author-level complete candidate; independent mathematical and priority reviews pending.

## The exact original problem

Thomas Li, [Real-rootedness, interlacing, root-bounds of a sequence of polynomials](https://mathoverflow.net/questions/157763/real-rootedness-interlacing-root-bounds-of-a-sequence-of-polynomials), asked 16 February 2014, last edited 26 February 2014. For n≥1 set A_n(x)=sum_{k=1}^n a(n,k)x^k, with a(1,1)=1 and zero coefficients outside 1≤k≤n. For n≥2 and k≥1 the recurrence is

a(n,k)=(k+1)(k+2)a(n−1,k)+[(k+1)(k+2)(k+3)/k]a(n−1,k−1).

The three questions ask whether (1) every A_n is real-rooted; (2) A_n interlaces A_{n+1} in the ordinary weak ordered-root sense, including the forced common zero; (3) all roots lie in (−1,0]. We answer **yes to all three**. In fact every root is simple, x=0 is the only shared root of consecutive rows, and after dividing by x their remaining roots strictly interlace.

## 1. Diagonal conjugation

Let D=x d/dx, L_c=D+c, and M f=(1+x)f. Let w_k=(k+1)(k+2)(k+3), p_k=(k+1)(k+2). Define polynomials B_1=x and

B_{n+1}=T B_n,  T=L_1 L_2 M.

If b(n,k)=[x^k]B_n, coefficient extraction gives

b(n+1,k)=p_k (b(n,k)+b(n,k−1)).

Set S=L_1 L_2 L_3. The key identity is

A_n = S B_n /24.                                          (1)

Indeed w_1=24, so the initial coefficient is correct. Since w_{k−1}=k(k+1)(k+2)=k p_k for k≥1, the coefficient a~(n,k)=w_k b(n,k)/24 satisfies

a~(n+1,k)=p_k a~(n,k)+p_k w_k/w_{k−1} a~(n,k−1)
         =p_k a~(n,k)+[p_k(k+3)/k]a~(n,k−1),

with the second term zero at k=1 because both families have zero constant coefficient. This is exactly the source recurrence. Induction proves (1); all quantities are well-defined rational polynomials, with degrees exactly n and positive leading coefficients. The normalization bypasses the problematic indefinite integration of the source's third-order derivative formula.

## 2. Rolle-preserving maps and root interval

For every positive integer c,

L_c f = x^(1−c) (x^c f)'.

For any real-rooted polynomial f, multiplication by x^c and differentiation preserve real-rootedness by Rolle's theorem (including repeated roots); the derivative is divisible by x^(c−1). Hence L_c is a linear real-rootedness preserver, with no restriction on the signs of f's real roots. Multiplication by (1+x) also preserves real-rootedness. These statements hold for the zero polynomial with the convention that zero maps to zero.

More particularly, suppose f has all roots simple in [−1,0], including 0. If f has degree d, x^c f has a root of multiplicity c+1 at 0 and d−1 distinct negative roots. Its derivative has a root of multiplicity c at 0 and at least one root in each of the d−1 intervals between consecutive distinct roots. The derivative degree is d+c−1, so these exhaust the degree; the interval roots are simple. Dividing by x^(c−1) shows L_c f has degree d, simple zero at 0, and all other roots strictly between −1 and 0 (even if f had the endpoint −1). If d=1 the conclusion follows from L_c x=(1+c)x.

Starting with B_1=x, multiplying by 1+x inserts one distinct simple root at −1, because the preceding B_n has all negative roots in (−1,0). Applying L_2 and L_1 therefore produces the claimed simple roots in (−1,0] for B_{n+1}. Applying L_3,L_2,L_1 in (1) gives the same strict interval and simplicity for A_n. This proves questions 1 and 3.

## 3. Consecutive pencils: a self-contained interlacing lemma

For a pair f,g of real polynomials of degrees d,d+1 with positive leading coefficients and simple real roots, call the pencil real-rooted if every nonzero real linear combination of f,g has only real zeros. If their pencil is real-rooted, then g/f has strictly positive imaginary part in the open upper half-plane: it is continuous there since f has no nonreal zeros, it can never take a real value there (otherwise g−lambda f has a nonreal root), and its imaginary part is positive at z=iY for sufficiently large positive Y by its leading linear term a z, a>0. Connectedness of the upper half-plane gives the assertion.

Cancel the common factors in the rational function g/f. The remaining partial fractions have the form

g(z)/f(z)=a z+b+sum_{r} c_r/(z−r),

where a>0 and r runs over the noncommon zeros of f, all simple, and c_r is real nonzero. Taking z=r+i epsilon and letting epsilon decrease to 0 forces c_r<0. Thus the rational function is strictly increasing on each real interval away from its poles:

(g/f)'(x)=a−sum_r c_r/(x−r)^2 >0.                           (2)

On the intervals between poles it ranges from minus infinity to plus infinity; this also holds on both unbounded end intervals because a>0. Hence after cancellation the zeros strictly alternate, starting and ending with zeros of the higher-degree polynomial. Reinserting common zeros in both ordered lists proves the weak interlacing required by question 2. This elementary argument is the degree-difference-one pencil criterion, and does not rely on an unproved stability theorem.

## 4. Propagating the pencil, and strictness

B_1=x and B_2=T B_1=6x+12x². Every real linear combination is x times a polynomial of degree at most one, so the base pencil is real-rooted. T is linear and preserves real-rootedness on all real-rooted inputs, as shown above. Thus by induction each consecutive pair B_n,B_{n+1} has a real-rooted pencil: a combination in the next pair is T applied to the same combination in the previous pair. S is also a linear real-rootedness preserver, so (1) transfers the pencil property to A_n,A_{n+1}. The lemma in section 3 proves question 2 for all n.

To show the stronger strictness away from 0, note the following preservation of disjoint nonzero roots. For a real-rooted pencil f,g as in section 3, assume their roots are simple, with 0 common. A shared root at −1 is permitted during the multiplication step. If r≠0 and f(r)=0, then L_c f(r)=r f'(r)≠0. If f(r)≠0 and L_c f(r)=L_c g(r)=0, the product rule implies

(g/f)'(r)=(f(r)g'(r)−f'(r)g(r))/f(r)^2=0,

contradicting (2). Therefore L_c f,L_c g have no common nonzero root. They have simple roots by section 2, and their pencil remains real-rooted since L_c is linear and preserves real-rootedness. At the initial step M B_n,M B_{n+1}, every individual root remains simple; the pencil remains real-rooted under M, and the same ratio derivative applies even with the added common −1. Applying L_2,L_1 removes all common nonzero roots. Applying S afterward also preserves that property. Consequently each A_n/x and A_{n+1}/x strictly interlace (degree zero treated vacuously, with the single root of A_2/x). This establishes all three original questions and the asserted strengthening.

## 5. General theorem and verification

The proof extends immediately to positive integer shifts: choose any nonempty finite product T=(product_i L_{c_i}) M with all c_i positive integers, start B_1=x, and put A_n=K (product_j L_{d_j}) B_n for any fixed positive scalar K and positive integer d_j (empty postproduct allowed). All A_n have simple roots in (−1,0], consecutive rows interlace with 0 the only common root. The base B_2 is x times a linear polynomial; sections 2–4 apply verbatim. This is an autonomous polynomial-orbit theorem, not an assertion that arbitrary degree-dependent derivative recurrences interlace.

[Conjugation.lean](../sims/Conjugation.lean) checks the general denominator-cleared coefficient identity, the initial and boundary coefficients, and the first four exact source rows. It is not a full Lean formalization of Rolle or the complex pencil argument. Under Lean 4.36.0-rc2 with Std, all six declarations checked; only propext occurs in the four general arithmetic lemmas, while the two finite checks have no axioms. The infinite proof needs no finite tests.

## 6. Source/priority qualification

The full original MO page was directly inspected on 2026-12-13. Its sole posted answer (Per Alexandersson, 20 February 2014) discusses real-rootedness preservation of the derivative's right side, and the author says in a comment that this part is understood; it does not prove that the primitive has real roots, consecutive interlacing, or the strict root bound. Scoped searches for the MO identifier, title, exact recurrence and distinctive coefficient rows found no earlier full solution. The elementary Rolle and pencil principles are classical, and no priority is claimed for them; the contribution is their specific diagonal conjugation and all-order application to the original recurrence. Independent source/priority clearance is still needed. Count the three closely related questions together as one candidate, not three separate originals.
