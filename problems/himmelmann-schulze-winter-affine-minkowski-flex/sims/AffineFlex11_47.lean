import Std

namespace AffineFlex11_47

def pts : Array (Array Int) := #[#[0, 0, 0, 0], #[0, 0, 1, 1], #[0, 0, 2, 0], #[0, 1, 0, 0], #[0, 1, 1, 0], #[0, 1, 1, 1], #[1, 0, 0, 0], #[1, 0, 1, 0], #[1, 0, 0, 1], #[1, 1, 0, 0], #[1, 1, 0, 1]]
def p (i k : Nat) : Int := (pts[i]!)[k]!

def edges : List (Nat × Nat) := [(0,1), (0,2), (0,3), (0,6), (0,8), (1,2), (1,5), (1,8), (2,4), (2,5), (2,7), (3,4), (3,5), (3,9), (3,10), (4,5), (4,9), (5,10), (6,7), (6,8), (6,9), (7,8), (7,9), (7,10), (8,10), (9,10)]

def normals : Array (Array Int) := #[#[-1, 0, -1, 1], #[-1, 0, 0, 0], #[0, -1, 0, 0], #[0, 0, -1, 0], #[0, 0, 0, -1], #[0, 1, 0, 0], #[1, 0, 0, 0], #[1, 0, 1, 1], #[1, 1, 1, 0]]
def heights : Array Int := #[0, 0, 0, 0, 0, 1, 1, 2, 2]
def dot (i a : Nat) : Int := (List.range 4).foldl (fun s k => s + (normals[a]!)[k]! * p i k) 0
def eqs (a i : Nat) : Bool := dot i a == heights[a]!
def faces (i j : Nat) : List Nat := (List.range normals.size).filter (fun a => eqs a i && eqs a j)
def common (i j : Nat) : List Nat := (List.range pts.size).filter (fun k => (faces i j).all (fun a => eqs a k))
theorem supporting : (List.range normals.size).all (fun a => (List.range pts.size).all (fun i => dot i a <= heights[a]!)) = true := by decide +kernel
theorem each_exposed : (List.range pts.size).all (fun i => common i i == [i]) = true := by decide +kernel
theorem listed_edges_exposed : edges.all (fun e => common e.1 e.2 == [e.1,e.2]) = true := by decide +kernel
def pairs : List (Nat × Nat) := (List.range pts.size).flatMap (fun i => ((List.range pts.size).filter (i < ·)).map (i, ·))
def diagonal (i j : Nat) : Bool := p i 0 != p j 0 && p i 1 != p j 1
def witness (i j a b c d : Nat) : Bool := (p a 0 == p i 0 && p a 1 == p j 1) && (p b 0 == p j 0 && p b 1 == p i 1) && (p c 0 == p i 0 && p c 1 == p j 1) && (p d 0 == p j 0 && p d 1 == p i 1) && (List.range 4).all (fun k => 2 * (p i k + p j k) == p a k + p b k + p c k + p d k)
def witnesses : List (Nat × Nat × Nat × Nat × Nat × Nat) := [(0,9,3,6,3,6), (0,10,3,8,3,8), (1,9,3,7,5,8), (1,10,5,8,5,8), (2,9,4,7,4,7), (2,10,5,7,5,7), (3,6,0,9,0,9), (3,7,0,9,2,9), (3,8,0,10,0,10), (4,6,0,9,2,9), (4,7,2,9,2,9), (4,8,0,10,2,10), (5,6,0,10,2,10), (5,7,2,10,2,10), (5,8,1,10,1,10)]
theorem all_diagonal_midpoints : (pairs.filter (fun e => diagonal e.1 e.2)).all (fun e => witnesses.any (fun w => e.1 == w.1 && e.2 == w.2.1 && witness w.1 w.2.1 w.2.2.1 w.2.2.2.1 w.2.2.2.2.1 w.2.2.2.2.2)) = true := by decide +kernel

def pr (i k : Nat) : Rat := (p i k : Rat)
def parallel (q : Nat → Nat → Rat) : Prop := ∀ (i j : Nat), (i,j) ∈ edges → ∀ k l : Nat, k < 4 → l < 4 → (pr j k - pr i k) * (q j l - q i l) = (pr j l - pr i l) * (q j k - q i k)

