import ThreeTrade81

namespace AffineTrade81
open ThreeTrade81
open ThreeTradeBase81 (Perfect selectP select_eq select_additive)
set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option linter.unusedVariables false

-- The 13 affine families, followed by the singleton (2m,10m,12m)
-- in uncentered coordinates. All three axes are shifted by -8m.
@[simp] theorem fin14_val_0 : (↑(0 : Fin 14) : Nat) = 0 := by decide
@[simp] theorem fin14_val_1 : (↑(1 : Fin 14) : Nat) = 1 := by decide
@[simp] theorem fin14_val_2 : (↑(2 : Fin 14) : Nat) = 2 := by decide
@[simp] theorem fin14_val_3 : (↑(3 : Fin 14) : Nat) = 3 := by decide
@[simp] theorem fin14_val_4 : (↑(4 : Fin 14) : Nat) = 4 := by decide
@[simp] theorem fin14_val_5 : (↑(5 : Fin 14) : Nat) = 5 := by decide
@[simp] theorem fin14_val_6 : (↑(6 : Fin 14) : Nat) = 6 := by decide
@[simp] theorem fin14_val_7 : (↑(7 : Fin 14) : Nat) = 7 := by decide
@[simp] theorem fin14_val_8 : (↑(8 : Fin 14) : Nat) = 8 := by decide
@[simp] theorem fin14_val_9 : (↑(9 : Fin 14) : Nat) = 9 := by decide
@[simp] theorem fin14_val_10 : (↑(10 : Fin 14) : Nat) = 10 := by decide
@[simp] theorem fin14_val_11 : (↑(11 : Fin 14) : Nat) = 11 := by decide
@[simp] theorem fin14_val_12 : (↑(12 : Fin 14) : Nat) = 12 := by decide
@[simp] theorem fin14_val_13 : (↑(13 : Fin 14) : Nat) = 13 := by decide

def len (m : Int) (i : Fin 14) : Int := match i.val with
  | 0 | 1 | 2 => 2*m
  | 13 => 1
  | _ => m

def Valid (m : Int) (i : Fin 14) (u : Int) : Prop := 0 ≤ u ∧ u < len m i

def X (m : Int) (i : Fin 14) (u : Int) : Int :=
  match i.val with
  | 0 => (1)*m + (0) + (-2)*u
  | 1 => (-6)*m + (-1) + (-1)*u
  | 2 => (-5)*m + (1) + (1)*u
  | 3 => (3)*m + (0) + (-1)*u
  | 4 => (4)*m + (0) + (-1)*u
  | 5 => (-5)*m + (0) + (-1)*u
  | 6 => (7)*m + (0) + (-1)*u
  | 7 => (8)*m + (0) + (-1)*u
  | 8 => (6)*m + (0) + (-1)*u
  | 9 => (5)*m + (0) + (-1)*u
  | 10 => (-1)*m + (-1) + (-2)*u
  | 11 => (1)*m + (-1) + (-2)*u
  | 12 => (2)*m + (0) + (-1)*u
  | _ => (-6)*m + (0) + (0)*u

def Y (m : Int) (i : Fin 14) (u : Int) : Int :=
  match i.val with
  | 0 => (0)*m + (0) + (1)*u
  | 1 => (2)*m + (2) + (2)*u
  | 2 => (6)*m + (1) + (1)*u
  | 3 => (4)*m + (1) + (2)*u
  | 4 => (2)*m + (1) + (2)*u
  | 5 => (-2)*m + (0) + (2)*u
  | 6 => (-2)*m + (1) + (2)*u
  | 7 => (-3)*m + (-1) + (-1)*u
  | 8 => (-8)*m + (1) + (2)*u
  | 9 => (-2)*m + (-1) + (-1)*u
  | 10 => (-6)*m + (0) + (1)*u
  | 11 => (-5)*m + (0) + (1)*u
  | 12 => (-8)*m + (0) + (2)*u
  | _ => (2)*m + (0) + (0)*u

