import CarouselRows25
import CarouselStarter33

namespace CarouselAllocation25
open CarouselMatch25 CarouselRows25 CarouselStarter33

/-- Three distinct labels have disjoint occurrence sets. -/
theorem count_three_le (xs : List Nat) (a b c : Nat)
    (hab : a≠b) (hac : a≠c) (hbc : b≠c) :
    xs.count a+xs.count b+xs.count c≤xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.count_cons,List.count_cons,List.count_cons,List.length_cons]
    by_cases ha : x=a
    · subst x
      simp [hab,hac]
      omega
    · by_cases hb : x=b
      · subst x
        simp [Ne.symm hab,hbc]
        omega
      · by_cases hc : x=c
        · subst x
          simp [Ne.symm hac,Ne.symm hbc]
          omega
        · simp [ha,hb,hc]
          omega

/-- A list can be arranged in consecutive pairs with unequal labels. -/
def DifferentPairs : List Nat → Prop
  | [] => True
  | x::y::xs => x≠y ∧ DifferentPairs xs
  | _ => False

theorem differentPairs_count {xs : List Nat} (h : DifferentPairs xs) :
    ∀ a, 2*xs.count a≤xs.length := by
  cases xs with
  | nil => simp
  | cons x ys =>
    cases ys with
    | nil => simp [DifferentPairs] at h
    | cons y xs =>
      have hp : x≠y ∧ DifferentPairs xs := h
      intro a
      have hb := differentPairs_count hp.2 a
      rw [List.count_cons,List.count_cons,List.length_cons,List.length_cons]
      by_cases hx : x=a
      · subst x
        simp [Ne.symm hp.1]
        omega
      · by_cases hy : y=a
        · subst y
          simp [hp.1]
          omega
        · simp [hx,hy]
          omega
termination_by xs.length

/-- If N>=2d and no label occurs more than N-d times, choose two
 distinct labels that include every saturated label (count N-d). -/
