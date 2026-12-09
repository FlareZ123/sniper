import Std

namespace QRadoSharp34

-- Finite-dimensional subspace interface. The list enumerates the nonzero vectors.
structure Geometry (V S : Type) where
  q : Nat
  n : Nat
  q_ge : 2 ≤ q
  dim : S → Nat
  le : S → S → Prop
  bot : S
  top : S
  join : S → S → S
  meet : S → S → S
  line : V → S
  mem : S → V → Bool
  nonzero : List V
  card_nonzero : nonzero.length = q^n - 1
  card_space : ∀ X, nonzero.countP (mem X) = q^(dim X) - 1
  refl : ∀ X, le X X
  trans : ∀ {X Y Z}, le X Y → le Y Z → le X Z
  bot_le : ∀ X, le bot X
  le_top : ∀ X, le X top
  dim_bot : dim bot = 0
  dim_top : dim top = n
  dim_mono : ∀ {X Y}, le X Y → dim X ≤ dim Y
  dim_eq : ∀ {X Y}, le X Y → dim X = dim Y → X = Y
  join_left : ∀ X Y, le X (join X Y)
  join_right : ∀ X Y, le Y (join X Y)
  join_le : ∀ {X Y Z}, le X Z → le Y Z → le (join X Y) Z
  meet_left : ∀ X Y, le (meet X Y) X
  meet_right : ∀ X Y, le (meet X Y) Y
  le_meet : ∀ {X Y Z}, le Z X → le Z Y → le Z (meet X Y)
  modular : ∀ X Y, dim (join X Y) + dim (meet X Y) = dim X + dim Y
  line_mem : ∀ X v, le (line v) X ↔ mem X v = true
  line_dim : ∀ v, dim (line v) ≤ 1
  mem_mono : ∀ {X Y v}, le X Y → mem X v = true → mem Y v = true
  complement : ∀ {X Y}, le X Y → ∃ D, join X D = Y ∧ meet X D = bot

structure Rank {V S : Type} (G : Geometry V S) where
  r : S → Nat
  bound : ∀ X, r X ≤ G.dim X
  mono : ∀ {X Y}, G.le X Y → r X ≤ r Y
  submod : ∀ X Y, r (G.join X Y) + r (G.meet X Y) ≤ r X + r Y

theorem count_mono {α : Type} (p q : α → Bool) (L : List α)
    (h : ∀ a, a ∈ L → p a = true → q a = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have ht := ih (fun x hx => h x (by simp [hx]))
    have ha := h a (by simp)
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_or_le {α : Type} (p q : α → Bool) (L : List α) :
    L.countP (fun v => p v || q v) ≤ L.countP p + L.countP q := by
  induction L with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_union_le {α β : Type} (p : β → α → Bool) (L : List α)
    (Hs : List β) (m : Nat) (h : ∀ H ∈ Hs, L.countP (p H) ≤ m) :
    L.countP (fun v => Hs.any (fun H => p H v)) ≤ Hs.length * m := by
  induction Hs with
  | nil => simp
  | cons H Hs ih =>
    have hb := h H (by simp)
    have hi := ih (fun x hx => h x (by simp [hx]))
    have ho := count_or_le (p H) (fun v => Hs.any (fun K => p K v)) L
    simpa only [List.any_cons, List.length_cons, Nat.succ_mul] using
      (show L.countP (fun v => p H v || Hs.any (fun K => p K v)) ≤ Hs.length * m + m by omega)

theorem union_numeric (q n s t : Nat) (hq : 2 ≤ q) (hs : 1 ≤ s) (hsn : s ≤ n)
    (ht : t ≤ q^s) : t * (q^(n-s) - 1) < q^n - 1 := by
  have hp : 2 ≤ q^s := by
    have h := Nat.pow_le_pow_right (by omega : 0 < q) hs
    exact Nat.le_trans hq (by simpa using h)
  have ha : 0 < q^(n-s) := Nat.pow_pos (by omega)
  have he : q^n = q^s * q^(n-s) := by
    rw [← Nat.pow_add]; congr 1; omega
  have hm := Nat.mul_le_mul_right (q^(n-s)-1) ht
  have hbase : q^s * (q^(n-s)-1) = q^n - q^s := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one, ← he]
  rw [hbase] at hm
  have hprod : q^s ≤ q^n := Nat.pow_le_pow_right (by omega) hsn
  omega

