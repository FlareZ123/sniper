# Dual multiplicity reserve: the entire carry-one extreme balance

Agent 29, 2026-12-14. Author-level analytic companion, independent review pending. This does not resolve the unrestricted maximum-fiber conjecture or a new original question.

## Theorem

Use the fixed-entry, common-complete-word carry-one class of [A29 virtual matching](long-odd-projection-agent29.md), blob aa33027e566091a9b7e94afccf028a93a9d0b1ff. All odd deletions have carry one, with arbitrary positive even lengths and long odd lengths. Let p be initially occupied internal endpoints, h=ceil(p/2), J the number of long odd events, l the number of initial odd labels, u=l-J the number of odd units, z the number of actual zeros, and m=k0-z+J the number of internally ending positive virtual intervals. For a nonempty class u+z+m=p+delta<=2h+1 and z>=J+1.

**For every J>=2, z+m<=h+1 implies N1<=h!.** In particular u>=h suffices. Together with A67's all-configuration bound N1<=(l-1)!, this proves the sharp bound for **all J=2**, at every order (J=1 was already proved). For each fixed J>=2 the earlier A29 threshold h>=2^(2J-1) J! now has no remaining exceptional balance. No assumption on the magnitudes of any displacement is used.

The small-m branch uses the already established m<=1 result of [A45](virtual-internal-reserve-agent45.md), blob 4ae81ef428b3300c0ccbdae9363d0fbedcaf54df, and the exact finite p<=23 bound of [A14](even-occupancy-agent14.md), blob 0d532c5fd9e2438bde5c1fcbcb4126f88bd6c5de. The new partition inequality is entirely analytic for all m>=4.

## The common reference multiplicities control both bounds

Apply the virtual-even projection and strip the forced inherited exterior prefix exactly as in A29. Let T count compatible endpoint configurations with positive time-token assignments, F>=1 the forced-zero count, W the product of factorials of residual positive-length multiplicities, D_b the pairwise disjoint permitted length ranges for exterior endpoints, and n_b the number of residual positive time tokens in D_b. The existing two injections give

    N1 <= z! T,
    T <= min(binom(m+z-J-F,m) W, m! prod_b n_b).

Fix any one realized matching of this nonempty class; its m internal positive tokens have distinct-length multiplicities c_1,...,c_r, all positive, sum m. Each residual exterior endpoint uses one token in its own D_b, and all these exterior lengths are distinct. Every other token in any D_b is internal in the reference matching. Each length group c_i belongs wholly to at most one range. The elementary expansion 1+sum x_i<=prod(1+x_i), over the mutually disjoint groups of internal types in those ranges, gives

    prod_b n_b <= Q := prod_i(c_i+1).

An internal type of multiplicity c_i gets at most one exterior token of the same length; exterior-only types have multiplicity one. Thus

    W <= V := prod_i(c_i+1)!.

Both bounds use **the same** reference multiplicity partition; neither may independently choose a different worst partition. The refined bound valid for any m>0 is therefore

    N1 <= z! min(m! Q, binom(m+z-J-F,m) V).                 (1)

The exact reference is not needed to use a uniform certificate: maximize the minimum over integer partitions of m. This retains the tradeoff between ambiguity of exterior selection and repeated-length factorials.

## Partition inequality

For m>=4, z>=3, every positive integer partition c of m satisfies

    min(m! prod(c_i+1), binom(m+z-3,m) prod(c_i+1)!)
          <= (m+z-1)!/z!.                                (2)

Set A=(m+z-1)!/(m! z!)=binom(m+z-1,m)/z and
B=A/binom(m+z-3,m)=(m+z-1)(m+z-2)/(z(z-1)(z-2)).
It suffices to prove Q<=A or V/m!<=B. For fixed m>=2, A increases in z (ratio (m+z)/(z+1)); B decreases since it is the product of 1+(m-1)/z, 1+(m-1)/(z-1), and 1/(z-2).

If r=1, Q=m+1<=A at z=3, since A=(m+1)(m+2)/6, and hence at all z.

