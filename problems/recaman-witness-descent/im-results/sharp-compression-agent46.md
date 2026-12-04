# Sharp linear witness compression and unique-dip deficiency

Agent46, 2026-12-04. **Analytic companion results; independent review and scoped priority pending.** No new original count. The unrestricted Conjecture 7.3 remains open.

## 1. Sharp compression to four steps per descent

**Theorem.** From every finite unit-step word one can delete steps to get a word retaining at least its original number W of witnessed up-steps, using at most its original number D of descents, with length N'<=4D' where D' is its remaining descent count.

This improves the previous 14D'/3 compression in [the active-label manuscript](active-label-packing-agent46.md). In particular any counterexample has one of length at most 4D with no more than D descents. The constant four is sharp: a word containing m disjoint short witnesses DUUU attains W=D=m, and any word with m descents and at least m witnesses needs at least m witnessed ups plus enough other steps; specifically for m=1, a witness requires the four-step interval DUUU, which already forces N'=4D'=4.

Proof. Select one actual witness interval [s,t+1) including the target up-step for each distinct witnessed endpoint t. Retain the union of its steps and delete everything else. Every selected interval survives intact and consecutive, so its witness is preserved by height/time translation. Denote the number of retained downs by d and the retained length by N'.

Take an inclusion-minimal subcover of that union by selected intervals. No interval is contained in another. In increasing order of starts, ends increase strictly. The multiplicity is at most two: if three intervals share a step, the middle is contained in the union of the outer two and can be dropped. Moreover any overlap is between consecutive intervals in this order; an intersection of nonconsecutive intervals would also lie in the intervening interval. Each overlap contains at least one up-step, because it contains the last step of the earlier interval.

Every witness interval has k odd positive downs and k+2 ups, length 2k+2. A short interval has k=1 and is exactly DUUU (the area condition forces the unique down to be first). Shorts are mutually disjoint. A long interval has k>=3. If a short and long share the short's down, the long must precede the short, since the down is the short's first step and interval starts are distinct. Such an overlap contains at least one up. Thus a long interval can share at most one down with a short, and only in its outgoing overlap.

Use these disjoint counts:
- s = number of short intervals (each owns one distinct down, possibly shared);
- l = number of long intervals;
- o = number of downs shared by two longs;
- b = number of downs shared by a long and a short;
- c = number of downs covered by exactly one long and no short;
- u_l = number of ups shared by two longs;
- u_s = number of ups shared by a long and a short.

Then d=s+o+c, b<=u_s, and the total descent appearances in longs are 2o+b+c. Counting lengths and subtracting the steps counted twice gives

    N'+o+b+u_l+u_s = 2(s+2o+b+c)+2(s+l),
    N'-4d = 2l-o-2c-u_l+b-u_s
            <= 2l-o-2c-u_l.                         (1)

Partition the long intervals into maximal chains of consecutive overlapping longs; each chain of m longs has m-1 positive overlaps of consecutive longs, hence at least m-1 shared ups. Restrict o,b,c,u to one chain. At most its last long can share a down with a short, since that share must be an outgoing overlap to a short. Thus b<=1. Since every long has at least three downs,

    2o+b+c >= 3m,     u >= m-1.

For m=1, o=0 and c>=2, so o+2c+u>=2m. For m>=2, 2(o+2c)>=2o+c>=3m-1. Thus o+2c>=ceil((3m-1)/2)>=m+1 (including m=2). Adding u>=m-1 gives

    o+2c+u >= 2m.

Summing over chains proves o+2c+u_l>=2l. Equation (1) now yields N'<=4d, as claimed. Empty union is trivial. The argument does not assume W<=D, nor use a finite word cutoff.

**Diagnostic:** the direct-definition diagnostic in the previous manuscript, with its compression assertion strengthened to N'<=4D', passed all 131071 words through length 16 and 1000 seeded random words. The proof above is independent of those tests.

## 2. Unique-dip bound including unwitnessed ascents

Let q be a target up-edge, r=q-1, and suppose there is exactly one descent ending at q-2 (one below-r departure). Write w=w_q, U=U_q for the total q upcrossings, z=U-w for unwitnessed q upcrossings, and m=d_(q-1) for the total returns q->r.

**Theorem.** Under d_(q-2)=1,

    3w <= m+3+2z,
    equivalently 5w <= m+2U+3 <= m+2d_q+5.

This strengthens the earlier good-edge constraint B1 to arbitrary deficiency. For z=0 it recovers m>=3(w-1). For a positive-net edge of deficiency one (w=d_q, z=1), it gives m>=3d_q-5.

Proof. Every witness at q spans the unique below-r descent; otherwise its relative area cannot be negative. If it is not completed, there is no witness at q. Before departure into the dip, consider consecutive visits to r from its first visit. They bound upper excursions strictly above r. An upper excursion r,q,r has primitive gain +1; any nonshallow upper excursion contains at least one q upcrossing, necessarily unwitnessed because the unique dip has not occurred yet. Write B<=m for the number of these complete upper excursions and p<=z for the number of nonshallow ones. The B+1 start labels F_r(s)=sum_{j<s}(u_j-r) partition into p+1 groups of consecutive integers separated at the nonshallow transitions. A 3-separated subset contains at most ceil(n/3) labels from a group of n labels, and 3ceil(n/3)<=n+2. Thus total packing capacity is at most (B+1+2(p+1))/3.

After the unique dip returns, the primitive is nondecreasing. Distinct witnessed q ascents are separated in primitive value by at least 3, since each earlier witnessed q ascent is followed by a step starting at q+1 before another q ascent. Their corresponding start labels F_r(t)+1 are therefore distinct and 3-separated, all from the visits before the unique dip. The above packing bound gives 3w<=B+3+2p<=m+3+2z. Finally U<=d_q+1 gives the stated equivalent inequality.

For finite strip certificates using capped deficiency, this gives a safe additional local test for d_(q-2)=1 and z=1, beyond good edges. At saturated d_(q-1) use the capped necessary threshold min(K,3w_lower-5); at unsaturated counts test exactly. Do not treat z=2 (meaning deficiency at least two) as exactly two. Also the active-label bound gives w_q<=d_(q-2) if d_(q-3)=0, and w_q<=d_(q-2)+d_(q-3) if d_(q-4)=0, independently of other crossing counts.

## 3. Formal supporting lemmas

[Lean source](../sims/RecamanPackingAgent46.lean) was kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It formalizes the abstract long-chain capacity, sum over chains and cover accounting; stage-block slack inequality; label-group packing arithmetic and unique-dip deficiency; and the general finite path potential and reset-certificate lemma from the bounded-span proof.

The printed axiom dependencies are only propext, Quot.sound, and (for resetCertificate) Classical.choice. No sorry or unproved axioms. The conversion from actual walk intervals to the abstract cover statistics, the witness-specific label lemmas, and the C++ automaton's enumeration remain conventional proof/computational obligations, not Lean-formalized in this file. This is supplementary formal evidence, not a full formalization of Conjecture 7.3.
