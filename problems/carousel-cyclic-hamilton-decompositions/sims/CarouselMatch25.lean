import Std

namespace CarouselMatch25

/-- Ordered matching avoiding equal labels, not just a cardinality certificate. -/
def Avoid : List Nat → List Nat → Prop
  | [], [] => True
  | x :: xs, y :: ys => x ≠ y ∧ Avoid xs ys
  | _, _ => False

theorem count_pair_le (xs : List Nat) (a b : Nat) (hab : a ≠ b) :
    xs.count a + xs.count b ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons c cs ih =>
    rw [List.count_cons, List.count_cons, List.length_cons]
    by_cases ha : c = a
    · subst c
      simp [hab] at *
      omega
    · by_cases hb : c = b
      · subst c
        simp [Ne.symm hab] at *
        omega
      · simp [ha, hb]
        omega

/-- Exact Hall criterion for the special complete-minus-equality matching.
The output is a literal ordered permutation of the input list. -/
theorem avoid_matching (xs ys : List Nat) (hlen : xs.length = ys.length)
    (hc : ∀ a, xs.count a + ys.count a ≤ xs.length) :
    ∃ zs, ys.Perm zs ∧ Avoid xs zs := by
  induction xs generalizing ys with
  | nil =>
    have he : ys = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    subst ys
    exact ⟨[], List.Perm.refl _, trivial⟩
  | cons x xs ih =>
    have hn : ys.length = xs.length+1 := by simpa using hlen.symm
    -- If a saturated label other than x exists, it is the only one and must
    -- occur in ys.  Otherwise choose any label different from x.
    have hex : ∃ y ∈ ys, y ≠ x ∧
        (∀ a, a ≠ x → (x::xs).count a + ys.count a = xs.length+1 → a = y) := by
      by_cases hs : ∃ a, a ≠ x ∧ (x::xs).count a + ys.count a = xs.length+1
      · obtain ⟨a,hax,ha⟩ := hs
        have hac : xs.count a + ys.count a = xs.length+1 := by
          simpa [List.count_cons, Ne.symm hax] using ha
        have ham : a ∈ ys := by
          apply List.count_pos_iff.mp
          have hh : xs.count a ≤ xs.length := List.count_le_length
          omega
        refine ⟨a,ham,hax,?_⟩
        intro b hbx hb
        apply Classical.byContradiction
        intro hab
        have hbc : xs.count b + ys.count b = xs.length+1 := by
          simpa [List.count_cons, Ne.symm hbx] using hb
        have h1 := count_pair_le xs a b (Ne.symm hab)
        have h2 := count_pair_le ys a b (Ne.symm hab)
        omega
      · have hx : ys.count x < ys.length := by
          have hh := hc x
          simp at hh
          omega
        have hy : ∃ y ∈ ys, y ≠ x := by
          apply Classical.byContradiction
          intro h
          have hall : ∀ y, y ∈ ys → x = y := by
            intro y hy
            apply Classical.byContradiction
            intro hxy
            exact h ⟨y,hy,Ne.symm hxy⟩
          have he := List.count_eq_length.mpr hall
          omega
        obtain ⟨y,hy,hyx⟩ := hy
        exact ⟨y,hy,hyx,fun a hax ha => False.elim (hs ⟨a,hax,ha⟩)⟩
    obtain ⟨y,hy,hyx,hSat⟩ := hex
    have hl : xs.length = (ys.erase y).length := by
      rw [List.length_erase_of_mem hy]
      omega
    have hnew : ∀ a, xs.count a + (ys.erase y).count a ≤ xs.length := by
      intro a
      have hh := hc a
      simp only [List.length_cons] at hh
      by_cases hax : a = x
      · subst a
        rw [List.count_erase_of_ne (Ne.symm hyx)]
        simp at hh
        omega
      · by_cases hay : a = y
        · subst a
          rw [List.count_erase_self]
          have hp := List.count_pos_iff.mpr hy
          simp [Ne.symm hax] at hh
          omega
        · rw [List.count_erase_of_ne hay]
          have hstrict : (x::xs).count a + ys.count a ≠ xs.length+1 := by
            intro he
            exact hay (hSat a hax he)
          simp [Ne.symm hax] at hh hstrict
          omega
    obtain ⟨zs,hperm,hgood⟩ := ih (ys.erase y) hl hnew
    exact ⟨y::zs, (List.perm_cons_erase hy).trans (hperm.cons y), Ne.symm hyx,hgood⟩

