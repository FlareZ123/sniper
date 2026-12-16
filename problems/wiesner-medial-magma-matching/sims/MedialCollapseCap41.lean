import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true
namespace MedialCollapseCap41

def choose2 (x : Nat) : Nat := x*(x-1)/2

def balance (x q : Nat) : Nat := q*choose2 (x/q)+(x%q)*(x/q)

def gridWeight (s t : Nat) : Nat :=
  ((List.range (2*s-1)).foldl (fun (st : Nat × Nat) d =>
    let c := min st.1 (min (d+1) (2*s-1-d))
    (st.1-c, st.2+d*c)) (t,0)).2

def gridClass (s q T : Nat) : Nat :=
  let t := T/q
  let r := T%q
  (q-r)*gridWeight s t+r*gridWeight s (t+1)

def lhs (m b k : Nat) : Nat :=
  let p := m-b
  let a := m+1
  let q := p/b
  let r := p%b
  (gridClass a p (a*a-k*k)+gridClass a b (k*k)+1)/2 +
  (b-r)*balance a q+r*balance a (q+1)

def rhs (m b : Nat) : Nat := b*choose2 (m+1)

theorem row2 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 2 → 1 ≤ k.val → k.val ≤ 3 →
    rhs 2 b.val < lhs 2 b.val k.val := by decide

theorem row3 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 3 → 1 ≤ k.val → k.val ≤ 4 →
    rhs 3 b.val < lhs 3 b.val k.val := by decide

theorem row4 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 4 → 1 ≤ k.val → k.val ≤ 5 →
    rhs 4 b.val < lhs 4 b.val k.val := by decide

theorem row5 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 5 → 1 ≤ k.val → k.val ≤ 6 →
    rhs 5 b.val < lhs 5 b.val k.val := by decide

theorem row6 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 6 → 1 ≤ k.val → k.val ≤ 7 →
    rhs 6 b.val < lhs 6 b.val k.val := by decide

theorem row7 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 7 → 1 ≤ k.val → k.val ≤ 8 →
    rhs 7 b.val < lhs 7 b.val k.val := by decide

theorem row8 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 8 → 1 ≤ k.val → k.val ≤ 9 →
    rhs 8 b.val < lhs 8 b.val k.val := by decide

theorem row9 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 9 → 1 ≤ k.val → k.val ≤ 10 →
    rhs 9 b.val < lhs 9 b.val k.val := by decide

theorem row10 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 10 → 1 ≤ k.val → k.val ≤ 11 →
    rhs 10 b.val < lhs 10 b.val k.val := by decide

theorem row11 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 11 → 1 ≤ k.val → k.val ≤ 12 →
    rhs 11 b.val < lhs 11 b.val k.val := by decide

theorem row12 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 12 → 1 ≤ k.val → k.val ≤ 13 →
    rhs 12 b.val < lhs 12 b.val k.val := by decide

theorem row13 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 13 → 1 ≤ k.val → k.val ≤ 14 →
    rhs 13 b.val < lhs 13 b.val k.val := by decide

theorem row14 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 14 → 1 ≤ k.val → k.val ≤ 15 →
    rhs 14 b.val < lhs 14 b.val k.val := by decide

theorem row15 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 15 → 1 ≤ k.val → k.val ≤ 16 →
    rhs 15 b.val < lhs 15 b.val k.val := by decide

theorem row16 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 16 → 1 ≤ k.val → k.val ≤ 17 →
    rhs 16 b.val < lhs 16 b.val k.val := by decide

theorem row17 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 17 → 1 ≤ k.val → k.val ≤ 18 →
    rhs 17 b.val < lhs 17 b.val k.val := by decide

theorem row18 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 18 → 1 ≤ k.val → k.val ≤ 19 →
    rhs 18 b.val < lhs 18 b.val k.val := by decide

theorem row19 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 19 → 1 ≤ k.val → k.val ≤ 20 →
    rhs 19 b.val < lhs 19 b.val k.val := by decide

theorem row20 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 20 → 1 ≤ k.val → k.val ≤ 21 →
    rhs 20 b.val < lhs 20 b.val k.val := by decide

theorem row21 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 21 → 1 ≤ k.val → k.val ≤ 22 →
    rhs 21 b.val < lhs 21 b.val k.val := by decide

theorem row22 : ∀ b : Fin 23, ∀ k : Fin 24,
    1 ≤ b.val → 2*b.val ≤ 22 → 1 ≤ k.val → k.val ≤ 23 →
    rhs 22 b.val < lhs 22 b.val k.val := by decide

theorem maximalStrictANDExcluded (m b : Fin 23) (k : Fin 24)
    (hm : 2 ≤ m.val) (hb : 1 ≤ b.val) (h2b : 2*b.val ≤ m.val)
    (hk : 1 ≤ k.val) (hka : k.val ≤ m.val+1) :
    rhs m.val b.val < lhs m.val b.val k.val := by
  have h : m.val = 2 ∨ m.val = 3 ∨ m.val = 4 ∨ m.val = 5 ∨ m.val = 6 ∨ m.val = 7 ∨ m.val = 8 ∨ m.val = 9 ∨ m.val = 10 ∨ m.val = 11 ∨ m.val = 12 ∨ m.val = 13 ∨ m.val = 14 ∨ m.val = 15 ∨ m.val = 16 ∨ m.val = 17 ∨ m.val = 18 ∨ m.val = 19 ∨ m.val = 20 ∨ m.val = 21 ∨ m.val = 22 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · rw [h]; exact row2 b k hb (by omega) hk (by omega)
  · rw [h]; exact row3 b k hb (by omega) hk (by omega)
  · rw [h]; exact row4 b k hb (by omega) hk (by omega)
  · rw [h]; exact row5 b k hb (by omega) hk (by omega)
  · rw [h]; exact row6 b k hb (by omega) hk (by omega)
  · rw [h]; exact row7 b k hb (by omega) hk (by omega)
  · rw [h]; exact row8 b k hb (by omega) hk (by omega)
  · rw [h]; exact row9 b k hb (by omega) hk (by omega)
  · rw [h]; exact row10 b k hb (by omega) hk (by omega)
  · rw [h]; exact row11 b k hb (by omega) hk (by omega)
  · rw [h]; exact row12 b k hb (by omega) hk (by omega)
  · rw [h]; exact row13 b k hb (by omega) hk (by omega)
  · rw [h]; exact row14 b k hb (by omega) hk (by omega)
  · rw [h]; exact row15 b k hb (by omega) hk (by omega)
  · rw [h]; exact row16 b k hb (by omega) hk (by omega)
  · rw [h]; exact row17 b k hb (by omega) hk (by omega)
  · rw [h]; exact row18 b k hb (by omega) hk (by omega)
  · rw [h]; exact row19 b k hb (by omega) hk (by omega)
  · rw [h]; exact row20 b k hb (by omega) hk (by omega)
  · rw [h]; exact row21 b k hb (by omega) hk (by omega)
  · rw [h]; exact row22 b k hb (by omega) hk (by omega)

#print axioms maximalStrictANDExcluded
end MedialCollapseCap41