def edgeParallel (q : Nat → Nat → Rat) (i j : Nat) : Prop := ∀ k l : Nat, k < 4 → l < 4 → (pr j k - pr i k) * (q j l - q i l) = (pr j l - pr i l) * (q j k - q i k)

theorem step6 (q : Nat → Nat → Rat) (lam : Rat) (hl : lam = q 6 0 - q 0 0) (h : edgeParallel q 0 6) : q 6 0 = q 0 0 + lam * (1 : Rat) ∧ q 6 1 = q 0 1 + lam * (0 : Rat) ∧ q 6 2 = q 0 2 + lam * (0 : Rat) ∧ q 6 3 = q 0 3 + lam * (0 : Rat) := by
  have h_1 := h 0 1 (by decide) (by decide)
  have ch_1 : pr 6 1 - pr 0 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 6 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_2 := h 0 2 (by decide) (by decide)
  have ch_2 : pr 6 2 - pr 0 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 6 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 0 3 (by decide) (by decide)
  have ch_3 : pr 6 3 - pr 0 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 6 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  repeat
    first | constructor | grind

theorem step8 (q : Nat → Nat → Rat) (lam : Rat) (v0 : q 0 0 = q 0 0 + lam * (0 : Rat) ∧ q 0 1 = q 0 1 + lam * (0 : Rat) ∧ q 0 2 = q 0 2 + lam * (0 : Rat) ∧ q 0 3 = q 0 3 + lam * (0 : Rat)) (v6 : q 6 0 = q 0 0 + lam * (1 : Rat) ∧ q 6 1 = q 0 1 + lam * (0 : Rat) ∧ q 6 2 = q 0 2 + lam * (0 : Rat) ∧ q 6 3 = q 0 3 + lam * (0 : Rat)) (h : edgeParallel q 0 8) (e : edgeParallel q 6 8) : q 8 0 = q 0 0 + lam * (1 : Rat) ∧ q 8 1 = q 0 1 + lam * (0 : Rat) ∧ q 8 2 = q 0 2 + lam * (0 : Rat) ∧ q 8 3 = q 0 3 + lam * (1 : Rat) := by
  have h_1 := h 0 1 (by decide) (by decide)
  have ch_1 : pr 8 1 - pr 0 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 8 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_2 := h 0 2 (by decide) (by decide)
  have ch_2 : pr 8 2 - pr 0 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 8 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 0 3 (by decide) (by decide)
  have ch_3 : pr 8 3 - pr 0 3 = (1 : Rat) := by decide +kernel
  have dh_3 : pr 8 0 - pr 0 0 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 3 0 (by decide) (by decide)
  have ce_0 : pr 8 0 - pr 6 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 8 3 - pr 6 3 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_1 := e 3 1 (by decide) (by decide)
  have ce_1 : pr 8 1 - pr 6 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 8 3 - pr 6 3 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_2 := e 3 2 (by decide) (by decide)
  have ce_2 : pr 8 2 - pr 6 2 = (0 : Rat) := by decide +kernel
  have de_2 : pr 8 3 - pr 6 3 = (1 : Rat) := by decide +kernel
  rw [ce_2,de_2] at e_2
  clear ce_2 de_2
  clear e
  rcases v0 with ⟨g0_0, g0_1, g0_2, g0_3⟩
  rcases v6 with ⟨g6_0, g6_1, g6_2, g6_3⟩
  repeat
    first | constructor | grind