/-- Necessity: all positions carrying a given label on the two sides are
 disjoint when the matched labels are unequal. -/
theorem avoid_count_bound {xs zs : List Nat} (h : Avoid xs zs) :
    ∀ a, xs.count a + zs.count a ≤ xs.length := by
  induction xs generalizing zs with
  | nil =>
    cases zs with
    | nil => simp
    | cons z zs => simp [Avoid] at h
  | cons x xs ih =>
    cases zs with
    | nil => simp [Avoid] at h
    | cons z zs =>
      intro a
      have hh : x ≠ z ∧ Avoid xs zs := h
      have htail := ih hh.2 a
      rw [List.count_cons, List.count_cons, List.length_cons]
      by_cases hxa : x = a
      · subst a
        simp [Ne.symm hh.1]
        omega
      · by_cases hza : z = a
        · subst a
          simp [hh.1]
          omega
        · simp [hxa,hza]
          omega

theorem avoid_matching_iff (xs ys : List Nat) (hlen : xs.length = ys.length) :
    (∃ zs, ys.Perm zs ∧ Avoid xs zs) ↔
    ∀ a, xs.count a + ys.count a ≤ xs.length := by
  constructor
  · rintro ⟨zs,hp,hz⟩ a
    have he := hp.count_eq a
    have hbound := avoid_count_bound hz a
    omega
  · exact avoid_matching xs ys hlen

#print axioms count_pair_le
#print axioms avoid_matching
#print axioms avoid_count_bound
#print axioms avoid_matching_iff

/-- Sums of two residues require at most one subtraction. -/
theorem sum_mod_cases (r x y : Nat) (hx : x<r) (hy : y<r) :
    (x+y)%r=x+y ∨ (x+y)%r+r=x+y := by
  by_cases h : x+y<r
  · exact Or.inl (Nat.mod_eq_of_lt h)
  · right
    have hge : r ≤ x+y := by omega
    rw [Nat.mod_eq_sub_mod hge, Nat.mod_eq_of_lt (by omega : x+y-r<r)]
    omega

/-- Equal old sums, unequal second coordinates: exchanging them produces
 two distinct new residues, both different from the old common sum.
 Oddness, not primality, is the relevant hypothesis. -/
theorem swap_residues (r x y u v : Nat) (hr : r%2=1)
    (hx : x<r) (hy : y<r) (hu : u<r) (hv : v<r)
    (he : (x+y)%r=(u+v)%r) (hne : y≠v) :
    (x+v)%r≠(x+y)%r ∧ (u+y)%r≠(x+y)%r ∧ (x+v)%r≠(u+y)%r := by
  have h1 := sum_mod_cases r x y hx hy
  have h2 := sum_mod_cases r u v hu hv
  have h3 := sum_mod_cases r x v hx hv
  have h4 := sum_mod_cases r u y hu hy
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;>
    rcases h3 with h3|h3 <;> rcases h4 with h4|h4 <;> omega

abbrev PairList := List (Nat × Nat)
def residue (r : Nat) (p : Nat × Nat) : Nat := (p.1+p.2)%r
def residues (r : Nat) (ps : PairList) : List Nat := ps.map (residue r)

/-- A fibre whose second labels are constant cannot exceed the multiplicity
 of that second label. -/
