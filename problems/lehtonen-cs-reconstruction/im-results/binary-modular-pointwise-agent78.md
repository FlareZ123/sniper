# Complete binary modular-boundary deck fibers

Agent 78, 2026-12-10, #4142. Completes the binary pointwise classification at the visibility boundary, including the equal-size modular collision m=t=b-1. Independent review and external-priority assessment pending; no additional original-solution count.

## Theorem

Let b>=3, t=m=b-1, n=bt+m=t(t+2). As in the [binary subcritical theorem](binary-pointwise-visibility-agent78.md), write f(S)=F(|S|), for a binary support S, and index all counts by

    F_h(s)=F(h+(b-1)s),  0<=h<=2t, max(0,h-t)<=s<=min(h,t).

Define the dual by F*_h(s)=F_h(h-s), and write f* for the corresponding symmetric function. Call the entries (h,s)=(t,0),(t,t) the concentrations. Then the entire fiber of f's deck (all functions g, not assumed symmetric, with that deck) is as follows.

I. If every slice is reflection invariant, F_h(s)=F_h(h-s), the fiber is {f}.

II. If reflection invariance holds everywhere except at the two concentrations, and F_t(0)!=F_t(t), the fiber is indexed bijectively by arbitrary families A of t-subsets of X. For every W in A swap the values on the complementary supports W and X\W; leave every other support unchanged. The fiber has exactly 2^binom(n,t) members, including f and f*. All but f are nonsimilar to f.

III. If there is any failure of reflection invariance off the concentrations, the fiber is exactly {f,f*}, two distinct symmetric functions.

In particular, f is strongly reconstructible iff f=f*. For a q-element codomain, set R=(t+1)(t+2)/2. The exact counts of symmetric functions of types I, II, III are respectively

    q^R,  q^(R+1)-q^R,  q^(n+1)-q^(R+1).

The new assertion is not merely the known existence of a dual counterexample. It classifies every f, every competitor, the exact exceptional huge-fiber case, and the total count.

## 1. Selector theorem also at m=t

We extend the [full selector classification](full-selector-classification-agent78.md) from m>t to m=t (any b,t>=2). A t-selector must consist of pure block-union or free-set selections, and is precisely

    L_A = A union {X\W: |W|=t, W not in A}

for an arbitrary family A of t-sets. There are no mixed members.

Proof. Call a member's level s the number of free classes used, so its size is bp+s for p=t-s. A mixed level satisfies 1<=s<t. Complementing every selected member preserves the selector property and replaces level s by t-s. If mixed members exist, choose between the original and complemented selector so the smallest and largest mixed levels sum to <=m=t. Fix S of minimal mixed level s, p=t-s. All mixed T of level ell satisfy s<=ell and s+ell<=m.

Recall the compatibility criterion: two sets S,T at levels s,ell and block counts p,p_T can be unions of selected classes in a common packing iff their intersection can be written ba+j with

    0<=a<=min(p,p_T), p+p_T-a<=t,
    0<=j<=min(s,ell), s+ell-j<=m.

The four membership regions must have these block and free counts, and conversely can be partitioned accordingly. Distinct selector members cannot be compatible.

Any free set W' with |W' intersect S|=s-1 permits a special packing with p full S-blocks, one partial block of S-occupancy 1, and t-p-1 outside blocks. A selected mixed T would have intersection size ba+delta+j, where a is its selected full S-block count, delta is 1 iff the partial block is selected, and j<=s-1 counts selected S-free vertices. The compatibility criterion holds using j'=delta+j<=s<=ell, since s+ell<=m. Thus no mixed T can be selected. The selected member must be W' or X\W'. Crucially, at m=t either such choice is compatible with every packing with free set W', so there is no blocked-switch issue.

Take W with |W intersect S|=s. Neither W nor X\W is selected, since each is compatible with S in a packing using only full S-blocks and outside blocks. Form the near packing with W free, p-1 full S-blocks, two partial blocks B1,B2 of S-occupancies b-1 and 1, and t-p-1 outside blocks. Its selected T must be mixed. If a counts selected full S-blocks, delta1,delta2 indicate selected partial blocks, and j counts selected free S vertices, the intersection size is

    b(a+delta1)+(j-delta1+delta2).