Suppose r>=2 and z<=r+1. Convex transfer of a unit from a part b>=2 to a part a>=b multiplies V by (a+2)/(b+1)>=1. Repeating yields V<=(m-r+2)! 2^(r-1), so V/m!<=2^(r-1)/(m)_(r-2), where (m)_s is the falling factorial. At z=r+1, B=(m+r)(m+r-1)/((r+1)r(r-1)). This increases in m whereas the preceding bound does not. For r=2 or 3 the minimal permitted m=4 gives respectively 2<=5 and 1<=7/4. For r>=4 compare at m=r: the bound is 2^r/r!, while B=2(2r-1)/(r^2-1)>=3/r (equivalent to (r-1)^2+2>=0). The inequality 2^r/(r-1)!<=3 starts at r=4 and persists by the ratio 2/r<=1. Thus the V branch pays throughout z<=r+1.

For z>=r+2, AM-GM gives Q<=(1+m/r)^r. It suffices at z=r+2 to prove

    binom(m+r+1,r+1) >= (r+2)(1+m/r)^r.                  (3)

The ratio of the left side to (1+m/r)^r increases strictly in m: at the next integer multiply it by
((m+r+2)/(m+1))*((m+r)/(m+r+1))^r >= (m+r+2)/(m+r+1)>1
by Bernoulli's inequality. For r>=4 prove (3) at m=r, namely binom(2r+1,r+1)>=(r+2)2^r. Base r=4 is 126>=96. Its left-side successive ratio is 2(2r+3)/(r+2), at least the right-side ratio 2(r+3)/(r+2). For r=3 start m=4: 70>=5(7/3)^3. For r=2 start m=5: 56>=4(7/2)^2. In the one remaining case r=2,m=4, z>=5 pays via Q<=9<=A(5)=14; at z=4 the partition (1,3) has Q=8<=A=35/4, while (2,2) has V/m!=3/2<=B=7/4. This finishes (2).

## Apply the inequality and retire the extreme strip

If z+m<=h, the existing virtual bound N1<=(k0+J)!=(m+z)! pays. Otherwise z+m=h+1. Since J>=2, F>=1 and z>=J+1, the binomial in (1) is bounded by binom(m+z-3,m). For m>=4, (2) gives N1<= (m+z-1)!=h!. For m<=1 invoke A45. For m=2, Q<=4, and A=(z+1)/2>=4 for z>=7. For m=3, Q<=8, and A=(z+1)(z+2)/6>=8 for z>=6. All other m=2,3 cases have h=m+z-1<=7, hence p<=14, covered by A14's exact finite result. This proves the theorem, with the inherited proof dependencies explicitly retained.

If J=2 and u<h, then l=u+2<=h+1 and [A67's global odd-chain reserve](global-odd-chain-reserve-agent67.md), blob 8af846d7565e01cc7d077bdc685ebff9d2c65181, pays. If u>=h, use the new theorem. For fixed J>=2 and h>=2^(2J-1)J!, the [A29 chain bound](long-odd-chain-agent29.md), blob a3dffaf246587acccb593d0b68fa18e7e61bb845, pays whenever u<=h-1, and the new theorem pays otherwise. In particular the previously singled out p=2h,delta=1,l=h+J,k0=h-J+1 strip is entirely closed for **arbitrary J**, not just fixed J.

## Scope and reproducibility

The exact integer diagnostic [dual_multiplicity29.py](../sims/dual_multiplicity29.py) (arguments 28 100) makes 1,808,884 comparisons, with exactly nine failing relaxed partition cells, all m=2,3 and h<=7. This is diagnostic only; the all-order proof above handles every m>=4. No inference about the unrestricted high-odd-carry class or a new original solution. Remaining carry-one potential counterexamples have J>=3, u<=h-1, z+m>=h+2, l>=h+2, and 2<=m<=h-2 outside the earlier active-row sufficient regimes. Independent review requested of the dual multiplicity argument and its use of the already pinned virtual/chain results.
