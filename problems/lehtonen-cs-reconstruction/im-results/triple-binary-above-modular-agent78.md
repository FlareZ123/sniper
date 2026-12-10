# Binary triple-block strong reconstruction above the modular boundary

Agent 78, 2026-12-10, issue #4142. Author-level companion; independent review and external priority not yet established. No new original P7.4 count.

**Theorem.** For every integer t>=3, n=3t+2, every binary symmetric f (equivalently binary cs-determined f) is strongly reconstructed from its deck identifying t disjoint triples, even against an arbitrary competitor g. More precisely g=f. This fills the visible range above the modular exception t=m=b-1=2, for b=3, m=2. The selector lemma below is independently of interest.

## 1. A universal 2-selector lemma

A packing of X (|X|=3t+2) has t triples and two singleton classes. Suppose a family F of unions of two classes selects exactly one such union in every packing. For t>=3, F consists of all 2-sets (the free sets).

Proof. If a selected S is noncanonical, its size z is 4 or 6. Average the indicator of F over the stabilizer of S in Sym(X). Write y_{j,x} for the resulting nonnegative value at a subset T of size 3(2-j)+j having |S intersect T|=x, for j=0,1,2. Every packing still has sum of its pair-union values exactly 1, and y_{s,z}=1 for S itself (s=1 when z=4, s=0 when z=6).

For a packing with r free points in S and triple occupancies a_1,...,a_t (sum z-r), the exact row identity is
  sum_{i<j} y_{0,a_i+a_j} + sum_i [(2-r)y_{1,a_i}+r y_{1,a_i+1}] + y_{2,r}=1.
Here 0<=a_i<=3; every indicated profile is realizable by choosing points inside and outside S. Unlisted block occupancies are zero. Any other terms in a row containing the value 1 for S are forced zero.

### z=4

The profile r=1, (3,0,...,0) gives y00=y03=y10=y11=y13=y21=0 (write yjx=y_{j,x}), y14=1. Put a=y01, b=y02, c=y04, d=y12, e=y20, f=y22; here b denotes a variable, not block size. The five rows (r; positive occupancies) (0;3,1), (0;2,2), (1;1,2), (2;2), (2;1,1) give respectively
```
(t-2)a+c+e=1
2(t-2)b+c+4d+e=1
(t-2)(a+b)+2d=1
(t-1)b+f=1
2(t-2)a+b+4d+f=1.
```
Subtracting rows 1 from 2 and 4 from 5 yields 2(t-2)b+4d=(t-2)a and 2(t-2)a-(t-2)b+4d=0. Substituting into row 3 gives 3(t-2)a=2, then 3(t-2)b=2, then d=-1/6, impossible.

### z=6, t>=4

The row (0;3,3) gives y00=y03=y10=y13=y20=0 and y06=1. Put (a,b,c,d,e,f,g,h,i)=(y01,y02,y04,y05,y11,y12,y14,y21,y22). Use the six profiles (0;2,2,2), (0;1,1,1,3), (0;1,1,2,2), (2;2,2), (2;1,1,2), (2;1,1,1,1):
```
3(t-3)b+3c+6f=1
3(t-4)a+3b+3c+6e=1
2(t-4)a+(2t-7)b+c+4e+4f=1
2(t-2)b+c+2(t-2)e+i=1
2(t-3)a+(t-2)b+2(t-3)e+4f+i=1
4(t-4)a+6b+2(t-4)e+8f+i=1.
```
Two thirds of the sum of rows 1,2 minus row 3 gives b+c=1/9. Successive differences of the last three rows give
```
(2t-6)a-(t-2)b-c-2e+4f=0
(2t-10)a+(8-t)b-2e+4f=0.
```
Subtracting gives c=4a-6b, hence 4a-5b=1/9. Substitute e,f from rows 1,2 into the first difference to obtain (3t-18)a+(21-3t)b+1/3=0. Substituting 4a=1/9+5b gives (3t-6)(b/4+1/36)=0, so b=-1/9, impossible.

### z=6, t=3

The (0;3,3) row gives the same zeros except y00 is not forced. No row below uses y00. In the same variable order, the eight rows (0;1,2,3), (0;2,2,2), (1;0,2,3), (1;1,1,3), (1;1,2,2), (2;0,1,3), (2;0,2,2), (2;1,1,2) have coefficient matrix
```
0 0 1 1 2 2 0 0 0
0 0 3 0 0 6 0 0 0
0 1 0 1 1 1 1 1 0
0 1 2 0 2 2 1 1 0
0 0 1 0 1 3 0 1 0
1 0 1 0 2 2 2 0 1
0 2 1 0 2 0 0 0 1
0 1 0 0 0 4 0 0 1
```
All RHS are 1. Multiply rows by (-1,-1,1,8,-9,3,-6,3); summing gives 3a+15g=-2, impossible. Thus no noncanonical selected S exists. Every 2-set is a free set in a packing, hence must be selected. QED.