All compatibility inequalities hold except possibly the lower/upper bound on the second term. Since 0<=j<=s<=ell, incompatibility requires j=0,delta1=1,delta2=0 or j=s,delta1=0,delta2=1. Hence all S-free vertices have the same T-membership as B2. Swap any S-free x with an outside-S vertex y of B2 (exists b>=2). T remains a union of t classes, while the new free set W' has s-1 S vertices. The special-packing conclusion supplies a selected W' or X\W', a distinct compatible member, contradiction.

Thus no mixed members exist. For every W, exactly one of W and X\W must be selected. Conversely such choices are always a selector. This proves the extension.

## 2. Local marked overlap classification

The quotient-count invariant and literal adjacent equalities are those in Sections 1-2 of the [subcritical binary proof](binary-pointwise-visibility-agent78.md). Every support is visible and has fixed quotient number h. A marking is called pure if it marks exactly the actual blocks (true) or exactly the actual free classes (dual). Use the same oriented merge marks a>=j in {0,1,2}, common opposite counts q,r=q+a-j, common heavy e=t-a-q, common unit u=m-2+j-q. A mismatch has r>0 and gives the exact equality

    F(bi+l+bk+v+(2+da)z)
      = F(i+bl+bk+v+(2+dj)z),

where d=b-1=t, 0<=i<=q,0<=l<=r,0<=k<=e,0<=v<=u,z=0,1. The needed within-slice step starts are [bI+1,bI+b-1] for 0<=I<t. Reflection of step starts is x -> bt-x. If q,u>0, row windows have width r+u=b-3+a and shifts 0,2+da for I=0,...,t-a-1; column windows exchange a,j and q,r.

The exhaustive mismatch types not forcing all slices constant are:

* A: a=j=1, 1<=q<t-1 (u>0). Only concentration steps may be missing, so all slices constant off the concentrations.
* A*: a=j=1,q=t-1,e=u=0. All common bits flip, merged parity agrees. Forces reflection invariance off concentrations.
* E*: a=2,j=0,q=t-2,e=u=0. All common bits flip, merged parity agrees. Forces full reflection invariance.
* J/H: b=4,t=3, (a,j,q)=(0,0,1) or (2,2,1). These are complements of each other and are treated in Section 3.

For completeness the scalar windows prove exhaustiveness, adapting the earlier subcritical calculation:
- a=j=0: u>0 gives width b-3 and shift 2, covering the slabs (then b>=5). If u=0, q=b-3,e=2. Compare one common heavy with one additional reverse pair as in the earlier proof, allowing the other common heavies; this gives [bI+1+2z,bI+b-3+2z] for I=0,...,q+e-1. For b>=5 these cover. For b=4 this is J; b=3 admits no mismatch here.
- a=1,j=0: u,q>0 gives column width b-3, shift 2, b>=5. For q=0 use the reverse pair and merge as before. If u=0,q=b-3,r=b-2,e=1, the subcritical u=0 core at t'=b-2 proves all its slabs by the explicit central-window and reflected-endpoint argument; adding the one common heavy translates it by b. For b=3,q=0 use the preceding reverse/merge core.
- a=j=1: u>0 gives the A windows exactly as in the subcritical proof, with missing x=b-1 and x=b(t-1)+1. These now belong to the same slice h=t, isolating its two endpoints. If u=0 this is A*.
- a=2,q=0: for j=1 reverse pair and merge give the two slabs, extend by common heavies. For j=0 the previous double-jump proof works for b>=4. When b=3 this is E*.
- a=2,q>0: u=0 means j=0,q=t-2, E*. Otherwise row width b-1 with shift 2b covers all slabs for t>=4. For t=3 the only cases are j=1 (middle slab from the column windows of width b-2 shifted b+1) and j=2 (H).

