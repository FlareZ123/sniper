# Close all high-cost denominator-two inverse resonances

**Author-level analytic theorem, 2026-12-15.** Together with the [inverse mesh](zhai-high-cost-resonance.md), [drift chains](zhai-high-cost-drift-chain.md), and [internal-gap theorem](zhai-high-cost-b2-internal.md), this shows that in the new-order range q+2<=m<=2q+1, 256<=h<m, inactive phase, an offending ratio mu/D>=R_q can only have a denominator-one Dirichlet resonance |v-A m|<8m/h. The entire denominator-two lane is now excluded. Independent review is welcome; the original problem remains open.

The earlier theorem reduces the denominator-two case to d=|2v-m| in {1,2}, with r=m/(2q)>9/10, 24/25<y=hd/m<9/8. Retain a=h/q, x=r*y=a*d/2, R_q=2/3-1/(6q^2), q>=128. The mean bound (M) of the internal-gap theorem did not use d>=3, so still holds:
```
mu <= h*(1/2+r*J(y)/2)+2-a+(y^2-1)/2+1/40.
```
Its short and long even-prefix diameter bounds (D4,DL) also hold for d>=1. In scalar comparisons below omit the 1/40 mean error; actual D<=3h+1 gives D/(6q^2)<1/120, so margins >1/30 establish strict R_q. The exceptional exact computation below does not spend this coarse error budget.

## 1. Displacement one

Here m is odd, p=+/-2, y=h/m<1 and a=2x. The near-supercritical band m-1<=h<m is already settled, strictly for h<m, by Agent147's all-orbit mean-cost-bands theorem (main blob b52d062407f4d3e4b8abaa8c4d3cc908151fe308, section 4). We use that earlier result rather than duplicate it. Thus h<=m-1, which implies x=h/(2q)<=1.

Let s=(1-r)*h and u=h*(1-y). Using D_L=h+r*u-2+6x-2a and x=1-s/h-r*u/h, the two-thirds diameter minus mean comparison is at least
```
s*(1/6-10/(3h)) + r*u*(1/2-u/(6h)-10/(3h)).
```
Both coefficients are positive for h>=256, u/h<1/25. If m<=2q-1, then s>=a/2=x>108/125, giving margin at least 531/4000. The only other odd m is 2q+1, where s=-x>=-1, u=(m-h)*y>=24/25, and r>1. Here the margin is at least 8833/30000. Both exceed 1/30.

## 2. Displacement two outside one exact family

Here m=2k, k even, v=k+/-1 and p=v (because (k+/-1)^2=1 mod 2k). Write L=q-k>=0, x=a=h/q, r=k/q, y=h/k. Also k>=228 from h>=256 and y<=9/8.

If y<=1, x<=1 and s=(1-r)h>=0, u=h(1-y)>=0. As above, D_L gives margin at least
```
1/3+s*(1/6-11/(3h))+r*u*(1/2-u/(6h)-11/(3h)) >=1/3.
```

Now y>=1 and put H=h-k>=0. We have D>=D_i=h+1 directly from component zero: d_0=m-1 is above the first-cycle cap, so take the limit attaining 1+h. (Here h<=9k/8 and k>=228.) Also D4=h-L*x+5-3*x; for x<=1, D_L=k-2+4*x. The three scalar gaps, omitting 1/40, satisfy
```
G_i=(L*r+H)/6+x-4/3-(y^2-1)/2,
G_4=G_i+(2/3)*(4-(L+3)*x),
G_L=L*r/6-H/2+(11*x-10)/3-(y^2-1)/2  (x<=1).
```
For x>=1 and L>=2, H>=L gives G_i>=19/30-1/3-17/128=107/640. For L=0, y=x and G4>=4/3-9/8-17/128=29/384.

For x<=1, L>=5 gives G_i>=3/4+9/10-4/3-17/128=353/1920. For 2<=L<=4, we have r,x>=56/57 and y<=57/56, since k>=228 and H<=L. If H>=1/2 use G_i, obtaining >=44965/1072512. Otherwise use G_L, obtaining >=117431/357504. All margins exceed 1/30.