theorem constant_fibre_bound (r z a : Nat) (ps : PairList)
    (h : ∀ p ∈ ps, residue r p = z → p.2 = a) :
    (residues r ps).count z ≤ (ps.map Prod.snd).count a := by
  induction ps with
  | nil => simp [residues]
  | cons p ps ih =>
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    by_cases hz : residue r p = z
    · have ha := h p (by simp) hz
      simp [residues, hz, ha] at *
      omega
    · simp [residues, hz] at *
      rw [List.count_cons]
      omega

/-- Every overly large sum fibre contains two genuinely different second
 labels, because the whole second row has a smaller multiplicity cap. -/
theorem find_swappable (r z R : Nat) (ps : PairList)
    (hc : R < (residues r ps).count z)
    (hR : ∀ a, (ps.map Prod.snd).count a ≤ R) :
    ∃ p ∈ ps, ∃ q ∈ ps, residue r p = z ∧ residue r q = z ∧ p.2 ≠ q.2 := by
  have hm : z ∈ residues r ps := List.count_pos_iff.mp (by omega)
  obtain ⟨p,hp,hpz⟩ := List.mem_map.mp hm
  refine ⟨p,hp,?_⟩
  apply Classical.byContradiction
  intro h
  have hconst : ∀ q ∈ ps, residue r q = z → q.2 = p.2 := by
    intro q hq hqz
    apply Classical.byContradiction
    intro hne
    exact h ⟨q,hq,hpz,hqz,Ne.symm hne⟩
  have hb := constant_fibre_bound r z p.2 ps hconst
  have hcap := hR p.2
  omega

/-- One complete swap, preserving both coordinate multisets and reducing
 an overfull fibre by exactly two, while increasing each other by at most one. -/
theorem repair_step (r z R : Nat) (ps : PairList) (hr : r%2=1)
    (hb : ∀ p ∈ ps, p.1<r ∧ p.2<r)
    (hc : R < (residues r ps).count z)
    (hR : ∀ a, (ps.map Prod.snd).count a ≤ R) :
    ∃ qs : PairList,
      (ps.map Prod.fst).Perm (qs.map Prod.fst) ∧
      (ps.map Prod.snd).Perm (qs.map Prod.snd) ∧
      (∀ p ∈ qs, p.1<r ∧ p.2<r) ∧
      (residues r qs).count z + 2 = (residues r ps).count z ∧
      (∀ a, a ≠ z → (residues r qs).count a ≤ (residues r ps).count a+1) := by
  obtain ⟨p,hp,q,hq,hpz,hqz,hne⟩ := find_swappable r z R ps hc hR
  have hpq : q ≠ p := by
    intro he
    exact hne (congrArg Prod.snd he.symm)
  have hqe : q ∈ ps.erase p := (List.mem_erase_of_ne hpq).mpr hq
  let rest := (ps.erase p).erase q
  have he : ps.Perm (p::q::rest) :=
    (List.perm_cons_erase hp).trans ((List.perm_cons_erase hqe).cons p)
  let p' : Nat × Nat := (p.1,q.2)
  let q' : Nat × Nat := (q.1,p.2)
  let qs := p'::q'::rest
  have hpB := hb p hp
  have hqB := hb q hq
  have hsw := swap_residues r p.1 p.2 q.1 q.2 hr hpB.1 hpB.2 hqB.1 hqB.2
    (hpz.trans hqz.symm) hne
  have hs1 : residue r p' ≠ z := by
    intro hz
    exact hsw.1 (hz.trans hpz.symm)
  have hs2 : residue r q' ≠ z := by
    intro hz
    exact hsw.2.1 (hz.trans hpz.symm)
  have hs3 : residue r p' ≠ residue r q' := hsw.2.2
  refine ⟨qs,?_,?_,?_,?_,?_⟩
  · exact he.map Prod.fst
  · have hh := he.map Prod.snd
    simp only [List.map_cons] at hh
    exact hh.trans (List.Perm.swap q.2 p.2 (rest.map Prod.snd))
  · intro w hw
    simp only [qs,List.mem_cons] at hw
    rcases hw with rfl | rfl | hwr
    · exact ⟨hpB.1,hqB.2⟩
    · exact ⟨hqB.1,hpB.2⟩
    · exact hb w (List.mem_of_mem_erase (List.mem_of_mem_erase hwr))
  · have hcount := (he.map (residue r)).count_eq z
    simp [residues,qs,hpz,hqz,hs1,hs2] at hcount ⊢
    omega
  · intro a ha
    have hcount := (he.map (residue r)).count_eq a
    have hza : z≠a := Ne.symm ha
    simp [hpz,hqz,hza] at hcount
    by_cases hpa : residue r p'=a
    · have hqa : residue r q'≠a := fun heq => hs3 (hpa.trans heq.symm)
      simp [residues,qs,hpa,hqa]
      omega
    · by_cases hqa : residue r q'=a
      · simp [residues,qs,hpa,hqa]
        omega
      · simp [residues,qs,hpa,hqa]
        omega

