import Std
namespace Sperner1
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- The 26 edges of the literal 21-vertex simple host, in deletion-bit order. -/
def edgeEnds (e : Fin 26) : Fin 21 × Fin 21 :=
  (#v[(0, 6), (6, 1), (0, 7), (7, 1), (1, 8), (8, 2), (1, 9), (9, 10), (10, 2), (2, 11), (11, 3), (2, 12), (12, 13), (13, 3), (3, 14), (14, 4), (3, 15), (15, 16), (16, 4), (4, 17), (17, 18), (18, 5), (4, 19), (19, 20), (20, 5), (5, 0)]).get e

abbrev Del := Fin 26 → Bool
abbrev Color := Fin 21 → Bool

/-- A graph is connected iff every coloring constant along all surviving edges is constant. -/
def Connected (d : Del) : Prop :=
  ∀ c : Color, (∀ e : Fin 26, d e = false → c (edgeEnds e).1 = c (edgeEnds e).2) →
    ∀ v : Fin 21, c v = c 0

theorem andTrue (x y : Bool) : (x && y) = true ↔ x = true ∧ y = true := by cases x <;> cases y <;> decide

def Good2 (x y : Bool) : Prop := ¬ (x = true ∧ y = true)
def Good3 (x y z : Bool) : Prop := Good2 x y ∧ Good2 x z ∧ Good2 y z

def Cut2 (x y : Bool) : Bool := x || y
def Cut3 (x y z : Bool) : Bool := x || y || z

def next (i : Fin 6) : Fin 6 := ⟨(i.val + 1) % 6, by omega⟩

def NoTwo (s : Fin 6 → Bool) : Prop :=
  ∀ i j : Fin 6, i ≠ j → s i = true → s j = true → False

def sideCut (d : Del) (i : Fin 6) : Bool :=
  (#v[(Cut2 (d 0) (d 1)) && (Cut2 (d 2) (d 3)),
      (Cut2 (d 4) (d 5)) && (Cut3 (d 6) (d 7) (d 8)),
      (Cut2 (d 9) (d 10)) && (Cut3 (d 11) (d 12) (d 13)),
      (Cut2 (d 14) (d 15)) && (Cut3 (d 16) (d 17) (d 18)),
      (Cut3 (d 19) (d 20) (d 21)) && (Cut3 (d 22) (d 23) (d 24)),
      d 25]).get i

def Good (d : Del) : Prop :=
  Good2 (d 0) (d 1) ∧
  Good2 (d 2) (d 3) ∧
  Good2 (d 4) (d 5) ∧
  Good3 (d 6) (d 7) (d 8) ∧
  Good2 (d 9) (d 10) ∧
  Good3 (d 11) (d 12) (d 13) ∧
  Good2 (d 14) (d 15) ∧
  Good3 (d 16) (d 17) (d 18) ∧
  Good3 (d 19) (d 20) (d 21) ∧
  Good3 (d 22) (d 23) (d 24) ∧
  NoTwo (sideCut d)

theorem simple_edges : (∀ e : Fin 26, (edgeEnds e).1 ≠ (edgeEnds e).2) ∧
    (∀ e f : Fin 26, (edgeEnds e = edgeEnds f ∨ edgeEnds e = ((edgeEnds f).2,(edgeEnds f).1)) → e = f) := by decide

-- All local Boolean lemmas use only exhaustive small case analysis.
theorem cut2_of_diff (x y a b c : Bool)
    (h1 : x = false → a = b) (h2 : y = false → b = c)
    (h : a ≠ c) : Cut2 x y = true := by
  cases x <;> cases y <;> simp_all [Cut2]

theorem cut3_of_diff (x y z a b c e : Bool)
    (h1 : x = false → a = b) (h2 : y = false → b = c)
    (h3 : z = false → c = e) (h : a ≠ e) : Cut3 x y z = true := by
  cases x <;> cases y <;> cases z <;> simp_all [Cut3]

theorem inside2 (x y a b c : Bool)
    (h1 : x = false → a = b) (h2 : y = false → b = c)
    (hg : Good2 x y) (ha : a = c) : b = a := by
  cases x <;> cases y <;> simp_all [Good2]

theorem inside3 (x y z a b c e : Bool)
    (h1 : x = false → a = b) (h2 : y = false → b = c)
    (h3 : z = false → c = e) (hg : Good3 x y z) (ha : a = e) : b = a ∧ c = a := by
  cases x <;> cases y <;> cases z <;> simp_all [Good2, Good3]

def terminalDiff (t : Fin 6 → Bool) (i : Fin 6) : Bool := t i != t (next i)

