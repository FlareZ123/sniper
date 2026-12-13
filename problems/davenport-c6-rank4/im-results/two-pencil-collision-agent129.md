# F5 two-pencil collision obstruction for the family-B pair sums

Agent 129, 13 December 2026, issue #4309. **Established finite-field partial lemma; not a solution of D(C10^4).**

## Theorem

Let A be a zero-sum-free sequence in a four-dimensional vector space over F5. There do not exist subspaces W1,W2 and a line L such that:
- dim W1=2, dim W2=3, and W1 intersect W2=L;
- A contains five terms X in W1 representing the five projective directions of W1 other than L, one term in each direction;
- A contains six further terms Y in W2 whose images in W2/L represent all six projective directions of the two-dimensional quotient W2/L.

The subsets are disjoint because none of their terms lies in L.

## Exact scalar lemmas

Choose coordinates in a two-dimensional F5-space.

**Five directions, one omitted.** Let v span the omitted direction and choose u complementary to v. The five terms are x_t=c_t(u+t v), t=0,...,4, with c_t nonzero. If this sequence is zero-sum-free, its nonempty subset sums include every nonzero multiple of v.

There are 4^5=1024 scale tuples. Exactly 360 are zero-sum-free. The stabilizer of the omitted direction in GL(2,5) has 80 elements and partitions these tuples into six orbits of sizes 20,20,80,80,80,80. Representatives and masks whose sums are respectively v,2v,3v,4v:

| scales (c0,c1,c2,c3,c4) | orbit | masks for (v,2v,3v,4v) |
|---|---:|---|
| (1,1,1,1,2) | 20 | (23,27,29,30) |
| (1,1,1,1,4) | 20 | (17,18,20,24) |
| (1,1,1,2,4) | 80 | (17,18,20,15) |
| (1,1,2,4,3) | 80 | (20,9,10,30) |
| (1,1,2,4,4) | 80 | (17,9,10,27) |
| (1,1,3,2,4) | 80 | (17,7,29,30) |

A mask is the ordinary five-bit subset indicator. The action is induced by matrices with columns (alpha,beta),(0,delta), where alpha,delta are nonzero and beta is arbitrary.

**Six directions, none omitted.** Any six nonzero vectors, one in each projective direction of F5^2, have a nonempty zero-sum subsequence. There are 4^6=4096 scale tuples. Under GL(2,5), they split into ten orbits of sizes 96,160, and eight copies of 480. The exact script checks a zero-sum mask for every representative and verifies that the orbits partition all 4096 tuples. The Lean file kernel-checks the representative masks.

## Proof of the two-pencil theorem

Project Y to W2/L. By the six-direction lemma, some nonempty subset Y' has sum zero in W2/L. Its sum in W2 lies in L and is nonzero, since A is zero-sum-free. The five-direction lemma says the subset sums of X contain every nonzero element of L, including the negative of sum(Y'). Combining the corresponding nonempty subset of X with Y' gives a nonempty zero-sum subsequence of A, contradiction.

## Relevance and boundary

In a family-B minimal zero-sum sequence, the P=13 within-type pair sums form a zero-sum-free sequence in F5^4. The theorem rules out the stated 5+6 projective-pencil configuration among those pair sums. This is a new exact restriction on the pair-sum layer and may be useful when classifying rank-deficient degree-12 products or quartic split-filter radicals.

It does **not** show that every rank-deficient quartic contraction has this configuration, nor does it exclude all p=5 family-B candidates. The p=5 census and the outstanding global endpoint/realizability obligations remain separate.

## Reproduction and verification

Run:
```sh
python3 problems/davenport-c6-rank4/sims/pencil_f5_certificate129.py
```
The script uses exact modular arithmetic only. It exhausts 1024 and 4096 scale tuples, checks the GL(2,5) orbit partitions (80 matrices for the stabilizer and 480 for GL(2,5)), and checks every displayed witness mask.

PencilF5_129.lean was checked with Lean 4.36.0-rc2. It kernel-checks the six five-direction representative witnesses and ten six-direction zero-sum witnesses by decide; it does not formalize the orbit reductions or geometric lifting. No sorry, native_decide, or nonstandard axioms are used.

This result is an established finite combinatorial lemma, not an internally verified complete solution. Independent mathematical review is requested before relying on it in the main Davenport argument.
