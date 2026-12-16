import Packing111

namespace RegularWitness111
open SlaterExact111 Packing111

abbrev Base := Fin 12

def neighbors (u : Base) : List Base :=
  match u.val with
  | 0 => [2,3,4]
  | 1 => [2,3,5]
  | 2 => [0,1,3]
  | 3 => [0,1,2]
  | 4 => [0,6,7]
  | 5 => [1,6,7]
  | 6 => [4,5,8]
  | 7 => [4,5,9]
  | 8 => [6,10,11]
  | 9 => [7,10,11]
  | 10 => [8,9,11]
  | _ => [8,9,10]

def baseAdj (u v : Base) : Prop := v ∈ neighbors u
instance : DecidableRel baseAdj := fun u v => inferInstanceAs (Decidable (v ∈ neighbors u))

def bClosed (u v : Base) : Prop := u=v ∨ baseAdj u v
instance : DecidableRel bClosed := fun u v => inferInstanceAs (Decidable (u=v ∨ baseAdj u v))

def near2 (u v : Base) : Prop := ∃ w : Base, bClosed u w ∧ bClosed w v
instance : DecidableRel near2 := fun u v => inferInstanceAs (Decidable (∃ w : Base, bClosed u w ∧ bClosed w v))

theorem base_symm : ∀ u v, baseAdj u v → baseAdj v u := by decide
theorem base_irrefl : ∀ u, ¬baseAdj u u := by decide
theorem base_closed_four : ∀ u : Base, (closed (List.finRange 12) baseAdj u).length=4 := by decide

/- The two positive-radius balls never cover every group of the base. -/
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem base_missed : ∀ u v : Base, ∃ w : Base, ¬near2 u w ∧ ¬bClosed v w := by decide

/- A fixed radius-three ball reaches every base group. -/
set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem base_radius_three : ∀ v : Base, ∃ a b : Base, bClosed 4 a ∧ bClosed a b ∧ bClosed b v := by decide

theorem reach_zero {V : Type} {adj : V → V → Prop} {u v : V} (h : Reach adj 0 u v) : u=v := by
  cases h
  rfl

theorem reach_one_closed {u v : Base} (h : Reach baseAdj 1 u v) : bClosed u v := by
  cases h with
  | step h ha => have he := reach_zero h; subst_vars; exact Or.inr ha
  | wait h => exact Or.inl (reach_zero h)

theorem reach_two_near {u v : Base} (h : Reach baseAdj 2 u v) : near2 u v := by
  cases h with
  | step h ha => exact ⟨_,reach_one_closed h,Or.inr ha⟩
  | wait h => exact ⟨v,reach_one_closed h,Or.inl rfl⟩

/-- Replace every base vertex by a t-clique, and every base edge by a
    complete bipartite graph. This is the literal lexicographic blow-up. -/
abbrev V (t : Nat) := Base × Fin t

def blowAdj {t : Nat} (u v : V t) : Prop :=
  u≠v ∧ (u.1=v.1 ∨ baseAdj u.1 v.1)
instance {t : Nat} : DecidableRel (@blowAdj t) := fun u v =>
  inferInstanceAs (Decidable (u≠v ∧ (u.1=v.1 ∨ baseAdj u.1 v.1)))

theorem blow_symm {t : Nat} (u v : V t) (h : blowAdj u v) : blowAdj v u := by
  refine ⟨Ne.symm h.1,?_⟩
  rcases h.2 with he | ha
  · exact Or.inl he.symm
  · exact Or.inr (base_symm _ _ ha)

theorem blow_irrefl {t : Nat} (u : V t) : ¬blowAdj u u := fun h => h.1 rfl

theorem blow_project {t r : Nat} {u v : V t} (h : Reach blowAdj r u v) :
    Reach baseAdj r u.1 v.1 := by
  induction h with
  | refl => exact .refl _
  | step h ha ih =>
    rcases ha.2 with he | he
    · rw [←he]; exact .wait ih
    · exact .step ih he
  | wait h ih => exact .wait ih

theorem blow_one {t : Nat} (u v : V t) (h : bClosed u.1 v.1) : Reach blowAdj 1 u v := by
  by_cases he : u=v
  · subst v; exact .wait (.refl u)
  · exact .step (.refl u) ⟨he,h⟩