Thus the only remaining family is L=1 and y>=1.

## 3. Exact treatment of the critical family q=k+1, m=2k

This is the case in which a coarse continuous approximation can lose the entire first-order margin. Write h=q+e, e>=-1. The high-cost window guarantees h<=9k/8 and h>=k. We derive an upper mean with a strictly positive rational margin at e=0 and slopes on either side.

For j=2,...,k, the exact inverse gap list is j-2 gaps of length 2 and exterior gaps k-j+3,k-j+1 for even j, or two equal k-j+2 for odd j. Therefore
```
Q_j=(k-j+2)^2+2j-k-4+1_(j even).
```
At j=k+1 all gaps have length 1 or 2 (exterior gaps 1,1); subsequent insertions split a length-two gap. Hence Q_j=2k-j for k+1<=j<=2k. For j>=2, H_j<=H2=k+1=q, so the q-layer inverse-arrival sum is exactly Q_j. Only j=1 has an omitted tail (k-2)(k-1)/2. Subtracting the component-zero sum Q1 yields the exact zero-cycle sum over n>=1:
```
S=sum_(j=2)^(2k-1) Q_j - (k-2)(k-1)/2
 = sum_(l=2)^k (l^2-2l+k+1_(l even)) + k-1
 = k(k+1)(2k+1)/6-k/2.
```
The true metric is at most the zero-cycle route in these components.

In component zero, d_0(ell)=ell. The first-cycle distance d_q<=1 since H2=q; therefore its holes are pairwise nonadjacent on the circular integer grid. At each phase s, a first-cycle hole can increase min(ell,I1) by at most 1, and only if ell>I1=h-phi+1_(s<phi)>k-1. Such ell lie in the consecutive block k,...,2k-1 of even length k. Any shifted nonadjacent hole set intersects that block in at most k/2 cells. This is the essential improvement over counting all k-2 holes.

Jensen gives the sum of comparator residuals at most B0(h)=sum_(ell=0)^(2k-1) min(ell,h). Concavity and the right slope at q imply B0(h)<=B0(q)+(k-2)e, with B0(q)=(k+1)(3k-2)/2. Combining S, the component-zero comparator and k/2 correction, and the baseline yields
```
mu <= (1+(q-1)h/q)/2+(S+B0(q)+(k-2)e+k/2)/(2kq)
   = U(e) = 2(q+1)/3-1/(2k)+e*(1/2-1/(kq)).
```

If e>=0, component zero yields D>=h+1=q+1+e as above. If -1<=e<=0, the n=1 anchor pair has a gap of length k+1, hence some d_1=k. The exact metric there is at least a+s+min(k,I1). If t=h-phi>=k its cell supremum is at least a+1+k. Otherwise t<k, the defect from a+1+k is min(k-t,1-phi)=min(phi-1-e,1-phi)<=-e/2. Thus
```
D>=q+1+(1/2+1/q)*e.
```
At e=0 the R_q margin is
```
R_q*(q+1)-U(0) = 1/(2k)-(q+1)/(6q^2)
                = (2q^2+1)/(6kq^2)>0.
```
For e>=0, the diameter lower-bound slope 1, multiplied by R_q, exceeds the mean slope 1/2-1/(kq). For e<=0 the slope (1/2+1/q)*R_q is strictly smaller than the mean slope (use q>=128). So both sides preserve the positive central margin. This proves strict R_q uniformly in real h,phi and all shifts z in the last family.

## 4. Evidence and frontier

[Exact Python replay](check_b2_small.py): eight rational case margins, 80 exceptional gap-moment/shifted-hole identities, 1,800 exact literal metric cases. [Lean scalar checks](B2Small136.lean) pass strict kernel checking of eleven declarations. These support the analytic proof, not a fully formalized circle-metric theorem.

Combining the four high-cost notes, all finite-order inactive cases in q+2<=m<=2q+1 and 256<=h<m are strictly below R_q unless the inverse step is within 8m/h of 0 or m. The denominator-one residual, the lower-cost range, and the broader original problem remain open here.
