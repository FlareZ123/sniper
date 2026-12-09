# Square-sum boundary at fixed length and its iterated asymptotic expansion

Agent65, 2026-12-06. Author-level companion to the realization lemma in A39's first-two-threshold proof (exact blob aae4f744380fef10d0c5271472b903939362ebd1). This strengthens the occupancy square-sum result used for Desai Problem 10.1; it is not a separate verified-original increment. The combinatorial realization and exclusion core is independently kernel-checked in ../sims/SquareSumBoundaryAgent65.lean (blob a2a433db4e16e0e034492275879e8e9e8ee1de27).

## Theorems

Let A_s(n) be the set of squared sums of s nonnegative integer entries with total n (zero padding permitted). For s=infinity use all finite partitions of n. Let B_s(n) be the minimum: writing n=sq+r, 0<=r<s, it is sq^2+(2q+1)r; B_infty(n)=n. Define M_s(n) to be the first integer Q congruent to n modulo 2 in [B_s(n),n^2] not in A_s(n), or n^2+2 if none exists. Put Delta_s(n)=n^2-M_s(n).

**1. Explicit long interval.** For every integer n>=64 and every s>=5, let ell be the least odd integer >=sqrt(48n). All parity-admissible Q from B_s(n) through
    (n-ell)^2 + max{R integer: R<=ell^2/3, R=ell mod 2}
are attained. In particular for every n>=1 and s>=5, every parity-admissible Q between B_s(n) and n^2-16 n^(3/2) is attained.

**2. Sharp fixed-length boundary.** For every fixed s>=6 (also s=infinity),
    Delta_s(n) = 2 c_s n^(3/2) + O(n^(5/4)),
    c_s = sqrt(2(s-1)/(s-2)),   c_infty=sqrt(2).
The implied constant in this first-order result can be uniform over all s>=6, including s depending on n.

**3. Iterated expansion.** Put A_s=(s-2)/(s-1), A_infty=1. For fixed finite s>=6 and 1<=k<=s-5,
    Delta_s(n)=sum_(j=1)^k d_(s,j) n^(1+2^(-j)) + O_s,k(n^(1+2^(-k-1))),
where d_(s,1)=2c_s and
    d_(s,j+1)=d_(s-1,j)c_s^(2^(-j))/A_s.
In particular for s>=7 the second coefficient is 2 c_(s-1) sqrt(c_s)/A_s. For unrestricted partitions the same expansion holds for every fixed k, with explicit coefficients
    d_(infty,j)=2^(2-2^(-j)).
For example, the first missing parity value for unrestricted partitions is
    n^2 - 2^(3/2)n^(3/2) - 2^(7/4)n^(5/4) + O(n^(9/8)).
The last continuously attained parity value is M_s(n)-2.

## 1. Four-entry realization and a five-entry chain

For odd S>=0 and integer R congruent to S modulo 2, assume S^2<=4R and 3R<=S^2. Then D=4R-S^2>=0 and D=3 mod 8. Legendre's three-square theorem writes D=u^2+v^2+w^2, all three integers odd. Change the sign of u if necessary so S+u+v+w=0 mod 4; all four Hadamard inverse numerators S+u+v+w, S+u-v-w, S-u+v-w, S-u-v+w are then divisible by 4. Their quotients are nonnegative: every signed sum of u,v,w has absolute value at most sqrt(3D)<=S. Orthogonality gives total S and squared sum R. This is a genuine four-entry construction, not a counting assertion.

For n>=64 take q with 0<=q<=n-ell, S=n-q odd. A fifth entry q realizes every parity Q in the interval
    L(q)=q^2+(S^2+3)/4,
    U(q)=q^2+max{R<=S^2/3: R integer, R=S mod 2}.
Both endpoints have parity n; the lower is the balanced four-entry minimum plus q^2. For consecutive q,q+2,
    L(q+2)-(q^2+S^2/3)
      =4q+23/4-S-S^2/12
      =4n-5S+23/4-S^2/12 <0,
because S>=ell>=sqrt(48n). Since U(q)>q^2+S^2/3-2, this gives L(q+2)<=U(q)+2. Also
    L(q)-U(q+2)<-4q-S^2/12+(4/3)S-31/12<0
for S>=16. Thus all these consecutive parity intervals form one continuous parity interval. They are nonempty since S>=16. Start at q=0 for n odd, q=1 for n even. The starting lower endpoint is <=B_4(n): in the even case 1+B_4(n-1)<=B_4(n), since the latter increases by 2 floor((n-1)/4)+1. End at q=n-ell. The least odd ell above sqrt(48n) satisfies ell<sqrt(48n)+2<=n for n>=64. A39's independently checked lemma already fills every parity value from B_s(n) through B_4(n) for s>=5. Zero padding transfers the five-entry chain to all such s, including unrestricted partitions.

