import Std

namespace TernaryCounter19

abbrev Row := Int × Int × Int
abbrev Digit := Nat → Int → Int
abbrev Label := Nat × Int

def rowSum (r : Row) : Int := r.1 + r.2.1 + r.2.2
def digits (d : Digit) (r : Row) : Row := (d 0 r.1, d 1 r.2.1, d 2 r.2.2)
def nz (x : Int) : Nat := if x = 0 then 0 else 1
def neg (x : Int) : Nat := if x = -1 then 1 else 0
def nzRow (r : Row) : Nat := nz r.1 + nz r.2.1 + nz r.2.2
def negRow (r : Row) : Nat := neg r.1 + neg r.2.1 + neg r.2.2
def rainbow (a b c : Int) : Prop := -1 ≤ a ∧ a ≤ 1 ∧ -1 ≤ b ∧ b ≤ 1 ∧ -1 ≤ c ∧ c ≤ 1 ∧ a+b+c=0 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

theorem repeated_row (a b c : Row) (t : Int)
    (r0 : rainbow a.1 b.1 c.1) (r1 : rainbow a.2.1 b.2.1 c.2.1)
    (r2 : rainbow a.2.2 b.2.2 c.2.2)
    (ha : rowSum a = t) (hb : rowSum b = t) (ht : -1 ≤ t ∧ t ≤ 1) :
    nzRow c = 2 ∧ (negRow c : Int) = 1+t := by
  rcases a with ⟨a0,a1,a2⟩; rcases b with ⟨b0,b1,b2⟩; rcases c with ⟨c0,c1,c2⟩
  simp [rainbow,rowSum,nzRow,negRow,nz,neg] at *
  have h0 : c0 = -1 ∨ c0 = 0 ∨ c0 = 1 := by omega
  have h1 : c1 = -1 ∨ c1 = 0 ∨ c1 = 1 := by omega
  have h2 : c2 = -1 ∨ c2 = 0 ∨ c2 = 1 := by omega
  rcases h0 with h0|h0|h0 <;> rcases h1 with h1|h1|h1 <;> rcases h2 with h2|h2|h2 <;> simp_all <;> omega

theorem literal_row_bound (c : Row) (h0 : -1 ≤ c.1 ∧ c.1 ≤ 1)
    (h1 : -1 ≤ c.2.1 ∧ c.2.1 ≤ 1) (h2 : -1 ≤ c.2.2 ∧ c.2.2 ≤ 1)
    (hs : rowSum c = 0) : nzRow c ≤ 2 := by
  rcases c with ⟨c0,c1,c2⟩
  simp [rowSum,nzRow,nz] at *
  split <;> split <;> split <;> simp_all <;> omega

theorem literal_row_negative (c : Row) (h0 : -1 ≤ c.1 ∧ c.1 ≤ 1)
    (h1 : -1 ≤ c.2.1 ∧ c.2.1 ≤ 1) (h2 : -1 ≤ c.2.2 ∧ c.2.2 ≤ 1)
    (hs : rowSum c = 0) (hn : nzRow c = 2) : negRow c = 1 := by
  rcases c with ⟨c0,c1,c2⟩
  simp [rowSum,nzRow,nz,negRow,neg] at *
  have g0 : c0 = -1 ∨ c0 = 0 ∨ c0 = 1 := by omega
  have g1 : c1 = -1 ∨ c1 = 0 ∨ c1 = 1 := by omega
  have g2 : c2 = -1 ∨ c2 = 0 ∨ c2 = 1 := by omega
  rcases g0 with g0|g0|g0 <;> rcases g1 with g1|g1|g1 <;> rcases g2 with g2|g2|g2 <;> simp_all <;> omega

def labels (r : Row) : List Label := [(0,r.1),(1,r.2.1),(2,r.2.2)]
def totalNZ (L : List Row) (d : Digit) : Nat := ((L.flatMap labels).map (fun p => nz (d p.1 p.2))).sum

theorem total_cons (r : Row) (L : List Row) (d : Digit) : totalNZ (r::L) d = nzRow (digits d r) + totalNZ L d := by
  simp [totalNZ,labels,nzRow,digits,List.sum_append,Nat.add_assoc]

theorem total_exact (L : List Row) (d : Digit) (h : ∀ r ∈ L, nzRow (digits d r) = 2) : totalNZ L d = 2*L.length := by
  induction L with
  | nil => rfl
  | cons r L ih =>
    rw [total_cons,h r (by simp),ih (fun s hs => h s (by simp [hs]))]
    simp; omega