theorem outside_union {V S : Type} (G : Geometry V S) (Hs : List S) (s : Nat)
    (hs : 1 ≤ s) (hsn : s ≤ G.n) (ht : Hs.length ≤ G.q^s)
    (hd : ∀ H ∈ Hs, G.dim H ≤ G.n-s) : ∃ v, ∀ H ∈ Hs, G.mem H v = false := by
  have hcard : ∀ H ∈ Hs, G.nonzero.countP (G.mem H) ≤ G.q^(G.n-s)-1 := by
    intro H hH
    rw [G.card_space]
    exact Nat.sub_le_sub_right (Nat.pow_le_pow_right (by have := G.q_ge; omega) (hd H hH)) 1
  have hu := count_union_le G.mem G.nonzero Hs (G.q^(G.n-s)-1) hcard
  have hb := union_numeric G.q G.n s Hs.length G.q_ge hs hsn ht
  have hlt : G.nonzero.countP (fun v => Hs.any (fun H => G.mem H v)) < G.nonzero.length := by
    rw [G.card_nonzero]; omega
  apply Classical.byContradiction
  intro hn
  have he : ∀ v ∈ G.nonzero, Hs.any (fun H => G.mem H v) = true := by
    intro v hv
    apply Classical.byContradiction
    intro hh
    apply hn
    refine ⟨v, ?_⟩
    intro H hH
    cases e : G.mem H v
    · rfl
    · exact False.elim (hh (List.any_eq_true.mpr ⟨H,hH,e⟩))
  have hm := count_mono (fun _ : V => true) (fun v => Hs.any (fun H => G.mem H v)) G.nonzero (fun v hv _ => he v hv)
  simp at hm
  omega

variable {V S : Type} (G : Geometry V S)

theorem dim_bound (X : S) : G.dim X ≤ G.n := by
  rw [← G.dim_top]; exact G.dim_mono (G.le_top X)

theorem rank_lipschitz (M : Rank G) {X Y : S} (hXY : G.le X Y) :
    M.r Y + G.dim X ≤ M.r X + G.dim Y := by
  obtain ⟨D,hj,hm⟩ := G.complement hXY
  have hs := M.submod X D
  have hd := G.modular X D
  have hb := M.bound D
  rw [hj,hm] at hs hd
  rw [G.dim_bot] at hd
  omega

theorem exists_max_dim (P : S → Prop) (h : ∃ X, P X) :
    ∃ F, P F ∧ ∀ X, P X → G.dim X ≤ G.dim F := by
  have hbounded : ∀ X, G.dim X ≤ G.n := dim_bound G
  have bounded_max : ∀ b : Nat, (∃ X, P X) → (∀ X, P X → G.dim X ≤ b) →
      ∃ F, P F ∧ ∀ X, P X → G.dim X ≤ G.dim F := by
    intro b
    induction b with
    | zero =>
      intro hn hb
      obtain ⟨F,hF⟩ := hn
      exact ⟨F,hF,fun X hX => by have := hb X hX; omega⟩
    | succ b ih =>
      intro hn hb
      by_cases he : ∃ F, P F ∧ G.dim F = b+1
      · obtain ⟨F,hF,he⟩ := he
        exact ⟨F,hF,fun X hX => by have := hb X hX; omega⟩
      · apply ih hn
        intro X hX
        have hh := hb X hX
        apply Classical.byContradiction
        intro h'
        exact he ⟨X,hX,by omega⟩
  exact bounded_max G.n h (fun X _ => hbounded X)

