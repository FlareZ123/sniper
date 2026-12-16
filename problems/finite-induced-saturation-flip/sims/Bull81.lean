import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace Bull81

abbrev Graph := Nat → Nat → Bool

def adj (g : Graph) (x y : Nat) : Bool := g (min x y) (max x y)

def samePair (a b x y : Nat) : Bool := (min a b == min x y) && (max a b == max x y)

def flip (g : Graph) (a b : Nat) : Graph := fun x y =>
  if x == min a b && y == max a b then !(g x y) else g x y

theorem adj_flip (g : Graph) (a b x y : Nat) :
    adj (flip g a b) x y = if samePair a b x y then !(adj g x y) else adj g x y := by
  unfold adj flip samePair
  simp only [beq_iff_eq, Bool.and_eq_true]
  by_cases h : min a b = min x y <;> by_cases k : max a b = max x y <;> simp [h, k, Eq.comm]

theorem adj_samePair (g : Graph) {a b x y : Nat} (h : samePair a b x y = true) :
    adj g a b = adj g x y := by
  simp [samePair] at h
  simp [adj, h.1, h.2]

def labBV (x : BitVec 5) : BitVec 5 :=
  if x < 10 then x else
  if x == 10 then 0 else if x == 11 then 1 else
  if x == 12 then 2 else if x == 13 then 3 else
  if x == 14 then 4 else if x == 15 then 6 else
  if x == 16 then 7 else 9

def baseDirBV (x y : BitVec 5) : Bool :=
  (x == 0 && (y == 2 || y == 5 || y == 9)) ||
  (x == 1 && (y == 3 || y == 7 || y == 8)) ||
  (x == 2 && (y == 5 || y == 6)) ||
  (x == 3 && (y == 4 || y == 8)) ||
  (x == 4 && (y == 6 || y == 8 || y == 9)) ||
  (x == 5 && (y == 6 || y == 8 || y == 9)) ||
  (x == 6 && y == 7) || (x == 7 && (y == 8 || y == 9))

def baseBV (x y : BitVec 5) : Bool := baseDirBV x y || baseDirBV y x

def hostBV (x y : BitVec 5) : Bool := baseBV (labBV x) (labBV y)

theorem hostBV_symm (x y : BitVec 5) : hostBV x y = hostBV y x := by
  simp [hostBV, baseBV, Bool.or_comm]

-- Literal induced bull, with triangle a,b,c and pendant vertices d,e.
def bullBV (a b c d e : BitVec 5) : Bool :=
  hostBV a b && hostBV a c && hostBV b c && hostBV a d && hostBV b e &&
  !(hostBV a e) && !(hostBV b d) && !(hostBV c d) && !(hostBV c e) && !(hostBV d e)

def baseBullBV (a b c d e : BitVec 5) : Bool :=
  baseBV a b && baseBV a c && baseBV b c && baseBV a d && baseBV b e &&
  !(baseBV a e) && !(baseBV b d) && !(baseBV c d) && !(baseBV c e) && !(baseBV d e)

abbrev V10 := Fin 10

def bv (x : V10) : BitVec 5 := BitVec.ofNat 5 x.val

def triList : List (V10 × V10 × V10) :=
  [(0,2,5),
   (0,5,2),
   (2,0,5),
   (2,5,0),
   (5,0,2),
   (5,2,0),
   (0,5,9),
   (0,9,5),
   (5,0,9),
   (5,9,0),
   (9,0,5),
   (9,5,0),
   (1,3,8),
   (1,8,3),
   (3,1,8),
   (3,8,1),
   (8,1,3),
   (8,3,1),
   (1,7,8),
   (1,8,7),
   (7,1,8),
   (7,8,1),
   (8,1,7),
   (8,7,1),
   (2,5,6),
   (2,6,5),
   (5,2,6),
   (5,6,2),
   (6,2,5),
   (6,5,2),
   (3,4,8),
   (3,8,4),
   (4,3,8),
   (4,8,3),
   (8,3,4),
   (8,4,3)]

def triangle (a b c : V10) : Bool := baseBV (bv a) (bv b) && baseBV (bv a) (bv c) && baseBV (bv b) (bv c)

theorem triangle_covered : ∀ a b c : V10, triangle a b c = true → (a,b,c) ∈ triList := by
  decide

theorem triangle_checked : triList.all (fun t => decide (∀ d e : V10,
    baseBullBV (bv t.1) (bv t.2.1) (bv t.2.2) (bv d) (bv e) = false)) = true := by
  decide

