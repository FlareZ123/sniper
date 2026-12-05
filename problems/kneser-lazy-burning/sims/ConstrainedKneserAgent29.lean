import Std
set_option linter.unusedSectionVars false

/-! Finite-list witnesses for the two-atom Kneser construction.
The ordinary points of a partition are represented by duplicate-free lists.
The row types X, Y, Z carry the fixed atoms A, B, neither, respectively.
A literal edge is a permutation of the ordinary universe by their ordinary parts.
-/
namespace ConstrainedKneser

open List
variable {α : Type} [DecidableEq α]

def Valid (U : List α) (m : Nat) (P : List α) : Prop :=
  P.Nodup ∧ P ⊆ U ∧ P.length = m

def Apart (P Q : List α) : Prop := ∀ x ∈ P, x ∉ Q

def outside (U P : List α) : List α := U.filter fun x => decide (x ∉ P)

@[simp] theorem mem_outside {U P : List α} {x : α} :
    x ∈ outside U P ↔ x ∈ U ∧ x ∉ P := by
  simp [outside]

theorem apart_symm {P Q : List α} (h : Apart P Q) : Apart Q P := by
  intro x hx hy; exact h x hy hx

theorem append_nodup_of_apart {P Q : List α} (hP : P.Nodup) (hQ : Q.Nodup)
    (h : Apart P Q) : (P ++ Q).Nodup := by
  rw [List.nodup_append]
  refine ⟨hP,hQ,?_⟩
  intro x hx y hy he; subst y; exact h x hx hy

theorem outside_nodup {U P : List α} (hU : U.Nodup) : (outside U P).Nodup :=
  List.filter_sublist.nodup hU

theorem outside_bound {U P : List α} (hU : U.Nodup) :
    U.length ≤ (outside U P).length + P.length := by
  have hpart := List.filter_append_perm (fun x : α => decide (x ∉ P)) U
  have hlen := hpart.length_eq
  have hn : (U.filter fun x => !decide (x ∉ P)).Nodup := List.filter_sublist.nodup hU
  have hs : (U.filter fun x => !decide (x ∉ P)) ⊆ P := by
    intro x hx
    simpa using (List.mem_filter.mp hx).2
  have hh := hn.length_le_of_subset hs
  simp only [List.length_append] at hlen
  unfold outside
  omega

theorem choose_avoiding {U P : List α} {m : Nat} (hU : U.Nodup)
    (h : m + P.length ≤ U.length) : ∃ T, Valid U m T ∧ Apart T P := by
  have hb := outside_bound (P := P) hU
  let T := (outside U P).take m
  have ht : T <+ outside U P := List.take_sublist _ _
  refine ⟨T, ⟨ht.nodup (outside_nodup hU), ?_, ?_⟩, ?_⟩
  · intro x hx; exact (mem_outside.mp (ht.subset hx)).1
  · dsimp [T]; rw [List.length_take]; omega
  · intro x hx; exact (mem_outside.mp (ht.subset hx)).2

theorem partition_outside {U P Q : List α} (hU : U.Nodup)
    (hP : P.Nodup) (hQ : Q.Nodup) (hp : P ⊆ U) (hq : Q ⊆ U)
    (hd : Apart P Q) : (P ++ Q ++ outside U (P ++ Q)).Perm U := by
  have hPQ := append_nodup_of_apart hP hQ hd
  have hx : Apart (P ++ Q) (outside U (P ++ Q)) := by
    intro a ha hb; exact (mem_outside.mp hb).2 ha
  apply (List.perm_ext_iff_of_nodup (append_nodup_of_apart hPQ (outside_nodup hU) hx) hU).2
  intro a
  simp only [List.mem_append, mem_outside]
  constructor
  · rintro ((ha | ha) | ha)
    · exact hp ha
    · exact hq ha
    · exact ha.1
  · intro ha
    by_cases h : a ∈ P ∨ a ∈ Q
    · exact Or.inl h
    · exact Or.inr ⟨ha,h⟩

theorem outside_valid {U P Q : List α} {p q z : Nat} (hU : U.Nodup)
    (hP : Valid U p P) (hQ : Valid U q Q) (hd : Apart P Q)
    (hsize : U.length = p + q + z) :
    Valid U z (outside U (P ++ Q)) := by
  refine ⟨outside_nodup hU, ?_, ?_⟩
  · intro a ha; exact (mem_outside.mp ha).1
  · have hh := (partition_outside hU hP.1 hQ.1 hP.2.1 hQ.2.1 hd).length_eq
    simp only [List.length_append] at hh
    have hp := hP.2.2; have hq := hQ.2.2
    omega

