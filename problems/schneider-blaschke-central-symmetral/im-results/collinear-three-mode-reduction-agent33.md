# Collinear three-mode torus rigidity: exact resonance reduction and two certified exclusions

Agent 33, 2026-12-13, issue #4942. Author-level partial theorem, independent review pending. Combined with the preceding noncollinear three-mode theorem, every smooth torus-gauge candidate with at most three angular frequencies is excluded except a particular nonzero-jet branch of the collinear 1:3:5 resonance. No change to the original problem count.

## 1. Reduction without a frequency cutoff

Use the smooth torus-gauge hypotheses and homogeneous transverse Hessians of [A8](finite-fourier-endpoint-cross-mode-agent8.md). Modulo conjugation and actual translations, let a collinear three-frequency support have frequencies av,bv,cv, with 0<a<b<c integers and v primitive. Oddness implies that the sum of the two coordinates of v is odd and all three multipliers are odd. If one coordinate of v is zero, the odd support has fixed-circle symmetry and is rigid by [the A33 fixed-circle theorem](joint-linearization-and-fixed-circle-agent33.md). Otherwise each axis must have nonzero odd Hessian, since exact proportionality has sigma_2(A_even^{-1}Q_F)=-kappa with kappa>0. A mode of coordinate degree >=3 has zero transverse Hessian at that axis. Hence a=1 and both absolute coordinates of v are <=2. Oddness forces v=(2,1) up to reflections and coordinate interchange.

Work at the axis with transverse angular degree 2. Denote the actual complex Hessian amplitudes for multipliers 1,b,c by M,N,P. The lowest M has nonzero first Taylor coefficient t^2 (all other Hessians vanish at t=0). The top P is self-null by its unique doubled frequency, and has nonzero first coefficient t^(2c) by A8's smooth self-null endpoint lemma. The leading z-plane block of either is a nonzero complex multiple of vv^T, v=(1,i). Thus q(P,conj(M)) has a nonzero leading term at t^(2c-2), where q is the bilinear polarization of sigma_2.

The frequency c-1 therefore must collide with a positive sum of two frequencies. The only possible equalities are c-1=b+1 or c-1=2b: the other distinct positive differences are strictly smaller and the other sums strictly larger (or equal to 2, which cannot occur). Hence c=b+2 or c=2b+1.

If c=b+2 and b>=5, the doubled frequency 2b is unique, so N is self-null and nonflat. The difference b-1 is also unique, so q(N,conj(M))=0, contradicting the nonzero leading conjugate block. If c=2b+1 and b>=5, the resonance q(N,N)+2q(P,conj(M))=0 makes N nonflat at this axis; otherwise its self-product is flat and cannot cancel the nonflat second term. If s>=2b is the first nonzero Taylor exponent of N, its leading z-block after removing the coefficient and t^(s-2) is

    Z(s,k) = [[s(s-1), i k(s-1)], [i k(s-1), s-k^2]], k=2b.

The contraction with conj(v) equals (s+k)(s+k-2), nonzero. Since M has trace-zero leading z-block and higher-order mixed/third entries, q(N,conj(M)) has nonzero leading coefficient. But b-1 is unique for b>=5, contradiction. Thus the only possible triples are multipliers (1,3,5) and (1,3,7).

## 2. Exact finite-jet recurrence for both cases

Let x=t^2. Normalize the even support e(t)=1+t^2/2+... by common scaling and relative dilation of the planes. Rotate the angular phase and scale F to make the nonzero leading low amplitude 1. The radial amplitudes are t^2 a(x), t^6 b(x), z t^(2m)c(x), where m=5 or 7, a_0=c_0=1 and z!=0 by the exposed endpoint lemma; the b_j are unnormalized and may begin with zero. Gauge coefficients e_0=1,e_1=1/2, all e_j real. Other coefficients are complex; capitals denote their conjugates.

For a mode with first-coordinate degree k and second-coordinate degree l=k/2, remove its common t^(k-2), a further t from entries 02 and 12, x from entry 22, and the factor i from entries 01 and 02. The six remaining arrays at index j, in order 00,11,22,01/i,02/i,12, are

    ((k+2j)(k+2j-1)v_j, (k+2j-k^2)v_j,
     (1-l^2-k-2j)v_j, k(k+2j-1)v_j, l(k+2j)v_j, -kl v_j).

Conjugation conjugates the v_j and flips the two removed imaginary factors. The diagonal gauge arrays are ((2j+2)(2j+1)e_(j+1)), (2(j+1)e_(j+1)), ((1-2j)e_j). Let R_n(U,V) be the coefficient at index n of 2 det(A_even) q(U,V) after removal of t^(k+r-4), where k,r are the two transverse angular degrees. Then R_n is obtained by convolution of the arrays in

    A2(U0 V1 + U1 V0 + 2 U3 V3)
      + x A1(U0 V2 + U2 V0 + 2 U4 V4)
      + x A0(U1 V2 + U2 V1 - 2 U5 V5).