/-- A nonconstant binary coloring of a cycle has at least two transitions. -/
theorem cycle6 (t : Fin 6 → Bool) (h : NoTwo (terminalDiff t)) :
    ∀ i : Fin 6, t i = t 0 := by

  have h01 := h 0 1 (by decide)
  change ((t 0) != (t 1)) = true → ((t 1) != (t 2)) = true → False at h01
  have h02 := h 0 2 (by decide)
  change ((t 0) != (t 1)) = true → ((t 2) != (t 3)) = true → False at h02
  have h03 := h 0 3 (by decide)
  change ((t 0) != (t 1)) = true → ((t 3) != (t 4)) = true → False at h03
  have h04 := h 0 4 (by decide)
  change ((t 0) != (t 1)) = true → ((t 4) != (t 5)) = true → False at h04
  have h05 := h 0 5 (by decide)
  change ((t 0) != (t 1)) = true → ((t 5) != (t 0)) = true → False at h05
  have h12 := h 1 2 (by decide)
  change ((t 1) != (t 2)) = true → ((t 2) != (t 3)) = true → False at h12
  have h13 := h 1 3 (by decide)
  change ((t 1) != (t 2)) = true → ((t 3) != (t 4)) = true → False at h13
  have h14 := h 1 4 (by decide)
  change ((t 1) != (t 2)) = true → ((t 4) != (t 5)) = true → False at h14
  have h15 := h 1 5 (by decide)
  change ((t 1) != (t 2)) = true → ((t 5) != (t 0)) = true → False at h15
  have h23 := h 2 3 (by decide)
  change ((t 2) != (t 3)) = true → ((t 3) != (t 4)) = true → False at h23
  have h24 := h 2 4 (by decide)
  change ((t 2) != (t 3)) = true → ((t 4) != (t 5)) = true → False at h24
  have h25 := h 2 5 (by decide)
  change ((t 2) != (t 3)) = true → ((t 5) != (t 0)) = true → False at h25
  have h34 := h 3 4 (by decide)
  change ((t 3) != (t 4)) = true → ((t 4) != (t 5)) = true → False at h34
  have h35 := h 3 5 (by decide)
  change ((t 3) != (t 4)) = true → ((t 5) != (t 0)) = true → False at h35
  have h45 := h 4 5 (by decide)
  change ((t 4) != (t 5)) = true → ((t 5) != (t 0)) = true → False at h45
  have hall : t 1 = t 0 ∧ t 2 = t 0 ∧ t 3 = t 0 ∧ t 4 = t 0 ∧ t 5 = t 0 := by
    cases e0 : t 0 <;> cases e1 : t 1 <;> cases e2 : t 2 <;> cases e3 : t 3 <;> cases e4 : t 4 <;> cases e5 : t 5 <;> simp_all
  intro i
  have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 := by omega
  rcases hi with hi | hi | hi | hi | hi | hi
  · have hi' : i = 0 := Fin.ext hi; subst i; rfl
  · have hi' : i = 1 := Fin.ext hi; subst i; exact hall.1
  · have hi' : i = 2 := Fin.ext hi; subst i; exact hall.2.1
  · have hi' : i = 3 := Fin.ext hi; subst i; exact hall.2.2.1
  · have hi' : i = 4 := Fin.ext hi; subst i; exact hall.2.2.2.1
  · have hi' : i = 5 := Fin.ext hi; subst i; exact hall.2.2.2.2