-- A swap lemma with a list representation, including reordering invariance.
theorem all_of_swaps (U : List α) (F : List α → Prop)
    (hp : ∀ P Q, P.Perm Q → F P → F Q)
    (hs : ∀ x y T, (x :: T).Nodup → (y :: T).Nodup →
      x :: T ⊆ U → y :: T ⊆ U → F (x :: T) → F (y :: T))
    {p : Nat} {P Q : List α} (hP : Valid U p P) (hQ : Valid U p Q)
    (hb : F P) : F Q := by
  -- Induct on the target size while allowing a fixed prefix in the predicate.
  induction Q generalizing U P p F with
  | nil =>
    have he : P = [] := List.length_eq_zero_iff.mp (by simpa using hP.2.2.trans hQ.2.2.symm)
    simpa [he] using hb
  | cons y Q ih =>
    have hyU : y ∈ U := hQ.2.1 (List.mem_cons_self ..)
    have hnQ : Q.Nodup := (List.nodup_cons.mp hQ.1).2
    have hyQ : y ∉ Q := (List.nodup_cons.mp hQ.1).1
    have hlen : P.length = Q.length + 1 := by
      have := hP.2.2; have := hQ.2.2; simp only [List.length_cons] at *; omega
    obtain ⟨T,hT,hTy,hTs,hburn,hlength⟩ : ∃ T : List α, T.Nodup ∧ y ∉ T ∧
          T ⊆ U ∧ F (y :: T) ∧ T.length = Q.length := by
      by_cases hyP : y ∈ P
      · refine ⟨P.erase y, hP.1.erase _, hP.1.not_mem_erase, ?_, ?_, ?_⟩
        · intro a ha; exact hP.2.1 (List.erase_subset ha)
        · exact hp _ _ (List.perm_cons_erase hyP) hb
        · rw [List.length_erase_of_mem hyP]; omega
      · cases P with
        | nil => simp at hlen
        | cons x T =>
          have hTn := (List.nodup_cons.mp hP.1).2
          have hyT : y ∉ T := fun h => hyP (List.mem_cons_of_mem _ h)
          have hTs : T ⊆ U := List.subset_of_cons_subset hP.2.1
          have hyTs : y :: T ⊆ U := by
            intro a ha; rcases List.mem_cons.mp ha with h | h
            · simpa [h] using hyU
            · exact hTs h
          refine ⟨T, hTn, hyT, hTs, hs x y T hP.1 (List.nodup_cons.mpr ⟨hyT,hTn⟩) hP.2.1 hyTs hb, ?_⟩
          simp only [List.length_cons] at hlen; omega
    -- Use a restricted universe to preserve the fixed target head.
    let V := outside U [y]
    have hV : V ⊆ U := fun _ h => (mem_outside.mp h).1
    have hyV : y ∉ V := by
      intro h; exact (mem_outside.mp h).2 (by simp)
    have htV : T ⊆ V := by
      intro a ha; apply mem_outside.mpr; refine ⟨hTs ha, ?_⟩
      simpa using fun e : a = y => hTy (e ▸ ha)
    have hqV : Q ⊆ V := by
      intro a ha; apply mem_outside.mpr
      refine ⟨hQ.2.1 (List.mem_cons_of_mem _ ha), ?_⟩
      simpa using fun e : a = y => hyQ (e ▸ ha)
    let G : List α → Prop := fun R => F (y :: R)
    have hgperm : ∀ R S, R.Perm S → G R → G S := by
      intro R S h hR; exact hp _ _ (h.cons y) hR
    have hgswap : ∀ a b R, (a :: R).Nodup → (b :: R).Nodup →
        a :: R ⊆ V → b :: R ⊆ V → G (a :: R) → G (b :: R) := by
      intro a b R ha hb hsa hsb hR
      have hyA : y ∉ a :: R := fun h => hyV (hsa h)
      have hyB : y ∉ b :: R := fun h => hyV (hsb h)
      have hNA : (y :: a :: R).Nodup := List.nodup_cons.mpr ⟨hyA,ha⟩
      have hNB : (y :: b :: R).Nodup := List.nodup_cons.mpr ⟨hyB,hb⟩
      have hUA : y :: a :: R ⊆ U := by
        intro x hx; rcases List.mem_cons.mp hx with hx | hx
        · simpa [hx] using hyU
        · exact hV (hsa hx)
      have hUB : y :: b :: R ⊆ U := by
        intro x hx; rcases List.mem_cons.mp hx with hx | hx
        · simpa [hx] using hyU
        · exact hV (hsb hx)
      have h1 := hp _ _ (List.Perm.swap a y R) hR
      have h2 := hs a b (y :: R) ((List.Perm.swap a y R).nodup hNA)
        ((List.Perm.swap b y R).nodup hNB)
        (fun _ hx => hUA ((List.Perm.swap a y R).mem_iff.mpr hx))
        (fun _ hx => hUB ((List.Perm.swap b y R).mem_iff.mpr hx)) h1
      exact hp _ _ (List.Perm.swap y b R) h2
    exact ih V G hgperm hgswap (p := Q.length) (P := T)
      ⟨hT, htV, hlength⟩ ⟨hnQ,hqV,rfl⟩ hburn

-- Local triple closure: X and Z use p and k ordinary points;
-- Y uses a fixed frozen list D and t free points.
def ClosedAt (U D : List α) (p t k : Nat) (X Y Z : List α → Prop) : Prop :=
  ∀ P T R, Valid U p P → Valid U t T → Valid U k R →
    (P ++ T ++ R).Perm U →
    (X P → Y (D ++ T) → Z R) ∧
    (X P → Z R → Y (D ++ T)) ∧
    (Y (D ++ T) → Z R → X P)