theorem closure_exists (M : Rank G) (C : S) : ∃ F, G.le C F ∧ M.r F = M.r C ∧
    ∀ D, G.le C D → M.r D = M.r C → G.le D F := by
  obtain ⟨F,⟨hCF,hrF⟩,hmax⟩ := exists_max_dim G (fun X => G.le C X ∧ M.r X = M.r C) ⟨C,G.refl C,rfl⟩
  refine ⟨F,hCF,hrF,?_⟩
  intro D hCD hrD
  have hs := M.submod F D
  have hmeet := M.mono (G.le_meet hCF hCD)
  have hjoin := M.mono (G.join_left F D)
  have hjr : M.r (G.join F D) = M.r C := by omega
  have hjc := G.trans hCF (G.join_left F D)
  have hdim := hmax (G.join F D) ⟨hjc,hjr⟩
  have hdim' := G.dim_mono (G.join_left F D)
  have he := G.dim_eq (G.join_left F D) (by omega)
  rw [he]
  exact G.join_right F D

noncomputable def closure (M : Rank G) (C : S) : S := Classical.choose (closure_exists G M C)

theorem closure_spec (M : Rank G) (C : S) : G.le C (closure G M C) ∧
    M.r (closure G M C) = M.r C ∧
    ∀ D, G.le C D → M.r D = M.r C → G.le D (closure G M C) :=
  Classical.choose_spec (closure_exists G M C)

theorem closure_codim (M : Rank G) (C : S) :
    M.r G.top + G.dim (closure G M C) ≤ M.r C + G.n := by
  have h := rank_lipschitz G M (G.le_top (closure G M C))
  rw [(closure_spec G M C).2.1, G.dim_top] at h
  exact h

theorem extend_outside (M : Rank G) (C : S) (v : V)
    (hv : G.mem (closure G M C) v = false) :
    G.dim (G.join C (G.line v)) = G.dim C + 1 ∧
    M.r (G.join C (G.line v)) = M.r C + 1 := by
  let D := G.join C (G.line v)
  have hCD : G.le C D := G.join_left C (G.line v)
  have hnot : ¬ G.le D (closure G M C) := by
    intro h
    have hh := G.trans (G.join_right C (G.line v)) h
    have hmem := (G.line_mem _ _).mp hh
    rw [hv] at hmem
    contradiction
  have hmono := M.mono hCD
  have hstrict : M.r C < M.r D := by
    apply Classical.byContradiction
    intro h
    have he : M.r D = M.r C := by omega
    exact hnot ((closure_spec G M C).2.2 D hCD he)
  have hdim := G.modular C (G.line v)
  have hl := G.line_dim v
  have hmonoD := G.dim_mono hCD
  have hlip := rank_lipschitz G M hCD
  change G.dim D = G.dim C + 1 ∧ M.r D = M.r C + 1
  change G.dim D + G.dim (G.meet C (G.line v)) = G.dim C + G.dim (G.line v) at hdim
  omega

theorem extend_common (Ms : List (Rank G)) (C : S) (s : Nat)
    (hs : 1 ≤ s) (hsn : s ≤ G.n) (ht : Ms.length ≤ G.q^s)
    (hdef : ∀ M ∈ Ms, M.r C + s ≤ M.r G.top)
    (hne : Ms ≠ []) : ∃ D, G.le C D ∧ G.dim D = G.dim C + 1 ∧
      ∀ M ∈ Ms, M.r D = M.r C + 1 := by
  let Hs := Ms.map (fun M => closure G M C)
  have hdim : ∀ H ∈ Hs, G.dim H ≤ G.n-s := by
    intro H hH
    obtain ⟨M,hM,rfl⟩ := List.mem_map.mp hH
    have hc := closure_codim G M C
    have hd := hdef M hM
    omega
  have ht' : Hs.length ≤ G.q^s := by simpa [Hs] using ht
  obtain ⟨v,hv⟩ := outside_union G Hs s hs hsn ht' hdim
  have hr : ∀ M ∈ Ms, G.dim (G.join C (G.line v)) = G.dim C+1 ∧
      M.r (G.join C (G.line v)) = M.r C+1 := by
    intro M hM
    exact extend_outside G M C v (hv _ (List.mem_map.mpr ⟨M,hM,rfl⟩))
  cases Ms with
  | nil => contradiction
  | cons M rest =>
    exact ⟨G.join C (G.line v),G.join_left C (G.line v), (hr M (by simp)).1, fun N hN => (hr N hN).2⟩