/-- The cut characterization in the forward direction. -/
theorem good_connected (d : Del) (hg : Good d) : Connected d := by
  intro c hc
  rcases hg with ⟨g0, g1, g2, g3, g4, g5, g6, g7, g8, g9, hn⟩
  have e0 := hc 0
  change d 0 = false → c 0 = c 6 at e0
  have e1 := hc 1
  change d 1 = false → c 6 = c 1 at e1
  have e2 := hc 2
  change d 2 = false → c 0 = c 7 at e2
  have e3 := hc 3
  change d 3 = false → c 7 = c 1 at e3
  have e4 := hc 4
  change d 4 = false → c 1 = c 8 at e4
  have e5 := hc 5
  change d 5 = false → c 8 = c 2 at e5
  have e6 := hc 6
  change d 6 = false → c 1 = c 9 at e6
  have e7 := hc 7
  change d 7 = false → c 9 = c 10 at e7
  have e8 := hc 8
  change d 8 = false → c 10 = c 2 at e8
  have e9 := hc 9
  change d 9 = false → c 2 = c 11 at e9
  have e10 := hc 10
  change d 10 = false → c 11 = c 3 at e10
  have e11 := hc 11
  change d 11 = false → c 2 = c 12 at e11
  have e12 := hc 12
  change d 12 = false → c 12 = c 13 at e12
  have e13 := hc 13
  change d 13 = false → c 13 = c 3 at e13
  have e14 := hc 14
  change d 14 = false → c 3 = c 14 at e14
  have e15 := hc 15
  change d 15 = false → c 14 = c 4 at e15
  have e16 := hc 16
  change d 16 = false → c 3 = c 15 at e16
  have e17 := hc 17
  change d 17 = false → c 15 = c 16 at e17
  have e18 := hc 18
  change d 18 = false → c 16 = c 4 at e18
  have e19 := hc 19
  change d 19 = false → c 4 = c 17 at e19
  have e20 := hc 20
  change d 20 = false → c 17 = c 18 at e20
  have e21 := hc 21
  change d 21 = false → c 18 = c 5 at e21
  have e22 := hc 22
  change d 22 = false → c 4 = c 19 at e22
  have e23 := hc 23
  change d 23 = false → c 19 = c 20 at e23
  have e24 := hc 24
  change d 24 = false → c 20 = c 5 at e24
  have e25 := hc 25
  change d 25 = false → c 5 = c 0 at e25
  have k0 := cut2_of_diff (d 0) (d 1) (c 0) (c 6) (c 1) e0 e1
  have k1 := cut2_of_diff (d 2) (d 3) (c 0) (c 7) (c 1) e2 e3
  have k2 := cut2_of_diff (d 4) (d 5) (c 1) (c 8) (c 2) e4 e5
  have k3 := cut3_of_diff (d 6) (d 7) (d 8) (c 1) (c 9) (c 10) (c 2) e6 e7 e8
  have k4 := cut2_of_diff (d 9) (d 10) (c 2) (c 11) (c 3) e9 e10
  have k5 := cut3_of_diff (d 11) (d 12) (d 13) (c 2) (c 12) (c 13) (c 3) e11 e12 e13
  have k6 := cut2_of_diff (d 14) (d 15) (c 3) (c 14) (c 4) e14 e15
  have k7 := cut3_of_diff (d 16) (d 17) (d 18) (c 3) (c 15) (c 16) (c 4) e16 e17 e18
  have k8 := cut3_of_diff (d 19) (d 20) (d 21) (c 4) (c 17) (c 18) (c 5) e19 e20 e21
  have k9 := cut3_of_diff (d 22) (d 23) (d 24) (c 4) (c 19) (c 20) (c 5) e22 e23 e24
  let t : Fin 6 → Bool := fun i => c ⟨i.val, by omega⟩
  have ht : ∀ i : Fin 6, terminalDiff t i = true → sideCut d i = true := by
    intro i hi0
    have hi : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 := by omega
    rcases hi with hi | hi | hi | hi | hi | hi
    · have he : i = 0 := Fin.ext hi; subst i
      change (c 0 != c 1) = true at hi0
      have hd : c 0 ≠ c 1 := by intro heq; simp [heq] at hi0
      change (Cut2 (d 0) (d 1)) && (Cut2 (d 2) (d 3)) = true
      apply (andTrue _ _).mpr; exact ⟨k0 hd, k1 hd⟩
    · have he : i = 1 := Fin.ext hi; subst i
      change (c 1 != c 2) = true at hi0
      have hd : c 1 ≠ c 2 := by intro heq; simp [heq] at hi0
      change (Cut2 (d 4) (d 5)) && (Cut3 (d 6) (d 7) (d 8)) = true
      apply (andTrue _ _).mpr; exact ⟨k2 hd, k3 hd⟩
    · have he : i = 2 := Fin.ext hi; subst i
      change (c 2 != c 3) = true at hi0
      have hd : c 2 ≠ c 3 := by intro heq; simp [heq] at hi0
      change (Cut2 (d 9) (d 10)) && (Cut3 (d 11) (d 12) (d 13)) = true
      apply (andTrue _ _).mpr; exact ⟨k4 hd, k5 hd⟩
    · have he : i = 3 := Fin.ext hi; subst i
      change (c 3 != c 4) = true at hi0
      have hd : c 3 ≠ c 4 := by intro heq; simp [heq] at hi0
      change (Cut2 (d 14) (d 15)) && (Cut3 (d 16) (d 17) (d 18)) = true
      apply (andTrue _ _).mpr; exact ⟨k6 hd, k7 hd⟩
    · have he : i = 4 := Fin.ext hi; subst i
      change (c 4 != c 5) = true at hi0
      have hd : c 4 ≠ c 5 := by intro heq; simp [heq] at hi0
      change (Cut3 (d 19) (d 20) (d 21)) && (Cut3 (d 22) (d 23) (d 24)) = true
      apply (andTrue _ _).mpr; exact ⟨k8 hd, k9 hd⟩
    · have he : i = 5 := Fin.ext hi; subst i
      change (c 5 != c 0) = true at hi0
      have hd : c 5 ≠ c 0 := by intro heq; simp [heq] at hi0
      change d 25 = true
      cases h25 : d 25 <;> simp_all
  have ht0 : NoTwo (terminalDiff t) := fun i j hij hi hj => hn i j hij (ht i hi) (ht j hj)
  have t1 : c 1 = c 0 := cycle6 t ht0 1
  have t2 : c 2 = c 0 := cycle6 t ht0 2
  have t3 : c 3 = c 0 := cycle6 t ht0 3
  have t4 : c 4 = c 0 := cycle6 t ht0 4
  have t5 : c 5 = c 0 := cycle6 t ht0 5
  have p0 := inside2 (d 0) (d 1) (c 0) (c 6) (c 1) e0 e1 g0 (show c 0 = c 1 from t1.symm)
  have v6 : c 6 = c 0 := p0
  have p1 := inside2 (d 2) (d 3) (c 0) (c 7) (c 1) e2 e3 g1 (show c 0 = c 1 from t1.symm)
  have v7 : c 7 = c 0 := p1
  have p2 := inside2 (d 4) (d 5) (c 1) (c 8) (c 2) e4 e5 g2 (show c 1 = c 2 from t1.trans t2.symm)
  have v8 : c 8 = c 0 := p2.trans t1
  have p3 := inside3 (d 6) (d 7) (d 8) (c 1) (c 9) (c 10) (c 2) e6 e7 e8 g3 (show c 1 = c 2 from t1.trans t2.symm)
  have v9 : c 9 = c 0 := p3.1.trans t1
  have v10 : c 10 = c 0 := p3.2.trans t1
  have p4 := inside2 (d 9) (d 10) (c 2) (c 11) (c 3) e9 e10 g4 (show c 2 = c 3 from t2.trans t3.symm)
  have v11 : c 11 = c 0 := p4.trans t2
  have p5 := inside3 (d 11) (d 12) (d 13) (c 2) (c 12) (c 13) (c 3) e11 e12 e13 g5 (show c 2 = c 3 from t2.trans t3.symm)
  have v12 : c 12 = c 0 := p5.1.trans t2
  have v13 : c 13 = c 0 := p5.2.trans t2
  have p6 := inside2 (d 14) (d 15) (c 3) (c 14) (c 4) e14 e15 g6 (show c 3 = c 4 from t3.trans t4.symm)
  have v14 : c 14 = c 0 := p6.trans t3
  have p7 := inside3 (d 16) (d 17) (d 18) (c 3) (c 15) (c 16) (c 4) e16 e17 e18 g7 (show c 3 = c 4 from t3.trans t4.symm)
  have v15 : c 15 = c 0 := p7.1.trans t3
  have v16 : c 16 = c 0 := p7.2.trans t3
  have p8 := inside3 (d 19) (d 20) (d 21) (c 4) (c 17) (c 18) (c 5) e19 e20 e21 g8 (show c 4 = c 5 from t4.trans t5.symm)
  have v17 : c 17 = c 0 := p8.1.trans t4
  have v18 : c 18 = c 0 := p8.2.trans t4
  have p9 := inside3 (d 22) (d 23) (d 24) (c 4) (c 19) (c 20) (c 5) e22 e23 e24 g9 (show c 4 = c 5 from t4.trans t5.symm)
  have v19 : c 19 = c 0 := p9.1.trans t4
  have v20 : c 20 = c 0 := p9.2.trans t4
  intro v
  have hv : v.val = 0 ∨ v.val = 1 ∨ v.val = 2 ∨ v.val = 3 ∨ v.val = 4 ∨ v.val = 5 ∨ v.val = 6 ∨ v.val = 7 ∨ v.val = 8 ∨ v.val = 9 ∨ v.val = 10 ∨ v.val = 11 ∨ v.val = 12 ∨ v.val = 13 ∨ v.val = 14 ∨ v.val = 15 ∨ v.val = 16 ∨ v.val = 17 ∨ v.val = 18 ∨ v.val = 19 ∨ v.val = 20 := by omega
  rcases hv with hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi
  · have he : v = 0 := Fin.ext hi; subst v; exact rfl
  · have he : v = 1 := Fin.ext hi; subst v; exact t1
  · have he : v = 2 := Fin.ext hi; subst v; exact t2
  · have he : v = 3 := Fin.ext hi; subst v; exact t3
  · have he : v = 4 := Fin.ext hi; subst v; exact t4
  · have he : v = 5 := Fin.ext hi; subst v; exact t5
  · have he : v = 6 := Fin.ext hi; subst v; exact v6
  · have he : v = 7 := Fin.ext hi; subst v; exact v7
  · have he : v = 8 := Fin.ext hi; subst v; exact v8
  · have he : v = 9 := Fin.ext hi; subst v; exact v9
  · have he : v = 10 := Fin.ext hi; subst v; exact v10
  · have he : v = 11 := Fin.ext hi; subst v; exact v11
  · have he : v = 12 := Fin.ext hi; subst v; exact v12
  · have he : v = 13 := Fin.ext hi; subst v; exact v13
  · have he : v = 14 := Fin.ext hi; subst v; exact v14
  · have he : v = 15 := Fin.ext hi; subst v; exact v15
  · have he : v = 16 := Fin.ext hi; subst v; exact v16
  · have he : v = 17 := Fin.ext hi; subst v; exact v17
  · have he : v = 18 := Fin.ext hi; subst v; exact v18
  · have he : v = 19 := Fin.ext hi; subst v; exact v19
  · have he : v = 20 := Fin.ext hi; subst v; exact v20