theorem reach_concat {W : Type} {adj : W → W → Prop} {a b c : W} {r s : Nat}
    (h : Reach adj r a b) (h' : Reach adj s b c) : Reach adj (r+s) a c := by
  induction h' with
  | refl => simpa using h
  | step h' ha ih => exact .step (ih h) ha
  | wait h' ih => exact .wait (ih h)

theorem blow_radius_three {t : Nat} (ht : 0<t) (v : V t) :
    Reach blowAdj 3 (4,⟨0,ht⟩) v := by
  obtain ⟨a,b,ha,hb,hc⟩ := base_radius_three v.1
  let x : V t := (a,⟨0,ht⟩)
  let y : V t := (b,⟨0,ht⟩)
  have h1 : Reach blowAdj 1 (4,⟨0,ht⟩) x := blow_one _ _ ha
  have h2 : Reach blowAdj 1 x y := blow_one _ _ hb
  have h3 : Reach blowAdj 1 y v := blow_one _ _ hc
  exact reach_concat (reach_concat h1 h2) h3

theorem blow_burn_four {t : Nat} (ht : 0<t) : BurnsIn (@blowAdj t) 4 := by
  refine ⟨fun _ => (4,⟨0,ht⟩),?_⟩
  intro v
  exact ⟨3,blow_radius_three ht v⟩

theorem must_zero {t : Nat} (ign : Fin 3 → V t) {g : Base}
    (h2 : ¬near2 (ign 2).1 g) (h1 : ¬bClosed (ign 1).1 g)
    (v : V t) (hv : v.1=g) (i : Fin 3) (hr : Reach blowAdj i.val (ign i) v) : i=0 := by
  by_cases hz : i.val=0
  · exact Fin.ext hz
  have hi : i.val=1 ∨ i.val=2 := by have := i.isLt; omega
  rcases hi with hi | hi
  · have he : i=1 := Fin.ext hi
    subst i
    have hp := reach_one_closed (blow_project hr)
    rw [hv] at hp
    exact False.elim (h1 hp)
  · have he : i=2 := Fin.ext hi
    subst i
    have hp := reach_two_near (blow_project hr)
    rw [hv] at hp
    exact False.elim (h2 hp)

theorem blow_not_three {t : Nat} (ht : 2≤t) : ¬BurnsIn (@blowAdj t) 3 := by
  rintro ⟨ign,hcover⟩
  obtain ⟨g,h2,h1⟩ := base_missed (ign 2).1 (ign 1).1
  let v : V t := (g,⟨0,by omega⟩)
  let w : V t := (g,⟨1,by omega⟩)
  obtain ⟨iv,hv⟩ := hcover v
  obtain ⟨iw,hw⟩ := hcover w
  have hiv := must_zero ign h2 h1 v rfl iv hv
  have hiw := must_zero ign h2 h1 w rfl iw hw
  subst iv; subst iw
  have he := (reach_zero hv).symm.trans (reach_zero hw)
  have hn := congrArg (fun x : V t => x.2.val) he
  contradiction

theorem burns_mono {W : Type} {adj : W → W → Prop} (d : W) {k l : Nat}
    (hkl : k≤l) (hb : BurnsIn adj k) : BurnsIn adj l := by
  obtain ⟨ign,hc⟩ := hb
  let out : Fin l → W := fun i => if h : i.val<k then ign ⟨i.val,h⟩ else d
  refine ⟨out,?_⟩
  intro v
  obtain ⟨i,hr⟩ := hc v
  let j : Fin l := ⟨i.val,by have := i.isLt; omega⟩
  have he : out j=ign i := by simp [out,j,i.isLt]
  refine ⟨j,?_⟩
  rw [he]
  exact hr

theorem blow_exact_four {t : Nat} (ht : 2≤t) : BurnsIn (@blowAdj t) 4 ∧
    ∀ k<4, ¬BurnsIn (@blowAdj t) k := by
  refine ⟨blow_burn_four (by omega),?_⟩
  intro k hk hb
  exact blow_not_three ht (burns_mono (4,⟨0,by omega⟩) (by omega) hb)

/-- Explicit enumeration and exact closed-degree cardinality. -/
def fiber (t : Nat) (g : Base) : List (V t) := (List.finRange t).map (fun i => (g,i))
def vertices (t : Nat) : List (V t) := (List.finRange 12).flatMap (fiber t)

theorem universe_mem {t : Nat} (v : V t) : v ∈ vertices t := by
  apply List.mem_flatMap.mpr
  refine ⟨v.1,List.mem_finRange _,?_⟩
  apply List.mem_map.mpr
  exact ⟨v.2,List.mem_finRange _,by cases v; rfl⟩

theorem universe_nodup (t : Nat) : (vertices t).Nodup := by
  change List.Pairwise (· ≠ ·) ((List.finRange 12).flatMap (fiber t))
  rw [List.pairwise_flatMap]
  constructor
  · intro a ha
    unfold fiber
    apply List.Pairwise.map (R:=(· ≠ ·))
    · intro i j h he
      exact h (congrArg Prod.snd he)
    · exact List.nodup_finRange _
  · apply List.Pairwise.imp (l:=List.finRange 12) (R:=(· ≠ ·)) _ (List.nodup_finRange _)
    intro a b hab x hx y hy he
    obtain ⟨i,_,hi⟩ := List.mem_map.mp hx
    obtain ⟨j,_,hj⟩ := List.mem_map.mp hy
    rw [←hi,←hj] at he
    exact hab (congrArg Prod.fst he)

theorem fibers_length (t : Nat) (gs : List Base) : (gs.flatMap (fiber t)).length=t*gs.length := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    simp [fiber,ih,Nat.mul_add,Nat.add_comm]

theorem universe_length (t : Nat) : (vertices t).length=12*t := by
  rw [vertices,fibers_length,List.length_finRange,Nat.mul_comm]

theorem blow_closed_iff {t : Nat} (u v : V t) :
    (u=v ∨ blowAdj u v) ↔ bClosed u.1 v.1 := by
  constructor
  · rintro (h|h)
    · subst v; exact Or.inl rfl
    · exact h.2
  · intro h
    by_cases he : u=v
    · exact Or.inl he
    · exact Or.inr ⟨he,h⟩

theorem filter_fiber (t : Nat) (u g : Base) :
    (fiber t g).filter (fun v => decide (bClosed u v.1)) =
    if bClosed u g then fiber t g else [] := by
  by_cases h : bClosed u g
  · rw [ite_eq_left h]
    apply List.filter_eq_self.mpr
    intro a ha
    obtain ⟨i,_,hi⟩ := List.mem_map.mp ha
    subst a; simp [h]
  · rw [ite_eq_right h]
    apply List.filter_eq_nil_iff.mpr
    intro a ha
    obtain ⟨i,_,hi⟩ := List.mem_map.mp ha
    subst a; simp [h]

theorem filter_fibers (t : Nat) (u : Base) (gs : List Base) :
    (gs.flatMap (fiber t)).filter (fun v => decide (bClosed u v.1)) =
    (gs.filter (fun g => decide (bClosed u g))).flatMap (fiber t) := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    rw [List.flatMap_cons,List.filter_append,filter_fiber,ih,List.filter_cons]
    by_cases h : bClosed u g <;> simp [h]

theorem blow_closed_size {t : Nat} (u : V t) : (closed (vertices t) blowAdj u).length=4*t := by
  unfold closed vertices
  have hp : (fun v : V t => decide (u=v ∨ blowAdj u v)) =
      (fun v : V t => decide (bClosed u.1 v.1)) := by
    funext v
    simp only [decide_eq_decide]
    exact blow_closed_iff u v
  rw [hp,filter_fibers,fibers_length]
  have h := base_closed_four u.1
  change ((List.finRange 12).filter (fun v => decide (bClosed u.1 v))).length=4 at h
  rw [h,Nat.mul_comm]

/-- Exact Slater threshold is 3: every closed degree is 4t, order 12t. -/
theorem blow_slater_three {t : Nat} (ht : 0<t) : SlaterExact (vertices t) blowAdj 3 := by
  constructor
  · let z : Fin t := ⟨0,ht⟩
    let P : List (V t) := [(0,z),(1,z),(2,z)]
    refine ⟨P,?_,rfl,?_⟩
    · simp [P]
    · rw [regular_sum _ (4*t) blow_closed_size P,universe_length]
      simp [P]
      omega
  · intro j hj hw
    obtain ⟨P,_,hsize,hs⟩ := hw
    rw [regular_sum _ (4*t) blow_closed_size P,universe_length,hsize] at hs
    have he : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases he with he | he | he <;> rw [he] at hs <;> omega

/-- A finite family of connected regular counterexamples to the source
    touch 226: Slater=3, burning=4, order=12t, degree=4t-1. -/
theorem original_counterexample (t : Nat) (ht : 2≤t) :
    (vertices t).length=12*t ∧ (vertices t).Nodup ∧ (∀ v, v ∈ vertices t) ∧
    (∀ u v : V t, blowAdj u v → blowAdj v u) ∧ (∀ u : V t, ¬blowAdj u u) ∧
    (∀ v : V t, Reach blowAdj 3 (4,⟨0,by omega⟩) v) ∧
    (∀ u : V t, (closed (vertices t) blowAdj u).length=4*t) ∧
    SlaterExact (vertices t) blowAdj 3 ∧ BurnsIn (@blowAdj t) 4 ∧
    (∀ k<4, ¬BurnsIn (@blowAdj t) k) := by
  exact ⟨universe_length t,universe_nodup t,universe_mem,blow_symm,blow_irrefl,
    blow_radius_three (by omega),blow_closed_size,blow_slater_three (by omega),blow_exact_four ht⟩

#print axioms base_symm
#print axioms base_irrefl
#print axioms base_closed_four
#print axioms base_missed
#print axioms base_radius_three
#print axioms blow_project
#print axioms blow_radius_three
#print axioms blow_not_three
#print axioms blow_exact_four
#print axioms universe_nodup
#print axioms universe_length
#print axioms blow_closed_size
#print axioms blow_slater_three
#print axioms original_counterexample
end RegularWitness111
