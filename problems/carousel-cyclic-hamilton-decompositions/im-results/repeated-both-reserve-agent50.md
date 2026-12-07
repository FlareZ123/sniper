# Reserve-flexible repeated-five bases and the classification away from simple 3

Agent 50, 2026-12-07. Author-level theorem; independent mathematical reviews and priority review pending.

## Result

Every odd order n>=3 with v_3(n) != 1 has a cyclic Hamilton decomposition of the carousel tournament if and only if n is prime or has at least two distinct prime factors. Thus, combined with the exact two-prime classification, the only unresolved existence family consists of orders with a simple factor 3 and at least three distinct prime factors.

The new step is all n=3^e 5^f q^g, q>=7 prime, e,f>=2 and g>=1. The repeated-small-prime theorem (small-prime-lifting-agent50.md, blob 676ddf521d782dd6fa6f5a5a349c2fb1a64f01ab) already covers f>=3,g>=2 and all cases with two or more distinct large primes. Here we cover f=2,g>=2 and every g=1. The final multiplication by 3^e is its terminal repeated-3 lift. We preserve a suitable reserve pair during the base construction rather than infer one from a density bound which is insufficient at 25.

Dependencies: Agent 23's exact starter criterion (semiprimes-primepower-agent23.md, blob 5c6ed8741e6376d8c65059918e11be720d086a42); Agent 50's regular two-repeated-primes construction (two-prime-powers-agent50.md, blob 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9); Agent 24's smaller-prime-power construction (smaller-prime-power-agent24.md, blob 5a9ad16b0c840741238fb9ad3bd14feafa558ed3); and the preceding terminal lifting theorem. The simple-five family (simple-five-reserve-agent50.md, blob 220b1f176e66335d481cfe64ad5c31746043214b) completes the v_5=1 cases with no simple 3.

## 1. Reserve pair and notation

Let a=5^f, b=q^g, m=ab. Write [z]_m for min(z mod m, -z mod m). To append c=3^e, e>=2, the terminal lift needs a free unit pair [u]_m,[2u]_m with x=[u*c^(-1)]_m in the angle interval [7m/25,21m/50], except c=9 requires [7m/25,7m/18). It needs no additional spare pair.

Before constructing a partition choose any unit x in that interval and withhold the two entries [cx]_m,[2cx]_m. Such a unit exists even in the narrower interval: inclusion-exclusion by subtracting multiples of 5,q gives at least (49/450)*(1-1/5-1/q)*m-3>0, since m>=175 and q>=7. The two entries have distinct undirected classes mod a and mod b: equality would force a or b to divide 3cx or cx, impossible for units. Consequently at most one withheld entry occurs in any signed row or column of the CRT array. Both are global units.

Use the exact ordered quotient pattern W_d(z) of A23/A24/A50: every nonzero residue appears once except z and -z/2 repeated and z/2 omitted, for unit scale z mod d. Opposite pairs give two occurrences of every nonzero residue and one additional occurrence of each of z,-z. For v patterns distribute floor(v/2) opposite pairs evenly across opposite unit classes; if v odd add W_d(c0) at a chosen scale. The maximum multiplicity is M_d(v)=v+ceil((v-(v mod 2))/phi(d))+(v mod 2); the minimum is v-1, and all members of c0*[1,(d-1)/2] have multiplicity at least v. Every pattern has distinct prefixes modulo d. A starter has sum with gcd(length) in the ambient order; a partition into starters gives the decomposition.

## 2. a=25, b=q^g, g>=2

In the regular A50 construction specialize s=(a/5+1)/2=3, u=(b/q+1)/2>=4, R=4, t=1. The four b-patterns use two distinct opposite pairs, so every nonzero column has quota 4 or 5, and nonunit columns exactly 4. Every column has at least 12 original entries, at most 3 divisible by 5, and at least two entries in each fixed residue class mod 5.

Select four distinct unit designation columns, one present in each b-pattern, avoiding the two withheld columns. This is possible greedily since each pattern contains at least phi(b)-1>=41 distinct unit residues. Reserve two alternatives per designated slot from mod-5 classes 1 and 2 as in A50, using least-loaded rows. In each class at least two candidates are available in the column, so the four choices have per-row load at most two. The withheld entries do not occur in these columns.

