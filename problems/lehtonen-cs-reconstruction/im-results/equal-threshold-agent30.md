# Closed sharp stock threshold for the equal-multiplicity symmetric binary deck (A30)

Status: complete **author-level companion theorem** to the already internally verified original Lehtonen P7.4, not a second original solution. This replaces the earlier exact finite decision of [A81](triple-equal-agent81.md) (ad1b56379728aec2b66fd65df28a59755ac52b50) with a constant-size closed arithmetic threshold. The analytic proofs of the marked ladder, mixed-step junction, and cycle gap theorems are linked below. No new original count; independent review and external priority pending.

## 1. Statement

Let 2<=a<b be fixed integers and let s>=1. Consider symmetric functions on the binary alphabet with total arity N=(1+a+b)s, and their deck of identifications having s slots of each weight 1,a,b. Equal decks mean a common such weighted minor up to permutation of its slots. The threshold is the least s for which every such equality forces the two symmetric functions to be identical. Nonbinary input or arbitrary nonsymmetric competitors are not covered. The output codomain may be arbitrary; all failures have Boolean witnesses.

The following gives the exact threshold S_*; alignment holds iff s>=S_*. The value infinity means no s works.

1. Put D=gcd(b-a^2,ab-1). If gcd(a+1,b)!=1 or gcd(b+1,a)!=1 or D does not divide a-1, return infinity.
2. Write b=(a+1)q+r, 1<=r<=a. Write b-2=(a+2)z+v, 0<=v<a+2. Set
```
S_A = a-1+q,
S_U = 2z+1 + (0 if v=0, 1 if 1<=v<=2, 2 if v>=3),
S = max(S_A,S_U).
```
If S>=2a-1, return S. If a divides b, return 2a-1.
3. Put k=a-q-1. If S=S_A and either (k=1 and r>=3) or (k=2 and r>=4 and r>D), replace S by S+1. If S>=2a-1, return S.
4. Write b=ha+e with nonzero signed remainder e of smallest absolute value (take positive in a tie); put E=|e|. If E>S-a+1 or h=1, return S.
5. Put T=2a-2, c=h-1. For any integers C,T' and positive c,E define the two-point stock envelope
```
p = max(0,floor((T'-C)/(c+2E))),
W(C,c,T',E) =
  max( min(C+c*p, T'-2E*p),
       min(C+c*(p+1), T'-2E*(p+1)) ).
```
Set
```
M = W(2h-3,c,T,E)                                  if e>0;
M = W(0,1,T,E)                                     if e<0 and h=2;
M = max(W(2h-5,c,T,E), W(2h-4,c,T-E,E))             if e<0 and h>=3.
```
Return S_* = max(S,M+1).