theorem step1 (q : Nat → Nat → Rat) (lam : Rat) (v0 : q 0 0 = q 0 0 + lam * (0 : Rat) ∧ q 0 1 = q 0 1 + lam * (0 : Rat) ∧ q 0 2 = q 0 2 + lam * (0 : Rat) ∧ q 0 3 = q 0 3 + lam * (0 : Rat)) (v8 : q 8 0 = q 0 0 + lam * (1 : Rat) ∧ q 8 1 = q 0 1 + lam * (0 : Rat) ∧ q 8 2 = q 0 2 + lam * (0 : Rat) ∧ q 8 3 = q 0 3 + lam * (1 : Rat)) (h : edgeParallel q 0 1) (e : edgeParallel q 1 8) : q 1 0 = q 0 0 + lam * (0 : Rat) ∧ q 1 1 = q 0 1 + lam * (0 : Rat) ∧ q 1 2 = q 0 2 + lam * (1 : Rat) ∧ q 1 3 = q 0 3 + lam * (1 : Rat) := by
  have h_0 := h 2 0 (by decide) (by decide)
  have ch_0 : pr 1 0 - pr 0 0 = (0 : Rat) := by decide +kernel
  have dh_0 : pr 1 2 - pr 0 2 = (1 : Rat) := by decide +kernel
  rw [ch_0,dh_0] at h_0
  clear ch_0 dh_0
  have h_1 := h 2 1 (by decide) (by decide)
  have ch_1 : pr 1 1 - pr 0 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 1 2 - pr 0 2 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_3 := h 2 3 (by decide) (by decide)
  have ch_3 : pr 1 3 - pr 0 3 = (1 : Rat) := by decide +kernel
  have dh_3 : pr 1 2 - pr 0 2 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_1 := e 0 1 (by decide) (by decide)
  have ce_1 : pr 8 1 - pr 1 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 8 0 - pr 1 0 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_2 := e 0 2 (by decide) (by decide)
  have ce_2 : pr 8 2 - pr 1 2 = (-1 : Rat) := by decide +kernel
  have de_2 : pr 8 0 - pr 1 0 = (1 : Rat) := by decide +kernel
  rw [ce_2,de_2] at e_2
  clear ce_2 de_2
  have e_3 := e 0 3 (by decide) (by decide)
  have ce_3 : pr 8 3 - pr 1 3 = (0 : Rat) := by decide +kernel
  have de_3 : pr 8 0 - pr 1 0 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v0 with ⟨g0_0, g0_1, g0_2, g0_3⟩
  rcases v8 with ⟨g8_0, g8_1, g8_2, g8_3⟩
  repeat
    first | constructor | grind