theorem total_bound (L : List Row) (d : Digit) (h : ∀ r ∈ L, nzRow (digits d r) ≤ 2) : totalNZ L d ≤ 2*L.length := by
  induction L with
  | nil => simp [totalNZ]
  | cons r L ih =>
    rw [total_cons]
    have h1 := h r (by simp)
    have h2 := ih (fun s hs => h s (by simp [hs]))
    simp; omega

theorem total_saturation (L : List Row) (d : Digit) (h : ∀ r ∈ L, nzRow (digits d r) ≤ 2)
    (he : totalNZ L d = 2*L.length) : ∀ r ∈ L, nzRow (digits d r) = 2 := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have h1 := h a (by simp)
    have hL : ∀ r ∈ L, nzRow (digits d r) ≤ 2 := fun s hs => h s (by simp [hs])
    have h2 := total_bound L d hL
    rw [total_cons] at he
    simp at he
    have ha : nzRow (digits d a) = 2 := by omega
    have ht : totalNZ L d = 2*L.length := by omega
    intro r hr
    simp at hr
    rcases hr with rfl|hr
    · exact ha
    · exact ih hL ht r hr

theorem perm_sum {L M : List Nat} (h : L.Perm M) : L.sum = M.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Nat.add_comm,Nat.add_left_comm]
  | trans _ _ h1 h2 => exact h1.trans h2

-- Explicit punctured-domain witness; first five H rows and first two K rows form obstruction.
def H : List Row := [
  (14, 64, 63),
  (15, 62, 64),
  (64, 61, 16),
  (63, 17, 61),
  (62, -30, -32),
  (-56, -54, -31),
  (-54, 36, 18),
  (-53, 48, 5),
  (-28, -52, -61),
  (-27, 16, 11),
  (-25, 40, -15),
  (46, 33, 62),
  (-11, -29, 40),
  (-30, -28, 58),
  (-60, 41, 19),
  (20, 8, -28),
  (58, -32, -26),
  (-8, 44, -36),
  (53, -26, -27),
  (-24, -55, -62),
  (-23, -58, -60),
  (16, -24, 8),
  (6, -51, 45),
  (41, -33, -8),
  (42, 12, -54),
  (45, -57, 12),
  (10, -56, 46),
  (51, 43, 47),
  (-26, 6, 20),
  (8, -25, 17),
  (5, 47, -52),
  (43, -6, -37),
  (18, 11, -29),
  (9, -53, 44),
  (44, 59, 38),
  (50, 42, 49),
  (57, -27, -30),
  (47, 52, 42),
  (48, 45, 48),
  (-31, 55, -24),
  (-61, -31, -49),
  (61, 39, 41),
  (-29, 5, 24),
  (7, 18, -25),
  (21, -60, 39),
  (19, -62, 43),
  (39, 7, -46),
  (40, -50, 10),
  (-32, 46, -14),
  (-33, 38, -5),
  (29, -23, -6),
  (13, 20, -33),
  (52, -18, -34),
  (-35, -22, 57),
  (-6, 29, -23),
  (-34, 19, 15),
  (38, 13, -51),
  (37, 26, -63),
  (27, 37, -64),
  (32, -10, -22),
  (49, -14, -35),
  (-7, 49, -42),
  (-18, -19, 37),
  (26, -59, 33),
  (-62, -21, -58),
  (-15, -20, 35),
  (-63, 31, 32),
  (-22, -38, 60),
  (-64, 9, 55),
  (-37, 50, -13),
  (54, -61, 7),
  (-58, 22, 36),
  (-21, -35, 56),
  (-19, -63, -59),
  (-57, 23, 34),
  (-48, 35, 13),
  (36, 21, -57),
  (34, -64, 30),
  (12, -5, -7),
  (-39, 51, -12),
  (55, -16, -39),
  (23, 15, -38),
  (35, 53, 53),
  (30, 10, -40),
  (33, -12, -21),
  (-36, 27, 9),
  (31, -37, 6),
  (-45, 14, 31),
  (-59, -41, -41),
  (11, -34, 23),
  (-20, -9, 29),
  (-17, -42, 59),
  (28, -17, -11),
  (22, 34, -56),
  (-55, -43, -43),
  (-51, 25, 26),
  (-16, 60, -44),
  (-50, -36, -55),
  (-40, -48, -53),
  (-52, -39, -50),
  (-42, 58, -16),
  (-41, -13, 54),
  (-49, -44, -48),
  (-12, -15, 27),
  (-43, -7, 50),
  (24, -45, 21),
  (-13, 32, -19),
  (60, -40, -20),
  (-5, -46, 51),
  (-38, 24, 14),
  (-10, 28, -18),
  (-46, 63, -17),
  (25, -47, 22),
  (-14, -11, 25),
  (56, 57, 28),
  (-47, 56, -9),
  (-9, 54, -45),
  (-44, -8, 52),
  (17, 30, -47),
  (59, -49, -10)
]