theorem base_no_bull (a b c d e : V10) :
    baseBullBV (BitVec.ofNat 5 a.val) (BitVec.ofNat 5 b.val) (BitVec.ofNat 5 c.val)
      (BitVec.ofNat 5 d.val) (BitVec.ofNat 5 e.val) = false := by
  by_cases h : triangle a b c = true
  · have hm := triangle_covered a b c h
    have hc := List.all_eq_true.mp triangle_checked (a,b,c) hm
    exact (of_decide_eq_true hc) d e
  · have hf : triangle a b c = false := Bool.eq_false_iff.mpr h
    change (triangle a b c && baseBV (bv a) (bv d) && baseBV (bv b) (bv e) &&
      !(baseBV (bv a) (bv e)) && !(baseBV (bv b) (bv d)) && !(baseBV (bv c) (bv d)) &&
      !(baseBV (bv c) (bv e)) && !(baseBV (bv d) (bv e))) = false
    simp [hf]

theorem label_lt (x : BitVec 5) : (labBV x).toNat < 10 := by
  revert x
  decide

theorem no_bullBV (a b c d e : BitVec 5) : bullBV a b c d e = false := by
  have h := base_no_bull ⟨(labBV a).toNat, label_lt a⟩ ⟨(labBV b).toNat, label_lt b⟩
    ⟨(labBV c).toNat, label_lt c⟩ ⟨(labBV d).toNat, label_lt d⟩ ⟨(labBV e).toNat, label_lt e⟩
  simpa [bullBV, hostBV, baseBullBV] using h

-- The actual graph is on all naturals, and has no edge incident to an index >= 18.
def initial (x y : Nat) : Bool :=
  if x < 18 && y < 18 then hostBV (BitVec.ofNat 5 x) (BitVec.ofNat 5 y) else false

theorem initial_symm (x y : Nat) : initial x y = initial y x := by
  simp [initial, Bool.and_comm, hostBV_symm]

theorem adj_initial (x y : Nat) : adj initial x y = initial x y := by
  unfold adj
  by_cases h : x ≤ y
  · simp [Nat.min_eq_left h, Nat.max_eq_right h]
  · have h' : y ≤ x := by omega
    simp [Nat.min_eq_right h', Nat.max_eq_left h', initial_symm]

theorem initial_edge_bound {x y : Nat} (h : adj initial x y = true) : x < 18 ∧ y < 18 := by
  rw [adj_initial] at h
  simp [initial] at h
  exact h.1

structure Five where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  deriving DecidableEq, Repr

def Five.verts (w : Five) : List Nat := [w.a,w.b,w.c,w.d,w.e]

def Five.pairs (w : Five) : List (Nat × Nat × Bool) :=
  [(w.a,w.b,true),(w.a,w.c,true),(w.b,w.c,true),(w.a,w.d,true),(w.b,w.e,true),
   (w.a,w.e,false),(w.b,w.d,false),(w.c,w.d,false),(w.c,w.e,false),(w.d,w.e,false)]

def BullAt (g : Graph) (n : Nat) (w : Five) : Prop :=
  w.verts.Nodup ∧ (∀ x ∈ w.verts, x < n) ∧
  ∀ p ∈ w.pairs, adj g p.1 p.2.1 = p.2.2

def BullFree (g : Graph) (n : Nat) : Prop := ∀ w : Five, ¬ BullAt g n w

theorem initial_free (n : Nat) : BullFree initial n := by
  intro w h
  rcases h with ⟨_,_,h⟩
  have ab := h (w.a,w.b,true) (by simp [Five.pairs])
  have ac := h (w.a,w.c,true) (by simp [Five.pairs])
  have bc := h (w.b,w.c,true) (by simp [Five.pairs])
  have ad := h (w.a,w.d,true) (by simp [Five.pairs])
  have be := h (w.b,w.e,true) (by simp [Five.pairs])
  have ae := h (w.a,w.e,false) (by simp [Five.pairs])
  have bd := h (w.b,w.d,false) (by simp [Five.pairs])
  have cd := h (w.c,w.d,false) (by simp [Five.pairs])
  have ce := h (w.c,w.e,false) (by simp [Five.pairs])
  have de := h (w.d,w.e,false) (by simp [Five.pairs])
  have ba := initial_edge_bound ab
  have ca := initial_edge_bound ac
  have da := initial_edge_bound ad
  have ea := initial_edge_bound be
  simp only [adj_initial, initial, ba.1, ba.2, ca.2, da.2, ea.2, decide_true, Bool.true_and, ite_true] at ab ac bc ad be ae bd cd ce de
  have u := no_bullBV (BitVec.ofNat 5 w.a) (BitVec.ofNat 5 w.b) (BitVec.ofNat 5 w.c) (BitVec.ofNat 5 w.d) (BitVec.ofNat 5 w.e)
  simp [bullBV, ab, ac, bc, ad, be, ae, bd, cd, ce, de] at u