theorem saturated_pair (xs : List Nat) (d : Nat)
    (hd : 0<d) (hn : 2*d≤xs.length)
    (hc : ∀ a, xs.count a≤xs.length-d) :
    ∃ a∈xs, ∃ b∈xs, a≠b ∧
      ∀ c, xs.count c=xs.length-d → c=a ∨ c=b := by
  have hother : ∀ a, ∃ b∈xs, a≠b := by
    intro a
    apply Classical.byContradiction
    intro hnexist
    have h : ∀ b, b∈xs → a=b := by
      intro b hb
      apply Classical.byContradiction
      intro hab
      exact hnexist ⟨b,hb,hab⟩
    have he := List.count_eq_length.mpr h
    have hb := hc a
    omega
  by_cases hs : ∃ a, xs.count a=xs.length-d
  · obtain ⟨a,ha⟩ := hs
    have ham : a∈xs := List.count_pos_iff.mp (by omega)
    by_cases ht : ∃ b, a≠b ∧ xs.count b=xs.length-d
    · obtain ⟨b,hab,hb⟩ := ht
      have hbm : b∈xs := List.count_pos_iff.mp (by omega)
      refine ⟨a,ham,b,hbm,hab,?_⟩
      intro c hc'
      apply Classical.byContradiction
      intro h
      have hca : c≠a := fun he => h (Or.inl he)
      have hcb : c≠b := fun he => h (Or.inr he)
      have hh := count_three_le xs a b c hab (Ne.symm hca) (Ne.symm hcb)
      omega
    · obtain ⟨b,hbm,hab⟩ := hother a
      refine ⟨a,ham,b,hbm,hab,?_⟩
      intro c hc'
      by_cases he : c=a
      · exact Or.inl he
      · exact False.elim (ht ⟨c,Ne.symm he,hc'⟩)
  · have hne : xs≠[] := by intro he; simp [he] at hn; omega
    obtain ⟨a,as,rfl⟩ := List.exists_cons_of_ne_nil hne
    obtain ⟨b,hbm,hab⟩ := hother a
    exact ⟨a,by simp,b,hbm,hab,fun c h => False.elim (hs ⟨c,h⟩)⟩

/-- Sufficient part of the exact distinct-label pairing criterion. -/
theorem choose_pairs (xs : List Nat) (d : Nat)
    (hn : 2*d≤xs.length) (hc : ∀ a, xs.count a≤xs.length-d) :
    ∃ paired rest, xs.Perm (paired++rest) ∧ paired.length=2*d ∧ DifferentPairs paired := by
  induction d generalizing xs with
  | zero => exact ⟨[],xs,by simp,by simp,trivial⟩
  | succ d ih =>
    obtain ⟨a,ha,b,hb,hab,hs⟩ := saturated_pair xs (d+1) (by omega) hn hc
    have hbe : b∈xs.erase a := (List.mem_erase_of_ne (Ne.symm hab)).mpr hb
    let ys := (xs.erase a).erase b
    have hl : ys.length=xs.length-2 := by
      dsimp [ys]
      rw [List.length_erase_of_mem hbe,List.length_erase_of_mem ha]
      omega
    have hn' : 2*(d+1)≤xs.length := hn
    have hl' : ((xs.erase a).erase b).length=xs.length-2 := hl
    have hnew : ∀ c, ys.count c≤ys.length-d := by
      intro c
      have hh := hc c
      by_cases hca : c=a
      · subst c
        dsimp [ys]
        rw [hl',List.count_erase_of_ne hab,List.count_erase_self]
        omega
      · by_cases hcb : c=b
        · subst c
          dsimp [ys]
          rw [hl',List.count_erase_self,List.count_erase_of_ne (Ne.symm hab)]
          omega
        · have hstrict : xs.count c≠xs.length-(d+1) := by
            intro he
            exact (hs c he).elim hca hcb
          dsimp [ys]
          rw [hl',List.count_erase_of_ne hcb,List.count_erase_of_ne hca]
          omega
    obtain ⟨paired,rest,hp,hlen,hgood⟩ := ih ys (by omega) hnew
    have hperm : xs.Perm (a::b::ys) := (List.perm_cons_erase ha).trans ((List.perm_cons_erase hbe).cons a)
    exact ⟨a::b::paired,rest,hperm.trans ((hp.cons b).cons a),by simp; omega,hab,hgood⟩

/-- Necessary and sufficient conditions for d disjoint unequal-label pairs,
 with all unused entries returned explicitly. -/
theorem choose_pairs_iff (xs : List Nat) (d : Nat) :
    (∃ paired rest, xs.Perm (paired++rest) ∧ paired.length=2*d ∧ DifferentPairs paired) ↔
    2*d≤xs.length ∧ ∀ a, xs.count a≤xs.length-d := by
  constructor
  · rintro ⟨paired,rest,hp,hlen,hgood⟩
    have hl := hp.length_eq
    rw [List.length_append,hlen] at hl
    refine ⟨by omega,?_⟩
    intro a
    have he := hp.count_eq a
    rw [List.count_append] at he
    have hb := differentPairs_count hgood a
    have hr : rest.count a≤rest.length := List.count_le_length
    omega
  · rintro ⟨hn,hc⟩
    exact choose_pairs xs d hn hc

/-- Exact choice of adjustment pairs of actual entries, preserving all
 occurrences and returning the complement. -/
theorem actual_pairs (f : Nat→Nat) (xs : List Nat) (d : Nat)
    (hn : 2*d≤xs.length) (hc : ∀ a, (xs.map f).count a≤xs.length-d) :
    ∃ paired rest, xs.Perm (paired++rest) ∧ paired.length=2*d ∧
      DifferentPairs (paired.map f) := by
  obtain ⟨pl,rl,hp,hlen,hgood⟩ := choose_pairs (xs.map f) d (by simpa) (by simpa using hc)
  obtain ⟨ys,hy,hmap⟩ := perm_lift_map f xs (pl++rl) hp
  let paired := ys.take (2*d)
  let rest := ys.drop (2*d)
  have he : paired.map f=pl := by
    dsimp [paired]
    rw [List.map_take,hmap,←hlen,List.take_left]
  have hlen' : paired.length=2*d := by
    have hh := congrArg List.length he
    simpa [hlen] using hh
  exact ⟨paired,rest,by simpa [paired,rest] using hy,hlen',he ▸ hgood⟩

/-- Permute a list into its mandatory and free parts. -/
theorem filter_split {α : Type} (p : α→Bool) (xs : List α) :
    xs.Perm (xs.filter p ++ xs.filter (fun x => !(p x))) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : p x=true
    · simpa [List.filter_cons,h] using ih.cons x
    · have h' : p x=false := Bool.eq_false_iff.mpr h
      simp [h']
      have hmove : (x::(xs.filter p ++ xs.filter (fun x => !(p x)))).Perm
          (xs.filter p ++ x::xs.filter (fun x => !(p x))) := by
        induction xs.filter p with
        | nil => simp
        | cons a as hi => exact (List.Perm.swap a x _).trans (hi.cons a)
      exact (ih.cons x).trans hmove

/-- Exact nondesignated quota and adjustment pair allocation. Mandatory
 entries are all kept in the quota and cannot be consumed as alternatives.
 All extra entries are returned; this is a literal partition, not a count. -/
theorem allocate_row (r R d : Nat) (xs : List Nat)
    (hmand : (xs.filter (fun x => x%r==0)).length≤R)
    (hsize : R+2*d≤xs.length)
    (hfree : ∀ a≠0, (xs.map (fun x => x%r)).count a≤
        (xs.filter (fun x => !(x%r==0))).length-d) :
    ∃ ordinary paired rest, xs.Perm (ordinary++paired++rest) ∧
      ordinary.length=R ∧ paired.length=2*d ∧
      DifferentPairs (paired.map (fun x => x%r)) ∧
      (∀ x∈paired++rest, x%r≠0) := by
  let ms := xs.filter (fun x => x%r==0)
  let fs := xs.filter (fun x => !(x%r==0))
  have hs : xs.Perm (ms++fs) := by simpa [ms,fs] using filter_split (fun x => x%r==0) xs
  have hl := hs.length_eq
  rw [List.length_append] at hl
  have hms : ms.length≤R := hmand
  have hfn : ∀ x∈fs, x%r≠0 := by
    intro x hx
    simpa [fs] using (List.mem_filter.mp hx).2
  have hfs : 2*d≤fs.length := by omega
  have hc : ∀ a, (fs.map (fun x => x%r)).count a≤fs.length-d := by
    intro a
    by_cases h : a=0
    · subst a
      have hz : (fs.map (fun x => x%r)).count 0=0 := by
        apply Nat.eq_zero_of_not_pos
        intro hp
        obtain ⟨x,hx,he⟩ := List.mem_map.mp (List.count_pos_iff.mp hp)
        exact hfn x hx he
      omega
    · have hsub : fs.Sublist xs := List.filter_sublist
      exact Nat.le_trans ((hsub.map (fun x => x%r)).count_le a) (hfree a h)
  obtain ⟨pairs,remaining,hp,hpl,hpg⟩ := actual_pairs (fun x => x%r) fs d hfs hc
  have hrl := hp.length_eq
  rw [List.length_append,hpl] at hrl
  let fillers := remaining.take (R-ms.length)
  let rest := remaining.drop (R-ms.length)
  have hf : fillers.length=R-ms.length := by
    simp [fillers,List.length_take,Nat.min_eq_left (by omega : R-ms.length≤remaining.length)]
  have hsplit : fillers++rest=remaining := List.take_append_drop _ _
  have hperm : xs.Perm ((ms++fillers)++pairs++rest) := by
    have h1 := hs.trans (hp.append_left ms)
    rw [←hsplit] at h1
    have h2 : (pairs++(fillers++rest)).Perm ((fillers++pairs)++rest) := by
      rw [←List.append_assoc]
      exact List.perm_append_comm.append_right rest
    exact h1.trans (by simpa [List.append_assoc] using h2.append_left ms)
  refine ⟨ms++fillers,pairs,rest,hperm,by simp [hf]; omega,hpl,hpg,?_⟩
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact hfn x (hp.mem_iff.mpr (List.mem_append_left _ hx))
  · have hm : x∈remaining := by rw [←hsplit]; exact List.mem_append_right _ hx
    exact hfn x (hp.mem_iff.mpr (List.mem_append_right _ hm))

/-- The arithmetic condition used in the ordinary scale-row proof is a
 direct special case of the exact pairing theorem. -/
theorem allocate_row_cap (r R d : Nat) (xs : List Nat)
    (hmand : (xs.filter (fun x => x%r==0)).length≤R)
    (hsize : R+2*d≤xs.length)
    (hc : ∀ a, (xs.map (fun x => x%r)).count a≤R)
    (hmargin : 2*R+d≤xs.length) :
    ∃ ordinary paired rest, xs.Perm (ordinary++paired++rest) ∧
      ordinary.length=R ∧ paired.length=2*d ∧
      DifferentPairs (paired.map (fun x => x%r)) ∧
      (∀ x∈paired++rest, x%r≠0) := by
  apply allocate_row r R d xs hmand hsize
  intro a ha
  have hl := (filter_split (fun x : Nat => x%r==0) xs).length_eq
  simp only [List.length_append] at hl
  have hle := hc a
  omega

/-- Two distinct residues cannot both be forbidden by a common sum. -/
theorem choose_nonzero (r A x y : Nat) (hr : 0<r) (hxy : x%r≠y%r) :
    (A+x)%r≠0 ∨ (A+y)%r≠0 := by
  apply Classical.byContradiction
  intro h
  have hx : (A+x)%r=0 := by
    apply Classical.byContradiction
    intro hx
    exact h (Or.inl hx)
  have hy : (A+y)%r=0 := by
    apply Classical.byContradiction
    intro hy
    exact h (Or.inr hy)
  rw [Nat.add_mod] at hx hy
  have h1 := (sum_zero_iff r (A%r) (x%r) (Nat.mod_lt _ hr) (Nat.mod_lt _ hr)).mp hx
  have h2 := (sum_zero_iff r (A%r) (y%r) (Nat.mod_lt _ hr) (Nat.mod_lt _ hr)).mp hy
  have he := congrArg (negLabel r) (h1.symm.trans h2)
  rw [neg_invol r (x%r) (Nat.mod_lt _ hr),neg_invol r (y%r) (Nat.mod_lt _ hr)] at he
  exact hxy he

/-- Select exactly one alternative per designated slot, simultaneously
 achieving all requested modular sum constraints. Every unused alternative
 is explicitly returned, and the original list is preserved as a Perm. -/
theorem resolve_pairs (r : Nat) (hr : 0<r) (bases paired : List Nat)
    (hlen : paired.length=2*bases.length)
    (hgood : DifferentPairs (paired.map (fun x => x%r))) :
    ∃ selected unused, paired.Perm (selected++unused) ∧
      selected.length=bases.length ∧ unused.length=bases.length ∧
      NonzeroSums r bases selected := by
  induction bases generalizing paired with
  | nil =>
    have he : paired=[] := List.eq_nil_of_length_eq_zero (by simpa using hlen)
    subst paired
    exact ⟨[],[],by simp,by simp,by simp,trivial⟩
  | cons A bs ih =>
    cases paired with
    | nil => simp at hlen
    | cons x ys =>
      cases ys with
      | nil => simp at hlen; omega
      | cons y ps =>
        have hg : x%r≠y%r ∧ DifferentPairs (ps.map (fun x => x%r)) := hgood
        have hl : ps.length=2*bs.length := by simp at hlen; omega
        obtain ⟨sel,un,hp,hsl,hul,hn⟩ := ih ps hl hg.2
        have move (u : Nat) : (u::(sel++un)).Perm (sel++u::un) := by
          simpa [List.append_assoc] using (List.perm_append_comm : ([u]++sel).Perm (sel++[u])).append_right un
        rcases choose_nonzero r A x y hr hg.1 with hx|hy
        · refine ⟨x::sel,y::un,?_,by simp [hsl],by simp [hul],hx,hn⟩
          exact ((hp.cons y).cons x).trans ((move y).cons x)
        · refine ⟨y::sel,x::un,?_,by simp [hsl],by simp [hul],hy,hn⟩
          exact (List.Perm.swap y x ps).trans (((hp.cons x).cons y).trans ((move x).cons y))

/-- If all residues in a list are a, its sum has residue length*a. -/
theorem constant_residue_sum (r a : Nat) (xs : List Nat)
    (h : ∀ x∈xs,x%r=a) : xs.sum%r=(xs.length*a)%r := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    rw [Nat.add_mod, hx, ht, Nat.add_comm, Nat.mod_add_mod]

/-- One spare unit suffices to select l units of nonzero sum modulo a prime,
 for 0<l<r. This is the exact subset-selection lemma used in simple-five
 bases, with the unused element and literal permutation returned. -/
theorem one_spare_units (r l : Nat) (hr : Prime r) (hl : 0<l) (hlr : l<r)
    (xs : List Nat) (hlen : xs.length=l+1) (hu : ∀ x∈xs,x%r≠0) :
    ∃ selected unused, xs.Perm (unused::selected) ∧ selected.length=l ∧ selected.sum%r≠0 := by
  have hne : xs≠[] := by intro he; simp [he] at hlen
  obtain ⟨x,xt,he⟩ := List.exists_cons_of_ne_nil hne
  have hxm : x∈xs := by simp [he]
  apply Classical.byContradiction
  intro h
  have hzero : ∀ x∈xs,(xs.erase x).sum%r=0 := by
    intro y hy
    apply Classical.byContradiction
    intro hz
    have hl' : (xs.erase y).length=l := by rw [List.length_erase_of_mem hy];omega
    exact h ⟨xs.erase y,y,List.perm_cons_erase hy,hl',hz⟩
  have hconst : ∀ y∈xs,y%r=xs.sum%r := by
    intro y hy
    have hs := (List.perm_cons_erase hy).sum_nat
    simp only [List.sum_cons] at hs
    rw [hs,Nat.add_mod,hzero y hy,Nat.add_zero,Nat.mod_mod]
  let a := xs.sum%r
  have ha : a≠0 := by dsimp [a]; rw [←hconst x hxm]; exact hu x hxm
  have harp : 0<r := by have := hr.1; omega
  have har : a<r := Nat.mod_lt _ harp
  have hta : ∀ y∈xs.erase x,y%r=a := fun y hy => hconst y (List.mem_of_mem_erase hy)
  have hs := constant_residue_sum r a (xs.erase x) hta
  rw [List.length_erase_of_mem hxm,hlen,Nat.add_sub_cancel] at hs
  have hz : r∣l*a := Nat.dvd_iff_mod_eq_zero.mpr (hs.symm.trans (hzero x hxm))
  have hg := hr.2 (Nat.gcd r l) (Nat.gcd_dvd_left r l)
  have hcop : r.Coprime l := by
    rcases hg with hg|hg
    · exact hg
    · have hd : r∣l := hg ▸ Nat.gcd_dvd_right r l
      have := Nat.le_of_dvd hl hd
      omega
  have hd := hcop.dvd_of_dvd_mul_left hz
  have := Nat.le_of_dvd (Nat.pos_of_ne_zero ha) hd
  omega

#print axioms count_three_le
#print axioms differentPairs_count
#print axioms saturated_pair
#print axioms choose_pairs_iff
#print axioms actual_pairs
#print axioms filter_split
#print axioms allocate_row
#print axioms allocate_row_cap
#print axioms choose_nonzero
#print axioms resolve_pairs
#print axioms one_spare_units

end CarouselAllocation25