def K : List Row := [
  (14, -30, 16),
  (15, 17, -32),
  (10, -60, 50),
  (41, -61, 20),
  (38, -59, 21),
  (37, -63, 26),
  (13, -62, 49),
  (7, -58, 51),
  (61, -56, -5),
  (25, -55, 30),
  (52, -57, 5),
  (5, -64, 59),
  (-7, -54, 61),
  (-11, -53, 64),
  (12, -52, 40),
  (27, -51, 24),
  (62, -50, -12),
  (59, -49, -10),
  (64, -48, -16),
  (53, -46, -7),
  (56, -47, -9),
  (22, -45, 23),
  (16, -44, 28),
  (34, -41, 7),
  (-5, -43, 48),
  (11, -42, 31),
  (-16, -40, 56),
  (57, -39, -18),
  (-9, -38, 47),
  (58, -37, -21),
  (60, -23, -37),
  (63, -27, -36),
  (-6, -36, 42),
  (-27, -35, 62),
  (50, -33, -17),
  (-10, -34, 44),
  (-29, -31, 60),
  (-52, -11, 63),
  (-36, -22, 58),
  (-38, -19, 57),
  (21, -32, 11),
  (19, -29, 10),
  (20, -28, 8),
  (-45, -8, 53),
  (-42, -12, 54),
  (-49, -6, 55),
  (-64, 12, 52),
  (54, 5, -59),
  (55, -25, -30),
  (51, -17, -34),
  (8, -26, 18),
  (46, 9, -55),
  (48, 16, -64),
  (45, -20, -25),
  (49, -9, -40),
  (47, -16, -31),
  (44, -15, -29),
  (42, -7, -35),
  (-33, -13, 46),
  (-22, -21, 43),
  (-35, -10, 45),
  (43, 18, -61),
  (40, -18, -22),
  (-47, 6, 41),
  (-12, -24, 36),
  (39, 19, -58),
  (-13, 55, -42),
  (35, 28, -63),
  (36, 8, -44),
  (-48, 10, 38),
  (33, 21, -54),
  (29, 33, -62),
  (26, 25, -51),
  (31, -5, -26),
  (32, 14, -46),
  (24, 24, -48),
  (-8, 64, -56),
  (18, 35, -53),
  (23, 29, -52),
  (30, 27, -57),
  (9, 41, -50),
  (28, 32, -60),
  (-14, 63, -49),
  (17, 30, -47),
  (6, 39, -45),
  (-17, 60, -43),
  (-20, 61, -41),
  (-19, 58, -39),
  (-15, 53, -38),
  (-23, -14, 37),
  (-18, 51, -33),
  (-21, 48, -27),
  (-34, 62, -28),
  (-26, 49, -23),
  (-32, 56, -24),
  (-40, 7, 33),
  (-25, 13, 12),
  (-24, 43, -19),
  (-39, 59, -20),
  (-30, 45, -15),
  (-28, 42, -14),
  (-44, 52, -8),
  (-46, 57, -11),
  (-43, 11, 32),
  (-41, 47, -6),
  (-31, 22, 9),
  (-60, 54, 6),
  (-37, 50, -13),
  (-54, 15, 39),
  (-55, 20, 35),
  (-63, 34, 29),
  (-57, 23, 34),
  (-62, 40, 22),
  (-59, 46, 13),
  (-53, 38, 15),
  (-51, 26, 25),
  (-61, 44, 17),
  (-58, 31, 27),
  (-56, 37, 19),
  (-50, 36, 14)
]

def J : List Int := (List.range 129).map (fun i : Nat => (Int.ofNat i)-64) |>.filter (fun x => x ≤ -5 || 5 ≤ x)
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def samePerm [BEq α] : List α → List α → Bool
  | [], ys => ys.isEmpty
  | x::xs, ys => ys.contains x && samePerm xs (ys.erase x)