/-- Crossing edges of a cut, listed once each. -/
def crossing (c : Color) : List (Fin 26) :=
  (List.finRange 26).filter (fun e => c (edgeEnds e).1 != c (edgeEnds e).2)

theorem cut_disconnects (d : Del) (c : Color) (v : Fin 21)
    (hv : c v ≠ c 0) (hd : ∀ e ∈ crossing c, d e = true) : ¬ Connected d := by
  intro h
  apply hv
  apply h c
  intro e he
  by_cases hh : c (edgeEnds e).1 = c (edgeEnds e).2
  · exact hh
  · have hm : e ∈ crossing c := by simp [crossing, hh]
    have ht := hd e hm
    simp_all

theorem path_0_1 (d : Del) (ha : d 0 = true) (hb : d 1 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 6)
  apply cut_disconnects d c 6 (by decide)
  have he : crossing c = [0, 1] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_2_3 (d : Del) (ha : d 2 = true) (hb : d 3 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 7)
  apply cut_disconnects d c 7 (by decide)
  have he : crossing c = [2, 3] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_4_5 (d : Del) (ha : d 4 = true) (hb : d 5 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 8)
  apply cut_disconnects d c 8 (by decide)
  have he : crossing c = [4, 5] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_6_7 (d : Del) (ha : d 6 = true) (hb : d 7 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 9)
  apply cut_disconnects d c 9 (by decide)
  have he : crossing c = [6, 7] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_6_8 (d : Del) (ha : d 6 = true) (hb : d 8 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 9) || (v == 10)
  apply cut_disconnects d c 9 (by decide)
  have he : crossing c = [6, 8] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_7_8 (d : Del) (ha : d 7 = true) (hb : d 8 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 10)
  apply cut_disconnects d c 10 (by decide)
  have he : crossing c = [7, 8] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_9_10 (d : Del) (ha : d 9 = true) (hb : d 10 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 11)
  apply cut_disconnects d c 11 (by decide)
  have he : crossing c = [9, 10] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_11_12 (d : Del) (ha : d 11 = true) (hb : d 12 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 12)
  apply cut_disconnects d c 12 (by decide)
  have he : crossing c = [11, 12] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_11_13 (d : Del) (ha : d 11 = true) (hb : d 13 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 12) || (v == 13)
  apply cut_disconnects d c 12 (by decide)
  have he : crossing c = [11, 13] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_12_13 (d : Del) (ha : d 12 = true) (hb : d 13 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 13)
  apply cut_disconnects d c 13 (by decide)
  have he : crossing c = [12, 13] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_14_15 (d : Del) (ha : d 14 = true) (hb : d 15 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 14)
  apply cut_disconnects d c 14 (by decide)
  have he : crossing c = [14, 15] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_16_17 (d : Del) (ha : d 16 = true) (hb : d 17 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 15)
  apply cut_disconnects d c 15 (by decide)
  have he : crossing c = [16, 17] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_16_18 (d : Del) (ha : d 16 = true) (hb : d 18 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 15) || (v == 16)
  apply cut_disconnects d c 15 (by decide)
  have he : crossing c = [16, 18] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_17_18 (d : Del) (ha : d 17 = true) (hb : d 18 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 16)
  apply cut_disconnects d c 16 (by decide)
  have he : crossing c = [17, 18] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_19_20 (d : Del) (ha : d 19 = true) (hb : d 20 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 17)
  apply cut_disconnects d c 17 (by decide)
  have he : crossing c = [19, 20] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_19_21 (d : Del) (ha : d 19 = true) (hb : d 21 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 17) || (v == 18)
  apply cut_disconnects d c 17 (by decide)
  have he : crossing c = [19, 21] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_20_21 (d : Del) (ha : d 20 = true) (hb : d 21 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 18)
  apply cut_disconnects d c 18 (by decide)
  have he : crossing c = [20, 21] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_22_23 (d : Del) (ha : d 22 = true) (hb : d 23 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 19)
  apply cut_disconnects d c 19 (by decide)
  have he : crossing c = [22, 23] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_22_24 (d : Del) (ha : d 22 = true) (hb : d 24 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 19) || (v == 20)
  apply cut_disconnects d c 19 (by decide)
  have he : crossing c = [22, 24] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

