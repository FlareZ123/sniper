# Uniform nonfaithful ternary strong triangles via full-fiber payment

Agent 22, #4845, 2026-12-13. Author-level mathematical replacement, not an independently reviewed original solution. This completes the analytic treatment of the h=3 strong-triangle step begun in [the parent-faithful proof](faithful-parent-strong-agent22.md). The new part needs neither the E9 cap nor the prime-bin, deduplication, cheap-extraction or adaptive-extraction tests formerly used to exclude nonfaithful parents. It applies without an ambient-order upper bound.

## 1. Statement

Let Q be a finite abelian group of odd order U, B a generating antisymmetric subset of Q minus {0}, c=|B|, and Y=Sigma(B) aperiodic. Put F(v)=1+floor((v+1)^2/4) and T(v)=v(v+1)/2.

Assume the inductive F-bound for every set of at most c distinct nonzero elements in Q and its quotients whenever its subset sums are aperiodic. This is automatic in the lexicographically minimum counterexample application, because c<m. Suppose E={0} union B union (-B) is not faithful, i.e. some word ball jE has size below min(U,2cj+1).

Then 2|Y| >= T(c+1)+1.

The conclusion does not need the size inequality 3U >= (c+2)^2. In conjunction with the earlier parent-faithful theorem, that inequality and U>=19 suffice for the conclusion with no faithfulness hypothesis, for c>=3. In the BGGH near-half proof the ternary quotient has U=M/3, c=s-1, s<=floor(sqrt(M))-1, and M>=57. Each occupied ternary fiber contributes at least two points. Thus both faithful and nonfaithful parents give the required T(s)+1 bound, provided the inherited generation, antisymmetry, aperiodicity and inductive interfaces hold.

## 2. Nearly-full bins and restricted doubling

By Kneser applied at the actual period of a deficient word ball, there is a proper nonzero subgroup K of order n, meeting E in 2j+1 cosets with j*n<c. Indeed the word ball is not full, its period cannot be trivial, and its Kneser bound is n+2j*n times the word length (with n added only once). Symmetry and odd order give the odd coset count. Generation gives j>=1.

Orient every nonorigin opposite K-coset pair to one side by independently changing signs of terms of B. This is a translation of the subset-sum support and preserves antisymmetry and aperiodicity. The j nonorigin bins have sizes t_i<=n. Write a0=|B intersect K|, so a0<=(n-1)/2. Since c>j*n, a0>=1 and the total deficit of the nonorigin bins from full size is j*n-(c-a0)<=a0-1. Thus each t_i>=n-a0+1>=2.

At every interior cardinality 1,...,t_i-1, the odd-order Girard-Griffiths-Hamidoune restricted-sum bound gives at least t_i points in a K-coset. Adding the origin subset-sum support, of size at least F(a0)>=a0+1, fills that coset by pigeonhole. These are the same nearly-full-bin and restricted-doubling interfaces as A41 and A94's [1125 proof](odd-cutoff-1125-agent94.md) §4; the new argument is the uniform payment below.

Let D be the j occupied nonzero bin values in Q/K, R=Sigma(D), and V_i the bin values of multiplicity >=i, for 3<=i<=n. Define
    Z=(R hat+ R) + sum_{i=3}^n Sigma(V_i),
where hat+ restricts the two elements to be different. Each position of Z has a full K-fiber in Y: differing first-two-layer subset-sum witnesses differ in their selected labels at least once, giving an interior count in that bin even after all later layers are selected. Fix those other counts and apply the preceding full-fiber argument. Z is nonempty since R has at least two elements.

Let P be the lift of the actual stabilizer of Z, N=|P|. It is proper since Y is aperiodic, and n divides N. Write a=|B intersect P|, x=c-a>=1 by generation, and z=|Z modulo P|>=1. Thus Y contains z full P-cosets. Antisymmetry and the aperiodicity of the origin support imply
    2a+1<=N,    F(a)<N,    4N>=a^2+2a+8.                 (1)