-- A guarded pair is a cross-module pair other than a pair over base {5,8}.
def guarded (x y : Nat) : Bool :=
  let a := labBV (BitVec.ofNat 5 (min x y))
  let b := labBV (BitVec.ofNat 5 (max x y))
  (max x y < 18) && (a != b) && !((a == 5 && b == 8) || (a == 8 && b == 5))

theorem protected_bound {x y : Nat} (h : guarded x y = true) : x < 18 ∧ y < 18 := by
  have h' : max x y < 18 := by
    simp only [guarded, Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1.1
  omega

theorem protected_samePair {a b x y : Nat} (h : samePair a b x y = true) :
    guarded a b = guarded x y := by
  simp [samePair] at h
  simp [guarded, h.1, h.2]

def Agree (g : Graph) : Prop := ∀ x y, guarded x y = true → adj g x y = adj initial x y

def prediction (a b : Nat) (k : Bool) (x y : Nat) : Bool :=
  if guarded x y then
    if samePair a b x y then !(adj initial x y) else adj initial x y
  else k

theorem actual_prediction (g : Graph) (a b u v x y : Nat) (k : Bool)
    (hp : guarded a b = true) (hA : Agree g) (hk : adj g u v = k)
    (hallow : guarded x y = true ∨ samePair u v x y = true) :
    adj (flip g a b) x y = prediction a b k x y := by
  rw [adj_flip]
  unfold prediction
  by_cases h : guarded x y = true
  · simp [h, hA x y h]
  · have hn : guarded x y = false := Bool.eq_false_iff.mpr h
    have hs : samePair u v x y = true := hallow.resolve_left h
    have hflip : samePair a b x y = false := by
      apply Bool.eq_false_iff.mpr
      intro hc
      have he := protected_samePair hc
      simp [hp, hn] at he
    rw [← adj_samePair g hs, hk]
    simp [hn, hflip]

structure Cert where
  u : Nat
  v : Nat
  zero : Five
  one : Five
  deriving Repr

def certRow : Nat → Nat → Cert
  | 0, 1 => ⟨0,0,⟨0,9,5,1,4⟩,⟨0,9,5,1,4⟩⟩
  | 0, 2 => ⟨0,0,⟨5,6,2,0,4⟩,⟨5,6,2,0,4⟩⟩
  | 0, 3 => ⟨0,0,⟨3,4,8,0,6⟩,⟨3,4,8,0,6⟩⟩
  | 0, 4 => ⟨0,0,⟨0,4,9,2,3⟩,⟨0,4,9,2,3⟩⟩
  | 0, 5 => ⟨0,0,⟨2,6,5,0,4⟩,⟨2,6,5,0,4⟩⟩
  | 0, 6 => ⟨6,15,⟨2,0,6,15,9⟩,⟨6,7,15,0,1⟩⟩
  | 0, 7 => ⟨0,0,⟨7,0,9,1,2⟩,⟨7,0,9,1,2⟩⟩
  | 0, 8 => ⟨0,0,⟨8,7,1,0,6⟩,⟨8,7,1,0,6⟩⟩
  | 0, 9 => ⟨0,10,⟨5,9,10,0,4⟩,⟨10,2,0,9,6⟩⟩
  | 0, 11 => ⟨0,0,⟨0,9,5,11,4⟩,⟨0,9,5,11,4⟩⟩
  | 0, 12 => ⟨0,0,⟨5,6,12,0,4⟩,⟨5,6,12,0,4⟩⟩
  | 0, 13 => ⟨0,0,⟨13,4,8,0,6⟩,⟨13,4,8,0,6⟩⟩
  | 0, 14 => ⟨0,0,⟨0,14,9,2,3⟩,⟨0,14,9,2,3⟩⟩
  | 0, 15 => ⟨6,15,⟨2,0,15,6,9⟩,⟨15,7,6,0,1⟩⟩
  | 0, 16 => ⟨0,0,⟨16,0,9,1,2⟩,⟨16,0,9,1,2⟩⟩
  | 0, 17 => ⟨0,10,⟨5,17,10,0,4⟩,⟨10,2,0,17,6⟩⟩
  | 1, 2 => ⟨0,0,⟨2,6,5,1,4⟩,⟨2,6,5,1,4⟩⟩
  | 1, 3 => ⟨0,0,⟨8,4,3,1,6⟩,⟨8,4,3,1,6⟩⟩
  | 1, 4 => ⟨4,14,⟨3,1,4,14,7⟩,⟨4,9,14,1,0⟩⟩
  | 1, 5 => ⟨0,0,⟨5,9,0,1,4⟩,⟨5,9,0,1,4⟩⟩
  | 1, 6 => ⟨0,0,⟨6,1,7,2,3⟩,⟨6,1,7,2,3⟩⟩
  | 1, 7 => ⟨1,11,⟨8,7,11,1,6⟩,⟨11,3,1,7,4⟩⟩
  | 1, 8 => ⟨0,0,⟨3,4,8,1,6⟩,⟨3,4,8,1,6⟩⟩
  | 1, 9 => ⟨0,0,⟨9,1,7,0,3⟩,⟨9,1,7,0,3⟩⟩
  | 1, 10 => ⟨0,0,⟨10,9,5,1,4⟩,⟨10,9,5,1,4⟩⟩
  | 1, 12 => ⟨0,0,⟨12,6,5,1,4⟩,⟨12,6,5,1,4⟩⟩
  | 1, 13 => ⟨0,0,⟨8,4,13,1,6⟩,⟨8,4,13,1,6⟩⟩
  | 1, 14 => ⟨4,14,⟨3,1,14,4,7⟩,⟨14,9,4,1,0⟩⟩
  | 1, 15 => ⟨0,0,⟨15,1,7,2,3⟩,⟨15,1,7,2,3⟩⟩
  | 1, 16 => ⟨1,11,⟨8,16,11,1,6⟩,⟨11,3,1,16,4⟩⟩
  | 1, 17 => ⟨0,0,⟨17,1,7,0,3⟩,⟨17,1,7,0,3⟩⟩
  | 2, 3 => ⟨0,0,⟨3,8,4,2,7⟩,⟨3,8,4,2,7⟩⟩
  | 2, 4 => ⟨0,0,⟨2,4,6,0,3⟩,⟨2,4,6,0,3⟩⟩
  | 2, 5 => ⟨0,0,⟨0,9,5,2,4⟩,⟨0,9,5,2,4⟩⟩
  | 2, 6 => ⟨2,12,⟨5,6,12,2,4⟩,⟨12,0,2,6,9⟩⟩
  | 2, 7 => ⟨0,0,⟨2,7,6,0,1⟩,⟨2,7,6,0,1⟩⟩
  | 2, 8 => ⟨0,0,⟨8,7,1,2,9⟩,⟨8,7,1,2,9⟩⟩
  | 2, 9 => ⟨9,17,⟨0,2,9,17,6⟩,⟨9,7,17,2,1⟩⟩
  | 2, 10 => ⟨0,0,⟨5,6,2,10,4⟩,⟨5,6,2,10,4⟩⟩
  | 2, 11 => ⟨0,0,⟨2,6,5,11,4⟩,⟨2,6,5,11,4⟩⟩
  | 2, 13 => ⟨0,0,⟨13,8,4,2,7⟩,⟨13,8,4,2,7⟩⟩
  | 2, 14 => ⟨0,0,⟨2,14,6,0,3⟩,⟨2,14,6,0,3⟩⟩
  | 2, 15 => ⟨2,12,⟨5,15,12,2,4⟩,⟨12,0,2,15,9⟩⟩
  | 2, 16 => ⟨0,0,⟨2,16,6,0,1⟩,⟨2,16,6,0,1⟩⟩
  | 2, 17 => ⟨9,17,⟨0,2,17,9,6⟩,⟨17,7,9,2,1⟩⟩
  | 3, 4 => ⟨3,13,⟨8,4,13,3,6⟩,⟨13,1,3,4,7⟩⟩
  | 3, 5 => ⟨0,0,⟨5,9,0,3,7⟩,⟨5,9,0,3,7⟩⟩
  | 3, 6 => ⟨0,0,⟨3,6,4,1,2⟩,⟨3,6,4,1,2⟩⟩
  | 3, 7 => ⟨7,16,⟨1,3,7,16,4⟩,⟨7,9,16,3,0⟩⟩
  | 3, 8 => ⟨0,0,⟨1,7,8,3,6⟩,⟨1,7,8,3,6⟩⟩
  | 3, 9 => ⟨0,0,⟨9,3,4,0,1⟩,⟨9,3,4,0,1⟩⟩
  | 3, 10 => ⟨0,0,⟨3,4,8,10,6⟩,⟨3,4,8,10,6⟩⟩
  | 3, 11 => ⟨0,0,⟨8,4,3,11,6⟩,⟨8,4,3,11,6⟩⟩
  | 3, 12 => ⟨0,0,⟨3,8,4,12,7⟩,⟨3,8,4,12,7⟩⟩
  | 3, 14 => ⟨3,13,⟨8,14,13,3,6⟩,⟨13,1,3,14,7⟩⟩
  | 3, 15 => ⟨0,0,⟨3,15,4,1,2⟩,⟨3,15,4,1,2⟩⟩
  | 3, 16 => ⟨7,16,⟨1,3,16,7,4⟩,⟨16,9,7,3,0⟩⟩
  | 3, 17 => ⟨0,0,⟨17,3,4,0,1⟩,⟨17,3,4,0,1⟩⟩
  | 4, 5 => ⟨0,0,⟨5,4,6,0,3⟩,⟨5,4,6,0,3⟩⟩
  | 4, 6 => ⟨0,0,⟨9,5,0,4,6⟩,⟨9,5,0,4,6⟩⟩
  | 4, 7 => ⟨0,0,⟨9,7,4,0,1⟩,⟨9,7,4,0,1⟩⟩
  | 4, 8 => ⟨4,14,⟨3,8,14,4,7⟩,⟨14,9,4,8,0⟩⟩
  | 4, 9 => ⟨0,0,⟨8,7,1,4,9⟩,⟨8,7,1,4,9⟩⟩
  | 4, 10 => ⟨0,0,⟨10,4,9,2,3⟩,⟨10,4,9,2,3⟩⟩
  | 4, 11 => ⟨4,14,⟨3,11,4,14,7⟩,⟨4,9,14,11,0⟩⟩
  | 4, 12 => ⟨0,0,⟨12,4,6,0,3⟩,⟨12,4,6,0,3⟩⟩
  | 4, 13 => ⟨3,13,⟨8,4,3,13,6⟩,⟨3,1,13,4,7⟩⟩
  | 4, 15 => ⟨0,0,⟨9,5,0,4,15⟩,⟨9,5,0,4,15⟩⟩
  | 4, 16 => ⟨0,0,⟨9,16,4,0,1⟩,⟨9,16,4,0,1⟩⟩
  | 4, 17 => ⟨0,0,⟨8,7,1,4,17⟩,⟨8,7,1,4,17⟩⟩
  | 5, 6 => ⟨6,15,⟨2,5,15,6,9⟩,⟨15,7,6,5,1⟩⟩
  | 5, 7 => ⟨0,0,⟨5,7,6,0,1⟩,⟨5,7,6,0,1⟩⟩
  | 5, 9 => ⟨9,17,⟨0,5,17,9,6⟩,⟨17,7,9,5,1⟩⟩
  | 5, 10 => ⟨0,0,⟨2,6,5,10,4⟩,⟨2,6,5,10,4⟩⟩
  | 5, 11 => ⟨0,0,⟨5,9,0,11,4⟩,⟨5,9,0,11,4⟩⟩
  | 5, 12 => ⟨0,0,⟨0,9,5,12,4⟩,⟨0,9,5,12,4⟩⟩
  | 5, 13 => ⟨0,0,⟨5,9,0,13,7⟩,⟨5,9,0,13,7⟩⟩
  | 5, 14 => ⟨0,0,⟨5,14,6,0,3⟩,⟨5,14,6,0,3⟩⟩
  | 5, 15 => ⟨6,15,⟨2,5,6,15,9⟩,⟨6,7,15,5,1⟩⟩
  | 5, 16 => ⟨0,0,⟨5,16,6,0,1⟩,⟨5,16,6,0,1⟩⟩
  | 5, 17 => ⟨9,17,⟨0,5,9,17,6⟩,⟨9,7,17,5,1⟩⟩
  | 6, 7 => ⟨0,0,⟨5,9,0,6,7⟩,⟨5,9,0,6,7⟩⟩
  | 6, 8 => ⟨0,0,⟨8,6,4,1,2⟩,⟨8,6,4,1,2⟩⟩
  | 6, 9 => ⟨0,0,⟨9,7,6,0,1⟩,⟨9,7,6,0,1⟩⟩
  | 6, 10 => ⟨6,15,⟨2,10,6,15,9⟩,⟨6,7,15,10,1⟩⟩
  | 6, 11 => ⟨0,0,⟨6,11,7,2,3⟩,⟨6,11,7,2,3⟩⟩
  | 6, 12 => ⟨2,12,⟨5,6,2,12,4⟩,⟨2,0,12,6,9⟩⟩
  | 6, 13 => ⟨0,0,⟨13,6,4,1,2⟩,⟨13,6,4,1,2⟩⟩
  | 6, 14 => ⟨0,0,⟨9,5,0,14,6⟩,⟨9,5,0,14,6⟩⟩
  | 6, 16 => ⟨0,0,⟨5,9,0,6,16⟩,⟨5,9,0,6,16⟩⟩
  | 6, 17 => ⟨0,0,⟨17,7,6,0,1⟩,⟨17,7,6,0,1⟩⟩
  | 7, 8 => ⟨7,16,⟨1,8,16,7,4⟩,⟨16,9,7,8,0⟩⟩
  | 7, 9 => ⟨0,0,⟨6,5,2,7,9⟩,⟨6,5,2,7,9⟩⟩
  | 7, 10 => ⟨0,0,⟨7,10,9,1,2⟩,⟨7,10,9,1,2⟩⟩
  | 7, 11 => ⟨1,11,⟨8,7,1,11,6⟩,⟨1,3,11,7,4⟩⟩
  | 7, 12 => ⟨0,0,⟨12,7,6,0,1⟩,⟨12,7,6,0,1⟩⟩
  | 7, 13 => ⟨7,16,⟨1,13,7,16,4⟩,⟨7,9,16,13,0⟩⟩
  | 7, 14 => ⟨0,0,⟨9,7,14,0,1⟩,⟨9,7,14,0,1⟩⟩
  | 7, 15 => ⟨0,0,⟨5,9,0,15,7⟩,⟨5,9,0,15,7⟩⟩
  | 7, 17 => ⟨0,0,⟨6,5,2,7,17⟩,⟨6,5,2,7,17⟩⟩
  | 8, 9 => ⟨0,0,⟨9,8,4,0,1⟩,⟨9,8,4,0,1⟩⟩
  | 8, 10 => ⟨0,0,⟨8,7,1,10,6⟩,⟨8,7,1,10,6⟩⟩
  | 8, 11 => ⟨0,0,⟨3,4,8,11,6⟩,⟨3,4,8,11,6⟩⟩
  | 8, 12 => ⟨0,0,⟨8,7,1,12,9⟩,⟨8,7,1,12,9⟩⟩
  | 8, 13 => ⟨0,0,⟨1,7,8,13,6⟩,⟨1,7,8,13,6⟩⟩
  | 8, 14 => ⟨4,14,⟨3,8,4,14,7⟩,⟨4,9,14,8,0⟩⟩
  | 8, 15 => ⟨0,0,⟨8,15,4,1,2⟩,⟨8,15,4,1,2⟩⟩
  | 8, 16 => ⟨7,16,⟨1,8,7,16,4⟩,⟨7,9,16,8,0⟩⟩
  | 8, 17 => ⟨0,0,⟨17,8,4,0,1⟩,⟨17,8,4,0,1⟩⟩
  | 9, 10 => ⟨0,10,⟨5,9,0,10,4⟩,⟨0,2,10,9,6⟩⟩
  | 9, 11 => ⟨0,0,⟨9,11,7,0,3⟩,⟨9,11,7,0,3⟩⟩
  | 9, 12 => ⟨9,17,⟨0,12,9,17,6⟩,⟨9,7,17,12,1⟩⟩
  | 9, 13 => ⟨0,0,⟨9,13,4,0,1⟩,⟨9,13,4,0,1⟩⟩
  | 9, 14 => ⟨0,0,⟨8,7,1,14,9⟩,⟨8,7,1,14,9⟩⟩
  | 9, 15 => ⟨0,0,⟨9,7,15,0,1⟩,⟨9,7,15,0,1⟩⟩
  | 9, 16 => ⟨0,0,⟨6,5,2,16,9⟩,⟨6,5,2,16,9⟩⟩
  | 10, 11 => ⟨0,0,⟨10,9,5,11,4⟩,⟨10,9,5,11,4⟩⟩
  | 10, 12 => ⟨0,0,⟨5,6,12,10,4⟩,⟨5,6,12,10,4⟩⟩
  | 10, 13 => ⟨0,0,⟨13,4,8,10,6⟩,⟨13,4,8,10,6⟩⟩
  | 10, 14 => ⟨0,0,⟨10,14,9,2,3⟩,⟨10,14,9,2,3⟩⟩
  | 10, 15 => ⟨6,15,⟨2,10,15,6,9⟩,⟨15,7,6,10,1⟩⟩
  | 10, 16 => ⟨0,0,⟨16,10,9,1,2⟩,⟨16,10,9,1,2⟩⟩
  | 10, 17 => ⟨0,10,⟨5,17,0,10,4⟩,⟨0,2,10,17,6⟩⟩
  | 11, 12 => ⟨0,0,⟨12,6,5,11,4⟩,⟨12,6,5,11,4⟩⟩
  | 11, 13 => ⟨0,0,⟨8,4,13,11,6⟩,⟨8,4,13,11,6⟩⟩
  | 11, 14 => ⟨4,14,⟨3,11,14,4,7⟩,⟨14,9,4,11,0⟩⟩
  | 11, 15 => ⟨0,0,⟨15,11,7,2,3⟩,⟨15,11,7,2,3⟩⟩
  | 11, 16 => ⟨1,11,⟨8,16,1,11,6⟩,⟨1,3,11,16,4⟩⟩
  | 11, 17 => ⟨0,0,⟨17,11,7,0,3⟩,⟨17,11,7,0,3⟩⟩
  | 12, 13 => ⟨0,0,⟨13,8,4,12,7⟩,⟨13,8,4,12,7⟩⟩
  | 12, 14 => ⟨0,0,⟨12,14,6,0,3⟩,⟨12,14,6,0,3⟩⟩
  | 12, 15 => ⟨2,12,⟨5,15,2,12,4⟩,⟨2,0,12,15,9⟩⟩
  | 12, 16 => ⟨0,0,⟨12,16,6,0,1⟩,⟨12,16,6,0,1⟩⟩
  | 12, 17 => ⟨9,17,⟨0,12,17,9,6⟩,⟨17,7,9,12,1⟩⟩
  | 13, 14 => ⟨3,13,⟨8,14,3,13,6⟩,⟨3,1,13,14,7⟩⟩
  | 13, 15 => ⟨0,0,⟨13,15,4,1,2⟩,⟨13,15,4,1,2⟩⟩
  | 13, 16 => ⟨7,16,⟨1,13,16,7,4⟩,⟨16,9,7,13,0⟩⟩
  | 13, 17 => ⟨0,0,⟨17,13,4,0,1⟩,⟨17,13,4,0,1⟩⟩
  | 14, 15 => ⟨0,0,⟨9,5,0,14,15⟩,⟨9,5,0,14,15⟩⟩
  | 14, 16 => ⟨0,0,⟨9,16,14,0,1⟩,⟨9,16,14,0,1⟩⟩
  | 14, 17 => ⟨0,0,⟨8,7,1,14,17⟩,⟨8,7,1,14,17⟩⟩
  | 15, 16 => ⟨0,0,⟨5,9,0,15,16⟩,⟨5,9,0,15,16⟩⟩
  | 15, 17 => ⟨0,0,⟨17,7,15,0,1⟩,⟨17,7,15,0,1⟩⟩
  | 16, 17 => ⟨0,0,⟨6,5,2,16,17⟩,⟨6,5,2,16,17⟩⟩
  | _, _ => ⟨0,0,⟨0,0,0,0,0⟩,⟨0,0,0,0,0⟩⟩

def row (a b : Nat) : Cert := certRow (min a b) (max a b)

def witnessCheck (a b u v : Nat) (k : Bool) (w : Five) : Bool :=
  decide w.verts.Nodup && w.verts.all (fun x => x < 18) &&
  w.pairs.all (fun p => (guarded p.1 p.2.1 || samePair u v p.1 p.2.1) &&
    (prediction a b k p.1 p.2.1 == p.2.2))

def rowCheck (a b : Nat) : Bool :=
  let r := row a b
  witnessCheck a b r.u r.v false r.zero && witnessCheck a b r.u r.v true r.one

theorem rowCheck_all : ∀ a b : Fin 18, guarded a.val b.val = true → rowCheck a.val b.val = true := by
  decide

theorem witness_sound (g : Graph) (n a b u v : Nat) (w : Five) (k : Bool)
    (hn : 18 ≤ n) (hp : guarded a b = true) (hA : Agree g) (hk : adj g u v = k)
    (hc : witnessCheck a b u v k w = true) : BullAt (flip g a b) n w := by
  simp only [witnessCheck, Bool.and_eq_true, decide_eq_true_eq] at hc
  refine ⟨hc.1.1, ?_, ?_⟩
  · intro x hx
    have h := List.all_eq_true.mp hc.1.2 x hx
    simp only [decide_eq_true_eq] at h
    omega
  · intro p hmem
    have h := List.all_eq_true.mp hc.2 p hmem
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    exact (actual_prediction g a b u v p.1 p.2.1 k hp hA hk h.1).trans h.2

theorem protected_flip_not_free (g : Graph) (n a b : Nat) (hn : 18 ≤ n)
    (hp : guarded a b = true) (hA : Agree g) : ¬ BullFree (flip g a b) n := by
  intro hf
  have hab := protected_bound hp
  have hc := rowCheck_all ⟨a, hab.1⟩ ⟨b, hab.2⟩ hp
  simp only [rowCheck, Bool.and_eq_true] at hc
  cases hk : adj g (row a b).u (row a b).v
  · exact hf (row a b).zero (witness_sound g n a b _ _ _ false hn hp hA hk hc.1)
  · exact hf (row a b).one (witness_sound g n a b _ _ _ true hn hp hA hk hc.2)

-- Reachability in the literal labelled single-edge-flip graph, with every state bull-free.
inductive Reachable (n : Nat) : Graph → Prop where
  | start : Reachable n initial
  | step {g : Graph} {a b : Nat} (prev : Reachable n g) (hab : a < b) (hb : b < n)
      (free : BullFree (flip g a b) n) : Reachable n (flip g a b)

theorem reachable_agree (n : Nat) (hn : 18 ≤ n) {g : Graph} (h : Reachable n g) : Agree g := by
  induction h with
  | start => intro x y _; rfl
  | @step g a b prev hab hb hfree ih =>
    have hp : guarded a b = false := by
      apply Bool.eq_false_iff.mpr
      intro hh
      exact protected_flip_not_free g n a b hn hh ih hfree
    intro x y hxy
    have hne : samePair a b x y = false := by
      apply Bool.eq_false_iff.mpr
      intro hs
      have he := protected_samePair hs
      simp [hp, hxy] at he
    rw [adj_flip]
    simp [hne, ih x y hxy]

def empty : Graph := fun _ _ => false

theorem empty_free (n : Nat) : BullFree empty n := by
  intro w h
  have e := h.2.2 (w.a,w.b,true) (by simp [Five.pairs])
  simp [adj, empty] at e

theorem initial_neq_empty : adj initial 0 2 = true ∧ adj empty 0 2 = false := by decide

theorem disconnected (n : Nat) (hn : 18 ≤ n) :
    BullFree initial n ∧ BullFree empty n ∧ ¬ Reachable n empty := by
  refine ⟨initial_free n, empty_free n, ?_⟩
  intro h
  have H := reachable_agree n hn h 0 2 (by decide)
  rw [initial_neq_empty.1, initial_neq_empty.2] at H
  contradiction

-- This relation identifies arbitrary representatives of the same finite simple graph.
-- It removes any dependence on raw function values outside the vertex set or below
-- the diagonal. Equality on loops is harmless: simple-graph loops are always false.
def EqualOn (n : Nat) (g h : Graph) : Prop :=
  ∀ x y, x < n → y < n → adj g x y = adj h x y

theorem pair_vertices (w : Five) (p : Nat × Nat × Bool) (hp : p ∈ w.pairs) :
    p.1 ∈ w.verts ∧ p.2.1 ∈ w.verts := by
  simp only [Five.pairs, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h <;> subst p <;> simp [Five.verts]

theorem free_transfer (n : Nat) (g h : Graph) (eq : EqualOn n g h)
    (hf : BullFree h n) : BullFree g n := by
  intro w hw
  apply hf w
  refine ⟨hw.1, hw.2.1, ?_⟩
  intro p hp
  have hv := pair_vertices w p hp
  exact (eq p.1 p.2.1 (hw.2.1 _ hv.1) (hw.2.1 _ hv.2)).symm.trans (hw.2.2 p hp)

inductive FlipPath (n : Nat) : Graph → Prop where
  | start {g : Graph} (eq : EqualOn n initial g) : FlipPath n g
  | step {g h : Graph} {a b : Nat} (prev : FlipPath n g) (hab : a < b) (hb : b < n)
      (edit : EqualOn n (flip g a b) h) (free : BullFree h n) : FlipPath n h

theorem flipPath_agree (n : Nat) (hn : 18 ≤ n) {g : Graph} (h : FlipPath n g) : Agree g := by
  induction h with
  | @start g eq =>
    intro x y hp
    have hb := protected_bound hp
    exact (eq x y (by omega) (by omega)).symm
  | @step g h a b prev hab hb edit hfree ih =>
    have hp : guarded a b = false := by
      apply Bool.eq_false_iff.mpr
      intro hh
      exact protected_flip_not_free g n a b hn hh ih (free_transfer n _ _ edit hfree)
    intro x y hxy
    have bd := protected_bound hxy
    have hne : samePair a b x y = false := by
      apply Bool.eq_false_iff.mpr
      intro hs
      have he := protected_samePair hs
      simp [hp, hxy] at he
    rw [← edit x y (by omega) (by omega), adj_flip]
    simp [hne, ih x y hxy]

theorem disconnected_exact (n : Nat) (hn : 18 ≤ n) :
    BullFree initial n ∧ BullFree empty n ∧ ¬ FlipPath n empty := by
  refine ⟨initial_free n, empty_free n, ?_⟩
  intro h
  have H := flipPath_agree n hn h 0 2 (by decide)
  rw [initial_neq_empty.1, initial_neq_empty.2] at H
  contradiction

#print axioms no_bullBV
#print axioms triangle_covered
#print axioms triangle_checked
#print axioms rowCheck_all
#print axioms protected_flip_not_free
#print axioms disconnected_exact
end Bull81