theorem step2 (q : Nat → Nat → Rat) (lam : Rat) (v0 : q 0 0 = q 0 0 + lam * (0 : Rat) ∧ q 0 1 = q 0 1 + lam * (0 : Rat) ∧ q 0 2 = q 0 2 + lam * (0 : Rat) ∧ q 0 3 = q 0 3 + lam * (0 : Rat)) (v1 : q 1 0 = q 0 0 + lam * (0 : Rat) ∧ q 1 1 = q 0 1 + lam * (0 : Rat) ∧ q 1 2 = q 0 2 + lam * (1 : Rat) ∧ q 1 3 = q 0 3 + lam * (1 : Rat)) (h : edgeParallel q 0 2) (e : edgeParallel q 1 2) : q 2 0 = q 0 0 + lam * (0 : Rat) ∧ q 2 1 = q 0 1 + lam * (0 : Rat) ∧ q 2 2 = q 0 2 + lam * (2 : Rat) ∧ q 2 3 = q 0 3 + lam * (0 : Rat) := by
  have h_0 := h 2 0 (by decide) (by decide)
  have ch_0 : pr 2 0 - pr 0 0 = (0 : Rat) := by decide +kernel
  have dh_0 : pr 2 2 - pr 0 2 = (2 : Rat) := by decide +kernel
  rw [ch_0,dh_0] at h_0
  clear ch_0 dh_0
  have h_1 := h 2 1 (by decide) (by decide)
  have ch_1 : pr 2 1 - pr 0 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 2 2 - pr 0 2 = (2 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_3 := h 2 3 (by decide) (by decide)
  have ch_3 : pr 2 3 - pr 0 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 2 2 - pr 0 2 = (2 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 2 0 (by decide) (by decide)
  have ce_0 : pr 2 0 - pr 1 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 2 2 - pr 1 2 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_1 := e 2 1 (by decide) (by decide)
  have ce_1 : pr 2 1 - pr 1 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 2 2 - pr 1 2 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_3 := e 2 3 (by decide) (by decide)
  have ce_3 : pr 2 3 - pr 1 3 = (-1 : Rat) := by decide +kernel
  have de_3 : pr 2 2 - pr 1 2 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v0 with ⟨g0_0, g0_1, g0_2, g0_3⟩
  rcases v1 with ⟨g1_0, g1_1, g1_2, g1_3⟩
  repeat
    first | constructor | grind

theorem step5 (q : Nat → Nat → Rat) (lam : Rat) (v1 : q 1 0 = q 0 0 + lam * (0 : Rat) ∧ q 1 1 = q 0 1 + lam * (0 : Rat) ∧ q 1 2 = q 0 2 + lam * (1 : Rat) ∧ q 1 3 = q 0 3 + lam * (1 : Rat)) (v2 : q 2 0 = q 0 0 + lam * (0 : Rat) ∧ q 2 1 = q 0 1 + lam * (0 : Rat) ∧ q 2 2 = q 0 2 + lam * (2 : Rat) ∧ q 2 3 = q 0 3 + lam * (0 : Rat)) (h : edgeParallel q 1 5) (e : edgeParallel q 2 5) : q 5 0 = q 0 0 + lam * (0 : Rat) ∧ q 5 1 = q 0 1 + lam * (1 : Rat) ∧ q 5 2 = q 0 2 + lam * (1 : Rat) ∧ q 5 3 = q 0 3 + lam * (1 : Rat) := by
  have h_0 := h 1 0 (by decide) (by decide)
  have ch_0 : pr 5 0 - pr 1 0 = (0 : Rat) := by decide +kernel
  have dh_0 : pr 5 1 - pr 1 1 = (1 : Rat) := by decide +kernel
  rw [ch_0,dh_0] at h_0
  clear ch_0 dh_0
  have h_2 := h 1 2 (by decide) (by decide)
  have ch_2 : pr 5 2 - pr 1 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 5 1 - pr 1 1 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 1 3 (by decide) (by decide)
  have ch_3 : pr 5 3 - pr 1 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 5 1 - pr 1 1 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 1 0 (by decide) (by decide)
  have ce_0 : pr 5 0 - pr 2 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 5 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_2 := e 1 2 (by decide) (by decide)
  have ce_2 : pr 5 2 - pr 2 2 = (-1 : Rat) := by decide +kernel
  have de_2 : pr 5 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ce_2,de_2] at e_2
  clear ce_2 de_2
  have e_3 := e 1 3 (by decide) (by decide)
  have ce_3 : pr 5 3 - pr 2 3 = (1 : Rat) := by decide +kernel
  have de_3 : pr 5 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v1 with ⟨g1_0, g1_1, g1_2, g1_3⟩
  rcases v2 with ⟨g2_0, g2_1, g2_2, g2_3⟩
  repeat
    first | constructor | grind

theorem step3 (q : Nat → Nat → Rat) (lam : Rat) (v0 : q 0 0 = q 0 0 + lam * (0 : Rat) ∧ q 0 1 = q 0 1 + lam * (0 : Rat) ∧ q 0 2 = q 0 2 + lam * (0 : Rat) ∧ q 0 3 = q 0 3 + lam * (0 : Rat)) (v5 : q 5 0 = q 0 0 + lam * (0 : Rat) ∧ q 5 1 = q 0 1 + lam * (1 : Rat) ∧ q 5 2 = q 0 2 + lam * (1 : Rat) ∧ q 5 3 = q 0 3 + lam * (1 : Rat)) (h : edgeParallel q 0 3) (e : edgeParallel q 3 5) : q 3 0 = q 0 0 + lam * (0 : Rat) ∧ q 3 1 = q 0 1 + lam * (1 : Rat) ∧ q 3 2 = q 0 2 + lam * (0 : Rat) ∧ q 3 3 = q 0 3 + lam * (0 : Rat) := by
  have h_0 := h 1 0 (by decide) (by decide)
  have ch_0 : pr 3 0 - pr 0 0 = (0 : Rat) := by decide +kernel
  have dh_0 : pr 3 1 - pr 0 1 = (1 : Rat) := by decide +kernel
  rw [ch_0,dh_0] at h_0
  clear ch_0 dh_0
  have h_2 := h 1 2 (by decide) (by decide)
  have ch_2 : pr 3 2 - pr 0 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 3 1 - pr 0 1 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 1 3 (by decide) (by decide)
  have ch_3 : pr 3 3 - pr 0 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 3 1 - pr 0 1 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 2 0 (by decide) (by decide)
  have ce_0 : pr 5 0 - pr 3 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 5 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_1 := e 2 1 (by decide) (by decide)
  have ce_1 : pr 5 1 - pr 3 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 5 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_3 := e 2 3 (by decide) (by decide)
  have ce_3 : pr 5 3 - pr 3 3 = (1 : Rat) := by decide +kernel
  have de_3 : pr 5 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v0 with ⟨g0_0, g0_1, g0_2, g0_3⟩
  rcases v5 with ⟨g5_0, g5_1, g5_2, g5_3⟩
  repeat
    first | constructor | grind

theorem step4 (q : Nat → Nat → Rat) (lam : Rat) (v2 : q 2 0 = q 0 0 + lam * (0 : Rat) ∧ q 2 1 = q 0 1 + lam * (0 : Rat) ∧ q 2 2 = q 0 2 + lam * (2 : Rat) ∧ q 2 3 = q 0 3 + lam * (0 : Rat)) (v3 : q 3 0 = q 0 0 + lam * (0 : Rat) ∧ q 3 1 = q 0 1 + lam * (1 : Rat) ∧ q 3 2 = q 0 2 + lam * (0 : Rat) ∧ q 3 3 = q 0 3 + lam * (0 : Rat)) (h : edgeParallel q 2 4) (e : edgeParallel q 3 4) : q 4 0 = q 0 0 + lam * (0 : Rat) ∧ q 4 1 = q 0 1 + lam * (1 : Rat) ∧ q 4 2 = q 0 2 + lam * (1 : Rat) ∧ q 4 3 = q 0 3 + lam * (0 : Rat) := by
  have h_0 := h 1 0 (by decide) (by decide)
  have ch_0 : pr 4 0 - pr 2 0 = (0 : Rat) := by decide +kernel
  have dh_0 : pr 4 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ch_0,dh_0] at h_0
  clear ch_0 dh_0
  have h_2 := h 1 2 (by decide) (by decide)
  have ch_2 : pr 4 2 - pr 2 2 = (-1 : Rat) := by decide +kernel
  have dh_2 : pr 4 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 1 3 (by decide) (by decide)
  have ch_3 : pr 4 3 - pr 2 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 4 1 - pr 2 1 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 2 0 (by decide) (by decide)
  have ce_0 : pr 4 0 - pr 3 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 4 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_1 := e 2 1 (by decide) (by decide)
  have ce_1 : pr 4 1 - pr 3 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 4 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_3 := e 2 3 (by decide) (by decide)
  have ce_3 : pr 4 3 - pr 3 3 = (0 : Rat) := by decide +kernel
  have de_3 : pr 4 2 - pr 3 2 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v2 with ⟨g2_0, g2_1, g2_2, g2_3⟩
  rcases v3 with ⟨g3_0, g3_1, g3_2, g3_3⟩
  repeat
    first | constructor | grind