def Z (m : Int) (i : Fin 14) (u : Int) : Int :=
  match i.val with
  | 0 => (-1)*m + (0) + (1)*u
  | 1 => (4)*m + (-1) + (-1)*u
  | 2 => (-1)*m + (-2) + (-2)*u
  | 3 => (-7)*m + (-1) + (-1)*u
  | 4 => (-6)*m + (-1) + (-1)*u
  | 5 => (7)*m + (0) + (-1)*u
  | 6 => (-5)*m + (-1) + (-1)*u
  | 7 => (-5)*m + (1) + (2)*u
  | 8 => (2)*m + (-1) + (-1)*u
  | 9 => (-3)*m + (1) + (2)*u
  | 10 => (7)*m + (1) + (1)*u
  | 11 => (4)*m + (1) + (1)*u
  | 12 => (6)*m + (0) + (-1)*u
  | _ => (4)*m + (0) + (0)*u

theorem cases14 (i : Fin 14) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 := by omega

theorem coord_range_sum {m : Int} (hm : 1 ≤ m) {i : Fin 14} {u : Int} (h : Valid m i u) :
    InI (8*m) (X m i u) ∧ InI (8*m) (Y m i u) ∧ InI (8*m) (Z m i u) ∧ X m i u + Y m i u + Z m i u = 0 := by
  rcases cases14 i with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi <;> subst i <;> simp [Valid,len,X,Y,Z,InI] at h ⊢ <;> omega

theorem X_inj {m : Int} (hm : 1 ≤ m) {i j : Fin 14} {u v : Int}
    (hu : Valid m i u) (hv : Valid m j v) (he : X m i u = X m j v) : i = j ∧ u = v := by
  rcases cases14 i with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi <;> subst i <;> rcases cases14 j with hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj <;> subst j <;>
    simp [Valid,len,X] at hu hv he ⊢ <;> omega

theorem Y_inj {m : Int} (hm : 1 ≤ m) {i j : Fin 14} {u v : Int}
    (hu : Valid m i u) (hv : Valid m j v) (he : Y m i u = Y m j v) : i = j ∧ u = v := by
  rcases cases14 i with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi <;> subst i <;> rcases cases14 j with hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj <;> subst j <;>
    simp [Valid,len,Y] at hu hv he ⊢ <;> omega

theorem Z_inj {m : Int} (hm : 1 ≤ m) {i j : Fin 14} {u v : Int}
    (hu : Valid m i u) (hv : Valid m j v) (he : Z m i u = Z m j v) : i = j ∧ u = v := by
  rcases cases14 i with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi <;> subst i <;> rcases cases14 j with hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj <;> subst j <;>
    simp [Valid,len,Z] at hu hv he ⊢ <;> omega