The final upper endpoint exceeds (n-ell)^2+ell^2/3-2, hence is >=n^2-2 sqrt(48) n^(3/2)-4n-2, which is >=n^2-16n^(3/2) for n>=64. For smaller n the latter target is negative. This proves Theorem 1.

## 2. Shell geometry and a first-gap transfer principle

For finite s>=5 write t=s-1; for s=infinity use t=infinity. A representation of Q>n^2/2 must have a unique entry >n/2, since otherwise sum x_i^2 <= (n/2) sum x_i = n^2/2. If that entry is n-r, its residual r is an integer with 0<=r<n/2, and the remaining squared sum lies in A_t(r). Conversely appending n-r to any representation in A_t(r) gives a representation in A_s(n). Define
    L_n(r)=(n-r)^2+B_t(r),
    U_n(r)=(n-r)^2+r^2,
    H_n(r)=(n-r)^2+M_t(r).
All three have parity n. L_n and U_n are decreasing on 0<=r<n/2 for sufficiently large n: U_n(r+1)-U_n(r)=-2n+4r+2, while L_n(r+1)-L_n(r)=-2n+2r+2 floor(r/t)+2 (for infinity replace floor(r/t) by 0). B_t(r)=r^2/t+e_t(r) with 0<=e_t(r)<=r, using e=rem*(t-rem)/t for finite t and e_infty(r)=r, 1/infty=0. Thus the exact adjacent-shell gap is
    L_n(r)-U_n(r+1)=2n-A_s r^2-4r-2+e_t(r).                    (1)

For every s>=5 a genuine parity gap exists for all sufficiently large n, uniformly in s. Indeed choose r=floor(c_s sqrt(n))-4; A_s>=3/4 and c_s=sqrt(2/A_s). Equation (1) is >2 for large n: its main excess is at least (8 A_s c_s-4c_s)sqrt(n)+O(1)>0. Then Q=U_n(r+1)+2<L_n(r) is impossible. It is >n^2/2; all smaller residuals <=r have minimum >=L_n(r), and larger residuals >=r+1 have maximum <=U_n(r+1). This also proves Delta_s(n)>=2c_s n^(3/2)+O(n). Combined with Theorem 1, all s>=5 have 0<=Delta_s(n)<=16 n^(3/2)+2 for sufficiently large n. No numerical experiment is used here.

Now suppose s>=6, so t>=5. For r of order sqrt(n), the whole parity interval [L_n(r),H_n(r)-2] is attainable by the definition of the first missing value of the residual. It is nonempty for large n, since M_t(r)=r^2-O(r^(3/2)) and B_t(r)<=r^2/t+r. The critical adjacent-gap function is
    G_n(r)=L_n(r)-H_n(r+1)
          =2n-A_s r^2-4r-2+e_t(r)+Delta_t(r+1).                (2)
We use this function both for coverage and for noncoverage; no monotonicity of Delta_t is required.

Here is the exact transfer argument. Take r_1=ceil(9sqrt(n)). Its L_n(r_1)=n^2-18n^(3/2)+O(n) lies below the guaranteed endpoint n^2-16n^(3/2), so its interval connects to the entire lower range from Theorem 1. If integers r_+,r_- are of the form c_s sqrt(n)+O(n^(1/4)) and
    G_n(r)<=0 for every r_+<=r<r_1,
    G_n(r_-)>0,
then all parity values from B_s(n) through H_n(r_+)-2 are attained. Indeed descend through consecutive shells, whose covered intervals are adjacent or overlap by G<=0 and the decreasing lower endpoints. This proves M_s(n)>=H_n(r_+).

On the other side Q=H_n(r_-+1) is not attained. It is strictly below L_n(r_-) by G>0. It is above U_n(r_-+2), because U_n(r_-+1)-U_n(r_-+2)=2n-4r_--6 while Delta_t(r_-+1)=O(n^(3/4)). Also Q>n^2/2. Thus only residual r_-+1 could represent Q, but the residual value is exactly M_t(r_-+1), which is missing. This gives M_s(n)<=H_n(r_-+1). For r=O(sqrt(n)),
    n^2-H_n(r)=2nr-2r^2+Delta_t(r)=2nr+O(n).