theorem step7 (q : Nat → Nat → Rat) (lam : Rat) (v2 : q 2 0 = q 0 0 + lam * (0 : Rat) ∧ q 2 1 = q 0 1 + lam * (0 : Rat) ∧ q 2 2 = q 0 2 + lam * (2 : Rat) ∧ q 2 3 = q 0 3 + lam * (0 : Rat)) (v6 : q 6 0 = q 0 0 + lam * (1 : Rat) ∧ q 6 1 = q 0 1 + lam * (0 : Rat) ∧ q 6 2 = q 0 2 + lam * (0 : Rat) ∧ q 6 3 = q 0 3 + lam * (0 : Rat)) (h : edgeParallel q 2 7) (e : edgeParallel q 6 7) : q 7 0 = q 0 0 + lam * (1 : Rat) ∧ q 7 1 = q 0 1 + lam * (0 : Rat) ∧ q 7 2 = q 0 2 + lam * (1 : Rat) ∧ q 7 3 = q 0 3 + lam * (0 : Rat) := by
  have h_1 := h 0 1 (by decide) (by decide)
  have ch_1 : pr 7 1 - pr 2 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 7 0 - pr 2 0 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_2 := h 0 2 (by decide) (by decide)
  have ch_2 : pr 7 2 - pr 2 2 = (-1 : Rat) := by decide +kernel
  have dh_2 : pr 7 0 - pr 2 0 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 0 3 (by decide) (by decide)
  have ch_3 : pr 7 3 - pr 2 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 7 0 - pr 2 0 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_0 := e 2 0 (by decide) (by decide)
  have ce_0 : pr 7 0 - pr 6 0 = (0 : Rat) := by decide +kernel
  have de_0 : pr 7 2 - pr 6 2 = (1 : Rat) := by decide +kernel
  rw [ce_0,de_0] at e_0
  clear ce_0 de_0
  have e_1 := e 2 1 (by decide) (by decide)
  have ce_1 : pr 7 1 - pr 6 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 7 2 - pr 6 2 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_3 := e 2 3 (by decide) (by decide)
  have ce_3 : pr 7 3 - pr 6 3 = (0 : Rat) := by decide +kernel
  have de_3 : pr 7 2 - pr 6 2 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v2 with ⟨g2_0, g2_1, g2_2, g2_3⟩
  rcases v6 with ⟨g6_0, g6_1, g6_2, g6_3⟩
  repeat
    first | constructor | grind