-- A permutation witness in any of the three cyclic orders.
theorem perm_rotate {U P T R : List α} (h : (P ++ T ++ R).Perm U) :
    (T ++ R ++ P).Perm U := by
  have hh : (T ++ R ++ P).Perm (P ++ T ++ R) := by
    simpa only [List.append_assoc] using (List.perm_append_comm (l₁ := T ++ R) (l₂ := P))
  exact hh.trans h

theorem perm_swap_last {U P T R : List α} (h : (P ++ T ++ R).Perm U) :
    (P ++ R ++ T).Perm U := by
  have hh : (P ++ R ++ T).Perm (P ++ T ++ R) := by
    simpa only [List.append_assoc] using
      (List.perm_append_comm (l₁ := R) (l₂ := T)).append_left P
  exact hh.trans h

theorem valid_cons {U P : List α} {x : α} {p : Nat} (h : Valid U p P)
    (hx : x ∉ P) (hu : x ∈ U) : Valid U (p+1) (x :: P) := by
  refine ⟨List.nodup_cons.mpr ⟨hx,h.1⟩, ?_, ?_⟩
  · intro y hy; rcases List.mem_cons.mp hy with he | hm
    · simpa [he] using hu
    · exact h.2.1 hm
  · simp [h.2.2]

theorem valid_mono {U V P : List α} {p : Nat} (h : Valid U p P) (hu : U ⊆ V) :
    Valid V p P := ⟨h.1, fun _ hx => hu (h.2.1 hx), h.2.2⟩

theorem valid_perm {U P Q : List α} {p : Nat} (h : Valid U p P) (hp : P.Perm Q) :
    Valid U p Q := ⟨hp.nodup h.1, fun _ hx => h.2.1 (hp.mem_iff.mpr hx), hp.length_eq.symm.trans h.2.2⟩

-- If all one-point colors burn, one X seed burns every X and Z.
theorem base_two_atom {U D : List α} {p k : Nat} {X Y Z : List α → Prop}
    (hU : U.Nodup) (hsize : U.length = p + k + 1)
    (cl : ClosedAt U D p 1 k X Y Z)
    (xp : ∀ P Q, P.Perm Q → X P → X Q)
    (hy : ∀ T, Valid U 1 T → Y (D ++ T))
    (hseed : ∃ P, Valid U p P ∧ X P) :
    (∀ P, Valid U p P → X P) ∧ (∀ R, Valid U k R → Z R) := by
  obtain ⟨P0,hP0,hX0⟩ := hseed
  -- A disjoint X and Z determine a literal one-point color.
  have edge : ∀ P R, Valid U p P → Valid U k R → Apart P R →
      (X P → Z R) ∧ (Z R → X P) := by
    intro P R hP hR hd
    let T := outside U (P ++ R)
    have ht : Valid U 1 T := outside_valid hU hP hR hd hsize
    have he := perm_swap_last (partition_outside hU hP.1 hR.1 hP.2.1 hR.2.1 hd)
    have hr := cl P T R hP ht hR he
    exact ⟨fun h => hr.1 h (hy T ht), fun h => hr.2.2 (hy T ht) h⟩
  have hallX : ∀ P, Valid U p P → X P := by
    intro P hP
    let F : List α → Prop := fun Q => Q.length = p → X Q
    have fperm : ∀ Q R, Q.Perm R → F Q → F R := by
      intro Q R h hQ hlen; exact xp Q R h (hQ (h.length_eq.trans hlen))
    have fswap : ∀ x y T, (x :: T).Nodup → (y :: T).Nodup →
      x :: T ⊆ U → y :: T ⊆ U → F (x :: T) → F (y :: T) := by
      intro x y T hxn hyn hxs hys hX hlen
      have hxlen : (x :: T).length = p := by simpa using hlen
      have hs : k + (x :: y :: T).length ≤ U.length := by
        simp only [List.length_cons] at *; omega
      obtain ⟨R,hR,hd⟩ := choose_avoiding hU hs
      have hdx : Apart (x :: T) R := by
        intro a ha hr; apply hd a hr; simp at ha ⊢; rcases ha with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inr h)
      have hdy : Apart (y :: T) R := by
        intro a ha hr; apply hd a hr; exact List.mem_cons_of_mem _ ha
      exact (edge (y :: T) R ⟨hyn,hys,hlen⟩ hR hdy).2
        ((edge (x :: T) R ⟨hxn,hxs,hxlen⟩ hR hdx).1 (hX hxlen))
    exact all_of_swaps U F fperm fswap hP0 hP (fun _ => hX0) hP.2.2
  refine ⟨hallX, ?_⟩
  intro R hR
  have hs : p + R.length ≤ U.length := by have := hR.2.2; omega
  obtain ⟨P,hP,hd⟩ := choose_avoiding hU hs
  exact (edge P R hP hR hd).1 (hallX P hP)

