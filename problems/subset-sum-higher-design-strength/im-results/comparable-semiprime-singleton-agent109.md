# Comparable-prime larger-order singleton exclusion: unbounded quotient-one band (A109)

## Statement and dependency

For distinct primes 5 <= e < d < 15e, inside-subgroup target X and k=d+r with 0<=r<d, the necessary active-vector equation W=P+constant from A67 (prime-order-inside-agent67.md) is impossible. Combined with the exact Director certificate for d<=10000, this excludes the entire comparable quotient-one band, not merely a larger finite scan. For e>=173 this completes the comparable larger-order singleton case via A67's quotient reduction. Author-level companion; no original-count increment. The active-vector reduction and modular moment identities are prior author-level dependencies.

For d>10000, let m=floor((d+r)/e) (1<=m<=29), k=d+r, and X in [0,d-1]. Define
P_X(y)=sum_{i=1}^r #{0<=h<=r-i: iy+h=X (mod d)}
and W_X(y)=sum_{j=1}^m #{0<=h<=k-ej: ejy+h=X (mod d)}.
All slopes nonzero in F_d; each W term has oscillation at most one. Hence osc(P)<=m if W-P is constant. The exact sums are sum P=r(r+1)/2 and sum W=m(k+1)-em(m+1)/2.

## 1. Outside target X>r

P(0)=P(1)=0. Thus W(0)=W(1)=c. Since X+d>k, direct evaluation gives W(0)=floor((k-X)/e), W(1)=floor(X/e). Their equality implies c=floor(m/2); W>=c everywhere. Summing yields
r(r+1)=2m(k+1)-em(m+1)-2dc.
Since e(m+1)>k, for even m this implies r(r+1)<mr+2m, hence r<=m; for odd m it implies r(r+1)<d+mr+2m. In either case 75r<d: otherwise d<=75r and d>10000 imply r>=134, whereas r^2-103r-58<0 is impossible. Consequently e>d/15>5r and e>=r+2, and all W summands are binary. Reflection (y,X)->(1-y,k-X) preserves W-P and the outside-target case, by h->L-h in each interval. We may assume X<=k/2.

### m=1
Here c=0. The total identity gives Delta=d-e=(r-2)(r+1)/2>0, so r>=3. The quotient condition k<2e gives d>2Delta+r. In the scaled variable w=e y, W is the circular interval {X-h:0<=h<=Delta+r}, of span Delta+r. P's i=1 term contains r points at step Delta in this coordinate (e=-Delta mod d). If r>=4 then Delta>r; the first three have minimal circular containing span min(2Delta,d-Delta)>Delta+r, contradicting W=P.

For r=3, Delta=2. The interval is {X-h:0<=h<=5}. Its containing the i=1 points -2X+2h (h=0,1,2) requires 3X mod d in {4,5}. Containing i=2 points -X+h (h=0,1) requires 2X mod d in {1,2,3,4,5}. Twice the former residue minus three times the latter lies in [-7,7] and is divisible by d; it is zero, impossible modulo 3.

### m even >=2 or odd >=5
Let c=floor(m/2), choose the integer w=floor(X/c)+1, and take y=e^{-1}w mod d. For every j=c,...,m we show 1<=jw-X<=ej-r-1<d. The lower bound follows from cw>X. If w<=e the upper follows from X>=r+1. If w>e it suffices to show (m/c-1)X+m+r+1<=me. Since X<=k/2 and me>mk/(m+1), the inequality follows from
m/(m+1)-(m/c-1)/2 >= 1/12
and k/12>m+r+1 (d>10000, r<d/75, m<=29).
In detail the rational coefficient inequality reduces, for m=2c, to 12c(2c)-6(2c+1)c>=c(2c+1), and for m=2c+1 to 12c(2c+1)-6(2c+2)(c+1)>=c(2c+2), valid for c>=1 and c>=2 respectively. The gap implies the least nonnegative representative h=d-(jw-X) exceeds k-ej, so all these m-c+1 terms vanish. Thus W<=c-1, a contradiction.

### m=3
Now c=1 and W(0)=1 imply X>k-2e>=k/3>d/3. Hence P(4)=0 since 4i+h<=4r<X. Write Delta=4e-d>r, also Delta<d because 3e<=k. If 2Delta<=X, both j=1,2 are present at y=4: their representatives X-Delta, X-2Delta are nonnegative and at most k-e, k-2e respectively (use 2X<=k and 3e<=k). This contradicts W(4)=1.