/-- Tight heterogeneous threshold: after permuting the penultimate row,
 every sum label has multiplicity at most t-S, as long as R+S<=t and
 2*S<=t.  This uses actual pairs and preserves both row multisets. -/
theorem balance_fibre (r z R S : Nat) (ps : PairList) (hr : r%2=1)
    (hb : ∀ p ∈ ps, p.1<r ∧ p.2<r)
    (hR : ∀ a, (ps.map Prod.snd).count a ≤ R)
    (hRS : R+S≤ps.length) (hS : 2*S≤ps.length)
    (hOther : ∀ a, a≠z → (residues r ps).count a≤ps.length-S) :
    ∃ qs : PairList,
      (ps.map Prod.fst).Perm (qs.map Prod.fst) ∧
      (ps.map Prod.snd).Perm (qs.map Prod.snd) ∧
      (∀ a, (residues r qs).count a≤qs.length-S) := by
  -- Strong induction on the single potentially oversized fibre.
  generalize he : (residues r ps).count z = c
  induction c using Nat.strongRecOn generalizing ps with
  | ind c ih =>
    by_cases hgood : c≤ps.length-S
    · refine ⟨ps,List.Perm.refl _,List.Perm.refl _,?_⟩
      intro a
      by_cases ha : a=z
      · simpa [ha,he] using hgood
      · exact hOther a ha
    · have hbig : R < (residues r ps).count z := by omega
      obtain ⟨qs,hfst,hsnd,hqb,hdec,hinc⟩ := repair_step r z R ps hr hb hbig hR
      have hl : ps.length=qs.length := by simpa using hfst.length_eq
      have hqr : ∀ a, (qs.map Prod.snd).count a≤R := by
        intro a
        rw [← hsnd.count_eq a]
        exact hR a
      have hqo : ∀ a, a≠z → (residues r qs).count a≤qs.length-S := by
        intro a ha
        have hpair := count_pair_le (residues r ps) a z ha
        simp [residues] at hpair
        have hi := hinc a ha
        change (qs.map (residue r)).count a ≤ (ps.map (residue r)).count a+1 at hi
        change (ps.map (residue r)).count z = c at he
        change (qs.map (residue r)).count a≤qs.length-S
        omega
      have hlt : (residues r qs).count z<c := by omega
      obtain ⟨ts,htf,hts,htb⟩ := ih _ hlt qs hqb hqr (by omega) (by omega) hqo rfl
      exact ⟨ts,hfst.trans htf,hsnd.trans hts,htb⟩