-- Finite witness formulation of the inductive extension.  All three predicates
-- refer to actual row lists, with order immaterial.  The old frozen list is d::D;
-- the new universe is d::U.  The new seed Y(D++S) avoids the newly freed d.
theorem extend_two_atom {U D : List α} {d : α} {p t k : Nat}
    {X Y Z : List α → Prop}
    (hU : U.Nodup) (hd : d ∉ U) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (hsize : U.length = p + k + t) (ht : t < k)
    (cl : ClosedAt (d :: U) D p (t+1) k X Y Z)
    (xp : ∀ P Q, P.Perm Q → X P → X Q)
    (yp : ∀ P Q, P.Perm Q → Y P → Y Q)
    (zp : ∀ P Q, P.Perm Q → Z P → Z Q)
    (oldX : ∀ P, Valid U p P → X P)
    (oldZ : ∀ R, Valid U k R → Z R)
    (oldY : ∀ T, Valid U t T → Y ((d :: D) ++ T))
    {S : List α} (hS : Valid U (t+1) S) (seed : Y (D ++ S)) :
    (∀ P, Valid (d :: U) p P → X P) ∧
    (∀ R, Valid (d :: U) k R → Z R) ∧
    (∀ T, Valid (d :: U) (t+1) T → Y (D ++ T)) := by
  have hv : (d :: U).Nodup := List.nodup_cons.mpr ⟨hd,hU⟩
  have sub : U ⊆ d :: U := List.subset_cons_self ..
  have lift {l : List α} {m : Nat} (h : Valid U m l) : Valid (d :: U) m l := valid_mono h sub
  have with_d {l : List α} {m : Nat} (h : Valid U m l) : Valid (d :: U) (m+1) (d :: l) :=
    valid_cons (lift h) (fun hm => hd (h.2.1 hm)) (List.mem_cons_self ..)
  have split {l : List α} {m : Nat} (h : Valid (d :: U) m l) (ha : d ∉ l) : Valid U m l := by
    refine ⟨h.1, ?_, h.2.2⟩
    intro x hx; rcases List.mem_cons.mp (h.2.1 hx) with he | hm
    · exact False.elim (ha (he ▸ hx))
    · exact hm
  have erase_d {l : List α} {m : Nat} (h : Valid (d :: U) m l) (ha : d ∈ l) :
      Valid U (m-1) (l.erase d) := by
    refine ⟨h.1.erase _, ?_, ?_⟩
    · intro x hx
      have hh := h.1.mem_erase_iff.mp hx
      rcases List.mem_cons.mp (h.2.1 hh.2) with he | hm
      · exact False.elim (hh.1 he)
      · exact hm
    · simp [List.length_erase_of_mem ha, h.2.2]
  -- New X rows avoiding the seed's free subset are forced by an old Z row.
  have newX : ∀ P, Valid U (p-1) P → Apart P S → X (d :: P) := by
    intro P hP hPS
    let R := outside U (P ++ S)
    have hs : U.length = (p-1) + (t+1) + k := by omega
    have hR : Valid U k R := outside_valid hU hP hS hPS hs
    have hpart : (P ++ S ++ R).Perm U := partition_outside hU hP.1 hS.1 hP.2.1 hS.2.1 hPS
    have he : ((d :: P) ++ S ++ R).Perm (d :: U) := hpart.cons d
    have hPd : Valid (d :: U) p (d :: P) := by
      have h := with_d hP; simpa [Nat.sub_add_cancel hp] using h
    exact (cl (d :: P) S R hPd (lift hS) (lift hR) he).2.2 seed (oldZ R hR)
  -- Every Y avoiding d follows by choosing a new X whose ordinary part avoids
  -- both the seed S and the target T.  This is the decisive capacity inequality.
  have newY : ∀ T, Valid U (t+1) T → Y (D ++ T) := by
    intro T hT
    have cap : p-1 + (S ++ T).length ≤ U.length := by
      have hs := hS.2.2; have htl := hT.2.2
      simp only [List.length_append]; omega
    obtain ⟨P,hP,havoid⟩ := choose_avoiding hU cap
    have hPS : Apart P S := fun x hx hs => havoid x hx (List.mem_append_left _ hs)
    have hPT : Apart P T := fun x hx ht => havoid x hx (List.mem_append_right _ ht)
    let R := outside U (P ++ T)
    have hs : U.length = (p-1) + (t+1) + k := by omega
    have hR : Valid U k R := outside_valid hU hP hT hPT hs
    have he : ((d :: P) ++ T ++ R).Perm (d :: U) :=
      (partition_outside hU hP.1 hT.1 hP.2.1 hT.2.1 hPT).cons d
    have hPd : Valid (d :: U) p (d :: P) := by
      have h := with_d hP; simpa [Nat.sub_add_cancel hp] using h
    exact (cl (d :: P) T R hPd (lift hT) (lift hR) he).2.1
      (newX P hP hPS) (oldZ R hR)
  -- All new X rows, now that all free Y rows are available.
  have fullNewX : ∀ P, Valid U (p-1) P → X (d :: P) := by
    intro P hP
    have cap : (t+1) + P.length ≤ U.length := by have := hP.2.2; omega
    obtain ⟨T,hT,hTP⟩ := choose_avoiding hU cap
    have hPT := apart_symm hTP
    let R := outside U (P ++ T)
    have hs : U.length = (p-1) + (t+1) + k := by omega
    have hR : Valid U k R := outside_valid hU hP hT hPT hs
    have he : ((d :: P) ++ T ++ R).Perm (d :: U) :=
      (partition_outside hU hP.1 hT.1 hP.2.1 hT.2.1 hPT).cons d
    have hPd : Valid (d :: U) p (d :: P) := by
      have h := with_d hP; simpa [Nat.sub_add_cancel hp] using h
    exact (cl (d :: P) T R hPd (lift hT) (lift hR) he).2.2 (newY T hT) (oldZ R hR)
  -- All new Z rows, by an old X and a free Y.
  have fullNewZ : ∀ R, Valid U (k-1) R → Z (d :: R) := by
    intro R hR
    have cap : p + R.length ≤ U.length := by have := hR.2.2; omega
    obtain ⟨P,hP,hPR⟩ := choose_avoiding hU cap
    let T := outside U (P ++ R)
    have hs : U.length = p + (k-1) + (t+1) := by omega
    have hT : Valid U (t+1) T := outside_valid hU hP hR hPR hs
    have hu : (P ++ T ++ R).Perm U :=
      perm_swap_last (partition_outside hU hP.1 hR.1 hP.2.1 hR.2.1 hPR)
    have he : (P ++ T ++ d :: R).Perm (d :: U) := by
      have hmid : (P ++ T ++ d :: R).Perm (d :: (P ++ T ++ R)) := by
        exact List.perm_middle
      exact hmid.trans (hu.cons d)
    have hRd : Valid (d :: U) k (d :: R) := by
      have h := with_d hR; simpa [Nat.sub_add_cancel hk] using h
    exact (cl P T (d :: R) (lift hP) (lift hT) hRd he).1 (oldX P hP) (newY T hT)
  refine ⟨?_, ?_, ?_⟩
  · intro P hP
    by_cases ha : d ∈ P
    · exact xp _ _ (List.perm_cons_erase ha).symm (fullNewX _ (erase_d hP ha))
    · exact oldX P (split hP ha)
  · intro R hR
    by_cases ha : d ∈ R
    · exact zp _ _ (List.perm_cons_erase ha).symm (fullNewZ _ (erase_d hR ha))
    · exact oldZ R (split hR ha)
  · intro T hT
    by_cases ha : d ∈ T
    · have hE : Valid U t (T.erase d) := by simpa using erase_d hT ha
      have hperm : ((d :: D) ++ T.erase d).Perm (D ++ T) := by
        have hmid : (D ++ d :: T.erase d).Perm (d :: (D ++ T.erase d)) := List.perm_middle
        exact hmid.symm.trans ((List.perm_cons_erase ha).symm.append_left D)
      exact yp _ _ hperm (oldY _ hE)
    · exact newY T (split hT ha)