theorem step9 (q : Nat → Nat → Rat) (lam : Rat) (v3 : q 3 0 = q 0 0 + lam * (0 : Rat) ∧ q 3 1 = q 0 1 + lam * (1 : Rat) ∧ q 3 2 = q 0 2 + lam * (0 : Rat) ∧ q 3 3 = q 0 3 + lam * (0 : Rat)) (v4 : q 4 0 = q 0 0 + lam * (0 : Rat) ∧ q 4 1 = q 0 1 + lam * (1 : Rat) ∧ q 4 2 = q 0 2 + lam * (1 : Rat) ∧ q 4 3 = q 0 3 + lam * (0 : Rat)) (h : edgeParallel q 3 9) (e : edgeParallel q 4 9) : q 9 0 = q 0 0 + lam * (1 : Rat) ∧ q 9 1 = q 0 1 + lam * (1 : Rat) ∧ q 9 2 = q 0 2 + lam * (0 : Rat) ∧ q 9 3 = q 0 3 + lam * (0 : Rat) := by
  have h_1 := h 0 1 (by decide) (by decide)
  have ch_1 : pr 9 1 - pr 3 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 9 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_2 := h 0 2 (by decide) (by decide)
  have ch_2 : pr 9 2 - pr 3 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 9 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 0 3 (by decide) (by decide)
  have ch_3 : pr 9 3 - pr 3 3 = (0 : Rat) := by decide +kernel
  have dh_3 : pr 9 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_1 := e 0 1 (by decide) (by decide)
  have ce_1 : pr 9 1 - pr 4 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 9 0 - pr 4 0 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_2 := e 0 2 (by decide) (by decide)
  have ce_2 : pr 9 2 - pr 4 2 = (-1 : Rat) := by decide +kernel
  have de_2 : pr 9 0 - pr 4 0 = (1 : Rat) := by decide +kernel
  rw [ce_2,de_2] at e_2
  clear ce_2 de_2
  have e_3 := e 0 3 (by decide) (by decide)
  have ce_3 : pr 9 3 - pr 4 3 = (0 : Rat) := by decide +kernel
  have de_3 : pr 9 0 - pr 4 0 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v3 with ⟨g3_0, g3_1, g3_2, g3_3⟩
  rcases v4 with ⟨g4_0, g4_1, g4_2, g4_3⟩
  repeat
    first | constructor | grind