Fill each nonzero column divisible by q with all its multiples of 5 and enough other entries to reach four. Assign every remaining multiple of q to the a-pattern slots, exactly as A50 section 3.2. The a-patterns number u, have row quotas M_25(u) or smaller, and cover all these forced entries. There are exactly F=13+4*(b/q-1)=8u+5 free a-slots. In the two special rows 5,10 there is at most one forced column-zero entry each. Use A50's adjustable-slot allocation in these rows: put forced entries in different patterns and split adjustable slots as evenly as possible across the two rows. Neither row has any withheld or b-adjustment entry. Their original unit-column supply Q=h_b-u, h_b=(b-1)/2, satisfies Q>=6u-4>=u+2ceil(u/2); every residue mod q has multiplicity at most u. Thus distinct two-option adjustments and the remaining ordinary special-row slots exist. Count both options pessimistically; their total column load is at most 2.

Each ordinary row has at least K'=h_b-u-3 available unit-column entries, after excluding b-adjustments (at most two) and one withheld entry. Since q>=7, K'>=6u-7; its free quota is at most M_25(u)<=u+ceil(u/20)+1<=K'. The total ordinary demand is at most F-2u+2=6u+7 <= 2K' for u>=4. Distribute each row's demand uniformly across its available entries; each edge has load at most 1, each column total load at most 2. Integral bipartite flow therefore assigns all ordinary a-slots with column capacity 2. Together with both special-row alternatives this gives at most four entries per unit column.

Choose the a-adjustments to make sums nonzero mod q, releasing each unused alternative. Finish the b-patterns: all remaining multiples of 5 in a unit column fit its nondesignated quota (at least 3). Even including withheld entries and both b-options, the capacity inequality is 12 >= 5+1+4+1: at most 4 a-entries, at most 1 withheld, and at most one additional tentative b-option beyond the quota 5. Thus fill each b-column, then select the b-adjustment giving nonzero sum mod 5. This covers every nonunit difference. Both held units remain singleton starters. This proves the base for every b=q^g with g>=2 and a=25.

## 3. b=q simple, a>=125 except (125,7)

Set s=(a/5+1)/2, h=(a-1)/2=5s-3. Each nonzero column originally has h or h+1 entries, at most s multiples of 5, and at least s-1 of each residue class mod 5. Use A24's balanced a-starter W_a(q): include all q-multiples qj, 1<=j<=h, and for j<h use the opposite-row filler

    d_j = (1+floor(2(q-1)j/a))*a-qj.

The ordinary fillers are valid entries and occupy different rows disjoint from the q-multiples. In each column their load is at most L0=ceil(a/(2(q-1))), and the load in any one residue class mod 5 within the column is at most C0=ceil(a/(10(q-1))), by A24 section 2. Replace any selected withheld entry by another nonzero-column lift in its row (at most two replacements). The row originally has at least (q-1)/2>=3 entries and contains no q-multiple. Add the two extra lifts in the repeated rows q and qh mod a, excluding the held entries. Each repeated row has at least (q-1)/2-1>=2 choices apart from its forced q-multiple, and at most one is withheld. If necessary adjust the a-starter's sum mod q by changing an ordinary filler to a different available lift (at least two choices). Distinct lifts of a row have distinct residues mod q. All of these changes preserve the quotient pattern. Counting both replacements, the two extras, and one final adjustment gives a maximum column load L=L0+5 and fixed-mod-5-class load C=C0+5.

Take t=ceil(s/(q-5)), R=s+t, and R balanced b-patterns, with scale 5 for an odd remainder. Their quotas B_y are at least P_y+t for the original count P_y of multiples of 5 in column y: P_y=s on 5*[1,(q-1)/2] and s-1 otherwise. Their maximum M is at most R+ceil(R/(q-1))+1. Choose one designated slot per pattern, avoiding the two held columns, at most t per column. Each pattern visits at least q-2 distinct nonzero columns, so at least q-4 remain eligible. The greedy assignment works since t*(q-4)>=R.

In designated columns there is no held entry and each nonzero residue class has at least s-1-C entries left. For s>=63 (f>=4),

    s-1-ceil(s/6)-5 >= ceil(s/2) >= t,

because C0<=ceil(s/(q-1))<=ceil(s/6). For a=125, s=13, q>=11, we instead have C0<=2 and t<=3, so s-1-C>=5. In either case two distinct nonzero classes each supply at least t adjustment alternatives. Reserve distinct options from those classes for every designation. All remaining multiples of 5 fit nondesignated slots. The capacity inequality including one withheld entry is

    h >= M+t+L+1.