For A*, write (s,h-s) as the counts of selected marked/unmarked quotient classes. Omitting the merge realizes all pairs in [0,t-1]^2; including it realizes all pairs in [1,t]^2. All common bits flip and the merge contains one mark per side, so the equality gives reflection of every pair except (0,t),(t,0). For E*, omitting the merge realizes s<=t-2 and including it s>=2, with every h-s in [0,t]. The sides are exact complements on joint classes. For t>=3 all pairs are covered; when t=2,s=1 the reflected pair is covered if h-s!=1, otherwise the equality is trivial. Thus E* forces full reflection.

## 3. Small exceptional J/H, with kernel-checked contradictions

At b=4,t=3,n=15, J=(0,0,1) has one forward, one reverse, two common heavy pairs, and the unmarked merge. Enumerating its two binary sides (i,l in {0,1}, k=0,1,2, z=0,1) gives these within-slice components, written as subsets of s:

    h=0: {0}
    h=1: {0,1}
    h=2: {0}, {1,2}
    h=3: {0,1}, {2,3}
    h=4: {1,2}, {3}
    h=5: {2,3}
    h=6: {3}.

If all components in every slice have the same value, all slices constant and g=f. Otherwise a genuine split at h=2 or h=4 gives a well-defined Boolean property on supports of exactly two quotient classes: true iff neither class is marked. For h=4 use the complementary support (s -> t-s); the property is equivalent. A genuine split at h=3 instead gives the Boolean property on supports of exactly three classes: true iff at least two are marked. In all cases a given support must have the same Boolean property on every packing representing it.

We prove no mixed mark can occur for either property by three explicit small finite contradictions. Rename vertices so the initial packing consists of block bitmasks 15,240,3840 and three free masks 4096,8192,16384 (bits numbered from zero). A three-mark pattern is a six-bit mask. By permuting actual blocks and free vertices within the initial packing, any mixed marking has either mask 11 (two blocks, one free) or 25 (one block, two frees). For the three-class majority property, complementing every mark reverses every Boolean property, preserves equality constraints, and interchanges these types; only initial mask 11 is needed.

[Modular78.lean](../sims/Modular78.lean) gives three exact finite obstructions:

    property                 initial mask   packings   implications
    two classes unmarked     11             7          33
    two classes unmarked     25             7          23
    three-class majority     11             10         39

Every packing is an explicit six-class partition of the fifteen vertices (three four-sets and three singletons), checked by `packings_valid`. Domains initially contain all 20 three-mark masks, except the fixed initial one. An implication restricts a target packing's domain only when the source packing's entire domain forces a value on the very same actual support, with the appropriate number of occupied quotient classes. Each source and target support is computed by summing disjoint bitmasks. The equality of supports and domain-forcing check are included in the certified update. The three resulting empty domains are kernel-computed by `decide`, and the generic theorem `step_sound` proves that every genuine assignment survives every update. Thus `impossible0`, `impossible1`, `impossible2` prove contradiction from the literal equality premise, not merely an untrusted SAT result. Local Lean 4.36.0-rc2: all three depend only on propext and Quot.sound, packing validity only propext; no native_decide, sorryAx, or external solver trusted.

Therefore a J mismatch with a genuine split forces all markings pure, which is incompatible with J itself: adjacent pure markings either agree or have opposite pure types (A*). For H, use the dual function f* and complement all markings, turning H into J, with the same deck and literal consistency. Thus J/H are excluded whenever the slices are not all constant.

## 4. Pure marking rigidity

If all slices constant, g=f, so assume some slice nonconstant. Then only agreement, A, A*, E* can occur.

If A occurs, all values off the two concentrations are slice-constant. If the concentration endpoints are different, at least one endpoint has value distinct from every other entry in slice t (choose one different from its background). On each packing, that value occurs on precisely one union of t quotient classes: the marked union or the unmarked union, depending on endpoint. Since h is invariant, the family of supports of h=t taking this value is a t-selector. Section 1 implies that these chosen classes, hence the marks, are pure. If endpoints have equal value different from background, the exceptional supports of h=t give exactly two complementary members per packing. Choose one member of each complementary pair globally (arbitrarily); this is again a t-selector, forcing both classes of the pair pure. If neither endpoint differs from background then every slice constant, excluded.