theorem X_surj {m x : Int} (hm : 1 ≤ m) (hx : InI (8*m) x) :
    ∃ (i : Fin 14) (u : Int), Valid m i u ∧ X m i u = x := by
  unfold InI at hx
  by_cases hm2 : m % 2 = 0
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-6)*m + (-2)
      · refine ⟨1, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (0)
        · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (0)
          · refine ⟨5, (((-5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (0)
            · refine ⟨2, (x - ((-5)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
            · by_cases hh4 : x ≤ (1)*m + (0)
              · refine ⟨0, (((1)*m + (0)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
              · by_cases hh5 : x ≤ (2)*m + (0)
                · refine ⟨12, (((2)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                · by_cases hh6 : x ≤ (3)*m + (0)
                  · refine ⟨3, (((3)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (0)
                    · refine ⟨4, (((4)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                    · by_cases hh8 : x ≤ (5)*m + (0)
                      · refine ⟨9, (((5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                      · by_cases hh9 : x ≤ (6)*m + (0)
                        · refine ⟨8, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                        · by_cases hh10 : x ≤ (7)*m + (0)
                          · refine ⟨6, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                          · refine ⟨7, (((8)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
    · by_cases hh0 : x ≤ (-6)*m + (-1)
      · refine ⟨1, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (-1)
        · refine ⟨5, (((-5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
        · by_cases hh2 : x ≤ (-3)*m + (-1)
          · refine ⟨2, (x - ((-5)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
          · by_cases hh3 : x ≤ (-1)*m + (-1)
            · refine ⟨10, (((-1)*m + (-1)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
            · by_cases hh4 : x ≤ (1)*m + (-1)
              · refine ⟨11, (((1)*m + (-1)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
              · by_cases hh5 : x ≤ (2)*m + (-1)
                · refine ⟨12, (((2)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                · by_cases hh6 : x ≤ (3)*m + (-1)
                  · refine ⟨3, (((3)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (-1)
                    · refine ⟨4, (((4)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                    · by_cases hh8 : x ≤ (5)*m + (-1)
                      · refine ⟨9, (((5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                      · by_cases hh9 : x ≤ (6)*m + (-1)
                        · refine ⟨8, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                        · by_cases hh10 : x ≤ (7)*m + (-1)
                          · refine ⟨6, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                          · refine ⟨7, (((8)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-6)*m + (-2)
      · refine ⟨1, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (0)
        · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (-1)
          · refine ⟨5, (((-5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-1)
            · refine ⟨2, (x - ((-5)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
            · by_cases hh4 : x ≤ (-1)*m + (-1)
              · refine ⟨10, (((-1)*m + (-1)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
              · by_cases hh5 : x ≤ (1)*m + (-1)
                · refine ⟨11, (((1)*m + (-1)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (0)
                  · refine ⟨12, (((2)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                  · by_cases hh7 : x ≤ (3)*m + (-1)
                    · refine ⟨3, (((3)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                    · by_cases hh8 : x ≤ (4)*m + (0)
                      · refine ⟨4, (((4)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                      · by_cases hh9 : x ≤ (5)*m + (-1)
                        · refine ⟨9, (((5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                        · by_cases hh10 : x ≤ (6)*m + (0)
                          · refine ⟨8, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                          · by_cases hh11 : x ≤ (7)*m + (-1)
                            · refine ⟨6, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                            · refine ⟨7, (((8)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
    · by_cases hh0 : x ≤ (-6)*m + (-1)
      · refine ⟨1, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (0)
        · refine ⟨5, (((-5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
        · by_cases hh2 : x ≤ (-3)*m + (0)
          · refine ⟨2, (x - ((-5)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
          · by_cases hh3 : x ≤ (1)*m + (0)
            · refine ⟨0, (((1)*m + (0)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
            · by_cases hh4 : x ≤ (2)*m + (-1)
              · refine ⟨12, (((2)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
              · by_cases hh5 : x ≤ (3)*m + (0)
                · refine ⟨3, (((3)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                · by_cases hh6 : x ≤ (4)*m + (-1)
                  · refine ⟨4, (((4)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                  · by_cases hh7 : x ≤ (5)*m + (0)
                    · refine ⟨9, (((5)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (-1)
                      · refine ⟨8, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                      · by_cases hh9 : x ≤ (7)*m + (0)
                        · refine ⟨6, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega
                        · refine ⟨7, (((8)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,X] <;> omega

theorem Y_surj {m x : Int} (hm : 1 ≤ m) (hx : InI (8*m) x) :
    ∃ (i : Fin 14) (u : Int), Valid m i u ∧ Y m i u = x := by
  unfold InI at hx
  by_cases hm2 : m % 2 = 0
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-6)*m + (-2)
      · refine ⟨12, (x - ((-8)*m + (0))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (-2)
        · refine ⟨10, (x - ((-6)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
        · by_cases hh2 : x ≤ (-4)*m + (-2)
          · refine ⟨11, (x - ((-5)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-2)
            · refine ⟨7, (((-3)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
            · by_cases hh4 : x ≤ (-2)*m + (-2)
              · refine ⟨9, (((-2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
              · by_cases hh5 : x ≤ (0)*m + (-2)
                · refine ⟨5, (x - ((-2)*m + (0))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-2)
                  · refine ⟨0, (x - ((0)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                  · by_cases hh7 : x ≤ (2)*m + (0)
                    · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (0)
                      · refine ⟨1, (x - ((2)*m + (2))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                      · refine ⟨2, (x - ((6)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
    · by_cases hh0 : x ≤ (-6)*m + (-1)
      · refine ⟨8, (x - ((-8)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (-1)
        · refine ⟨10, (x - ((-6)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
        · by_cases hh2 : x ≤ (-4)*m + (-1)
          · refine ⟨11, (x - ((-5)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-1)
            · refine ⟨7, (((-3)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
            · by_cases hh4 : x ≤ (-2)*m + (-1)
              · refine ⟨9, (((-2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
              · by_cases hh5 : x ≤ (0)*m + (-1)
                · refine ⟨6, (x - ((-2)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-1)
                  · refine ⟨0, (x - ((0)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (-1)
                    · refine ⟨4, (x - ((2)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (-1)
                      · refine ⟨3, (x - ((4)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                      · refine ⟨2, (x - ((6)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-6)*m + (-2)
      · refine ⟨12, (x - ((-8)*m + (0))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (-1)
        · refine ⟨10, (x - ((-6)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
        · by_cases hh2 : x ≤ (-4)*m + (-2)
          · refine ⟨11, (x - ((-5)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-1)
            · refine ⟨7, (((-3)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
            · by_cases hh4 : x ≤ (-2)*m + (-2)
              · refine ⟨9, (((-2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
              · by_cases hh5 : x ≤ (0)*m + (-2)
                · refine ⟨5, (x - ((-2)*m + (0))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-2)
                  · refine ⟨0, (x - ((0)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                  · by_cases hh7 : x ≤ (2)*m + (0)
                    · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (0)
                      · refine ⟨1, (x - ((2)*m + (2))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                      · refine ⟨2, (x - ((6)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
    · by_cases hh0 : x ≤ (-6)*m + (-1)
      · refine ⟨8, (x - ((-8)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
      · by_cases hh1 : x ≤ (-5)*m + (-2)
        · refine ⟨10, (x - ((-6)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
        · by_cases hh2 : x ≤ (-4)*m + (-1)
          · refine ⟨11, (x - ((-5)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-2)
            · refine ⟨7, (((-3)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
            · by_cases hh4 : x ≤ (-2)*m + (-1)
              · refine ⟨9, (((-2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
              · by_cases hh5 : x ≤ (0)*m + (-1)
                · refine ⟨6, (x - ((-2)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-1)
                  · refine ⟨0, (x - ((0)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (-1)
                    · refine ⟨4, (x - ((2)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (-1)
                      · refine ⟨3, (x - ((4)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega
                      · refine ⟨2, (x - ((6)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Y] <;> omega

theorem Z_surj {m x : Int} (hm : 1 ≤ m) (hx : InI (8*m) x) :
    ∃ (i : Fin 14) (u : Int), Valid m i u ∧ Z m i u = x := by
  unfold InI at hx
  by_cases hm2 : m % 2 = 0
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-7)*m + (-2)
      · refine ⟨3, (((-7)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (-2)
        · refine ⟨4, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (-2)
          · refine ⟨6, (((-5)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
          · by_cases hh3 : x ≤ (-1)*m + (-2)
            · refine ⟨2, (((-1)*m + (-2)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
            · by_cases hh4 : x ≤ (1)*m + (-2)
              · refine ⟨0, (x - ((-1)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
              · by_cases hh5 : x ≤ (2)*m + (-2)
                · refine ⟨8, (((2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                · by_cases hh6 : x ≤ (4)*m + (-2)
                  · refine ⟨1, (((4)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (0)
                    · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                    · by_cases hh8 : x ≤ (5)*m + (0)
                      · refine ⟨11, (x - ((4)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                      · by_cases hh9 : x ≤ (6)*m + (0)
                        · refine ⟨12, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                        · by_cases hh10 : x ≤ (7)*m + (0)
                          · refine ⟨5, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                          · refine ⟨10, (x - ((7)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
    · by_cases hh0 : x ≤ (-7)*m + (-1)
      · refine ⟨3, (((-7)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (-1)
        · refine ⟨4, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (-1)
          · refine ⟨6, (((-5)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-1)
            · refine ⟨7, (x - ((-5)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
            · by_cases hh4 : x ≤ (-1)*m + (-1)
              · refine ⟨9, (x - ((-3)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
              · by_cases hh5 : x ≤ (1)*m + (-1)
                · refine ⟨0, (x - ((-1)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-1)
                  · refine ⟨8, (((2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (-1)
                    · refine ⟨1, (((4)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                    · by_cases hh8 : x ≤ (5)*m + (-1)
                      · refine ⟨11, (x - ((4)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                      · by_cases hh9 : x ≤ (6)*m + (-1)
                        · refine ⟨12, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                        · by_cases hh10 : x ≤ (7)*m + (-1)
                          · refine ⟨5, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                          · refine ⟨10, (x - ((7)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
  · by_cases hp : x % 2 = 0
    · by_cases hh0 : x ≤ (-7)*m + (-1)
      · refine ⟨3, (((-7)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (-2)
        · refine ⟨4, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (-1)
          · refine ⟨6, (((-5)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
          · by_cases hh3 : x ≤ (-3)*m + (-1)
            · refine ⟨7, (x - ((-5)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
            · by_cases hh4 : x ≤ (-1)*m + (-1)
              · refine ⟨9, (x - ((-3)*m + (1))) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
              · by_cases hh5 : x ≤ (1)*m + (-1)
                · refine ⟨0, (x - ((-1)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                · by_cases hh6 : x ≤ (2)*m + (-2)
                  · refine ⟨8, (((2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                  · by_cases hh7 : x ≤ (4)*m + (-2)
                    · refine ⟨1, (((4)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                    · by_cases hh8 : x ≤ (4)*m + (0)
                      · refine ⟨13, 0, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                      · by_cases hh9 : x ≤ (5)*m + (-1)
                        · refine ⟨11, (x - ((4)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                        · by_cases hh10 : x ≤ (6)*m + (0)
                          · refine ⟨12, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                          · by_cases hh11 : x ≤ (7)*m + (-1)
                            · refine ⟨5, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                            · refine ⟨10, (x - ((7)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
    · by_cases hh0 : x ≤ (-7)*m + (-2)
      · refine ⟨3, (((-7)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
      · by_cases hh1 : x ≤ (-6)*m + (-1)
        · refine ⟨4, (((-6)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
        · by_cases hh2 : x ≤ (-5)*m + (-2)
          · refine ⟨6, (((-5)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
          · by_cases hh3 : x ≤ (-1)*m + (-2)
            · refine ⟨2, (((-1)*m + (-2)) - x) / 2, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
            · by_cases hh4 : x ≤ (1)*m + (-2)
              · refine ⟨0, (x - ((-1)*m + (0))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
              · by_cases hh5 : x ≤ (2)*m + (-1)
                · refine ⟨8, (((2)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                · by_cases hh6 : x ≤ (4)*m + (-1)
                  · refine ⟨1, (((4)*m + (-1)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                  · by_cases hh7 : x ≤ (5)*m + (0)
                    · refine ⟨11, (x - ((4)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                    · by_cases hh8 : x ≤ (6)*m + (-1)
                      · refine ⟨12, (((6)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                      · by_cases hh9 : x ≤ (7)*m + (0)
                        · refine ⟨5, (((7)*m + (0)) - x) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega
                        · refine ⟨10, (x - ((7)*m + (1))) / 1, ?_, ?_⟩ <;> simp [Valid,len,Z] <;> omega

-- Each valid parameter is one zero-sum row of a perfect matching.
def R (m x y : Int) : Prop := ∃ i u, Valid m i u ∧ X m i u = x ∧ Y m i u = y

theorem R_perfect {m : Int} (hm : 1 ≤ m) : Perfect (8*m) (R m) := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro x y h
    obtain ⟨i,u,hu,rx,ry⟩ := h
    obtain ⟨a,b,c,he⟩ := coord_range_sum hm hu
    rw [← rx,← ry]
    refine ⟨a,b,?_⟩
    unfold InI at c
    unfold ThreeTradeBase81.InI
    omega
  · intro x hx
    obtain ⟨i,u,hu,he⟩ := X_surj hm hx
    exact ⟨Y m i u,i,u,hu,he,rfl⟩
  · intro y hy
    obtain ⟨i,u,hu,he⟩ := Y_surj hm hy
    exact ⟨X m i u,i,u,hu,rfl,he⟩
  · intro s hs
    have hs' : InI (8*m) (-s) := by unfold ThreeTradeBase81.InI at hs; unfold InI; omega
    obtain ⟨i,u,hu,he⟩ := Z_surj hm hs'
    refine ⟨X m i u,Y m i u,⟨i,u,hu,rfl,rfl⟩,?_⟩
    have hz := (coord_range_sum hm hu).2.2.2
    omega
  · intro x y z h h'
    obtain ⟨i,u,hu,rx,ry⟩ := h
    obtain ⟨j,v,hv,rx',rz⟩ := h'
    obtain ⟨rfl,rfl⟩ := X_inj hm hu hv (rx.trans rx'.symm)
    exact ry.symm.trans rz
  · intro x y z h h'
    obtain ⟨i,u,hu,rx,ry⟩ := h
    obtain ⟨j,v,hv,rz,ry'⟩ := h'
    obtain ⟨rfl,rfl⟩ := Y_inj hm hu hv (ry.trans ry'.symm)
    exact rx.symm.trans rz
  · intro x y z w h h' he
    obtain ⟨i,u,hu,rx,ry⟩ := h
    obtain ⟨j,v,hv,rz,rw⟩ := h'
    have hz := (coord_range_sum hm hu).2.2.2
    have hz' := (coord_range_sum hm hv).2.2.2
    obtain ⟨rfl,rfl⟩ := Z_inj hm hu hv (by omega)
    exact rx.symm.trans rz

noncomputable def base {m : Int} (hm : 1 ≤ m) : Int → Int := selectP (R_perfect hm)

theorem base_at {m : Int} (hm : 1 ≤ m) {i : Fin 14} {u : Int} (hu : Valid m i u) :
    base hm (X m i u) = Y m i u := by
  exact select_eq (R_perfect hm) (show R m (X m i u) (Y m i u) from ⟨i,u,hu,rfl,rfl⟩)

theorem base_additive {m : Int} (hm : 1 ≤ m) : Additive (8*m) (base hm) :=
  select_additive (R_perfect hm)

-- A partial 3-partite integer matching in the parameter interval [0,2m-1].
def Good (m : Int) (S : Int → Int → Prop) : Prop :=
  (∀ u v, S u v → 0 ≤ u ∧ u < 2*m ∧ 0 ≤ v ∧ v < 2*m ∧ 0 ≤ v-u+m ∧ v-u+m < 2*m) ∧
  (∀ u v u' v', S u v → S u' v' → (u=u' ∨ v=v' ∨ v-u=v'-u') → u=u' ∧ v=v')

abbrev Key (S : Int → Int → Prop) := {p : Int × Int // S p.1 p.2}

def idx (i : Fin 3) : Fin 14 := ⟨i.val,by omega⟩

def par {m : Int} {S : Int → Int → Prop} (k : Key S) (i : Fin 3) : Int :=
  if i=0 then k.val.1 else if i=1 then k.val.2 else k.val.2-k.val.1+m

def row (m : Int) {S : Int → Int → Prop} (q : Key S × Fin 3) : Int := X m (idx q.2) (par (m:=m) q.1 q.2)
def col (m : Int) {S : Int → Int → Prop} (q : Key S × Fin 3) : Int := Y m (idx q.2) (par (m:=m) q.1 q.2)

theorem par_valid {m : Int} {S : Int → Int → Prop} (hg : Good m S) (k : Key S) (i : Fin 3) :
    Valid m (idx i) (par (m:=m) k i) := by
  have hk := hg.1 k.val.1 k.val.2 k.property
  rcases cases3 i with h|h|h <;> subst i <;> simp [Valid,len,idx,par] <;> omega

theorem row_inj {m : Int} (hm : 1 ≤ m) {S : Int → Int → Prop} (hg : Good m S) (a b : Key S × Fin 3)
    (he : row m a = row m b) : a=b := by
  obtain ⟨k,i⟩ := a; obtain ⟨l,j⟩ := b
  obtain ⟨hh,hp⟩ := X_inj hm (par_valid hg k i) (par_valid hg l j) he
  have hij : i=j := by
    apply Fin.ext
    exact congrArg (fun a : Fin 14 => a.val) hh
  subst j
  have hkl : k=l := by
    apply Subtype.ext
    have hk : k.val.1 = l.val.1 ∧ k.val.2 = l.val.2 := by
      apply hg.2 _ _ _ _ k.property l.property
      rcases cases3 i with h|h|h <;> subst i <;> simp [par] at hp <;> omega
    exact Prod.ext hk.1 hk.2
  subst l
  rfl

theorem row_mem {m : Int} (hm : 1 ≤ m) {S : Int → Int → Prop} (hg : Good m S) (q : Key S × Fin 3) : InI (8*m) (row m q) :=
  (coord_range_sum hm (par_valid hg q.1 q.2)).1

theorem row_col_trade {m : Int} {S : Int → Int → Prop} (k : Key S) (i : Fin 3) :
    row m (k,i) + col m (k,nxt i) = row m (k,prv i) + col m (k,prv i) := by
  rcases cases3 i with h|h|h <;> subst i <;> simp [row,col,idx,par,nxt,prv,X,Y] <;> omega

noncomputable def out {m : Int} (hm : 1 ≤ m) (S : Int → Int → Prop) : Int → Int :=
  base hm ∘ spin (row (S:=S) m) nxt

theorem out_additive {m : Int} (hm : 1 ≤ m) {S : Int → Int → Prop} (hg : Good m S) : Additive (8*m) (out hm S) := by
  apply trade_preserves (row_inj hm hg) (row_mem hm hg) (base_additive hm)
  intro k i
  have h1 : base hm (row m (k,nxt i)) = col m (k,nxt i) := base_at hm (par_valid hg k (nxt i))
  have h2 : base hm (row m (k,prv i)) = col m (k,prv i) := base_at hm (par_valid hg k (prv i))
  rw [h1,h2]
  exact row_col_trade k i

theorem out_selected {m : Int} (hm : 1 ≤ m) {S : Int → Int → Prop} (hg : Good m S) {u v : Int} (hs : S u v) :
    out hm S (X m 0 u) = Y m 1 v := by
  let k : Key S := ⟨(u,v),hs⟩
  have hx : row m (k,0) = X m 0 u := by simp [row,idx,par,k]
  have hy : col m (k,nxt 0) = Y m 1 v := by simp [col,idx,par,nxt,k]
  rw [← hx,← hy]
  change base hm (spin (row m) nxt (row m (k,0))) = col m (k,nxt 0)
  rw [spin_at (row_inj hm hg)]
  exact base_at hm (par_valid hg k (nxt 0))

theorem out_unselected {m : Int} (hm : 1 ≤ m) {S : Int → Int → Prop} (hg : Good m S) {u : Int} (hu : Valid m 0 u)
    (hn : ¬ ∃ v, S u v) : out hm S (X m 0 u) = Y m 0 u := by
  have hx : ¬ ∃ q : Key S × Fin 3, row m q = X m 0 u := by
    intro h
    obtain ⟨⟨k,i⟩,he⟩ := h
    obtain ⟨hi,hp⟩ := X_inj hm (par_valid hg k i) hu he
    have hi0 : i=0 := by apply Fin.ext; exact congrArg (fun a : Fin 14 => a.val) hi
    subst i
    simp [par] at hp
    apply hn
    exact ⟨k.val.2, hp ▸ k.property⟩
  change base hm (spin (row (S:=S) m) nxt (X m 0 u)) = Y m 0 u
  rw [spin_out nxt hx]
  exact base_at hm hu

theorem out_recovers {m : Int} (hm : 1 ≤ m) {S T : Int → Int → Prop} (hs : Good m S) (ht : Good m T)
    (he : ∀ x, InI (8*m) x → out hm S x = out hm T x) : ∀ u v, S u v ↔ T u v := by
  have incl (A B : Int → Int → Prop) (ha : Good m A) (hb : Good m B)
      (heq : ∀ x, InI (8*m) x → out hm A x = out hm B x) : ∀ u v, A u v → B u v := by
    intro u v huv
    have h := ha.1 u v huv
    have hu : Valid m 0 u := by simp [Valid,len]; omega
    have hv : Valid m 1 v := by simp [Valid,len]; omega
    have hx := (coord_range_sum hm hu).1
    have hh := heq (X m 0 u) hx
    rw [out_selected hm ha huv] at hh
    classical
    by_cases hsel : ∃ w, B u w
    · obtain ⟨w,hw⟩ := hsel
      have hwv : Valid m 1 w := by have := hb.1 u w hw; simp [Valid,len]; omega
      rw [out_selected hm hb hw] at hh
      obtain ⟨_,rfl⟩ := Y_inj hm hv hwv hh
      exact hw
    · rw [out_unselected hm hb hu hsel] at hh
      have hbad := (Y_inj hm hv hu hh).1
      omega
  intro u v
  exact ⟨incl S T hs ht he u v,incl T S ht hs (fun x hx => (he x hx).symm) u v⟩

#print axioms R_perfect
#print axioms out_additive
#print axioms out_recovers
end AffineTrade81
