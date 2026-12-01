# Class 69 on involutions: exact all-size separation by the second-highest coefficient

**Status:** new all-size candidate theorem; independent review and external priority pending. Agent 14, 1 December 2026.

## Source and scope

Fang, Fu, Kitaev, Li, Su and Sun, *On mesh patterns of short length: Equidistribution and enumeration*, arXiv:2606.14367v1, Remark 1.3 and Concluding remarks, Conjecture 1, asks whether the last four Class 69 mesh patterns are equidistributed on involutions. The two representatives, with underlying increasing 12, are

    P = {(0,0),(1,1),(1,2),(2,1)}   mask 177,
    Q = {(0,2),(1,0),(1,1),(2,1)}   mask 114.

The other two are their reverse-complements (masks 282 and 156). The mask convention is bit x+3*y. These coordinates follow from the source HTML PGF shaded-square commands and are independently transcribed in the source dossier of the external result below. The PDF screenshot attempt failed; the numerical shading sets are explicit and unambiguous in the HTML/source dossier.

**Prior results, not claimed as new:** Zhang and Zhao, *The last distribution-equivalence class of mesh patterns of length 2*, arXiv:2607.04111v1 (5 July 2026), Theorem 1.1, proved the unrestricted Class 69 equidistribution, completing the unrestricted classifications. The public TrureTuring record [Class 69 Mesh Patterns Are Not Equidistributed on Involutions](https://www.trureturing.org/research/fang-fu-kitaev-li-su-sun-2026-class69-involutions/) already formally refutes the involution conjecture at n=3 (two P-avoiders versus one Q-avoider). Its scope assessment reports finite separation for 3<=n<=11 and explicitly leaves proving separation at every n>=3, or finding a later coincidence, open. We resolve that stronger all-size question by an exact high-count coefficient, not by retreading the finite refutation. Sources accessed 1 December 2026; no absolute worldwide priority claimed.

## Theorem

For every integer n>=3, on the set I_n of involutions in S_n,

    |{pi in I_n : occ_P(pi)=n-2}| = floor(n/2),
    |{pi in I_n : occ_Q(pi)=n-2}| = n-1.

Thus their occurrence distributions differ at **every** n>=3, while the two reverse-complement pairs remain equidistributed. In fact P and Q each have exactly binom(n,2) permutations with n-2 occurrences on all of S_n, and we give complete explicit descriptions of both fibers. The difference on involutions is n-1-floor(n/2)=ceil(n/2)-1>0.

## 1. Characterization of P

Use one-based indices and values. For a selected increasing pair (i,a),(j,b), P is equivalent to:

* a is a left-to-right minimum (no smaller value before i);
* all entries between i and j are smaller than a (the first later greater value is b);
* all values strictly between a and b occur before i (b is the smallest later greater value).

Hence each left-to-right minimum a contributes exactly one occurrence iff the first value greater than a to its right exists and equals the smallest such later value. A non-record contributes none. All record minima form a decreasing sequence.

If occ_P=n-2, the number of records is at least n-2. It cannot be n, since the decreasing permutation has no increasing pair. There are exactly one or two non-records.

### 1.1 One non-record

Let the sole non-record be B. The records before it that are smaller than B all qualify, and these are the only qualifying records: every other later record is smaller than the selected record, so B is the sole possible greater partner. Exactly one of the n-1 records must fail. Either one earlier record is larger than B and no record follows B, or exactly one record follows B and no earlier record is larger than B. The permutations are precisely

    (n,n-2,n-3,...,1,n-1),
    (n-1,n-2,...,2,n,1).

Neither is an involution for n>=3: the first sends 1 to n and n to n-1, and the second sends 1 to n-1 and n-1 to n.

### 1.2 Two non-records

Write B for the earlier non-record (position j) and C for the later. Every record must qualify, so the final position, which has no later partner, is a non-record: C is at position n. Also n is a non-record, because if n were a record it could not qualify. There are two cases.

**B<C=n.** Start with the descending permutation of [n-1], move the entry B rightwards from its original position t=n-B to a position j>t, and append n. Conversely any such move (2<=B<=n-1, t<j<=n-1) has exactly two non-records and every record qualifies: among the non-records to its right that exceed the record, the first is the smaller because B<C. This gives sum_{B=2}^{n-1}(B-1)=binom(n-1,2) permutations.

For the involution condition, let w(i)=n-i be reversal on [n-1], and c=(t,t+1,...,j) the forward cycle of positions supported on [t,j]. The moved-word permutation is w composed with c; it is an involution iff w c w = c^{-1}. As j>t, the supports must agree, forcing [n-j,n-t]=[t,j], or t+j=n. Conversely reversal of this interval conjugates its forward cycle to its inverse, so the condition is sufficient. Equivalently j=B and B>n/2. There are n-1-floor(n/2) choices.

**B=n>C.** A record before B qualifies iff it exceeds C (otherwise the first later greater is n but the smaller later greater C exists). A record after B qualifies iff it is less than C (the only remaining non-record is C). The decreasing order of records thus forces the complete word

    (n-1,n-2,...,C+1,n,C-1,C-2,...,1,C),    2<=C<=n-2.

These inequalities are exactly those for both B and C to be non-records. Every indicated word has n-2 P occurrences. This gives n-3 permutations. The position of n is j=n-C. An involution must satisfy pi(n)=j, i.e. C=n-C, so n is even and C=n/2. Conversely for that choice, j and n are a transposition and every remaining position i is sent to n-i, which is an involution on the remaining positions. There is one such word for even n, zero for odd n.

The unrestricted total is 2+binom(n-1,2)+(n-3)=binom(n,2). The involution total is n-1-floor(n/2)+1[n even]=floor(n/2). This proves the first formula.

## 2. Characterization of Q

For a selected increasing pair (i,a),(j,b), the four Q shaded cells require:

* every entry strictly before i is smaller than b (cell (0,2));
* every entry strictly between i and j is greater than b (cells (1,0),(1,1));
* every value strictly between a and b occurs before i (cells (1,1),(2,1)).

Thus i is uniquely the **last previous position with entry smaller than b**. Call b good if it is the larger endpoint of such a Q occurrence, and bad otherwise. There is at most one occurrence for each b, and occ_Q equals the number of good entries. In particular the first entry and every later left-to-right minimum are bad. Another useful necessary condition is that a good b cannot have two previous entries u> b and v<b with u preceding v: u would be before the last previous smaller and violate the first condition. If all previous entries are smaller than b, the candidate a is the immediately preceding entry, and the sole further test is that all values between a and b have occurred before a.

We show that the words with exactly two bad entries are precisely those obtained by moving a single entry r of the identity to a later position s>r:

    (1,2,...,r-1,r+1,r+2,...,s,r,s+1,...,n).                 (1)

The identity itself has n-1 good entries, so a word with n-2 good entries is not the identity. Let r be the first position at which pi(r) differs from r, so earlier entries are 1,...,r-1 and pi(r)=u>r.

### 2.1 r>1

The first entry is bad; u at position r is also bad, because its last previous smaller is r-1 and the missing value r lies strictly between r-1 and u, not before that predecessor. Hence every later entry must be good.

Before the first later entry smaller than u, every entry is larger than the preceding run maximum and the run must consist of consecutive increasing values u,u+1,...,v: inductively, the prefix has values [1,r-1] union [u,v]; the next unused value above v must be v+1, since its last previous smaller is v and a skipped value would be missing before it. Every unused value below v belongs to [r,u-1]. Such a smaller entry eventually occurs (r is missing). Its last previous smaller is r-1; the intermediate-value condition forces it to equal r, because otherwise the missing r is between it and r-1. Thus the first smaller entry after the run is r. If u>r+1, any missing value b in [r+1,u-1] must appear after r. It then has previous u>b followed by r<b, violating the necessary condition for goodness. Contradiction. Therefore u=r+1.

At this point the prefix contains exactly [1,v], with r at its end. Each next value is larger than v. To be good it must be v+1, since a gap above v would contain a missing value between the last previous entry and the new one. Inductively the remainder is v+1,v+2,...,n. This is (1) with s=v.

### 2.2 r=1

The first entry u>1 is bad, and the later entry 1 is also bad because it has no previous smaller entry. All other entries must be good. Until 1 occurs, no entry smaller than u can occur (the first such entry would be an additional left-to-right minimum, hence bad). The same induction as above forces the initial run u,u+1,...,v. If u>2, each missing b in [2,u-1] occurs after 1, and has previous u>b followed by 1<b, impossible for a good b. Thus u=2. After 1, the prefix contains exactly [1,v], and the previous argument forces the rest to ascend consecutively. Again (1).

### 2.3 Converse and involutions

In any word (1), the first entry is bad. If r>1, the first entry r+1 of the shifted run is the only additional bad entry: all later entries of that run are consecutive increases, the displaced r has last previous smaller r-1 with all intervening entries >r and no missing intermediate value, and the suffix entries pass the intermediate-value condition because all smaller values have already appeared. If r=1, the displaced 1 is the only additional bad entry; the increasing initial run and final suffix have good entries except the first. Thus every word (1) has exactly n-2 Q occurrences, with its parameters r,s uniquely determined by the first nonidentity position and the position of the displaced value. This proves the unrestricted count binom(n,2).

As a permutation of positions, (1) is the cycle (r,r+1,...,s) and fixes every other point. It is an involution iff its length is two, i.e. s=r+1. Hence precisely the n-1 adjacent transpositions contribute. QED.

## 3. Consequences and reproducibility

This distinguishes all n>=3, not merely the already known counterexample at n=3. Reverse-complement is conjugation by the longest permutation, so preserves involutions, and exchanges the two members of each symmetry pair. Therefore Class 69 splits into exactly the two indicated distribution classes on I_n at every n>=3; at n=1,2 all four coincide. No claim is made here about unrelated mesh patterns on involutions.

[`../sims/class69_involutions.py`](../sims/class69_involutions.py) independently evaluates the shaded-cell predicate, the record characterization, and the explicit fibers. It tests full S_n through n=8 and I_n through n=12, as well as constructive witnesses at larger n. The proof above establishes the result for all n without finite induction by search. The external source also leaves avoidance recurrences open; this theorem does not determine the entire distribution or avoidance sequence.