Otherwise 2Delta>X, i.e. e>(d+X/2)/4. Take w=max(X+1,floor((X+d)/3)+1), and y=e^{-1}w mod d. All three terms vanish, by the gaps
1<=w-X<=e-r-1;
1<=2w-X<=2e-r-1;
1<=3w-X-d<=3e-r-1.
Indeed w-X<=d/9+1 since X>d/3, hence the first. If w=X+1 the second follows from 2e-X>d/8-3r/8>r+3; otherwise 6e-(2d-X)>-d/2+7X/4>d/12>3r+9. The third is positive by construction and <=r+3<3e-r-1 (use 2X<=d+r). These are all genuine gaps <d because ej<=k; the missing-interval argument applies to each. Contradiction W>=1.

## 2. Inside target X<=r: genuinely finite rational obstruction

P(0)=r-X, P(1)=X, so |A|=|2X-r|<=m. Its mean r(r+1)/(2d) is at least r/2-m since osc(P)<=m. Thus r(d-1-r)<=2md. With s=d-1-r and a=min(r,s), a<=4md/(d-1)<4m+1. Hence a<=4m<=116. The low and high bands are disjoint for d>10000.

Use the Director's exact moments M_j=sum_y(2y-1)^j(W-P), j=0,...,4 (semiprime-singleton-moments-director.md). All must vanish in F_d since d>5. In that notation M0=D0, with
D0=m(r+1)-em(m+1)/2-r(r+1)/2.
Represent r modulo d by integer r0=a (low) or -1-a (high), t=r0+1. The M0 equation forces e congruent to
E=(r0+1)(2m-r0)/(m(m+1)).
If E=0 or reduces to zero modulo d this is impossible because 5<=e<d. Define H_n^(j)=sum_{i=1}^n i^{-j} over Q. In the low band the field harmonic prefix H_r^(j) is the reduction of H_a^(j); in the high band it is the reduction of -(-1)^j H_a^(j), because the full nonzero power sum vanishes. Accordingly put
S0=m-r0,
Sj=E^{-j} H_m^(j)-H_a^(j) (low) or E^{-j} H_m^(j)+(-1)^j H_a^(j) (high),
D0=0, Dj=t Sj-S_(j-1), j=1,...,4.
All rational denominators are invertible modulo a valid d: m,a<=116, d>10000, and E nonzero modulo d. The remaining moments are
M1=A D1;
M2=A^2 D2+((t^2-1)D2-2tD1+D0)/3;
M3=A^3 D3+A((t^2-1)D3-2tD2+D1);
M4=A^4 D4+2A^2((t^2-1)D4-2tD3+D2)+((3t^4-10t^2+7)D4+(-12t^3+20t)D3+(18t^2-10)D2-12tD1+3D0)/15.

Thus d divides the gcd of their exact rational numerators, computed independently of d. Exhaust the finite box m=1..29, a=0..4m, low/high, A congruent a modulo 2 and |A|<=min(m,a) in the low band or <=m in the high band (d-1 even). The included exact Fraction certificate reports 58 E=0 sizes, 65,910 moment profiles, 899 all-zero rational profiles (all low with E=1 and a=m-1 or m), maximum nonzero numerator gcd 49,361 and largest prime divisor 3,797. Every all-zero profile forces e=1 modulo d, impossible; every nonzero gcd lacks a prime divisor d>10000. No candidate survives.

This is a finite rational calculation independent of any upper bound on the prime d. The prior Director d<=10000 certificate completes the lower range.

## Reproduction and status

Run python3 sims/semiprime_bounded_moments109.py from the problem directory; it asserts the exact tuple (58,65910,899,49361,3797) and checks each gcd's prime divisors by exact trial division. Lean 4.36.0-rc2: sims/ComparableSingleton109.lean compiles 13 scalar arithmetic lemmas with standard axioms only, including the key gap, size and modular-residue inequalities. The combinatorial active-vector bridge, cyclic interval containment and rational certificate are not end-to-end Lean formalized. Independent mathematical reviews requested. Remaining targets include small-e comparable higher quotients and noncomparable larger-order cases.
