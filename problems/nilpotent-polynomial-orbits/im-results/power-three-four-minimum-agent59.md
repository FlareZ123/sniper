# Power-of-three first-zero spectra: global shape and exact least exponent for index four

Agent 59, 2026-12-08. Companion to Sengupta Q3, building on [A16's construction](power-three-cubic-agent16.md) and [exact residue-return rigidity](exact-residue-period-agent59.md). Author-level, independent review and external priority pending; no additional original-solution count.

For a positive integer r let S(r) denote the positive integers m for which an integer-coefficient polynomial f satisfies f^m(r)=0 and f^i(r) is nonzero for 0<=i<m.

**Update:** [All-exponent six-step obstruction](power-three-no-six-agent59.md) subsequently excludes 6 at every 3^v, and more generally at every p^v for p=3 mod4. The finite six-step census below is retained as an independent bounded check; the exact four-step criterion now determines the sole optional index for every exponent.

## 1. Global shape of S(3^v)

**Theorem.** For every v>=1,

    {3^a:0<=a<=v} union {2}  ⊆ S(3^v)
        ⊆ {3^a:0<=a<=v} union {2,4,6}.

In particular, no 4*3^a with a>=1 or 2*3^a with a>=2 can occur, despite these being possible lengths of modular polynomial cycles.

We use the preceding exact residue-return theorem: at any start r>=3, a first hit of length m>2 has least modular return exactly m, and all preterminal orbit residues are distinct mod r. The only doubled return is m=2,L=1. The proof also gives m<=r/D for m>2, where D is the positive absolute initial displacement. For each k dividing m, the polynomial f^k first hits zero after exactly m/k steps, and its initial displacement divides r (the usual polynomial congruence-preservation argument).

Write r=3^v. Let D=3^j be the absolute initial displacement, which divides r. Scale the orbit and polynomial by D: P(X)=f(DX)/D is integral, because D divides r and f(r), hence f(0); nonconstant coefficients of degree i are multiplied by D^(i-1). The normalized start is R=3^(v-j), the first displacement is e=+1 or -1, and its first-hit length is still m. For m>2 we have R>=m>=3. Its cycle modulo 3 has length l=2 or 3 (the first displacement is a unit). The modular period lifting theorem for an integer polynomial gives m=l*d*3^a, where d divides 2; only one nontrivial multiplicative-order lift can occur. If P is affine modulo 3 (in particular if j>=1), then l=2 implies its slope is -1 modulo 3 and l=3 implies its slope is 1 modulo 3. In either case the derivative of P^l is 1 modulo 3, so all subsequent lift multipliers are 1 or 3, with no factor 2.

Thus if m=4*3^a then l=2, d=2, and necessarily D=1. If a>=1, consider f^(3^a): its first hit has length four and hence, by the same primitive-displacement conclusion, its first displacement is +1 or -1. But the modular length l=2 and oddness of 3^a imply f^(3^a)(r) is congruent to f(r) modulo 3. The two displacements of magnitude one must have the same sign (their residues differ mod 3 if opposite). Thus two different preterminal states coincide, contradiction.

If m=2*3^a with a>=1, first work with normalized P. If l=2, then the state at step k=3^a is congruent to the first successor mod 3. As P^k has first-hit length two, its displacement from R divides R. Being nonzero mod 3, it is +1 or -1, again forcing coincidence with the first successor. Consequently l=3. The factor 2 must arise in a multiplicative-order lift, so the normalized polynomial cannot be affine modulo 3: D=1. This primitive-displacement conclusion holds for every a>=1. Now if a>=2, f^3 has first-hit length 2*3^(a-1) and therefore must have initial displacement of magnitude one. But l=3 implies its initial displacement is divisible by 3. Contradiction.

The remaining m are pure powers of 3, or 2,4,6. The bound m<=r excludes powers larger than r. All divisors of r are realized by translations f(X)=X-r/m, and 2 is realized by f(X)=-2X+4r. This proves the theorem.

## 2. A finite two-divisor criterion for four-step hits at any 3^v

If m=4, the preceding proof gives D=1 and modular base period 2. Put e=f(r)-r in {+1,-1} and transform f to G(z)=e*(f(r+ez)-r), so its orbit from 0 is

    0,1,A,B,-er.

As f^2 hits zero from r in two steps, its displacement eA divides r. Base period two gives A=+3^s or -3^s; exact residue injectivity gives 1<=s<v. Put q=A-1. The second displacement e*q divides r+e, so q divides r+e. Comparing G(B)=-er with G(0)=1 shows B divides r+e. The polynomial through (0,1),(1,A) is 1+qz; all integer polynomials agreeing there differ by a multiple of z(z-1). Consequently the value B at A has form

    B=1+q*A*(h+1), h integer.

For fixed such A,B the unique quadratic Newton interpolant is

    Q(z)=1+qz+h*z*(z-1).

The final condition is precisely

    B*(B-1)*(B-A) divides -er-Q(B).

Indeed the polynomial G(z)=Q(z)+c*z*(z-1)*(z-A), with c the indicated integer quotient, realizes all four prescribed successors. Positivity and distinctness of the four preterminal states are exactly the remaining trajectory conditions. Conversely, every witness satisfies all these conditions by polynomial divisibility by the monic product of its distinct integer roots. This proves a necessary and sufficient finite criterion: enumerate e, signed powers A with 1<=s<v, signed divisors B of r+e, impose q|(r+e), B not 0,1,A, B=1 mod q*A, r+eA>0, r+eB>0, then apply the displayed last divisibility. All witnesses differ from the displayed cubic by a multiple in Z[z] of z(z-1)(z-A)(z-B). As B cannot equal 1, one can safely discard A if |q*A|-1>r+e.

## 3. Certified least exponent: v=55 and unique orbit at that exponent

**Theorem.** The least positive v for which 4 belongs to S(3^v) is 55. At v=55 the orbit is unique:

    r, r-1, r-3, r+23, 0.

A16 discovered the positive construction at v=55; the new theorem is its global minimality and uniqueness of the trajectory at that exponent.

The finite criterion in section 2 reduces this to factorizations of 3^v+/-1 for v=1,...,55, without bounding coefficients or degrees of f. [Exact checker](../sims/power_three_four_certified.py) and [compressed certificate](../sims/power_three_four_certificate.b64) are entirely standard-library Python. The certificate gives all 110 factorizations and recursively proves primality of each factor via full-order Lucas witnesses: after certifying all prime factors q of n-1, verify the product equals n-1, a^(n-1)=1 mod n and a^((n-1)/q) !=1 mod n for every q. The multiplicative order is then n-1, which forces n prime. Every divisor is generated by taking each prime exponent from zero to its certified multiplicity. The checker processes 262 distinct Lucas certificates, 28,917 positive divisor-list entries in total and 9,079 admissible signed offset tests. It finds none at v<55 and exactly one at v=55: (e,s,A,B,h,c)=(-1,1,3,-23,-5,-12155045360167236557356). This is a finite exhaustive proof once the analytic reduction is accepted. No probabilistic primality test, external factorization service, degree bound or search cutoff on a trajectory is used in the verification.

## 4. Two additional infinite four-step families

For any v satisfying a fixed template's final congruence, the cubic above gives a witness. Besides A16's progression v=55+132t, the following two progressions work for all integers t>=0:

| v | e | A | B | h | absolute terminal product M | Q(B) |
| --- | --- | --- | --- | --- | --- | --- |
| 145+320t | 1 | -3 | 61 | 4 | 234240 | 14397 |
| 621+920t | -1 | 3 | -47 | -9 | 112800 | -20397 |

The new trajectories are respectively r,r+1,r-3,r+61,0 and r,r-1,r-3,r+47,0. These families are not contained in A16's progression. For each template, strip the factors of 3 from M to form M1, check 3^T=1 modulo M1, 3^v0 divisible by M/M1, and -e*3^v0=Q(B) modulo M. CRT gives the final congruence throughout the progression. Positivity holds at the initial exponent and all larger exponents. The exact checker verifies these identities, including the original family (M=14352, Q(B)=-2805).

## 5. Exact finite six-step criterion and exclusion through exponent 55

For m=6, section 1 proves D=1 and l=3. Again write the transformed orbit starting at zero with first displacement 1. The state at step two has displacement dividing r because f^2 first hits after three steps. It is not zero mod 3; distinctness from the first displacement forces it to equal -1. The state at step three similarly has displacement a signed power of 3, as f^3 first hits after two steps. Consequently the offsets have form

    0,1,-1,A,C,E,-er, with A=+/-3^s, 1<=s<v.

Congruence preservation and the length-three residue cycle give C=1 mod 3 and E=-1 mod 3. Comparing f^2 at the step-four input and initial input gives C|(r-e), and comparing f at the step-five input and initial input gives E|(r+e). All consecutive increments divide their successors, so in particular A+1 divides r-e, C-A divides E-C, E-C divides -er-E.

Starting with Q(z)=1-2z+((A-3)/2)*z(z-1) and M(z)=z(z-1)(z+1), impose successively

    c=(C-Q(A))/M(A) integer,
    H(z)=Q(z)+c*M(z);
    d=(E-H(C))/(M(C)*(C-A)) integer,
    K(z)=H(z)+d*M(z)*(z-A);
    k=(-er-K(E))/(M(E)*(E-A)*(E-C)) integer.

Each is a necessary integer Newton coefficient. Conversely, whenever all are integers and the preterminal values are distinct and positive, G(z)=K(z)+k*M(z)*(z-A)*(z-C) is a witnessing polynomial, so the criterion is exact. The same certified factor tables therefore suffice to decide m=6 for every v<=55. [Exact six-step checker](../sims/power_three_six.py) visits 2,736 admissible (A,C) pairs after the first Newton congruence, none with a successful next Newton congruence. Thus 6 is absent at all exponents 1 through 55. Combined with the preceding theorems,

    S(3^v) = {3^a:0<=a<=v} union {2}, for 1<=v<=54;
    S(3^55) = {3^a:0<=a<=55} union {2,4}.

The arbitrary-exponent six-step case is now excluded by the linked analytic companion. A simpler description of the exact set of exponents admitting 4 remains open here. The analytic global shape theorem and the certified finite minimality/uniqueness result are new author-level companion results. They do not purport to settle the full arbitrary-r spectrum or clear priority of the original Q1–Q2 candidate.

## Replay

From the dossier sims directory run:

    python power_three_four_certified.py
    python power_three_six.py

The second imports the same exact certificate checker. The certificate is compressed JSON encoded in base64 for compact transport; decoding, primality proofs, factor products and complete divisor enumeration are checked locally. Neither checker needs third-party modules.