theorem balance_all (r R S : Nat) (ps : PairList) (hr : r%2=1)
    (hb : ∀ p ∈ ps, p.1<r ∧ p.2<r)
    (hR : ∀ a, (ps.map Prod.snd).count a≤R)
    (hRS : R+S≤ps.length) (hS : 2*S≤ps.length) :
    ∃ qs : PairList,
      (ps.map Prod.fst).Perm (qs.map Prod.fst) ∧
      (ps.map Prod.snd).Perm (qs.map Prod.snd) ∧
      (∀ a, (residues r qs).count a≤qs.length-S) := by
  by_cases h : ∃ z, ps.length-S < (residues r ps).count z
  · obtain ⟨z,hz⟩ := h
    apply balance_fibre r z R S ps hr hb hR hRS hS
    intro a ha
    have hp := count_pair_le (residues r ps) a z ha
    simp [residues] at hp
    change ps.length-S < (ps.map (residue r)).count z at hz
    change (ps.map (residue r)).count a≤ps.length-S
    omega
  · refine ⟨ps,List.Perm.refl _,List.Perm.refl _,?_⟩
    intro a
    by_cases ha : ps.length-S < (residues r ps).count a
    · exact False.elim (h ⟨a,ha⟩)
    · omega

#print axioms swap_residues
#print axioms constant_fibre_bound
#print axioms find_swappable
#print axioms repair_step
#print axioms balance_fibre
#print axioms balance_all

def negLabel (r a : Nat) : Nat := (r-a)%r

theorem neg_bound (r a : Nat) (hr : 0<r) : negLabel r a<r :=
  Nat.mod_lt _ hr

theorem neg_invol (r a : Nat) (ha : a<r) : negLabel r (negLabel r a)=a := by
  by_cases h : a=0
  · subst a
    simp [negLabel]
  · have hlt : r-a<r := by omega
    simp only [negLabel, Nat.mod_eq_of_lt hlt]
    rw [show r-(r-a)=a by omega, Nat.mod_eq_of_lt ha]

theorem sum_zero_iff (r a b : Nat) (ha : a<r) (hb : b<r) :
    (a+b)%r=0 ↔ a=negLabel r b := by
  by_cases h : b=0
  · subst b
    simp [negLabel, Nat.mod_eq_of_lt ha]
  · have hlt : r-b<r := by omega
    simp only [negLabel,Nat.mod_eq_of_lt hlt]
    have hc := sum_mod_cases r a b ha hb
    constructor
    · intro he
      rcases hc with hc|hc <;> omega
    · intro he
      have hs : a+b=r := by omega
      rw [hs,Nat.mod_self]

theorem neg_count (r a : Nat) (xs : List Nat) (hr : 0<r)
    (hb : ∀ b∈xs, b<r) :
    (xs.map (negLabel r)).count a = if a<r then xs.count (negLabel r a) else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hb x (by simp)
    have ht := ih (fun b h => hb b (List.mem_cons_of_mem _ h))
    rw [List.map_cons,List.count_cons,ht,List.count_cons]
    by_cases ha : a<r
    · have he : negLabel r x=a ↔ x=negLabel r a := by
        constructor
        · intro h
          have hh := congrArg (negLabel r) h
          rw [neg_invol r x hx] at hh
          exact hh
        · intro h
          rw [h,neg_invol r a ha]
      simp [ha,he]
    · have hne : negLabel r x≠a := by
        have hh := neg_bound r x hr
        omega
      simp [ha,hne]

def NonzeroSums (r : Nat) : List Nat → List Nat → Prop
  | [], [] => True
  | a::as, b::bs => (a+b)%r≠0 ∧ NonzeroSums r as bs
  | _, _ => False

