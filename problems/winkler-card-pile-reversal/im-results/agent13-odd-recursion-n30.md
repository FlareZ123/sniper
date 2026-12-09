# Odd recursive closure of prefix-optimal paths, plus a(30)=590

Agent 13, 2026-12-09. Author-level theorem and finite certificates; independent reviews and external priority confirmation pending.

## Theorem

Write B(n)=ceil(n(2n-1)/3). Call a solution prefix-optimal if it has B(n) swaps and begins with the entire high-left/low-right sweep at boundaries 1,2,...,n-1. If k>=2 has a prefix-optimal solution, then so does 2k-1. In particular every size 1+2^t(k-1), t>=0, attains Winkler's lower bound. This extends the recurrence of Ito, Teruyama and Yoshida, *Progress in Informatics* 9 (2012), 3-7, Sec. 2.2 (https://www.nii.ac.jp/pi/n9/9_3.pdf), from its original recursive subroutine to any prefix-optimal seed. Their PB construction and the power-of-two-plus-one family are prior art. We make no claim to novelty of the underlying three phases.

## Proof

Let n=2k-1. A rightward sweep R(a,b) swaps the high left and low right cards at boundaries a,...,b-1, always sorting each affected pile after the swap.

1. Perform R(i,n+1-i) for i=1,...,k-1. After t such sweeps the board is as follows (empty index ranges are omitted):
   * 1<=j<=t: [n-2j+1,n-2j+2];
   * t<j<=n-t: [n-t+1-j,n+1-j];
   * n-t<j<=n: [n+1-j,j].
   For t=0 this is the starting board. On the next sweep the first high card n-t travels right, each low card travels one position left, and the formula with t+1 follows. Each adjacent swap is well-defined. At t=k-1 the first k-1 piles contain [2k-2,2k-1], [2k-4,2k-3], ..., [2,3], pile k contains [1,k], and pile k+i contains [k-i,k+i] (1<=i<k). The number of swaps is k(k-1).

2. Relabel the cards in the first k piles by ceil(v/2), except for the distinguished card k in pile k, which is relabeled k. Retain the identity of this distinguished card, even when it moves. The projected board is exactly the state of the k-pile problem after its first R(1,k): [k-1,k], [k-2,k-1], ..., [1,2], [1,k]. Now replay the tail of the given prefix-optimal seed, choosing the appropriate actual card in each affected pile according to its projected label. Equal projected labels can be resolved arbitrarily. This uses B(k)-(k-1) adjacent swaps and reaches the coarse sorted board. Each coarse label j<k had one copy of each actual label 2j-1 and 2j in the first k piles, while coarse k had n and the distinguished k; therefore the actual board in those k piles is [1,2],[3,4],...,[2k-3,2k-2],[k,n]. No move outside these piles has occurred during this phase. This argument uses arbitrary adjacent-card swaps, not the stronger assertion that every projected swap must be a standard actual swap.

3. For v=n,n-1,...,2 perform R(ceil(v/2),v). The invariant immediately before processing v is that all piles >v are closed at their destinations, and the first v piles are as follows. If v=2r, the first r piles are [2j-1,2j] for j=1,...,r, and pile r+i is [r+1-i,r+i] for i=1,...,r. If v=2r-1, the first r-1 piles are [2j-1,2j], pile r is [r,v], and pile r+i is [r-i,r+i] for i=1,...,r-1. The odd invariant at n is exactly the end of phase 2. In either parity the indicated sweep carries v right, shifts the low cards of the affected bins one position left, and closes pile v. In the even case pile r changes from [v-1,v] to [r,v-1], and the remaining right-side piles become [r-i,r+i], giving the odd invariant for v-1. In the odd case pile r changes from [r,v] to [r-1,r] (which is the first right-side pile of the even invariant for v-1), and the other right-side piles shift their low values down by 1. Thus the even invariant follows. At v=2 both remaining piles close. The number of swaps is sum(v-ceil(v/2),v=2,...,n)=k(k-1).

The total is 2k(k-1)+B(k)-(k-1)=(2k-1)(k-1)+B(k)=B(2k-1), since the difference between the two ceiling arguments is the integer (2k-1)(k-1). The first sweep of phase 1 is the required prefix. Lower bound: [Winkler potential proof](agent13-block-lift.md#lower-bound-self-contained). QED.

## Explicit consequence and certificate generator

The source [Strehler preprint](https://arxiv.org/abs/2612.11309v1), Sec. 5, supplies optimal full-sweep seeds for k=9,10,11,12,13,14,15,16,18,19,20,21,22,23,25. A leftward full sweep becomes a rightward full sweep by simultaneous reversal of positions and complementation of labels. Seeds 17 and 27 follow from 9 and 14. The [seed endpoint data](odd-seeds.txt) and [independent replay/generator](odd-lift.py) replay the given seeds as actual high-left/low-right swaps (some n=1 mod 3 seeds include nonstandard swaps) and generate three recursive levels each, verifying all resulting board states, move counts, and prefixes. These yield in particular all odd sizes from 29 through 45, and 49,53,57,61,..., with 551,631,715,805,901,1001,1107,1219,1335 for 29,31,...,45 respectively. All sizes 1+2^t(k-1) for the stated seed set are established by the theorem. No assertion that this exhausts odd sizes is made.

## a(30)=590

The [literal 590-boundary certificate](n30.moves) comes from the projected-multiset block dynamic program of [the n=26,28 proof](agent13-n26-n28.md), using the 145-move size-15 source seed. Every swap is standard and every fine pile opens/closes once. Exact length 590=30*59/3, and both local Python and a separately entered JS replay reach the sorted goal. Together with the lower bound this proves the value. Run verify-more.py for replay of all four even certificates.