#print axioms base_two_atom
#print axioms extend_two_atom

-- The local closure is derived from the actual full-universe partition rule.
theorem local_of_global {Ω U D : List α} {p a t k : Nat}
    {X Y Z : List α → Prop} (hΩ : Ω.Nodup) (hDU : (D ++ U).Perm Ω)
    (ha : D.length + t = a) (cl : ClosedAt Ω [] p a k X Y Z) :
    ClosedAt U D p t k X Y Z := by
  intro P T R hP hT hR he
  have hpart : (P ++ (D ++ T) ++ R).Perm Ω := by
    have hh : (P ++ (D ++ T) ++ R).Perm (D ++ (P ++ T ++ R)) := by
      simpa only [List.append_assoc] using List.perm_append_comm_assoc P D (T ++ R)
    exact hh.trans ((he.append_left D).trans hDU)
  have hnod := hpart.symm.nodup hΩ
  have hPT := (List.nodup_append.mp hnod).1
  have hDT := (List.nodup_append.mp hPT).2.1
  have hsub : U ⊆ Ω := fun _ h => hDU.mem_iff.mp (List.mem_append_right _ h)
  have hY : Valid Ω a (D ++ T) := by
    refine ⟨hDT, ?_, ?_⟩
    · intro x hx
      exact hpart.mem_iff.mp (List.mem_append_left _ (List.mem_append_right _ hx))
    · simp [hT.2.2,ha]
  simpa only [List.nil_append] using cl P (D ++ T) R
    (valid_mono hP hsub) hY (valid_mono hR hsub) hpart