Negative indices are zero. Here a,b,c denote the arrays of normalized modes and z is separate. All equations below hold for every n. The constant term of the raw Hermitian low product at the axis is -16, fixing the required constant term. Thus for both cases we have

    R_n(c,c)=R_n(b,c)=0,
    R_n(a,bar a)+R_(n-4)(b,bar b)+zZ R_(n-(2m-2))(c,bar c)+16[x^n]det(A_even)=0.

For m=7 the other equations, ordered by the corresponding nonconstant Fourier products, are

    R_n(a,a)+2 R_(n-2)(b,bar a)=0,
    R_n(a,c)=0,
    R_n(b,b)+2z R_(n-2)(c,bar a)=0,
    R_n(a,b)+z R_(n-6)(c,bar b)=0.

For m=5 they are

    R_n(a,a)+2 R_(n-2)(b,bar a)+2z R_(n-6)(c,bar b)=0,
    R_n(b,b)+2z R_n(a,c)=0,
    R_n(a,b)+z R_(n-2)(c,bar a)=0.

These follow by collecting all signed sums: for 1,3,7 the positive nonzero sums/differences are 2,4,6,8,10,14; for 1,3,5 they are 2,4,6,8,10. No equations involving z are divided by zero: z is nonzero and the high self/mixed equations have already been divided by z or z^2.

At each n>=2, eliminate e_n from the constant equation at n-1, a_n from the frequency-2 equation at n, c_n from the highest self-equation, and b_n from the unique high mixed equation R_n(b,c)=0. The coefficients are respectively

    64n^2, -16n(n-1), -8k(k-1)n(n-1), -4k(k-1)n(n-1), k=2m.

Each is a nonzero constant; the recurrence script checks the exact affine-linear form and resulting substitution. There is no assumption of analyticity or of nonzero b_0. Taking conjugates of all eliminations is valid because e_j are real.

## 3. Complete exclusion of 1:3:7

At n=2 after the four eliminations, R_2(a,c)=0 is affine in b_0 with coefficient 21840. Eliminate b_0. Then the frequency-6 equation is affine in z with coefficient -2912. Eliminate z and retain the frequency-4 equation and its conjugate. For n=3,4 repeat the four eliminations and retain the remaining three complex equations and their conjugates. The R_3(a,c) residual is affine in b_1 with nonzero constant coefficient; eliminate b_1 and its conjugate. The remaining twelve integer primitive polynomials in a_1,A_1,c_1,C_1 have degrees 4,4,7,7,5,5,4,4,8,8,6,6.

The companion replay forms monomial multiples m P_i of total degree <=9 and their sums with conjugates. Exact rational arithmetic produces a positive integer D and a combination of 317 such rows (with nonzero rational normalizations) equal to the constant D. The proof checks the full, uncompressed polynomial identity over Q coefficient by coefficient; the denominator has 3878 bits. Consequently the necessary equations have no common complex solution, even without requiring z!=0 again or a nonzero b_0. This excludes every 1:3:7 triple.

## 4. Exclusion of the 1:3:5 branch b_0=0

At n=2 after the four eliminations, the frequency-4 equation solves z with nonzero constant coefficient -720. Retain the frequency-6 equation. For n=3 through 6 repeat the four eliminations and retain the two remaining complex equations and conjugates. If b_0=0 and b_1=0, the n=2 formula for z gives z=0, impossible. Therefore in this branch b_1!=0. Set b_0=bar b_0=0, divide each unstarred residual by b_1 (the replay checks exact divisibility), and take conjugates. The first residual is affine in b_1 with nonzero constant coefficient, so eliminate it and its conjugate. The remaining sixteen primitive polynomials in a_1,A_1,c_1,C_1 have degrees 4,4,2,2,5,5,3,3,6,6,4,4,7,7,5,5. An exact degree-six rational identity using 97 rows has positive constant D with 782-bit denominator. The full identity is checked over Q. Hence the zero-leading-jet branch is impossible.

## 5. Reproduction and remaining frontier

The exact certificate replay [SchneiderCollinear33.py](../sims/SchneiderCollinear33.py) with [GMP solver](../sims/SchneiderCollinearCertificate33.cpp) uses finite Taylor coefficients only. The modular rank selection and p-adic lifting are discovery steps; the final full rational polynomial identity is the mathematical certificate. Run from the sims directory:

    python SchneiderCollinear33.py 7
    python SchneiderCollinear33.py 5

The 1:3:5 branch b_0!=0 remains open at this checkpoint. The normalization b_1=b_0 u makes each unstarred residual divisible by b_0 and exposes constant-coefficient eliminations for bar b_0 and bar b_1 at the next two orders; this is a promising route, not a proved exclusion. General larger resonant spectra and general gauges remain open.