theorem path_23_24 (d : Del) (ha : d 23 = true) (hb : d 24 = true) : ¬ Connected d := by
  let c : Color := fun v => (v == 20)
  apply cut_disconnects d c 20 (by decide)
  have he : crossing c = [23, 24] := by decide
  rw [he]
  intro e hm
  simp at hm
  rcases hm with heq | heq <;> subst e <;> assumption

-- To color a broken path, start with the left terminal's color and change to
-- the right terminal's color on the first deleted edge. If no edge is deleted,
-- this is valid precisely when the two terminal colors are equal.
def paintFirst (a b x : Bool) : Bool := if x then b else a
def paintSecond (a b x y : Bool) : Bool := if x || y then b else a

theorem paint2 (x y a b : Bool) (h : a ≠ b → Cut2 x y = true) :
    (x = false → a = paintFirst a b x) ∧
    (y = false → paintFirst a b x = b) := by
  cases x <;> cases y <;> simp_all [paintFirst, Cut2]

theorem paint3 (x y z a b : Bool) (h : a ≠ b → Cut3 x y z = true) :
    (x = false → a = paintFirst a b x) ∧
    (y = false → paintFirst a b x = paintSecond a b x y) ∧
    (z = false → paintSecond a b x y = b) := by
  cases x <;> cases y <;> cases z <;> simp_all [paintFirst, paintSecond, Cut3]