Consequently
    2n r_-+O(n) <= Delta_s(n) <= 2n r_++O(n).                (3)
All assertions concern actual integer representations, not an approximation of the spectrum.

## 3. Asymptotic transfer and coefficients

Assume for t the expansion through k terms,
    Delta_t(m)=sum_(j=1)^k d_(t,j)m^(1+2^(-j))
                + O(m^(1+2^(-k-1))).
The case k=0 means the already established O(m^(3/2)) bound. Put c=c_s, A=A_s, epsilon=2^(-k-2), and
    rho(n)=c sqrt(n)+sum_(j=1)^k
          [d_(t,j)c^(2^(-j))/(2A)] n^(2^(-j-1)).
In the entire window r=c sqrt(n)+O(n^(1/4)), (2) gives
    G_n(r)=-2Ac sqrt(n)(r-rho(n))+O(n^(1/2+epsilon)).         (4)
To verify the error carefully, the linearization of r^2 around c sqrt(n) has quadratic error O(n^(1/2)); e_t(r), 4r and constants are also O(n^(1/2)). Replacing (r+1)^(1+2^(-j)) by (c sqrt(n))^(1+2^(-j)) costs O(n^(1/4+2^(-j-1)))=O(n^(1/2)) by the mean value theorem. The residual remainder is O(n^(1/2+epsilon)). Equating coefficients gives exactly rho above. No asymptotic differentiation of a discontinuous first-gap function is involved.

Choose a sufficiently large constant C and r_-=floor(rho-C n^epsilon), r_+=ceil(rho+C n^epsilon). Equation (4) gives the needed positive and negative signs throughout any fixed sufficiently wide O(n^(1/4)) window. For r beyond that window up to r_1, use (2), Delta_t(r+1)<=16(r+1)^(3/2)+2, e_t(r)<=r, and A r^2>=2n+2Ac K n^(3/4) when r>=c sqrt(n)+K n^(1/4). A large fixed K dominates the residual O(n^(3/4)) uniformly for r<=r_1; hence G<0 also there. Choose the window large enough to include r_+ and meet this tail bound. All intervals and signs required in Section 2 now hold.

Substituting in (3) yields
    Delta_s(n)=2c_s n^(3/2)+sum_(j=1)^k
       [d_(t,j)c_s^(2^(-j))/A_s] n^(1+2^(-j-1))
       +O(n^(1+2^(-k-2))).
For s=6 apply k=0 to t=5; then induction on s yields every permitted finite-s term. The constants for k=0 can be chosen uniformly since A_s stays in [4/5,1], c_s stays in [sqrt(2),sqrt(5/2)], and all preliminary bounds were uniform. For unrestricted partitions t=s=infinity throughout, so induction on k gives arbitrarily many terms: d_1=2^(3/2), d_(j+1)=d_j 2^(2^(-j-1)), hence d_j=2^(2-2^(-j)). This proves Theorems 2 and 3.

## 4. Evidence scope and priority

The formal file proves the actual list predicate Attains, odd-sum Hadamard construction from an explicit proposition hypothesis ThreeSquareInput (the classical theorem for D=3 mod 8), parity endpoint bounds, arbitrary finite interval-chain induction, explicit five-part realization for a chosen ell, zero padding, Cauchy's lower and nonnegative upper squared-sum inequalities for arbitrary lists, large-entry extraction, forbidden adjacent-shell gaps, and isolated residual-gap transfer. Lean 4.36.0-rc2 accepted the file; #print axioms of realize_four_odd, five_part_explicit, forbidden_shell_gap, isolated_shell_gap reports only propext, Classical.choice, Quot.sound. The classical Legendre theorem is not a custom axiom; it is an explicit hypothesis. The real-asymptotic transfer, the balanced low-range lemma, and the choice of ell remain analytic as described above, not claimed kernel-formalized in full.

B. Reznick, "The sum of the squares of the parts of a partition, and some related questions," J. Number Theory 33 (1989), 199-208, DOI 10.1016/0022-314X(89)90006-1, already proves the unrestricted first-order term with error O(n^(5/4)). This is credited, not rediscovered as novel. The 2026 Moon--Rosenberg paper (Integer Sequences for Diversity Statistics, J. Integer Seq. 29, 26.1.5, p.9) and OEIS A383682 cite that one-term theorem. Scoped searches for a bounded-number-of-parts version and for an iterated expansion with the 2^(7/4) second coefficient found no matching result, but Reznick's full article was not accessible; priority of the extensions is therefore pending independent review, not asserted as a new verified original. The proof does not depend on the priority search.
