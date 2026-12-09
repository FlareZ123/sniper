import Std

namespace Theta84

-- All weights are natural numbers; `perm` means every vertex occurs exactly once.
def ws {α : Type} (w : α → α → Nat) : List α → Nat
  | a :: b :: t => w a b + ws w (b :: t)
  | _ => 0

def valid {α : Type} (R : α → α → Prop) : List α → Prop
  | a :: b :: t => R a b ∧ valid R (b :: t)
  | _ => True

def hw {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | a :: _ => f a

def lw {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | [a] => f a
  | _ :: b :: t => lw f (b :: t)

def ew {α : Type} (f : α → Nat) (p : List α) := hw f p + lw f p

def vs {α : Type} (f : α → Nat) (p : List α) := (p.map f).sum

def inc {α : Type} (f : α → Nat) (a b : α) := f a + f b

theorem incidence {α : Type} (f : α → Nat) (p : List α) :
    ws (inc f) p + ew f p = 2 * vs f p := by
  induction p with
  | nil => rfl
  | cons a t ih =>
    cases t with
    | nil => simp [ws, ew, hw, lw, vs]; omega
    | cons b t =>
      simp only [ws, ew, hw, lw, vs, List.map_cons, List.sum_cons, inc] at ih ⊢
      omega

theorem ws_add {α : Type} (f g : α → α → Nat) (p : List α) :
    ws (fun a b => f a b + g a b) p = ws f p + ws g p := by
  induction p with
  | nil => rfl
  | cons a t ih => cases t with
    | nil => rfl
    | cons b t => simp only [ws] at ih ⊢; omega

theorem ws_mul {α : Type} (k : Nat) (f : α → α → Nat) (p : List α) :
    ws (fun a b => k * f a b) p = k * ws f p := by
  induction p with
  | nil => simp [ws]
  | cons a t ih => cases t with
    | nil => simp [ws]
    | cons b t => simp only [ws] at ih ⊢; rw [ih, Nat.mul_add]

theorem ws_mono {α : Type} {R : α → α → Prop} {f g : α → α → Nat} (p : List α)
    (h : valid R p) (le : ∀ a b, R a b → f a b ≤ g a b) : ws f p ≤ ws g p := by
  induction p with
  | nil => simp [ws]
  | cons a t ih => cases t with
    | nil => simp [ws]
    | cons b t =>
      simp only [valid] at h
      simp only [ws]
      exact Nat.add_le_add (le _ _ h.1) (ih h.2)

theorem vs_perm {α : Type} {p q : List α} (f : α → Nat) (h : p.Perm q) : vs f p = vs f q := by
  induction h with
  | nil => rfl
  | cons a h ih => simp only [vs, List.map_cons, List.sum_cons] at ih ⊢; omega
  | swap a b t => simp [vs]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem ew_le_two {α : Type} (f : α → Nat) (p : List α) (h : ∀ a, f a ≤ 1) : ew f p ≤ 2 := by
  have h1 : hw f p ≤ 1 := by cases p <;> simp [hw, h]
  have h2 : lw f p ≤ 1 := by
    clear h1
    induction p with
    | nil => simp [lw]
    | cons a t ih => cases t with
      | nil => simpa [lw] using h a
      | cons b t => simpa only [lw] using ih
  unfold ew; omega

theorem ew_add {α : Type} (f g : α → Nat) (p : List α) :
    ew (fun a => f a + g a) p = ew f p + ew g p := by
  induction p with
  | nil => rfl
  | cons a t ih => cases t with
    | nil => simp [ew, hw, lw]; omega
    | cons b t => simp only [ew, hw, lw] at ih ⊢; omega

theorem ew_mono {α : Type} {f g : α → Nat} (p : List α) (h : ∀ a, f a ≤ g a) : ew f p ≤ ew g p := by
  induction p with
  | nil => simp [ew, hw, lw]
  | cons a t ih => cases t with
    | nil => simp [ew, hw, lw]; have := h a; omega
    | cons b t =>
      simp only [ew, hw, lw] at ih ⊢
      -- Separate the final endpoint from the initial endpoint.
      have lastLe : lw f (b :: t) ≤ lw g (b :: t) := by
        clear ih
        induction t generalizing b with
        | nil => simpa [lw] using h b
        | cons c t ih => simp only [lw]; exact ih c
      exact Nat.add_le_add (h a) lastLe

def cr {α : Type} (f : α → Nat) (a b : α) : Nat := if f a = f b then 0 else 1

def both {α : Type} (f : α → Nat) (a b : α) : Nat := if f a = 1 ∧ f b = 1 then 1 else 0

theorem cr_eq_zero_constant {α : Type} (f : α → Nat) (a : α) (t : List α)
    (h : ws (cr f) (a :: t) = 0) : ∀ b ∈ a :: t, f b = f a := by
  induction t generalizing a with
  | nil => simp
  | cons c t ih =>
    simp only [ws, Nat.add_eq_zero_iff] at h
    have hc : f a = f c := by unfold cr at h; split at h <;> simp_all
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · rfl
    · exact (ih c h.2 b (List.mem_cons.mpr hb)).trans hc.symm

theorem positive_cross {α : Type} (f : α → Nat) (p : List α)
    (a b : α) (ha : a ∈ p) (hb : b ∈ p) (hne : f a ≠ f b) : 1 ≤ ws (cr f) p := by
  cases p with
  | nil => simp at ha
  | cons c t =>
    by_cases hz : ws (cr f) (c :: t) = 0
    · have H := cr_eq_zero_constant f c t hz
      exact False.elim (hne ((H a ha).trans (H b hb).symm))
    · omega

-- A pair of vertices can be adjacent at most once in a list with no repeats.
def pair {α : Type} [DecidableEq α] (u v a b : α) : Nat :=
  if (a = u ∧ b = v) ∨ (a = v ∧ b = u) then 1 else 0

theorem pair_zero {α : Type} [DecidableEq α] (u v : α) (p : List α)
    (h : u ∉ p) : ws (pair u v) p = 0 := by
  induction p with
  | nil => rfl
  | cons a t ih => cases t with
    | nil => rfl
    | cons b t =>
      have ha : a ≠ u := by intro e; exact h (by simp [e])
      have hb : b ≠ u := by intro e; exact h (by simp [e])
      have ht : u ∉ b :: t := by intro e; exact h (List.mem_cons_of_mem _ e)
      simp [ws, pair, ha, hb, ih ht]

theorem pair_le_one {α : Type} [DecidableEq α] (u v : α) (p : List α)
    (h : p.Nodup) : ws (pair u v) p ≤ 1 := by
  induction p with
  | nil => simp [ws]
  | cons a t ih => cases t with
    | nil => simp [ws]
    | cons b t =>
      obtain ⟨ha, ht⟩ := List.nodup_cons.mp h
      simp only [ws]
      by_cases hc : (a = u ∧ b = v) ∨ (a = v ∧ b = u)
      · have hv : pair u v a b = 1 := by simp [pair, hc]
        rw [hv]
        rcases hc with ⟨hu, hv⟩ | ⟨hv, hu⟩
        · subst a; have hz := pair_zero u v (b :: t) ha; omega
        · subst a
          have hz := pair_zero v u (b :: t) ha
          have he : pair u v = pair v u := by funext x y; simp [pair, or_comm]
          rw [he]; omega
      · have hv : pair u v a b = 0 := by simp [pair, hc]
        rw [hv]; simpa using ih ht

abbrev V := Fin 20

def ix (v : V) : Nat := if v.val < 4 ∨ 12 ≤ v.val ∧ v.val < 14 then 1 else 0
def iy (v : V) : Nat := if (4 ≤ v.val ∧ v.val < 8) ∨ (14 ≤ v.val ∧ v.val < 16) then 1 else 0
def iz (v : V) : Nat := if (8 ≤ v.val ∧ v.val < 12) ∨ 16 ≤ v.val then 1 else 0
def ex (v : V) : Nat := if v = 12 ∨ v = 13 then 1 else 0
def ey (v : V) : Nat := if v = 14 ∨ v = 15 then 1 else 0
def ez (v : V) : Nat := if 16 ≤ v.val then 1 else 0
def zc (v : V) : Nat := if 8 ≤ v.val ∧ v.val < 12 then 1 else 0
def xc (v : V) : Nat := if v = 0 then 1 else 0
def yc (v : V) : Nat := if v = 4 then 1 else 0

-- Allow all old-old edges except the X-Y edges other than 0--4.
-- An ear is adjacent only to its two prescribed old boundary vertices.
def oldOK (a b : V) : Prop := a.val < 12 ∧ b.val < 12 ∧ a ≠ b ∧
  ((ix a = 1 ∧ iy b = 1) ∨ (iy a = 1 ∧ ix b = 1) → pair (0:V) 4 a b = 1)
def earOK (a b : V) : Prop :=
  (a = 12 ∧ (b = 0 ∨ b = 1)) ∨ (a = 13 ∧ (b = 0 ∨ b = 3)) ∨
  (a = 14 ∧ (b = 4 ∨ b = 5)) ∨ (a = 15 ∧ (b = 4 ∨ b = 7)) ∨
  (a = 16 ∧ (b = 8 ∨ b = 9)) ∨ (a = 17 ∧ (b = 9 ∨ b = 10)) ∨
  (a = 18 ∧ (b = 10 ∨ b = 11)) ∨ (a = 19 ∧ (b = 8 ∨ b = 11))
def allowed (a b : V) : Prop := oldOK a b ∨ earOK a b ∨ earOK b a

instance (a b : V) : Decidable (oldOK a b) := by unfold oldOK; infer_instance
instance (a b : V) : Decidable (earOK a b) := by unfold earOK; infer_instance
instance (a b : V) : Decidable (allowed a b) := by unfold allowed; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem z_budget : ∀ a b : V, allowed a b → inc ez a b + cr iz a b ≤ inc zc a b := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem x_budget : ∀ a b : V, allowed a b →
    inc ex a b + pair (0:V) 4 a b ≤ inc xc a b + (pair (12:V) 1 a b + pair (13:V) 3 a b) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem y_budget : ∀ a b : V, allowed a b →
    inc ey a b + pair (0:V) 4 a b ≤ inc yc a b + (pair (14:V) 5 a b + pair (15:V) 7 a b) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cross_identity : ∀ a b : V, allowed a b → cr ix a b + cr iy a b = cr iz a b + 2 * pair (0:V) 4 a b := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cut_x : ∀ a b : V, inc ix a b = cr ix a b + 2 * both ix a b := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cut_y : ∀ a b : V, inc iy a b = cr iy a b + 2 * both iy a b := by decide

-- The literal vertex labels and permitted edges are part of the statement.
theorem theta_supergraph_nontraceable (p : List V) (hp : p.Perm (List.finRange 20))
    (hv : valid allowed p) : False := by
  have hn : p.Nodup := hp.nodup_iff.mpr (List.nodup_finRange _)
  have ezV : vs ez p = 4 := (vs_perm ez hp).trans (by decide)
  have zcV : vs zc p = 4 := (vs_perm zc hp).trans (by decide)
  have exV : vs ex p = 2 := (vs_perm ex hp).trans (by decide)
  have eyV : vs ey p = 2 := (vs_perm ey hp).trans (by decide)
  have xcV : vs xc p = 1 := (vs_perm xc hp).trans (by decide)
  have ycV : vs yc p = 1 := (vs_perm yc hp).trans (by decide)
  have Xv : vs ix p = 6 := (vs_perm ix hp).trans (by decide)
  have Yv : vs iy p = 6 := (vs_perm iy hp).trans (by decide)
  have z := ws_mono p hv z_budget
  rw [ws_add] at z
  have i1 := incidence ez p
  have i2 := incidence zc p
  have cz : ws (cr iz) p ≤ ew ez p := by omega
  have x := ws_mono p hv x_budget
  have y := ws_mono p hv y_budget
  rw [ws_add, ws_add, ws_add] at x y
  have i3 := incidence ex p
  have i4 := incidence xc p
  have i5 := incidence ey p
  have i6 := incidence yc p
  have px1 := pair_le_one (12:V) 1 p hn
  have px2 := pair_le_one (13:V) 3 p hn
  have py1 := pair_le_one (14:V) 5 p hn
  have py2 := pair_le_one (15:V) 7 p hn
  have xyx : ws (pair (0:V) 4) p ≤ ew ex p := by omega
  have xyy : ws (pair (0:V) 4) p ≤ ew ey p := by omega
  have hxy := ws_mono p hv (fun a b h => Nat.le_of_eq (cross_identity a b h))
  have hyx := ws_mono p hv (fun a b h => Nat.le_of_eq (cross_identity a b h).symm)
  rw [ws_add, ws_add, ws_mul] at hxy hyx
  have CX : 1 ≤ ws (cr ix) p := positive_cross ix p 0 4 (hp.mem_iff.mpr (by decide)) (hp.mem_iff.mpr (by decide)) (by decide)
  have CY : 1 ≤ ws (cr iy) p := positive_cross iy p 4 0 (hp.mem_iff.mpr (by decide)) (hp.mem_iff.mpr (by decide)) (by decide)
  have CZ : 1 ≤ ws (cr iz) p := positive_cross iz p 8 0 (hp.mem_iff.mpr (by decide)) (hp.mem_iff.mpr (by decide)) (by decide)
  have E1 : ew (fun a => (ez a + ex a) + ey a) p ≤ 2 := ew_le_two _ p (by decide)
  rw [ew_add, ew_add] at E1
  have E2 : ew (fun a => (ez a + ix a) + iy a) p ≤ 2 := ew_le_two _ p (by decide)
  rw [ew_add, ew_add] at E2
  have hx1 := ws_mono p hv (fun a b _ => Nat.le_of_eq (cut_x a b))
  have hx2 := ws_mono p hv (fun a b _ => Nat.le_of_eq (cut_x a b).symm)
  have hy1 := ws_mono p hv (fun a b _ => Nat.le_of_eq (cut_y a b))
  have hy2 := ws_mono p hv (fun a b _ => Nat.le_of_eq (cut_y a b).symm)
  rw [ws_add, ws_mul] at hx1 hx2 hy1 hy2
  have i7 := incidence ix p
  have i8 := incidence iy p
  omega

-- Generate each literal theta core and its eight ears from its two run triples.
def runTypes : Fin 4 → List Nat
  | 0 => [2,0,2]
  | 1 => [1,2,1]
  | 2 => [1,1,2]
  | 3 => [2,1,1]

def tri (a b c : V) : List (V × V) := [(a,b),(a,c),(b,c)]
def strip (off : Nat) (z : List V) (rs : List Nat) : List (V × V) := Id.run do
  let mut i := 0
  let mut result := []
  for j in List.range 3 do
    for _ in List.range (rs[j]!) do
      let ni := (i+1)%4
      result := result ++ tri (Fin.ofNat 20 (off+i)) (Fin.ofNat 20 (off+ni)) z[j]!
      i := ni
    if j < 2 then
      result := result ++ tri (Fin.ofNat 20 (off+i)) z[j]! z[j+1]!
  return result

def thetaEdges (s t : Fin 4) : List (V × V) :=
  tri 0 4 8 ++ tri 0 4 10 ++ strip 0 [8,9,10] (runTypes s) ++ strip 4 [8,11,10] (runTypes t) ++
  [(12,0),(12,1),(13,0),(13,3),(14,4),(14,5),(15,4),(15,7),
   (16,8),(16,9),(17,9),(17,10),(18,10),(18,11),(19,8),(19,11)]

def thetaAdj (s t : Fin 4) (a b : V) : Prop :=
  (a,b) ∈ thetaEdges s t ∨ (b,a) ∈ thetaEdges s t

instance (s t : Fin 4) (a b : V) : Decidable (thetaAdj s t a b) := by unfold thetaAdj; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem allowed_symm : ∀ a b : V, allowed a b → allowed b a := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem edge_list_ok : ∀ s t : Fin 4,
    (thetaEdges s t).all (fun e => decide (allowed e.1 e.2)) = true := by decide

theorem literal_subgraph (s t : Fin 4) (a b : V) (h : thetaAdj s t a b) : allowed a b := by
  have H := List.all_eq_true.mp (edge_list_ok s t)
  rcases h with h | h
  · exact of_decide_eq_true (H (a,b) h)
  · exact allowed_symm b a (of_decide_eq_true (H (b,a) h))

theorem valid_imp {α : Type} {R S : α → α → Prop} (p : List α) (h : valid R p)
    (imp : ∀ a b, R a b → S a b) : valid S p := by
  induction p with
  | nil => trivial
  | cons a t ih => cases t with
    | nil => trivial
    | cons b t => exact ⟨imp a b h.1, ih h.2⟩

theorem literal_theta_nontraceable (s t : Fin 4) :
    ¬ ∃ p : List V, p.Perm (List.finRange 20) ∧ valid (thetaAdj s t) p := by
  rintro ⟨p,hp,hv⟩
  exact theta_supergraph_nontraceable p hp (valid_imp p hv (literal_subgraph s t))

#print axioms theta_supergraph_nontraceable
#print axioms literal_theta_nontraceable


end Theta84