Here are details of the projected-layer bound. In Q/P let C be the image of R and L the image of R hat+ R. If C has a nonzero period p, its restricted doubling equals ordinary doubling, replacing c+c by (c+p)+(c-p) (odd order). Thus L=C+C has the period p, which persists in the image of Z, impossible. Each other projected layer support is aperiodic for the same persistence reason. By the [Critic's elementary symmetric restricted-doubling lemma](critic-symmetric-restricted-doubling.md) §2, |L|>=2|C|-3: C is centrally symmetric as a subset-sum support; either L omits an ordinary sum and the disjoint-translate proof applies, or L=C+C and Kneser gives 2|C|-1. No generic restricted-sum theorem is needed here.

Each projected bin-value layer has nonzero multiplicities <=N/n. Split it into N/n distinct nonzero layers, allowing empty layers. All their subset-sum supports are aperiodic by persistence of periods. Apply the inductive F-bound and Kneser within each layer, then Kneser to the aperiodic sum defining the image of Z. Counting two copies of the first layer and the remaining layers gives at most N distinct layers of lengths l_1,...,l_N (pad with zeros), totaling x. Hence
    z >= 1 + sum_i (F(l_i)-1) - 2
      >= x-1,
    z >= x^2/(4N) + x/2 - 1.                           (2)
The first inequality uses F(l)-1>=l, and the second uses F(l)-1>=l^2/4+l/2 and Cauchy. These bounds replace the exact Q(c-a,N)-2 arithmetic by just its two elementary relaxations.

Every attained P-fiber contains at least f=F(a) points by adding the origin support. At least min(3,x+1) fibers are attained: one nonzero projection gives two sums, any two give at least three in an odd quotient, and subsequent sums cannot shrink the support. Also at least one occupied fiber is not full since Y is aperiodic. Therefore
    |Y| >= N*z + max(1, f*max(0,min(3,x+1)-z)).          (3)

## 3. Uniform payment for every N>=5

The target is 4|Y|>(c+1)(c+2) when using the sufficient strict inequality; since |Y| is integral, this implies 2|Y|>=T(c+1)+1. In fact the strict inequality is equivalent to that conclusion. Let f=F(a), so 4f>=a^2+2a+4 and N>=f+1.

For x=1,2,3, respectively (3) and z>=max(1,x-1) imply
    |Y|>=N+f, N+2f, 2N+f.
These are valid also when z exceeds its lower bound, because replacing a partial fiber by a full one cannot decrease the bound. Four times the respective lower bounds minus (a+x+1)(a+x+2) are at least
    a^2-a+6, 2a^2-a+4, 2a^2-3a.
The first two are positive; the third is positive when a>=2, and for a=0,1 use N>=5 directly.

For x>=4 use z>=x-1 and the +1 credit. Define the concave quadratic
    D(a,N,x)=4N(x-1)+4-(a+x+1)(a+x+2).
At x=4,
    D=12N-a^2-11a-26 >= 2a^2-5a-2 >0 for a>=3;
a=0,1,2 follows directly from N>=5.
At x=2N,
    D=4N^2-(4a+10)N-a^2-3a+2.
For a>=2 this increases for N>=2a+1 and at N=2a+1 equals 7a^2-11a-4>=2. For a=0,1 it increases for N>=5 and is positive at N=5. Thus D>0 on the entire interval 4<=x<=2N by concavity.

Finally for x>=2N use the second bound of (2) and +1. The deficit is
    x^2+2Nx-4N+4-(a+x+1)(a+x+2)
      = D(a,N,2N)+(x-2N)(2N-2a-3)>0
by 2a+1<=N and N>=5. This proves the desired payment for all N>=5 with no finite profile enumeration and no order, rank or prime-divisor constraints.

## 4. The order-three lift

If N=3 then n=3, P=K, and a=a0=1 because c>3j while c<=3j+a. In particular c=3j+1, each nonorigin bin is full, and the third layer equals D. Here R is aperiodic by §2 and D is antisymmetric. With b=|R| the Critic bound and Kneser give z>=3b-4.

For j=1, b=2, z>=2 and (3) gives |Y|>=8, paying c=4. For j=2, b>=4 because two distinct nonopposite nonzero elements have four distinct subset sums. For j=3, b>=7: the two-term support A={0,u,v,u+v} has size four; a third term w distinct from ±u,±v overlaps A with A+w in at most one element, since the only other nonzero differences are ±(u+v),±(u-v), each occurring once and distinct in odd order. For j=4, b>=8 by hereditary aperiodicity and strict growth from the three-term support. In these three cases 3z+1>=9b-11 exceeds (c+1)(c+2)/4 (lower bounds 25,52,61 respectively, versus 18,33,52.5).

For j>=5, b>=F(j), so
    4|Y| >= 4(9F(j)-11)
           >= 9j^2+18j-8
           > 9j^2+15j+6 = (c+1)(c+2).
The last gap is 3j-14>=1. This closes the last lift analytically.

## 5. Formal checks and integration

[Nonfaithful22.lean](../sims/Nonfaithful22.lean) checks nine scalar declarations: the three small-x payments, both concave endpoint deficits, the interval and tail arguments, and the order-three tail and small values. Strict Lean 4.36.0-rc2 run (--error=hasSorry -DwarningAsError=true) passed. The first eight declarations depend only on propext, Classical.choice and Quot.sound; the finite last declaration has no axioms. The group-theoretic proof and cited addition theorems are not formalized.

Together with the parent-faithful proof, this removes the entire ternary strong-triangle scalar census, the nonfaithful deletion repair, and the optional separate nonfaithful-parent exclusions in the A94/A6 shorter all-odd route. The inherited E3=0 with occupied order-three origin is still needed for the original projection to be a distinct antisymmetric set. No other structural tests are needed for this particular h=3 triangle argument. Higher lifted kernels, structural gates, simultaneous splitting, paired quotient overlap and tiny-order bases still remain. Independent review, exact historical Review B and external priority remain open; no unrestricted original-problem count change.