theorem step10 (q : Nat → Nat → Rat) (lam : Rat) (v3 : q 3 0 = q 0 0 + lam * (0 : Rat) ∧ q 3 1 = q 0 1 + lam * (1 : Rat) ∧ q 3 2 = q 0 2 + lam * (0 : Rat) ∧ q 3 3 = q 0 3 + lam * (0 : Rat)) (v5 : q 5 0 = q 0 0 + lam * (0 : Rat) ∧ q 5 1 = q 0 1 + lam * (1 : Rat) ∧ q 5 2 = q 0 2 + lam * (1 : Rat) ∧ q 5 3 = q 0 3 + lam * (1 : Rat)) (h : edgeParallel q 3 10) (e : edgeParallel q 5 10) : q 10 0 = q 0 0 + lam * (1 : Rat) ∧ q 10 1 = q 0 1 + lam * (1 : Rat) ∧ q 10 2 = q 0 2 + lam * (0 : Rat) ∧ q 10 3 = q 0 3 + lam * (1 : Rat) := by
  have h_1 := h 0 1 (by decide) (by decide)
  have ch_1 : pr 10 1 - pr 3 1 = (0 : Rat) := by decide +kernel
  have dh_1 : pr 10 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_1,dh_1] at h_1
  clear ch_1 dh_1
  have h_2 := h 0 2 (by decide) (by decide)
  have ch_2 : pr 10 2 - pr 3 2 = (0 : Rat) := by decide +kernel
  have dh_2 : pr 10 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_2,dh_2] at h_2
  clear ch_2 dh_2
  have h_3 := h 0 3 (by decide) (by decide)
  have ch_3 : pr 10 3 - pr 3 3 = (1 : Rat) := by decide +kernel
  have dh_3 : pr 10 0 - pr 3 0 = (1 : Rat) := by decide +kernel
  rw [ch_3,dh_3] at h_3
  clear ch_3 dh_3
  clear h
  have e_1 := e 0 1 (by decide) (by decide)
  have ce_1 : pr 10 1 - pr 5 1 = (0 : Rat) := by decide +kernel
  have de_1 : pr 10 0 - pr 5 0 = (1 : Rat) := by decide +kernel
  rw [ce_1,de_1] at e_1
  clear ce_1 de_1
  have e_2 := e 0 2 (by decide) (by decide)
  have ce_2 : pr 10 2 - pr 5 2 = (-1 : Rat) := by decide +kernel
  have de_2 : pr 10 0 - pr 5 0 = (1 : Rat) := by decide +kernel
  rw [ce_2,de_2] at e_2
  clear ce_2 de_2
  have e_3 := e 0 3 (by decide) (by decide)
  have ce_3 : pr 10 3 - pr 5 3 = (0 : Rat) := by decide +kernel
  have de_3 : pr 10 0 - pr 5 0 = (1 : Rat) := by decide +kernel
  rw [ce_3,de_3] at e_3
  clear ce_3 de_3
  clear e
  rcases v3 with ⟨g3_0, g3_1, g3_2, g3_3⟩
  rcases v5 with ⟨g5_0, g5_1, g5_2, g5_3⟩
  repeat
    first | constructor | grind