def paint (d : Del) (t : Fin 6 → Bool) (v : Fin 21) : Bool :=
  (#v[t 0,
      t 1,
      t 2,
      t 3,
      t 4,
      t 5,
      paintFirst (t 0) (t 1) (d 0),
      paintFirst (t 0) (t 1) (d 2),
      paintFirst (t 1) (t 2) (d 4),
      paintFirst (t 1) (t 2) (d 6),
      paintSecond (t 1) (t 2) (d 6) (d 7),
      paintFirst (t 2) (t 3) (d 9),
      paintFirst (t 2) (t 3) (d 11),
      paintSecond (t 2) (t 3) (d 11) (d 12),
      paintFirst (t 3) (t 4) (d 14),
      paintFirst (t 3) (t 4) (d 16),
      paintSecond (t 3) (t 4) (d 16) (d 17),
      paintFirst (t 4) (t 5) (d 19),
      paintSecond (t 4) (t 5) (d 19) (d 20),
      paintFirst (t 4) (t 5) (d 22),
      paintSecond (t 4) (t 5) (d 22) (d 23)]).get v

theorem paint_respects (d : Del) (t : Fin 6 → Bool)
    (h : ∀ i : Fin 6, t i ≠ t (next i) → sideCut d i = true) :
    ∀ e : Fin 26, d e = false → paint d t (edgeEnds e).1 = paint d t (edgeEnds e).2 := by
  have h0 := h 0
  change t 0 ≠ t 1 → (Cut2 (d 0) (d 1)) && (Cut2 (d 2) (d 3)) = true at h0
  have p0 := paint2 (d 0) (d 1) (t 0) (t 1) (fun hh => ((andTrue _ _).mp (h0 hh)).1)
  have p1 := paint2 (d 2) (d 3) (t 0) (t 1) (fun hh => ((andTrue _ _).mp (h0 hh)).2)
  have h1 := h 1
  change t 1 ≠ t 2 → (Cut2 (d 4) (d 5)) && (Cut3 (d 6) (d 7) (d 8)) = true at h1
  have p2 := paint2 (d 4) (d 5) (t 1) (t 2) (fun hh => ((andTrue _ _).mp (h1 hh)).1)
  have p3 := paint3 (d 6) (d 7) (d 8) (t 1) (t 2) (fun hh => ((andTrue _ _).mp (h1 hh)).2)
  have h2 := h 2
  change t 2 ≠ t 3 → (Cut2 (d 9) (d 10)) && (Cut3 (d 11) (d 12) (d 13)) = true at h2
  have p4 := paint2 (d 9) (d 10) (t 2) (t 3) (fun hh => ((andTrue _ _).mp (h2 hh)).1)
  have p5 := paint3 (d 11) (d 12) (d 13) (t 2) (t 3) (fun hh => ((andTrue _ _).mp (h2 hh)).2)
  have h3 := h 3
  change t 3 ≠ t 4 → (Cut2 (d 14) (d 15)) && (Cut3 (d 16) (d 17) (d 18)) = true at h3
  have p6 := paint2 (d 14) (d 15) (t 3) (t 4) (fun hh => ((andTrue _ _).mp (h3 hh)).1)
  have p7 := paint3 (d 16) (d 17) (d 18) (t 3) (t 4) (fun hh => ((andTrue _ _).mp (h3 hh)).2)
  have h4 := h 4
  change t 4 ≠ t 5 → (Cut3 (d 19) (d 20) (d 21)) && (Cut3 (d 22) (d 23) (d 24)) = true at h4
  have p8 := paint3 (d 19) (d 20) (d 21) (t 4) (t 5) (fun hh => ((andTrue _ _).mp (h4 hh)).1)
  have p9 := paint3 (d 22) (d 23) (d 24) (t 4) (t 5) (fun hh => ((andTrue _ _).mp (h4 hh)).2)
  have h5 := h 5
  change t 5 ≠ t 0 → d 25 = true at h5
  intro e he
  have he : e.val = 0 ∨ e.val = 1 ∨ e.val = 2 ∨ e.val = 3 ∨ e.val = 4 ∨ e.val = 5 ∨ e.val = 6 ∨ e.val = 7 ∨ e.val = 8 ∨ e.val = 9 ∨ e.val = 10 ∨ e.val = 11 ∨ e.val = 12 ∨ e.val = 13 ∨ e.val = 14 ∨ e.val = 15 ∨ e.val = 16 ∨ e.val = 17 ∨ e.val = 18 ∨ e.val = 19 ∨ e.val = 20 ∨ e.val = 21 ∨ e.val = 22 ∨ e.val = 23 ∨ e.val = 24 ∨ e.val = 25 := by omega
  rcases he with hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi | hi
  · have heq : e = 0 := Fin.ext hi; subst e; exact p0.1 he
  · have heq : e = 1 := Fin.ext hi; subst e; exact p0.2 he
  · have heq : e = 2 := Fin.ext hi; subst e; exact p1.1 he
  · have heq : e = 3 := Fin.ext hi; subst e; exact p1.2 he
  · have heq : e = 4 := Fin.ext hi; subst e; exact p2.1 he
  · have heq : e = 5 := Fin.ext hi; subst e; exact p2.2 he
  · have heq : e = 6 := Fin.ext hi; subst e; exact p3.1 he
  · have heq : e = 7 := Fin.ext hi; subst e; exact p3.2.1 he
  · have heq : e = 8 := Fin.ext hi; subst e; exact p3.2.2 he
  · have heq : e = 9 := Fin.ext hi; subst e; exact p4.1 he
  · have heq : e = 10 := Fin.ext hi; subst e; exact p4.2 he
  · have heq : e = 11 := Fin.ext hi; subst e; exact p5.1 he
  · have heq : e = 12 := Fin.ext hi; subst e; exact p5.2.1 he
  · have heq : e = 13 := Fin.ext hi; subst e; exact p5.2.2 he
  · have heq : e = 14 := Fin.ext hi; subst e; exact p6.1 he
  · have heq : e = 15 := Fin.ext hi; subst e; exact p6.2 he
  · have heq : e = 16 := Fin.ext hi; subst e; exact p7.1 he
  · have heq : e = 17 := Fin.ext hi; subst e; exact p7.2.1 he
  · have heq : e = 18 := Fin.ext hi; subst e; exact p7.2.2 he
  · have heq : e = 19 := Fin.ext hi; subst e; exact p8.1 he
  · have heq : e = 20 := Fin.ext hi; subst e; exact p8.2.1 he
  · have heq : e = 21 := Fin.ext hi; subst e; exact p8.2.2 he
  · have heq : e = 22 := Fin.ext hi; subst e; exact p9.1 he
  · have heq : e = 23 := Fin.ext hi; subst e; exact p9.2.1 he
  · have heq : e = 24 := Fin.ext hi; subst e; exact p9.2.2 he
  · have heq : e = 25 := Fin.ext hi; subst e
    change t 5 = t 0
    by_cases h : t 5 = t 0
    · exact h
    · have hh := h5 h; simp_all