There are just three gcd tests and a bounded number of integer operations, irrespective of the sizes of a,b,s. In particular no search over s, no count-graph search, and no enumeration of residue pairs remains. For example a=9,b=37 has S_*=12 (A81's explicit failed marked case s=11 is repaired at 12). The formula incorporates both the finite cycle boundary and all nondivisible small-ratio marked obstructions.

## 2. Reduction to unit, marked, and cyclic exchanges

A81 proves that the equal-degree incidence components permit independent permutations of their slots, reducing every deck equality to one of the six permutations of the three weight types, and conversely each such permutation is a valid comparison. The identity asks only visibility, supplied by the two unit-swap conditions U. A cycle and its inverse have identical alignment status. The exact unit conditions are the two gcd tests and s>=S_A, s>=P(b,a,s) in [A81's larger-fixed](resonant-unit-swap-agent81.md) and [smaller-fixed](sharp-fixed-agent81.md) theorems.

For clarity the smaller-fixed threshold can itself be made closed. For s=2j+1 (odd), the condition s>=P is equivalent to b<=(a+2)j+2: if s<b-1, write b-1-s=ta+u, 0<=u<a, then P=2t+1+min(u,2), so t<=j with u=0 required at t=j. For s=2j (even), it is equivalent to b<=(a+2)j-a+2: t<=j-1 with u<=1 required at t=j-1. Both equivalences also hold for s>=b-1, where P=1. These alternating upper bounds on b increase strictly with s. Their first crossing occurs at s=2z+1 for v=0, s=2z+2 for v=1,2, and s=2z+3 for v>=3, giving S_U above. Thus S is initially the exact common unit threshold.

The modular cycle obstruction D|(a-1) is necessary for every s by A81. If s>s_A the cycle passes once U holds. Under U at s=s_A necessarily s<=2a-2 (A81's stock inequality), and when a does not divide b the exact remaining boundary failures are the two scalar cases in [A30's cycle-gap theorem](cycle-gaps-agent30.md) (4ae132b7f9a04d4206fe8f8eb29f19f694d07737). This explains step 3. If a divides b, the marked exchange fails for every U-positive s<2a-1 and passes at/above 2a-1 by A81; then the cycle at that stock passes since s>s_A. All exchanges pass for every U-positive s>=2a-1 once the modular conditions hold.

Each of the canonical comparison properties is monotone in s: fix the extra triple of slots at all zero or all one. Alignment at s implies equality on [0,(1+a+b)s] and [1+a+b,(1+a+b)(s+1)], which cover the new count domain. In the remaining range, step 4 returns S if E>S-a+1 because the [mixed-step junction theorem](marked-junction-agent30.md) (f979697f3cc7f6ef8425b253c49a39dd9e6aec5e) proves marked alignment there. If h=1 the near-multiple ladder theorem proves it. Otherwise every s from S through 2a-2 is in the near-multiple range and has h<=s, so the exact [residue ladder theorem](marked-ladder-agent30.md) (2b8179d411bf2546eeb31f5706c448d7654ff77d) applies. It remains to derive the closed marked threshold rather than searching its pairs.

## 3. The sharp stock cutoff of a single ladder

Fix h>=2, s>=h, L=h+1, H=h (positive remainder) or H=h-1 (negative). Let the number of row transitions be Q=m-1>=0. A ladder has the exact obstruction iff there exist distinct x,y in [0,L-1] satisfying the three inequalities of the residue ladder theorem. The following **sharp stock cutoff** eliminates all these pairs:
```
A ladder obstruction exists iff s <= C_Q,

C_Q = (h-1)*floor(Q/2)+2h-3                 if H=h;
C_Q = floor(Q/2)                           if H=h-1 and h=2;
C_Q = (h-1)*floor(Q/2)+2h-5+(Q mod 2)       if H=h-1 and h>=3.       (1)
```
The case h=1 always aligns.

### 3.1 The score maximum

Write s+Q=Lp+r0, 0<=r0<L. For a residue x let X=(r0-x) mod L. In the inequality K<=l+r from the ladder theorem, the quantity K is 2p-Q-[x>r0]-[y>r0], and l,r are the negatives of the flags for the two pairs (x,y) and (X,Y) having a coordinate >=H. Thus the inequality is equivalent to
```
2p-Q <= score(x,y)
score = [x>r0]+[y>r0]-[max(x,y)>=H]-[max(X,Y)>=H].        (2)
```
The maximum over distinct pairs is simple. Let n=L-1-r0, the number of residues strictly above r0. The flags subtract one if the pair meets P=[H,L-1], and one if it meets R={r0+1,...,r0+(L-H)} modulo L. These sets have length one (plus) or two (minus); they lie at the top and bottom of the n-element above region, except that R wraps when n<L-H.

The exact maximum M_L(n) is as follows:
```
H=L-1:
 n>=4 -> 2;  n=3 -> 1;  n=0,L=3 -> -1;  otherwise -> 0.

H=L-2:
 n>=6 -> 2;  n=4,5 -> 1;  n=2,3 -> 0;
 n=1 -> 0 for L>=5, else -1;
 n=0 -> 0 for L>=6, -2 for L=3, else -1.
```
To verify these cases, two above residues avoiding both sets score 2; there are at least two such residues exactly when n>=4 in the plus case or n>=6 in the minus case. With one or no such residues, the pair can score 1 by choosing two above residues meeting only one bad set, precisely n=3 in the plus case or n=4,5 in the minus case. For n=2 (plus) or n=2,3 (minus), all pairs of above residues meet both sets and score 0, and a single above residue meets at least one set. For n=1 the sole above residue lies in both sets; the maximum is 0 if there are two outside residues avoiding both, else -1 in the minus case. At n=0 all scores are negatives of the number of sets met; the displayed small-L exceptions follow from the number of residues avoiding both and whether a pair can meet just one. In the plus n=1 case two outside residues always avoid both. This accounts for every case and exhibits a maximizing pair. [Lean](../sims/LadderCut30.lean) kernel-checks both universal upper bounds and explicit maximizing pairs for every symbolic L>=3, r0.

As r0 increases, M_L(L-1-r0) is nonincreasing; its upward jump at the wrap is at most 2. Therefore 2p-Q-M_L(L-1-r0) is nondecreasing as s increases. Ignoring the other two endpoint inequalities for now, the largest s satisfying (2) for some pair is
```
max_{0<=r0<L} {L*floor((Q+M_L(L-1-r0))/2)+r0-Q}.       (3)
```
By monotonicity all smaller integer s also satisfy (2). Evaluating (3) gives exactly the three expressions C_Q in (1). Here is an explicit choice of maximizing r0, separating Q even and odd:
```
case                       Q even        Q odd
plus L>=5                  L-5           L-4
plus L=4                   3             0
plus L=3                   1             2
minus L>=7                 L-7           L-5
minus L=6                  5             1
minus L=5                  3             0
minus L=4                  1             3
minus L=3                  0             1
```
Indeed in (3) the largest r0 in a fixed score band gives its maximum; for even Q only score 2 can increase floor(Q/2) by 1, while scores 0,1 leave it unchanged and negative scores decrease it by 1. For odd Q scores 1,2 increase floor(Q/2) by 1, scores -1,0 leave it unchanged, and -2 decreases it. Comparing the at most three bands with the displayed M table gives exactly the maximizing r0 above. Substitution yields (1). This derivation is valid even if the upper stock C_Q is less than h, in which case there is no obstruction in the assumed stock range.

### 3.2 The two remaining endpoint inequalities

The ladder theorem also requires d1>=-l and d2>=-r, where d1,d2 count the increments of the normalized residue sum on the forward and reversed-complement ladders. For Q>=3, both are >=1: in the first three steps each of the two distinct residues can wrap at most once (L>=3), and they cannot wrap simultaneously, leaving at least one increment; subsequent increments are nonnegative. Since -l,-r are 0 or 1, these inequalities are automatic.

For Q=2, d1 can be 0 only for the pair {0,1}, and similarly d2 for the complemented endpoint pair. If H>=2 then such a pair has no flag, so the inequalities are again automatic. In the remaining h=2,H=1 case the upper bound C_2=1<h excludes any obstruction.

For Q=0 the earlier one-row theorem proves failure exactly when s<=2H-3, agreeing with (1) on s>=h. For Q=1 it suffices to add the following fact: **an obstruction persists when the ladder is lengthened by one row** with the same H,h,s. Indeed at its right endpoint the normalized complementary sum n'_Q is nonpositive. If negative, it remains negative at the next row by monotonicity. If zero, the absence of boundary contact says both least complement residues are <H<=L-1, so neither wraps when advanced by one; the deficit sum decreases by L-2 while the sum of those residues increases by 2, making n'_{Q+1}=-1. Thus the uncontacted nonself pair has no vertex at the new right endpoint and remains uncontacted. The left endpoint is unchanged. This works also for a single-row obstruction. Consequently Q=1 inherits all the Q=0 failures. In the plus case (1) gives no additional stock. In the minus case h>=3 it adds only s=2h-4, relevant when h>=4. At that stock take x=h-1,y=h, Q=1; then r0=h-4, X=h-2,Y=h-3, K=-1,l=-1,r=0,d1=1,d2>=0. All three inequalities hold. For h=2 the cutoff remains below h. This proves (1) in all cases and also the asserted monotonicity in Q.

## 4. Eliminating the search over stock

In the actual near-multiple exchange, the longest full middle run has length ceil((2a-s-1)/E), so its Q is
```
Q_max = floor((2a-s-2)/E)=floor((T-s)/E).
```
The shorter possible length cannot introduce an obstruction if the longer has none, by the just-proved monotonicity in Q. Thus marked failure is exactly s<=C_{Q_max}. Equivalently there exists Q>=0 such that s<=C_Q and s<=T-EQ.

For positive remainder, write Q=2p+v with p>=0 and v=0,1. The cutoff C_Q does not depend on v, and v=0 gives the larger allowable stock T-EQ. Thus the largest possible bad stock equals
```
max_{p>=0} min(2h-3+(h-1)p,T-2Ep).
```
For negative remainder h=2 the same expression uses C=0,c=1. For negative remainder h>=3, allow both v=0,1, replacing C by 2h-5+v and T by T-Ev. Each resulting integer envelope has an increasing affine branch C+cp and a decreasing affine branch T'-2Ep. For p up to their real crossing (T'-C)/(c+2E) the first is smaller, and afterwards the second is smaller. Therefore the maximum occurs at one of the two adjacent integers around the crossing, or at 0 if the crossing is negative. This is exactly W in the theorem. [Lean](../sims/LadderCut30.lean) checks the general envelope inequalities.

The allowed stock in the near-multiple range is S<=s<=T, and all such s satisfy h<=s. For them the existence condition is precisely s<=M, not just a sufficient bound: each inequality of the form s<=min(...) has an actual ladder obstruction by (1), and the maximal envelope value is attained at a nonnegative integer p and a parity choice. Every s>M aligns. Since M<=T, the first aligned stock after the base S is max(S,M+1), including the possible endpoint 2a-1. This proves the claimed exact threshold.

## 5. Evidence, implementation, and scope

[Reference implementation](../sims/equal_threshold30.py) computes the formula without searches. The same script checks:
* 16,223 ladder stock decisions near the cutoff for 1<=h<=30 and 0<=Q<=30 against the original exact pair inequalities;
* 62,704 full reduced threshold decisions for 2<=a<=40 and a<b<=2a^2, including both sides of the claimed threshold and the two unit minima;
* 462 direct literal six-permutation deck decisions for 2<=a<=12 and a<b<=min(2a^2,4a), including 67 alignments and 395 failures.

All PASS. The earlier theorem-specific literal diagnostics contribute 3,807 near-multiple comparisons, 1,364 larger-remainder alignments, and 2,952 cyclic boundary decisions with 5,654 gap repairs. The new [Lean](../sims/LadderCut30.lean) file checks the all-integer score maxima and their explicit witnesses, monotonicity and wrap bounds, and the two-point envelope. The other three A30 manuscripts carry their own Lean checks; the complete theorem is analytic, not claimed end-to-end kernel formalized.

This resolves the closed arithmetic threshold question left by A81 for p=s and all three distinct weights in the symmetric binary class. It does not assert a new solution to the original P7.4 (already internally verified), nor solve the much broader mixed-shape strong/cs reconstruction problem. Independent review and scoped external priority remain open.