-- At most one further Y seed for each frozen point.  The statement quantifies
-- over EVERY permutation-invariant, partition-closed family, so applies to the
-- least closure of the designated seeds, not merely a chosen superfamily.
theorem finish_frozen (Ω D U : List α) (p a t k : Nat)
    (hΩ : Ω.Nodup) (hDU : (D ++ U).Perm Ω)
    (ha : D.length + t = a) (ht : a < k) (hp : 1 ≤ p) (hk : 1 ≤ k)
    (hu : U.length = p + k + t) :
    ∃ seeds : List (List α), seeds.length = D.length ∧
      (∀ S ∈ seeds, Valid Ω a S) ∧
      ∀ X Y Z : List α → Prop,
        ClosedAt Ω [] p a k X Y Z →
        (∀ P Q, P.Perm Q → X P → X Q) →
        (∀ P Q, P.Perm Q → Y P → Y Q) →
        (∀ P Q, P.Perm Q → Z P → Z Q) →
        (∀ P, Valid U p P → X P) → (∀ R, Valid U k R → Z R) →
        (∀ T, Valid U t T → Y (D ++ T)) →
        (∀ S ∈ seeds, Y S) →
        (∀ P, Valid Ω p P → X P) ∧ (∀ R, Valid Ω k R → Z R) ∧
        (∀ T, Valid Ω a T → Y T) := by
  induction D generalizing U t with
  | nil =>
    refine ⟨[],rfl,by simp,?_⟩
    intro X Y Z cl xp yp zp oldX oldZ oldY hseeds
    have hh : U.Perm Ω := by simpa using hDU
    have hsub : Ω ⊆ U := hh.symm.subset
    have hae : a = t := by simpa using ha.symm
    exact ⟨fun P hP => oldX P (valid_mono hP hsub),
      fun R hR => oldZ R (valid_mono hR hsub),
      fun T hT => by simpa using oldY T (valid_mono (hae ▸ hT) hsub)⟩
  | cons d D ih =>
    have hnod : ((d :: D) ++ U).Nodup := hDU.symm.nodup hΩ
    have hDU' : (D ++ d :: U).Perm Ω := by
      have hh : (D ++ d :: U).Perm (d :: (D ++ U)) := List.perm_middle
      exact hh.trans hDU
    have hnod' := hDU'.symm.nodup hΩ
    have hcons : (d :: U).Nodup := (List.nodup_append.mp hnod').2.1
    have hU := (List.nodup_cons.mp hcons).2
    have hd := (List.nodup_cons.mp hcons).1
    have hcap : (t+1) + ([] : List α).length ≤ U.length := by simp; omega
    obtain ⟨S,hS,_⟩ := choose_avoiding hU hcap
    have ha' : D.length + (t+1) = a := by simp only [List.length_cons] at ha; omega
    have hu' : (d :: U).length = p + k + (t+1) := by simp [hu]; omega
    obtain ⟨ss,hlen,hval,hrest⟩ := ih (d :: U) (t+1) hDU' ha' hu'
    have hnew : Valid Ω a (D ++ S) := by
      have hD := (List.nodup_append.mp hnod').1
      have hdis : Apart D S := by
        intro x hx hs
        have hh := (List.nodup_append.mp hnod').2.2 x hx x
          (List.mem_cons_of_mem _ (hS.2.1 hs)); exact hh rfl
      refine ⟨append_nodup_of_apart hD hS.1 hdis, ?_, ?_⟩
      · intro x hx
        apply hDU'.mem_iff.mp
        rcases List.mem_append.mp hx with hh | hh
        · exact List.mem_append_left _ hh
        · exact List.mem_append_right _ (List.mem_cons_of_mem _ (hS.2.1 hh))
      · simp [hS.2.2,ha']
    refine ⟨(D ++ S) :: ss, by simp [hlen], ?_, ?_⟩
    · intro T hT
      rcases List.mem_cons.mp hT with he | hm
      · exact he.symm ▸ hnew
      · exact hval T hm
    · intro X Y Z cl xp yp zp oldX oldZ oldY hseeds
      have hlocal := local_of_global hΩ hDU' ha' cl
      have hstep := extend_two_atom hU hd hp hk hu (by omega : t < k)
        hlocal xp yp zp oldX oldZ oldY hS (hseeds _ (List.mem_cons_self ..))
      exact hrest X Y Z cl xp yp zp hstep.1 hstep.2.1 hstep.2.2
        (fun T hm => hseeds T (List.mem_cons_of_mem _ hm))

-- All-order seed-count statement for the two-atom base, in its exact ordinary
-- partition model.  a+b=k is not needed for this abstract stronger form;
-- specializing p=b and a+b=k gives p+k+a+1=2k+1 seed rows.
theorem two_atom_seed_count (Ω D U : List α) (p a k : Nat)
    (hΩ : Ω.Nodup) (hDU : (D ++ U).Perm Ω)
    (ha : D.length + 1 = a) (hak : a < k) (hp : 1 ≤ p)
    (hu : U.length = p + k + 1) :
    ∃ P0 : List α, ∃ seeds : List (List α),
      Valid Ω p P0 ∧ seeds.length = Ω.length ∧
      (∀ S ∈ seeds, Valid Ω a S) ∧
      ∀ X Y Z : List α → Prop,
        ClosedAt Ω [] p a k X Y Z →
        (∀ P Q, P.Perm Q → X P → X Q) →
        (∀ P Q, P.Perm Q → Y P → Y Q) →
        (∀ P Q, P.Perm Q → Z P → Z Q) →
        X P0 → (∀ S ∈ seeds, Y S) →
        (∀ P, Valid Ω p P → X P) ∧ (∀ R, Valid Ω k R → Z R) ∧
        (∀ T, Valid Ω a T → Y T) := by
  have hnod := hDU.symm.nodup hΩ
  have hU := (List.nodup_append.mp hnod).2.1
  have hD := (List.nodup_append.mp hnod).1
  have hsub : U ⊆ Ω := fun _ hx => hDU.mem_iff.mp (List.mem_append_right _ hx)
  have hk : 1 ≤ k := by omega
  obtain ⟨P0,hP0,_⟩ := choose_avoiding hU (show p + ([] : List α).length ≤ U.length by simp; omega)
  obtain ⟨ss,hlen,hval,hfinish⟩ := finish_frozen Ω D U p a 1 k hΩ hDU ha hak hp hk hu
  let init := U.map fun x => D ++ [x]
  have hinit : ∀ S ∈ init, Valid Ω a S := by
    intro S hS
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hS
    have hdis : Apart D [x] := by
      intro y hy hz
      have he : y = x := by simpa using hz
      exact (List.nodup_append.mp hnod).2.2 y hy x hx he
    refine ⟨append_nodup_of_apart hD (by simp) hdis, ?_, ?_⟩
    · intro y hy; apply hDU.mem_iff.mp
      rcases List.mem_append.mp hy with hh | hh
      · exact List.mem_append_left _ hh
      · have he : y = x := by simpa using hh
        exact List.mem_append_right _ (he ▸ hx)
    · simp [ha]
  have hcount : (init ++ ss).length = Ω.length := by
    have hh := hDU.length_eq
    simp [init,hlen] at *; omega
  refine ⟨P0,init ++ ss,valid_mono hP0 hsub,hcount, ?_, ?_⟩
  · intro S hS
    rcases List.mem_append.mp hS with hm | hm
    · exact hinit S hm
    · exact hval S hm
  · intro X Y Z cl xp yp zp hx0 hyseed
    have hy : ∀ T, Valid U 1 T → Y (D ++ T) := by
      intro T hT
      have he := hT.2.2
      cases T with
      | nil => simp at he
      | cons x T =>
        have ht : T = [] := List.length_eq_zero_iff.mp (by simpa using he)
        subst T
        apply hyseed
        apply List.mem_append_left
        exact List.mem_map.mpr ⟨x,hT.2.1 (List.mem_cons_self ..),rfl⟩
    have hb := base_two_atom hU hu (local_of_global hΩ hDU ha cl) xp hy ⟨P0,hP0,hx0⟩
    exact hfinish X Y Z cl xp yp zp hb.1 hb.2 hy
      (fun S hm => hyseed S (List.mem_append_right _ hm))

-- Pure split-fiber connectivity for arbitrary finite ordinary ground U.
-- An actual split edge realizes such a two-way implication by filling the
-- remaining old-neutral rows, as proved in the accompanying manuscript.
theorem pure_split_connectivity {U : List α} {p q : Nat} {X Y : List α → Prop}
    (hU : U.Nodup) (hcap : p+q+1 ≤ U.length)
    (xp : ∀ P Q, P.Perm Q → X P → X Q)
    (cross : ∀ P Q, Valid U p P → Valid U q Q → Apart P Q →
      (X P → Y Q) ∧ (Y Q → X P))
    (seed : ∃ P, Valid U p P ∧ X P) :
    (∀ P, Valid U p P → X P) ∧ (∀ Q, Valid U q Q → Y Q) := by
  obtain ⟨P0,hP0,hX0⟩ := seed
  have hallX : ∀ P, Valid U p P → X P := by
    intro P hP
    let F : List α → Prop := fun Q => Q.length = p → X Q
    have fperm : ∀ Q R, Q.Perm R → F Q → F R := by
      intro Q R h hQ hlen; exact xp Q R h (hQ (h.length_eq.trans hlen))
    have fswap : ∀ x y T, (x :: T).Nodup → (y :: T).Nodup →
      x :: T ⊆ U → y :: T ⊆ U → F (x :: T) → F (y :: T) := by
      intro x y T hxn hyn hxs hys hX hlen
      have hxlen : (x :: T).length = p := by simpa using hlen
      have hs : q + (x :: y :: T).length ≤ U.length := by
        simp only [List.length_cons] at *; omega
      obtain ⟨R,hR,hd⟩ := choose_avoiding hU hs
      have hdx : Apart (x :: T) R := by
        intro a ha hr; apply hd a hr; simp at ha ⊢; rcases ha with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inr h)
      have hdy : Apart (y :: T) R := by
        intro a ha hr; apply hd a hr; exact List.mem_cons_of_mem _ ha
      exact (cross (y :: T) R ⟨hyn,hys,hlen⟩ hR hdy).2
        ((cross (x :: T) R ⟨hxn,hxs,hxlen⟩ hR hdx).1 (hX hxlen))
    exact all_of_swaps U F fperm fswap hP0 hP (fun _ => hX0) hP.2.2
  refine ⟨hallX, ?_⟩
  intro Q hQ
  have hs : p + Q.length ≤ U.length := by have := hQ.2.2; omega
  obtain ⟨P,hP,hd⟩ := choose_avoiding hU hs
  exact (cross P Q hP hQ hd).1 (hallX P hP)

#print axioms two_atom_seed_count
#print axioms pure_split_connectivity

-- Common-neighbor witness for arbitrary other atoms, not just pure rows.
-- C is the union of the other marked atoms, U the ordinary points.  The two
-- X rows have A in common; Mi and Oi are their other marked/ordinary parts.
-- Taking *every* atom absent from both Mi in the Y row gives a common neighbor.
theorem split_common_neighbor {C U M1 M2 O1 O2 : List α} {a b k : Nat}
    (hC : C.Nodup) (hU : U.Nodup)
    (hc : C.length + a + b = k) (hu : 2*k ≤ U.length)
    (h1 : M1.length + O1.length + a = k)
    (h2 : M2.length + O2.length + a = k) :
    ∃ R V : List α, R = outside C (M1 ++ M2) ∧
      R.Nodup ∧ R ⊆ C ∧ Apart R M1 ∧ Apart R M2 ∧
      Valid U (k-b-R.length) V ∧ Apart V O1 ∧ Apart V O2 ∧
      b + R.length + V.length = k := by
  let R := outside C (M1 ++ M2)
  have hRle : R.length ≤ C.length := List.length_filter_le _ _
  have hb := outside_bound (P := M1 ++ M2) hC
  change C.length ≤ R.length + (M1 ++ M2).length at hb
  simp only [List.length_append] at hb
  have hcap : (k-b-R.length) + (O1 ++ O2).length ≤ U.length := by
    simp only [List.length_append]; omega
  obtain ⟨V,hV,hapart⟩ := choose_avoiding hU hcap
  refine ⟨R,V,rfl,outside_nodup hC,?_,?_,?_,hV,?_,?_,?_⟩
  · intro x hx; exact (mem_outside.mp hx).1
  · intro x hx hy; exact (mem_outside.mp hx).2 (List.mem_append_left _ hy)
  · intro x hx hy; exact (mem_outside.mp hx).2 (List.mem_append_right _ hy)
  · intro x hx hy; exact hapart x hx (List.mem_append_left _ hy)
  · intro x hx hy; exact hapart x hx (List.mem_append_right _ hy)
  · have := hV.2.2; omega

-- Exact synchronous propagation on the cross graph.  A same-side common
-- neighbor for every pair and a neighbor for every opposite vertex imply
-- completion in 3 steps.  A nonneighbor of the seed rules out 2 steps.
section CrossRounds
variable {X Y : Type}
variable (E : X → Y → Prop) (s : X)

-- Separate explicit definitions of the first three layers avoid any dependence
-- on an implementation of recursive graph search.
def firstY (y : Y) : Prop := E s y
def secondX (x : X) : Prop := x = s ∨ ∃ y, E s y ∧ E x y
def thirdY (y : Y) : Prop := firstY E s y ∨ ∃ x, secondX E s x ∧ E x y

theorem exact_three_layers
    (common : ∀ x : X, ∃ y : Y, E s y ∧ E x y)
    (neighbor : ∀ y : Y, ∃ x : X, E x y)
    (missing : ∃ y : Y, ¬ E s y) :
    (∀ x, secondX E s x) ∧ (∀ y, thirdY E s y) ∧
    (∃ y, ¬ firstY E s y) := by
  have hall : ∀ x, secondX E s x := fun x => Or.inr (common x)
  refine ⟨hall, ?_, missing⟩
  intro y
  obtain ⟨x,hx⟩ := neighbor y
  exact Or.inr ⟨x,hall x,hx⟩
-- Literal synchronous update: new burns depend only on the previous state.
def crossState : Nat → (X → Prop) × (Y → Prop)
  | 0 => (fun x => x = s, fun _ => False)
  | n+1 =>
    let old := crossState n
    (fun x => old.1 x ∨ ∃ y, old.2 y ∧ E x y,
     fun y => old.2 y ∨ ∃ x, old.1 x ∧ E x y)

theorem exact_three_rounds
    (common : ∀ x : X, ∃ y : Y, E s y ∧ E x y)
    (neighbor : ∀ y : Y, ∃ x : X, E x y)
    (missing : ∃ y : Y, ¬ E s y) :
    (∀ x, (crossState E s 3).1 x) ∧ (∀ y, (crossState E s 3).2 y) ∧
    (∃ y, ¬ (crossState E s 2).2 y) := by
  have h1x (x : X) : (crossState E s 1).1 x ↔ x = s := by simp [crossState]
  have h1y (y : Y) : (crossState E s 1).2 y ↔ E s y := by simp [crossState]
  have h2x (x : X) : (crossState E s 2).1 x := by
    change (crossState E s 1).1 x ∨ ∃ y, (crossState E s 1).2 y ∧ E x y
    obtain ⟨y,hy,hxy⟩ := common x
    exact Or.inr ⟨y,(h1y y).2 hy,hxy⟩
  refine ⟨?_,?_,?_⟩
  · intro x; exact Or.inl (h2x x)
  · intro y
    obtain ⟨x,hx⟩ := neighbor y
    exact Or.inr ⟨x,h2x x,hx⟩
  · obtain ⟨y,hy⟩ := missing
    refine ⟨y,?_⟩
    intro hb
    change (crossState E s 1).2 y ∨ ∃ x, (crossState E s 1).1 x ∧ E x y at hb
    rcases hb with hh | ⟨x,hx,hxy⟩
    · exact hy ((h1y y).1 hh)
    · exact hy (((h1x x).1 hx) ▸ hxy)

end CrossRounds

#print axioms split_common_neighbor
#print axioms exact_three_layers
#print axioms exact_three_rounds

end ConstrainedKneser
