import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace MacroArithmetic26

def tile (x y z : Nat) : Prop :=
  4*x+3*y+2*z=36 ∧ (y=0 ∧ 3≤x ∨ 4≤y ∧ y%2=0)

instance (x y z : Nat) : Decidable (tile x y z) := by unfold tile; infer_instance

def menu : List (Nat × Nat × Nat) := [(3, 0, 12), (4, 0, 10), (5, 0, 8), (6, 0, 6), (7, 0, 4), (8, 0, 2), (9, 0, 0), (0, 4, 12), (1, 4, 10), (2, 4, 8), (3, 4, 6), (4, 4, 4), (5, 4, 2), (6, 4, 0), (0, 6, 9), (1, 6, 7), (2, 6, 5), (3, 6, 3), (4, 6, 1), (0, 8, 6), (1, 8, 4), (2, 8, 2), (3, 8, 0), (0, 10, 3), (1, 10, 1), (0, 12, 0)]

theorem menu_sound : ∀ t ∈ menu, tile t.1 t.2.1 t.2.2 := by
  have h : menu.all (fun t => decide (tile t.1 t.2.1 t.2.2)) = true := by decide
  intro t ht
  exact of_decide_eq_true (List.all_eq_true.mp h t ht)

def ok (e a p : Nat) (t : Nat × Nat × Nat) : Bool :=
  t.1 < e && t.2.1 ≤ a && t.2.2 ≤ p && p ≤ t.2.2+4

theorem small : ∀ e : Fin 10, ∀ a : Fin 12, ∀ p : Fin 12,
  1≤e.val → a.val%2=0 → 48≤4*e.val+3*a.val+2*p.val →
  menu.any (ok e.val a.val p.val) = true := by decide

theorem reduce (M e a p : Nat) (hM : 16≤M) (he : 1≤e) (ha : a%2=0)
    (hB : M≤4*e+3*a) (hN : 3*M≤4*e+3*a+2*p) :
    (e=3 ∧ a=2 ∧ M≤18 ∧ 12≤p) ∨ ∃ x y z : Nat,
    tile x y z ∧ x<e ∧ y≤a ∧ z≤p ∧ M+4*x+3*y≤4*e+3*a+12 := by
  by_cases hp : 12≤p
  · by_cases hx : 4≤e
    · right; exact ⟨3,0,12,by decide,by omega,by omega,by omega,by omega⟩
    · by_cases hy : 4≤a
      · right; exact ⟨0,4,12,by decide,by omega,by omega,by omega,by omega⟩
      · left; omega
  · have aux : ∀ x y z : Nat, tile x y z → x<e → y≤a → z≤p → p≤z+4 →
      ∃ x y z : Nat, tile x y z ∧ x<e ∧ y≤a ∧ z≤p ∧ M+4*x+3*y≤4*e+3*a+12 := by
        intro x y z ht hx hy hz hpz
        have hs := ht.1
        exact ⟨x,y,z,ht,hx,hy,hz,by omega⟩
    right
    by_cases hE : 10≤e
    · apply aux (9-p/2) 0 (2*(p/2))
      · unfold tile; omega
      · omega
      · omega
      · omega
      · omega
    · by_cases hA : 12≤a
      · apply aux 0 (12-2*(p/3)) (3*(p/3))
        · unfold tile; omega
        · omega
        · omega
        · omega
        · omega
      · have h48 : 48≤4*e+3*a+2*p := by omega
        have hb := small ⟨e,by omega⟩ ⟨a,by omega⟩ ⟨p,by omega⟩ he ha h48
        obtain ⟨t,hm,ht⟩ := List.any_eq_true.mp hb
        have hh := menu_sound t hm
        unfold ok at ht
        simp only [Bool.and_eq_true, decide_eq_true_eq] at ht
        exact aux t.1 t.2.1 t.2.2 hh ht.1.1.1 ht.1.1.2 ht.1.2 ht.2
end MacroArithmetic26
#print axioms MacroArithmetic26.reduce