theorem avoid_neg_sound (r : Nat) {xs zs : List Nat} (h : Avoid xs zs)
    (hx : ∀ a∈xs, a<r) (hz : ∀ a∈zs, a<r) :
    NonzeroSums r xs (zs.map (negLabel r)) := by
  induction xs generalizing zs with
  | nil =>
    cases zs with
    | nil => trivial
    | cons z zs => simp [Avoid] at h
  | cons x xs ih =>
    cases zs with
    | nil => simp [Avoid] at h
    | cons z zs =>
      have hgood : x≠z ∧ Avoid xs zs := h
      have hxb := hx x (by simp)
      have hzb := hz z (by simp)
      refine ⟨?_,ih hgood.2 (fun a ha => hx a (List.mem_cons_of_mem _ ha))
        (fun a ha => hz a (List.mem_cons_of_mem _ ha))⟩
      intro he
      have hh := (sum_zero_iff r x (negLabel r z) hxb (neg_bound r z (by omega))).mp he
      rw [neg_invol r z hzb] at hh
      exact hgood.1 hh

theorem map_neg_twice (r : Nat) (xs : List Nat) (h : ∀ a∈xs, a<r) :
    (xs.map (negLabel r)).map (negLabel r)=xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [List.map_cons,List.map_cons,neg_invol r x (h x (by simp)),
        ih (fun a ha => h a (List.mem_cons_of_mem _ ha))]

/-- Actual final-row arrangement at the sharp odd-modulus threshold.
The first coordinate is the earlier column sum; the second is a permuted
penultimate row. Both coordinate multisets and the final-row multiset are
preserved, and each aligned column has a nonzero total modulo r. -/
theorem modular_matching (r R S : Nat) (ps : PairList) (last : List Nat)
    (hr : r%2=1) (hlen : ps.length=last.length)
    (hb : ∀ p∈ps, p.1<r ∧ p.2<r) (hlb : ∀ a∈last, a<r)
    (hR : ∀ a, (ps.map Prod.snd).count a≤R)
    (hLast : ∀ a, last.count a≤S)
    (hRS : R+S≤ps.length) (hS : 2*S≤ps.length) :
    ∃ qs : PairList, ∃ ls : List Nat,
      (ps.map Prod.fst).Perm (qs.map Prod.fst) ∧
      (ps.map Prod.snd).Perm (qs.map Prod.snd) ∧ last.Perm ls ∧
      NonzeroSums r (residues r qs) ls := by
  obtain ⟨qs,hfst,hsnd,hbal⟩ := balance_all r R S ps hr hb hR hRS hS
  have hq : qs.length=ps.length := by simpa using hfst.length_eq.symm
  have hp : 0<r := by omega
  have hneg : ∀ a, (last.map (negLabel r)).count a≤S := by
    intro a
    rw [neg_count r a last hp hlb]
    by_cases ha : a<r
    · simp [ha,hLast]
    · simp [ha]
  have he : (residues r qs).length=(last.map (negLabel r)).length := by
    simp [residues,hq,hlen]
  have hc : ∀ a, (residues r qs).count a+(last.map (negLabel r)).count a≤(residues r qs).length := by
    intro a
    have h1 := hbal a
    have h2 := hneg a
    have h3 : S≤qs.length := by omega
    simp [residues] at h1 ⊢
    change (qs.map (residue r)).count a+(last.map (negLabel r)).count a≤qs.length
    omega
  obtain ⟨zs,hperm,hgood⟩ := avoid_matching _ _ he hc
  let ls := zs.map (negLabel r)
  have hls : last.Perm ls := by
    have hh := hperm.map (negLabel r)
    rwa [map_neg_twice r last hlb] at hh
  have hzb : ∀ a∈zs, a<r := by
    intro a ha
    obtain ⟨b,hb,he⟩ := List.mem_map.mp (hperm.mem_iff.mpr ha)
    exact he ▸ neg_bound r b hp
  have hqb : ∀ a∈residues r qs, a<r := by
    intro a ha
    obtain ⟨b,hb,he⟩ := List.mem_map.mp ha
    exact he ▸ Nat.mod_lt _ hp
  exact ⟨qs,ls,hfst,hsnd,hls,avoid_neg_sound r hgood hqb hzb⟩

#print axioms neg_invol
#print axioms sum_zero_iff
#print axioms neg_count
#print axioms avoid_neg_sound
#print axioms modular_matching
end CarouselMatch25
