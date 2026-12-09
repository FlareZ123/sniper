import Std

def rhoGap (x y : Nat) : Int :=
  if x > 5 then 0
  else if 3 ≤ x ∧ 6 ≤ x+y then -1
  else if (x = 2 ∧ y = 1) ∨ x = 1 then 1
  else 0

def deltaGap (x y z : Nat) : Int :=
  rhoGap y z - rhoGap (x+y) z + rhoGap x (y+z) - rhoGap x y

theorem rho_clip (x y : Nat) :
    rhoGap x y = rhoGap (min x 6) (min y 6) := by
  unfold rhoGap
  split <;> split <;> try omega
  all_goals repeat' first | split | omega

theorem min_add_clip (x y : Nat) :
    min (x+y) 6 = min (min x 6 + min y 6) 6 := by omega

theorem rho_clip_left_sum (x y z : Nat) :
    rhoGap (x+y) z = rhoGap (min x 6 + min y 6) (min z 6) := by
  calc
    _ = rhoGap (min (x+y) 6) (min z 6) := rho_clip _ _
    _ = rhoGap (min (min x 6 + min y 6) 6) (min (min z 6) 6) := by
      rw [min_add_clip]; simp
    _ = _ := (rho_clip _ _).symm

theorem rho_clip_right_sum (x y z : Nat) :
    rhoGap x (y+z) = rhoGap (min x 6) (min y 6 + min z 6) := by
  calc
    _ = rhoGap (min x 6) (min (y+z) 6) := rho_clip _ _
    _ = rhoGap (min (min x 6) 6) (min (min y 6 + min z 6) 6) := by
      rw [min_add_clip]; simp
    _ = _ := (rho_clip _ _).symm

theorem delta_clip (x y z : Nat) :
    deltaGap x y z = deltaGap (min x 6) (min y 6) (min z 6) := by
  unfold deltaGap
  rw [rho_clip_left_sum x y z, rho_clip_right_sum x y z]
  rw [rho_clip y z, rho_clip x y]

theorem finite_good : ∀ x y z : Fin 6,
    -1 ≤ deltaGap (x.val+1) (y.val+1) (z.val+1) ∧
    deltaGap (x.val+1) (y.val+1) (z.val+1) ≤ 1 := by decide

theorem cochain_good (x y z : Nat) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    -1 ≤ deltaGap x y z ∧ deltaGap x y z ≤ 1 := by
  rw [delta_clip]
  let a : Fin 6 := ⟨min x 6 - 1, by omega⟩
  let b : Fin 6 := ⟨min y 6 - 1, by omega⟩
  let c : Fin 6 := ⟨min z 6 - 1, by omega⟩
  have ha : a.val+1 = min x 6 := by dsimp [a]; omega
  have hb : b.val+1 = min y 6 := by dsimp [b]; omega
  have hc : c.val+1 = min z 6 := by dsimp [c]; omega
  simpa only [ha,hb,hc] using finite_good a b c

#print axioms cochain_good