theorem common_independent (Ms : List (Rank G)) (s r k : Nat)
    (hs : 1 ≤ s) (ht : Ms.length ≤ G.q^s) (hne : Ms ≠ [])
    (hr : ∀ M ∈ Ms, r ≤ M.r G.top) (hk : k ≤ r + 1 - s) :
    ∃ C, G.dim C = k ∧ ∀ M ∈ Ms, M.r C = k := by
  have hrn : r ≤ G.n := by
    cases Ms with
    | nil => contradiction
    | cons M rest =>
      have h := hr M (by simp)
      have hb := M.bound G.top
      rw [G.dim_top] at hb
      omega
  induction k with
  | zero =>
    refine ⟨G.bot,G.dim_bot,?_⟩
    intro M _
    have hb := M.bound G.bot
    rw [G.dim_bot] at hb
    omega
  | succ k ih =>
    obtain ⟨C,hC,hI⟩ := ih (by omega)
    have hsn : s ≤ G.n := by omega
    have hdef : ∀ M ∈ Ms, M.r C + s ≤ M.r G.top := by
      intro M hM
      rw [hI M hM]
      have hh := hr M hM
      omega
    obtain ⟨D,_,hD,hRD⟩ := extend_common G Ms C s hs hsn ht hdef hne
    refine ⟨D,by omega,?_⟩
    intro M hM
    rw [hRD M hM,hI M hM]

#print axioms outside_union
#print axioms closure_exists
#print axioms closure_codim
#print axioms extend_common
#print axioms common_independent

-- A one-matroid independent space extends to any larger feasible dimension.
theorem extend_independent (M : Rank G) (C : S) (d : Nat)
    (hC : M.r C = G.dim C) (hD : G.dim C + d ≤ M.r G.top) :
    ∃ B, G.le C B ∧ G.dim B = G.dim C+d ∧ M.r B = G.dim B := by
  induction d with
  | zero => exact ⟨C,G.refl C,by omega,hC⟩
  | succ d ih =>
    obtain ⟨B,hCB,hB,hIB⟩ := ih (by omega)
    have hsn : 1 ≤ G.n := by
      have hb := M.bound G.top
      rw [G.dim_top] at hb
      omega
    obtain ⟨E,hBE,hE,hRE⟩ := extend_common G [M] B 1 (by omega) hsn
      (by have := G.q_ge; simp; omega) (by intro N hN; simp at hN; subst N; omega) (by simp)
    refine ⟨E,G.trans hCB hBE,by omega,?_⟩
    have he := hRE M (by simp)
    omega