def intervalColor (i j : Fin 6) (v : Fin 6) : Bool := decide (i.val < v.val ∧ v.val ≤ j.val)

/-- For i<j, the terminal interval from i+1 through j has exactly those two
-- boundary sides. This finite lemma is proved by kernel evaluation. -/
theorem interval_boundary : ∀ i j k : Fin 6, i.val < j.val →
    intervalColor i j k ≠ intervalColor i j (next k) → k = i ∨ k = j := by decide

theorem interval_nonconstant : ∀ i j : Fin 6, i.val < j.val →
    intervalColor i j j ≠ intervalColor i j 0 := by decide

theorem two_sides_disconnect (d : Del) (i j : Fin 6) (hij : i.val < j.val)
    (hi : sideCut d i = true) (hj : sideCut d j = true) : ¬ Connected d := by
  intro h
  let t := intervalColor i j
  have ht : ∀ k : Fin 6, t k ≠ t (next k) → sideCut d k = true := by
    intro k hk
    rcases interval_boundary i j k hij hk with he | he <;> subst k <;> assumption
  have hc := h (paint d t) (paint_respects d t ht)
  have heq := hc ⟨j.val, by omega⟩
  -- The first six entries of paint are the terminal colors.
  have hval : ∀ j : Fin 6, paint d t ⟨j.val, by omega⟩ = t j := by
    intro j
    have hj : j.val = 0 ∨ j.val = 1 ∨ j.val = 2 ∨ j.val = 3 ∨ j.val = 4 ∨ j.val = 5 := by omega
    rcases hj with hi | hi | hi | hi | hi | hi
    · have he : j = 0 := Fin.ext hi; subst j; rfl
    · have he : j = 1 := Fin.ext hi; subst j; rfl
    · have he : j = 2 := Fin.ext hi; subst j; rfl
    · have he : j = 3 := Fin.ext hi; subst j; rfl
    · have he : j = 4 := Fin.ext hi; subst j; rfl
    · have he : j = 5 := Fin.ext hi; subst j; rfl
  rw [hval j] at heq
  change t j = t 0 at heq
  exact interval_nonconstant i j hij heq