For t=2, if any mismatch occurs the A*/E* equalities imply F_1 and F_3 are constant; F_2 is the only possibly nonconstant slice and its interior consists of one entry. Thus the same selector argument proves pure marking rigidity. This avoids improperly using a free-buffer connectivity assertion with two fixed free vertices and m=2.

If t>=3 and no A occurs, all adjacent comparisons agree on common bits or complement all common bits, with merged parity equal. Relative XOR coherence applies: restricted endpoint-exchange graphs holding at most one block and two specified free vertices are connected because at least one free buffer remains. Any three vertices can be free. Relative XORs of free bits define global lambda_x up to one complement. Relative XORs of a block bit with free bits similarly give mu_B. Each packing is then marked by the global bits or their full complement. Merged parity implies

    mu_B = H xor (xor_{x in B} lambda_x)

for a global H in {0,1}, by connectivity of the b-subset exchange graph. Global mark count K equals t since the number of classes is 2t. Complement global bits if needed to make c=sum lambda_x<=floor(n/2)<=t^2=(b-1)t. If H=0, allocate the c one-vertices among blocks in even amounts up to 2 floor(b/2), leaving at most one free. Then K<=1<t. If H=1,c>0, allocate all c with j odd block occupancies, j=1 when c odd, j=2 otherwise. The attainable range of the correct parity is from j to (b-1)t+j for odd b or bt-j for even b, enough since c<=t^2 and j<=t. Then K=t-j<t. Both contradictions. Hence c=0,H=1, global bits are the true ones, and any chosen representation is pure.

For the all-agreement case, including t=2, use ordinary integer coherence holding one free vertex or one block (buffer remains). There are global bits lambda_x and mu_B with mu_B-sum_{x in B}lambda_x=H constant. If 2<=c=sum lambda_x<=n-2, two b-sets differing by replacement of two one-vertices with two zero-vertices would make their block bits differ by 2, impossible. Since t=c+tH, c divisible by t>=2; c is therefore 0 or n. These give respectively all true or all dual markings. This proves the remaining pure rigidity case.

We have shown: unless all slices constant (then g=f), every chosen marking is pure.

## 5. Finish the fiber classification

If reflection invariance holds everywhere, both pure marking types evaluate f identically. Thus g=f.

If reflection fails somewhere off the concentrations, A is impossible because it forces all nonconcentration entries slice-constant. A* is impossible because it forces reflection there. E* forces full reflection, also impossible. By Sections 2-3 all comparisons must agree, so the all-agreement argument gives globally all true or globally all dual markings. Both f,f* have the same deck (exchange the t block and t free variables on every card). These are exactly the two distinct functions.

Otherwise reflection fails precisely at the two concentrations, i.e. F_t(0)!=F_t(t) and all others reflection invariant. For a free set W, all packings with W free must make the same pure orientation since their value on W distinguishes the two. The choice at each W is unconstrained by all other free sets: any support off the two concentrations has the same value in either orientation, while a concentration support is W or X\W and every compatible packing has that exact W as its free set. Hence choosing any family A of free sets on which to use the dual orientation gives a consistent g, exactly the complementary-pair swap formula. Distinct A give distinct g; only empty A gives f, and since f is symmetric, every other function is nonsimilar to f.

There are (t+1)^2=n+1 independent count entries. Reflection has exactly t+1 fixed entries, one in each even h slice, so the number of reflection orbits is R=((t+1)^2+(t+1))/2. Reflection-invariant functions number q^R. Allowing the single concentration orbit to split gives q^(R+1); subtract q^R for type II. All remaining q^(n+1)-q^(R+1) are type III. This proves the theorem.

Together with the [subcritical binary theorem](binary-pointwise-visibility-agent78.md) (t<b-1) and the existing [binary uniform strong threshold](uniform-binary-boundary-agent29.md) (t>b-1 at visibility is below that threshold; this last range is a different multiplicity obstruction), the new results classify all binary visibility fibers with t<=b-1. The t>b-1 range m=b-1<t and general m<t remain separate. This manuscript claims only its stated parameter range, and does not change the original verified problem count.