Indeed R<=(3s+1)/2, t<=(s+1)/2, M<=(7/6)R+2, L0<=5s/6+1, giving right side at most (37s+121)/12 <=5s-3 for s>=13. Fill the nondesignated slots in every column with mandatory 5-multiples and other available differences; the capacity inequality covers even both alternatives for designated slots. Choose adjustment to make each q-starter's sum nonzero mod 5. All remaining differences are units, including the withheld pair.

## 4. a=25, q>=17 simple

Now s=3,h=12. Use R=4,t=1 with two distinct opposite pairs of W_q patterns. Their column quotas are 4 or 5. Choose four distinct designation columns, avoiding the two held columns, before allocating the a-starter. This is possible as each pattern contains at least q-2 distinct nonzero residues. Let T be the union of the four designated and the two held columns, so |T|<=6.

Use the same balanced a-starter as in section 3, but choose every replacement of a held entry, both extras, and the optional sum adjustment outside T. An ordinary row has at least (q-1)/2>=8 entries, all nonzero columns; at least two are outside T. All held entries lie in T, so these two are available. Each repeated row has at least seven entries apart from its forced q-multiple; at least one lies outside T. Hence all these operations can be carried out, including a change to a distinct lift for the final sum adjustment.

The original balanced fillers contribute at most L0=ceil(25/(2(q-1)))=1 to any column. Therefore in T the a-load is at most one, and elsewhere it is at most six. In a designated column every mod-5 class originally has at least two entries, at most one entry overall was consumed by A, and no held entry is present. Thus distinct adjustment choices from nonzero residue classes exist. The available capacity in a designated column is at least 12-1=11, more than the maximum quota 5 plus one extra option. In a held column it is at least 12-1-1=10; in any other nondesignated column it is at least 12-6=6. All exceed the quota 5. As before all 5-multiples fit nondesignated slots (minimum 3), and selecting the adjustments makes valid q-starters. The held pair survives.

## 5. Four finite bases and exact evidence

The uncovered bases in sections 3-4 are (a,q)=(25,7),(25,11),(25,13),(125,7). One literal starter partition for each is in [carousel_repeated_both_certs50.py](../sims/carousel_repeated_both_certs50.py), blob 078153eb4be6891179d9963fe80bc3736294d086. No search-completeness assumption is required. The exact test in [carousel_repeated_both50.py](../sims/carousel_repeated_both50.py), blob 0c2d2658444ee666ed98e24ac0c789d2986d5b88, checks each partition, every unit multiplier c mod m for the full interval (1160 requirements in all), and the narrow interval for c=9 (four requirements). All pass. The same script implements the large constructions above and checks the full terminal 3^e lift for 76 instances, including the four bases and powers 9 and 27. Local command python carousel_repeated_both50.py in sims prints PASS 1164 finite reserve requirements; 76 exact terminal lifts. The only random search code is optional finite certificate generation; the proof uses the literal certificates. No Lean end-to-end verification is claimed.

## 6. Classification consequence

The bases just established preserve the reserve pair required for the terminal repeated-3 lift of small-prime-lifting-agent50.md, which applies for every c=3^e, e>=2, with no spare requirement. Therefore all 3^e*5^f*q^g in the stated new family admit cyclic decompositions. Combining the already-established cases:
* Prime orders have the singleton partition; composite prime powers fail by the starter obstruction.
* Orders with exactly two distinct prime factors work except 15,21 (both have v_3=1).
* Orders with all primes>=7 are covered by multiplicative-lifting-agent24.md.
* If v_3!=1, v_5!=1 and there are at least two distinct primes>=7, use the repeated-small-prime theorem.
* If v_5=1 and v_3!=1 with a large prime, use the simple-five theorem.
* With exactly one large prime and three distinct factors, the remaining v_3!=1,v_5!=1 orders have both 3 and 5 repeated and are settled above or by the earlier f>=3,g>=2 theorem.

This proves the classification for every odd n with v_3(n)!=1, at author level. The unresolved family is now precisely the simple-3 orders with at least three distinct prime factors. No verified original-solution increment; the source's full text and priority remain pending and the mathematical dependency chain requires independent review.