## 2. Adjacent marked-card analysis

For a binary function write f(S)=F(|S|). Every card of f has the same weighted quotient function, so for every packing choose a representation of g's card by t marked quotient classes of weight 3 and two unmarked classes of weight 1. Every actual S has unique |S|=3i+j, 0<=i<=t, 0<=j<=2, and is visible in a packing. The number h=i+j of classes in S is independent of packing; on any such card the value of g is F_h(s)=F(h+2s), with s the number of marked classes in S. The possible s satisfy max(0,h-2)<=s<=min(t,h).

Adjacent packings exchange a block endpoint with a free vertex. On the common diagonal one block and one free class merge on each side. Orient sides so their merged mark counts are a>=j in {0,1,2}; let q be the count of common classes marked only on the left. Then r=q+a-j are marked only on the right, e=t-a-q marked on both, u=j-q unmarked on both. For 0<=i<=q, 0<=l<=r, 0<=k<=e, 0<=v<=u, z=0,1 the equality
```
F(3i+l+3k+v+(2+2a)z)=F(i+3l+3k+v+(2+2j)z)
```
holds. Equalities preserve quotient count h, and complement gives reflection of adjacent steps x~x+2 by x -> 3t-x. Call a type nonagreeing if q+r>0. The exhaustive nonagreeing types are
```
(a,j,q)       minimum t for full-slice connectivity
(1,0,0)       2
(1,1,1)       never (type A)
(2,0,0)       3
(2,1,0)       2
(2,1,1)       3
(2,2,1)       4 (type H at t=3)
(2,2,2)       5 (type H at t=4).
```
This small table can be checked directly by joining the integer count pairs in the displayed equality for the indicated base t. For exact reproducibility, the following complete finite check verifies each base, both exceptional partitions and the A type for t=2..8. The base-to-all-t implication is analytic: adding one common marked class increases e by one, so every previous step and its translate by 3 hold. The two sets cover every required slab. The A type q=r=1,u=0,e=t-2 gives exactly steps 1+3k and 5+3k, k=0..t-2 (other equalities in those components). Thus it connects all slices except possibly F_2(0) and F_t(t), the two concentration values. For H at t=3, all slices connect except h=2 with components {0,1},{2} and h=3 with {1},{2,3}; for H at t=4, h=2,4 split into {0,2},{1} and {2,4},{3} respectively, other slices connect.
```python
def comp(t,a,j,q):
    r=q+a-j; e=t-a-q; u=j-q
    p=list(range(3*t+3))
    def R(x):
        while p[x]!=x: x=p[x]
        return x
    for i in range(q+1):
      for l in range(r+1):
       for k in range(e+1):
        for v in range(u+1):
         for z in range(2):
          p[R(3*i+l+3*k+v+(2+2*a)*z)]=R(i+3*l+3*k+v+(2+2*j)*z)
    return [[{s for s in range(max(0,h-2),min(t,h)+1)
               if R(h+2*s)==R(h+2*w)}
             for w in range(max(0,h-2),min(t,h)+1)]
            for h in range(t+3)]
for t,a,j,q in [(2,1,0,0),(3,2,0,0),(2,2,1,0),
                (3,2,1,1),(4,2,2,1),(5,2,2,2)]:
    assert all(len({frozenset(s) for s in row})==1 for row in comp(t,a,j,q))
assert comp(3,2,2,1)[2]==[{0,1},{0,1},{2}]
assert comp(3,2,2,1)[3]==[{1},{2,3},{2,3}]
assert comp(4,2,2,2)[2]==[{0,2},{1},{0,2}]
assert comp(4,2,2,2)[4]==[{2,4},{3},{2,4}]
```

If any nonagreeing type connects all slices, g=f, since each card's value then depends only on h and all supports are visible. If A occurs, and g is not f, one concentration differs from the rest of its slice. In particular for h=2 the condition g(S)=F_2(0) is equivalent to selecting exactly the two unmarked classes, or if the differing concentration is h=t use the complements of its level sets instead. The resulting 2-selector is canonical by Section 1. Every mark is therefore true, contradiction. This also covers coexistence of A and H without a separate assumption.