theorem samePerm_sound [BEq α] [LawfulBEq α] (xs ys : List α) (h : samePerm xs ys = true) : xs.Perm ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [samePerm] at h ⊢
  | cons x xs ih =>
    simp [samePerm] at h
    exact (List.Perm.cons x (ih (ys.erase x) h.2)).trans (List.perm_cons_erase h.1).symm

theorem exact_domain : (H.map (fun r => r.1)).Perm J ∧
  (H.map (fun r => r.2.1)).Perm J ∧
  (H.map (fun r => r.2.2)).Perm J ∧
  (K.map (fun r => r.1)).Perm J ∧
  (K.map (fun r => r.2.1)).Perm J ∧
  (K.map (fun r => r.2.2)).Perm J := by
  repeat' apply And.intro
  all_goals apply samePerm_sound; decide

theorem exact_sums : H.all (fun r => rowSum r % 141 = 0) = true ∧ K.all (fun r => rowSum r = 0) = true := by decide

theorem label_perm : (H.flatMap labels).Perm (K.flatMap labels) := by
  apply samePerm_sound
  decide

theorem exact_counterexample (a b c : Digit)
    (hr : ∀ j x, rainbow (a j x) (b j x) (c j x))
    (ha : ∀ r ∈ H, rowSum (digits a r) = -(rowSum r / 141))
    (hb : ∀ r ∈ H, rowSum (digits b r) = -(rowSum r / 141))
    (hk : ∀ r ∈ K, rowSum (digits c r) = 0) : False := by
  have hcarry : ∀ r ∈ H, -1 ≤ -(rowSum r / 141) ∧ -(rowSum r / 141) ≤ 1 := by
    have h : H.all (fun r => -1 ≤ -(rowSum r / 141) && -(rowSum r / 141) ≤ 1) = true := by decide
    intro r hm
    have h' := (List.all_eq_true.mp h) r hm
    simpa using h'
  have hrep : ∀ r ∈ H, nzRow (digits c r) = 2 ∧ (negRow (digits c r) : Int) = 1-(rowSum r/141) := by
    intro r hm
    have h := repeated_row (digits a r) (digits b r) (digits c r) (-(rowSum r/141)) (hr 0 r.1) (hr 1 r.2.1) (hr 2 r.2.2) (ha r hm) (hb r hm) (hcarry r hm)
    exact ⟨h.1, by omega⟩
  have htH := total_exact H c (fun r hm => (hrep r hm).1)
  have hperm := perm_sum (label_perm.map (fun p => nz (c p.1 p.2)))
  change totalNZ H c = totalNZ K c at hperm
  have hlen : H.length = K.length := by decide
  have htK : totalNZ K c = 2*K.length := by omega
  have hKb : ∀ r ∈ K, nzRow (digits c r) ≤ 2 := by
    intro r hm
    have h0 := hr 0 r.1; have h1 := hr 1 r.2.1; have h2 := hr 2 r.2.2
    exact literal_row_bound (digits c r) ⟨h0.2.2.2.2.1,h0.2.2.2.2.2.1⟩ ⟨h1.2.2.2.2.1,h1.2.2.2.2.2.1⟩ ⟨h2.2.2.2.2.1,h2.2.2.2.2.2.1⟩ (hk r hm)
  have hKn : ∀ r ∈ K, negRow (digits c r) = 1 := by
    intro r hm
    have h0 := hr 0 r.1; have h1 := hr 1 r.2.1; have h2 := hr 2 r.2.2
    exact literal_row_negative (digits c r) ⟨h0.2.2.2.2.1,h0.2.2.2.2.2.1⟩ ⟨h1.2.2.2.2.1,h1.2.2.2.2.2.1⟩ ⟨h2.2.2.2.2.1,h2.2.2.2.2.2.1⟩ (hk r hm) (total_saturation K c hKb htK r hm)
  have h1 := (hrep (14,64,63) (by decide)).2
  have h2 := (hrep (15,62,64) (by decide)).2
  have h3 := (hrep (64,61,16) (by decide)).2
  have h4 := (hrep (63,17,61) (by decide)).2
  have h5 := (hrep (62,-30,-32) (by decide)).2
  have k1 := hKn (14,-30,16) (by decide)
  have k2 := hKn (15,17,-32) (by decide)
  simp [rowSum,negRow,digits] at h1 h2 h3 h4 h5 k1 k2
  omega

#print axioms exact_domain
#print axioms exact_sums
#print axioms repeated_row
#print axioms exact_counterexample
end TernaryCounter19