set_option maxHeartbeats 1000000 in
theorem parallel_homothety (q : Nat → Nat → Rat) (h : parallel q) : ∀ i k : Nat, i < 11 → k < 4 → q i k = q 0 k + (q 6 0 - q 0 0) * pr i k := by
  let lam := q 6 0 - q 0 0
  have v0 : q 0 0 = q 0 0 + lam * (0 : Rat) ∧ q 0 1 = q 0 1 + lam * (0 : Rat) ∧ q 0 2 = q 0 2 + lam * (0 : Rat) ∧ q 0 3 = q 0 3 + lam * (0 : Rat) := by grind
  have v6 := step6 q lam rfl (h 0 6 (by decide))
  have v8 := step8 q lam v0 v6 (h 0 8 (by decide)) (h 6 8 (by decide))
  have v1 := step1 q lam v0 v8 (h 0 1 (by decide)) (h 1 8 (by decide))
  have v2 := step2 q lam v0 v1 (h 0 2 (by decide)) (h 1 2 (by decide))
  have v5 := step5 q lam v1 v2 (h 1 5 (by decide)) (h 2 5 (by decide))
  have v3 := step3 q lam v0 v5 (h 0 3 (by decide)) (h 3 5 (by decide))
  have v4 := step4 q lam v2 v3 (h 2 4 (by decide)) (h 3 4 (by decide))
  have v7 := step7 q lam v2 v6 (h 2 7 (by decide)) (h 6 7 (by decide))
  have v9 := step9 q lam v3 v4 (h 3 9 (by decide)) (h 4 9 (by decide))
  have v10 := step10 q lam v3 v5 (h 3 10 (by decide)) (h 5 10 (by decide))
  clear h
  rcases v0 with ⟨g0_0, g0_1, g0_2, g0_3⟩
  rcases v1 with ⟨g1_0, g1_1, g1_2, g1_3⟩
  rcases v2 with ⟨g2_0, g2_1, g2_2, g2_3⟩
  rcases v3 with ⟨g3_0, g3_1, g3_2, g3_3⟩
  rcases v4 with ⟨g4_0, g4_1, g4_2, g4_3⟩
  rcases v5 with ⟨g5_0, g5_1, g5_2, g5_3⟩
  rcases v6 with ⟨g6_0, g6_1, g6_2, g6_3⟩
  rcases v7 with ⟨g7_0, g7_1, g7_2, g7_3⟩
  rcases v8 with ⟨g8_0, g8_1, g8_2, g8_3⟩
  rcases v9 with ⟨g9_0, g9_1, g9_2, g9_3⟩
  rcases v10 with ⟨g10_0, g10_1, g10_2, g10_3⟩
  intro i k hi hk
  have hi' : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 := by omega
  have hk' : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases hi' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rcases hk' with rfl | rfl | rfl | rfl
  · have c : pr 0 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g0_0
  · have c : pr 0 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g0_1
  · have c : pr 0 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g0_2
  · have c : pr 0 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g0_3
  · have c : pr 1 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g1_0
  · have c : pr 1 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g1_1
  · have c : pr 1 2 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g1_2
  · have c : pr 1 3 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g1_3
  · have c : pr 2 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g2_0
  · have c : pr 2 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g2_1
  · have c : pr 2 2 = (2 : Rat) := by decide +kernel
    rw [c]
    exact g2_2
  · have c : pr 2 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g2_3
  · have c : pr 3 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g3_0
  · have c : pr 3 1 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g3_1
  · have c : pr 3 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g3_2
  · have c : pr 3 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g3_3
  · have c : pr 4 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g4_0
  · have c : pr 4 1 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g4_1
  · have c : pr 4 2 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g4_2
  · have c : pr 4 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g4_3
  · have c : pr 5 0 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g5_0
  · have c : pr 5 1 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g5_1
  · have c : pr 5 2 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g5_2
  · have c : pr 5 3 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g5_3
  · have c : pr 6 0 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g6_0
  · have c : pr 6 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g6_1
  · have c : pr 6 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g6_2
  · have c : pr 6 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g6_3
  · have c : pr 7 0 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g7_0
  · have c : pr 7 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g7_1
  · have c : pr 7 2 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g7_2
  · have c : pr 7 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g7_3
  · have c : pr 8 0 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g8_0
  · have c : pr 8 1 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g8_1
  · have c : pr 8 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g8_2
  · have c : pr 8 3 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g8_3
  · have c : pr 9 0 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g9_0
  · have c : pr 9 1 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g9_1
  · have c : pr 9 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g9_2
  · have c : pr 9 3 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g9_3
  · have c : pr 10 0 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g10_0
  · have c : pr 10 1 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g10_1
  · have c : pr 10 2 = (0 : Rat) := by decide +kernel
    rw [c]
    exact g10_2
  · have c : pr 10 3 = (1 : Rat) := by decide +kernel
    rw [c]
    exact g10_3

#print axioms supporting
#print axioms each_exposed
#print axioms listed_edges_exposed
#print axioms all_diagonal_midpoints
#print axioms parallel_homothety

end AffineFlex11_47