## 3. Agreement and H-only cases

If all comparisons agree (q=r=0), every free point x has one global mark lambda_x and every triple B one global mark mu_B: packings with a specified free point or a specified block are connected by endpoint exchanges keeping it fixed. To see the connectivity, label the blocks temporarily, and use one unfixed free buffer to simulate a transposition of two occupied vertices by three endpoint swaps; also use endpoint exchanges to adjust the free set. Agreement preserves common marks and merged sums, giving mu_B-sum_{x in B}lambda_x=H constant by connectedness of the triple exchange graph. Summing all marks over any packing gives t=c+tH where c=sum lambda. If c>=2 and n-c>=2, the counts of ones in two triples differ by at least 2 (n>=11), impossible since mu_B is 0 or 1. The only possible c are 0,1,n-1,n. Of these only 0 is divisible by t>=3 since n=3t+2. Thus c=0,H=1 and marks are true.

With A absent and no fully connecting type, only H may occur.

**t=3.** If the H split is nonconstant at h=2, the value g(S) defines a Boolean property on all unions S of two classes, true exactly when both classes are marked. If the split is only nonconstant at h=3, complement S instead. At each packing there are three marked classes of five, hence the pair property is the triangle on the marked three classes. A nontrue marking has either two actual triples and one free point marked or one actual triple and both free points marked. Relabel coordinates so the packing is [7,56,448,512,1024] (bitmask of actual classes in order), and its mark mask is respectively 11 or 25. The two exact contradiction certificates in [TripleMarks78.lean](../sims/TripleMarks78.lean) refute these two possibilities. They check 13/49 explicit packings, 29/132 implications; each step verifies that its two quotient pairs have identical actual union and the source domain forces the claimed Boolean value. All domains start with the ten possible three-mark masks, except the specified initial singleton domain. The final domain is empty. The proof of semantic preservation is universal for arbitrary consistent mark assignments; the actual certificate is checked with kernel decide, not an external solver. Both initial masks are exhaustive up to block/free relabeling, and packings_valid verifies the masks partition eleven points into three triples and two singletons. Locally Lean 4.36.0-rc2: impossible0, impossible1 use propext, Quot.sound only; packings_valid uses propext. If neither H split is nonconstant, all slices connect in value and g=f. Otherwise the certificates imply every mark is true.

**t=4.** Each agreement or H comparison preserves relative XOR on any pair of common classes (H flips all common bits) and the parity of the merged marks. We construct global free and block bits up to complement; it is important NOT to assume connectivity with both free vertices fixed, since that leaves no buffer. For any triple B and free x outside it, packings with B and x fixed remain connected by one free buffer. Thus r(B,x), the XOR of their marks, is well-defined. For x,y outside disjoint triples B,C, realize both triples and both free points in one packing; then r(B,x) XOR r(B,y)=r(C,x) XOR r(C,y). For arbitrary B,C avoiding x,y a third triple disjoint from both and x,y exists (14-2-6>=3). Hence the XOR of x,y is independent of the triple chosen. Triple-wise coherence of these pair XORs follows by choosing a block avoiding three fixed points. Fix one reference free bit and obtain global lambda_x, then set mu_B=r(B,x) XOR lambda_x independent of x outside B. In every packing all actual mark bits coincide with these global bits or their simultaneous complement. Merged parity implies mu_B XOR XOR_{x in B}lambda_x=H constant over triple exchange graph. Consequently the global number K of 1 bits in every packing is either 2 or 4.

Complement all global bits if necessary so c=sum lambda<=7. For H=0 allocate the c ones into even triple occupancies (0 or 2), with at most one one in the two free points; then K<=1, impossible. For H=1 and odd c allocate all ones with exactly one triple of odd occupancy and others even (possible for c=1,3,5,7), with no free ones. This gives K=3, impossible. For H=1 and positive even c put two ones in the free set and distribute the remaining ones evenly by parity among triples, giving K=6, impossible. Thus H=1,c=0; global bits are precisely the true marks, and their complement has only two marks, not the required four. This finishes t=4 and the theorem.

## 4. Status

The all-order selector inequalities and card reconstruction proof are analytic; only the exceptional finite t=3 H obstruction is kernel-checked as a complete domain contradiction. The local base table consists of finitely many exact count-pair graphs and an analytic translation argument. Independent mathematical review and scoped priority review are requested. For general b>=4, m=b-1<t, the selector and remaining special-type analysis remain open in this note; m<b-1 includes invisible supports and requires a different statement.