theorem le_antisymm {X Y : S} (h : G.le X Y) (h' : G.le Y X) : X = Y :=
  G.dim_eq h (Nat.le_antisymm (G.dim_mono h) (G.dim_mono h'))

theorem join_three (X Y W : S) :
    G.join (G.join X W) (G.join Y W) = G.join (G.join X Y) W := by
  apply le_antisymm G
  · apply G.join_le
    · apply G.join_le
      · exact G.trans (G.join_left X Y) (G.join_left _ W)
      · exact G.join_right _ W
    · apply G.join_le
      · exact G.trans (G.join_right X Y) (G.join_left _ W)
      · exact G.join_right _ W
  · apply G.join_le
    · apply G.join_le
      · exact G.trans (G.join_left X W) (G.join_left _ _)
      · exact G.trans (G.join_left Y W) (G.join_right _ _)
    · exact G.trans (G.join_right X W) (G.join_left _ _)

def quotientRank (W : S) : Rank G where
  r X := G.dim (G.join X W) - G.dim W
  bound X := by
    have h := G.modular X W
    omega
  mono := by
    intro X Y h
    have h' := G.dim_mono (G.join_le (G.trans h (G.join_left Y W)) (G.join_right Y W))
    omega
  submod X Y := by
    have h := G.modular (G.join X W) (G.join Y W)
    rw [join_three G X Y W] at h
    have h' : G.le (G.join (G.meet X Y) W) (G.meet (G.join X W) (G.join Y W)) := by
      apply G.join_le
      · apply G.le_meet
        · exact G.trans (G.meet_left X Y) (G.join_left X W)
        · exact G.trans (G.meet_right X Y) (G.join_left Y W)
      · exact G.le_meet (G.join_right X W) (G.join_right Y W)
    have hm := G.dim_mono h'
    have ha := G.dim_mono (G.join_right X W)
    have hb := G.dim_mono (G.join_right Y W)
    have hc := G.dim_mono (G.join_right (G.join X Y) W)
    have hd := G.dim_mono (G.join_right (G.meet X Y) W)
    omega

theorem quotient_formula (W X : S) : (quotientRank G W).r X = G.dim X - G.dim (G.meet X W) := by
  change G.dim (G.join X W)-G.dim W = _
  have h := G.modular X W
  omega

theorem quotient_total (W : S) : (quotientRank G W).r G.top = G.n-G.dim W := by
  have h : G.join G.top W = G.top := le_antisymm G (G.le_top _) (G.join_left _ _)
  change G.dim (G.join G.top W)-G.dim W = _
  rw [h,G.dim_top]

def IsBasis (M : Rank G) (B : S) : Prop := G.dim B = M.r G.top ∧ M.r B = G.dim B

theorem bar_nullity_exact (M : Rank G) (X : S) :
    (∀ B, IsBasis G M B → M.r G.top + G.dim X - G.n ≤ G.dim (G.meet B X)) ∧
    (∃ B, IsBasis G M B ∧ G.dim (G.meet B X) = M.r G.top + G.dim X - G.n) := by
  let R := M.r G.top
  let Q := quotientRank G X
  let k := min R (G.n-G.dim X)
  have hX := dim_bound G X
  have hkR : k ≤ R := Nat.min_le_left _ _
  have hkQ : k ≤ G.n-G.dim X := Nat.min_le_right _ _
  obtain ⟨C,hC,hI⟩ := common_independent G [M,Q] 1 k k (by omega)
    (by have := G.q_ge; simpa) (by simp)
    (by intro N hN; simp at hN; rcases hN with h | h <;> subst N
        · exact hkR
        · exact (quotient_total G X).symm ▸ hkQ) (by omega)
  have hM := hI M (by simp)
  have hQ := hI Q (by simp)
  obtain ⟨B,hCB,hB,hIB⟩ := extend_independent G M C (R-k) (by omega) (by omega)
  have hdimB : G.dim B = R := by omega
  have hqB := Q.mono hCB
  have hqT := Q.mono (G.le_top B)
  have hqBound := Q.bound B
  have hqEq : Q.r B = k := by
    have hqt : Q.r G.top = G.n-G.dim X := quotient_total G X
    have hmin : k = min R (G.n-G.dim X) := rfl
    omega
  have hform : Q.r B = G.dim B-G.dim (G.meet B X) := quotient_formula G X B
  have hmeet := G.dim_mono (G.meet_left B X)
  constructor
  · intro E hE
    have hm := G.modular E X
    have hb := dim_bound G (G.join E X)
    obtain ⟨hE,_⟩ := hE
    omega
  · refine ⟨B,⟨hdimB,hIB⟩,?_⟩
    have hk : k = min R (G.n-G.dim X) := rfl
    omega

-- Literal source full avoidance: every ordered basis admits a bijective
-- assignment to the indexed slots, each basis vector outside its slot.
def FullAvoid (k : Nat) (X : Fin k → S)
    (orderedBasis : S → (Fin k → V) → Prop) (C : S) : Prop :=
  G.dim C = k ∧ ∀ b, orderedBasis C b → ∃ f : Fin k → Fin k,
    (∀ i j, f i = f j → i = j) ∧ (∀ j, ∃ i, f i = j) ∧
    ∀ i, G.mem (X (f i)) (b i) = false

-- List-indexed subset intersections; nodup lists represent all subsets of Fin k.
-- The source dependencies are Thm 15 (partial rank, full iff rank k at dim k)
-- and Thm 17 (Hall). Geometry and the two already-published theorems are
-- explicit parameters, not axioms declared in this file.
theorem saaltink_conjecture_one (M T : Rank G) (k : Nat) (X : Fin k → S)
    (orderedBasis : S → (Fin k → V) → Prop)
    (inter : List (Fin k) → S)
    (allSlots : List (Fin k)) (hAll : allSlots.Nodup ∧ allSlots.length = k)
    (hsize : ∀ J : List (Fin k), J.Nodup → J.length ≤ k)
    (partial_full : ∀ C, G.dim C = k → (T.r C = k ↔ FullAvoid G k X orderedBasis C))
    (hT : T.r G.top ≤ k)
    (source_hall : T.r G.top = k ↔ ∀ J : List (Fin k), J.Nodup → G.dim (inter J)+J.length ≤ G.n) :
    (∃ C, M.r C = G.dim C ∧ FullAvoid G k X orderedBasis C) ↔
    (∀ J : List (Fin k), J.Nodup →
       M.r G.top + G.dim (inter J) - G.n + J.length ≤ M.r G.top) := by
  let R := M.r G.top
  have hdim : ∀ J : List (Fin k), G.dim (inter J) ≤ G.n := fun J => dim_bound G _
  constructor
  · rintro ⟨C,hM,hF⟩
    have hC := hF.1
    have hR := M.mono (G.le_top C)
    have hTC := (partial_full C hC).mpr hF
    have hTT := T.mono (G.le_top C)
    have hhall := source_hall.mp (by omega)
    intro J hJ
    have hJk := hsize J hJ
    have hj := hhall J hJ
    omega
  · intro hh
    have hkR : k ≤ M.r G.top := by have h := hh allSlots hAll.1; rw [hAll.2] at h; omega
    have hHall : ∀ J : List (Fin k), J.Nodup → G.dim (inter J)+J.length ≤ G.n := by
      intro J hJ
      have h := hh J hJ
      omega
    have hTR := source_hall.mpr hHall
    obtain ⟨C,hC,hI⟩ := common_independent G [M,T] 1 k k (by omega)
      (by have := G.q_ge; simpa) (by simp)
      (by intro N hN; simp at hN; rcases hN with h | h <;> subst N <;> omega) (by omega)
    exact ⟨C,by rw [hI M (by simp),hC], (partial_full C hC).mp (hI T (by simp))⟩

-- Sharpness reduction: if all common independent spaces avoid W, dimension
-- cannot exceed the complementary dimension. The finite-field spread is
-- constructed analytically in the manuscript.
theorem spread_upper (W C : S) (h : G.dim (G.meet C W) = 0) :
    G.dim C ≤ G.n - G.dim W := by
  have hm := G.modular C W
  have hb := dim_bound G (G.join C W)
  omega

#print axioms quotientRank
#print axioms bar_nullity_exact
#print axioms saaltink_conjecture_one
#print axioms spread_upper

end QRadoSharp34