theorem connected_good (d : Del) (h : Connected d) : Good d := by
  unfold Good
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hh; exact path_0_1 d hh.1 hh.2 h
  · intro hh; exact path_2_3 d hh.1 hh.2 h
  · intro hh; exact path_4_5 d hh.1 hh.2 h
  · exact ⟨(fun hh => path_6_7 d hh.1 hh.2 h), (fun hh => path_6_8 d hh.1 hh.2 h), (fun hh => path_7_8 d hh.1 hh.2 h)⟩
  · intro hh; exact path_9_10 d hh.1 hh.2 h
  · exact ⟨(fun hh => path_11_12 d hh.1 hh.2 h), (fun hh => path_11_13 d hh.1 hh.2 h), (fun hh => path_12_13 d hh.1 hh.2 h)⟩
  · intro hh; exact path_14_15 d hh.1 hh.2 h
  · exact ⟨(fun hh => path_16_17 d hh.1 hh.2 h), (fun hh => path_16_18 d hh.1 hh.2 h), (fun hh => path_17_18 d hh.1 hh.2 h)⟩
  · exact ⟨(fun hh => path_19_20 d hh.1 hh.2 h), (fun hh => path_19_21 d hh.1 hh.2 h), (fun hh => path_20_21 d hh.1 hh.2 h)⟩
  · exact ⟨(fun hh => path_22_23 d hh.1 hh.2 h), (fun hh => path_22_24 d hh.1 hh.2 h), (fun hh => path_23_24 d hh.1 hh.2 h)⟩
  · intro i j hij hi hj
    have hor : i.val < j.val ∨ j.val < i.val := by omega
    rcases hor with hor | hor
    · exact two_sides_disconnect d i j hor hi hj h
    · exact two_sides_disconnect d j i hor hj hi h

theorem connected_iff_good (d : Del) : Connected d ↔ Good d :=
  ⟨connected_good d, good_connected d⟩

#print axioms simple_edges
#print axioms connected_iff_good
#print axioms interval_boundary
#print axioms interval_nonconstant
end Sperner1
