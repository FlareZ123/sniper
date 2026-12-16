import Std

namespace A45

inductive Slot where
  | s0 | s1 | s2 | s3 | s4 | s5 | s6 | s7 | s8 | s9 | s10 | s11 | s12
  deriving DecidableEq, Repr

abbrev Row := Slot × Int

def Valid (h : Int) (r : Row) : Prop :=
  match r.1 with
  | .s12 => r.2 = 0
  | _ => -3*h ≤ r.2 ∧ r.2 ≤ 3*h

def Radius (h : Int) := 36*h+6

def X (h : Int) (r : Row) : Int :=
  match r.1 with
  | .s0 => (24)*h + (4) + (-2)*r.2
  | .s1 => (-15)*h + (-2) + (1)*r.2
  | .s2 => (-3)*h + (0) + (1)*r.2
  | .s3 => (24)*h + (5) + (-2)*r.2
  | .s4 => (15)*h + (3) + (1)*r.2
  | .s5 => (3)*h + (1) + (1)*r.2
  | .s6 => (-27)*h + (-4) + (1)*r.2
  | .s7 => (-21)*h + (-3) + (1)*r.2
  | .s8 => (-9)*h + (-1) + (1)*r.2
  | .s9 => (33)*h + (6) + (1)*r.2
  | .s10 => (-33)*h + (-6) + (1)*r.2
  | .s11 => (9)*h + (2) + (1)*r.2
  | .s12 => (-30)*h + (-5) + (0)*r.2

def Y (h : Int) (r : Row) : Int :=
  match r.1 with
  | .s0 => (-33)*h + (-6) + (1)*r.2
  | .s1 => (-18)*h + (-4) + (-2)*r.2
  | .s2 => (3)*h + (0) + (1)*r.2
  | .s3 => (9)*h + (1) + (1)*r.2
  | .s4 => (-6)*h + (-1) + (-2)*r.2
  | .s5 => (21)*h + (3) + (1)*r.2
  | .s6 => (27)*h + (5) + (1)*r.2
  | .s7 => (-6)*h + (-2) + (-2)*r.2
  | .s8 => (33)*h + (6) + (1)*r.2
  | .s9 => (-18)*h + (-3) + (-2)*r.2
  | .s10 => (15)*h + (2) + (1)*r.2
  | .s11 => (-27)*h + (-5) + (1)*r.2
  | .s12 => (24)*h + (4) + (0)*r.2

def Z (h : Int) (r : Row) : Int :=
  match r.1 with
  | .s0 => (9)*h + (2) + (1)*r.2
  | .s1 => (33)*h + (6) + (1)*r.2
  | .s2 => (0)*h + (0) + (-2)*r.2
  | .s3 => (-33)*h + (-6) + (1)*r.2
  | .s4 => (-9)*h + (-2) + (1)*r.2
  | .s5 => (-24)*h + (-4) + (-2)*r.2
  | .s6 => (0)*h + (-1) + (-2)*r.2
  | .s7 => (27)*h + (5) + (1)*r.2
  | .s8 => (-24)*h + (-5) + (-2)*r.2
  | .s9 => (-15)*h + (-3) + (1)*r.2
  | .s10 => (18)*h + (4) + (-2)*r.2
  | .s11 => (18)*h + (3) + (-2)*r.2
  | .s12 => (6)*h + (1) + (0)*r.2

 theorem baseline_sum (h : Int) (r : Row) : X h r + Y h r + Z h r = 0 := by
  rcases r with ⟨i,u⟩
  cases i <;> simp [X,Y,Z] <;> omega

theorem X_bounds (h : Int) (hh : 0 ≤ h) (r : Row) (hr : Valid h r) :
    -Radius h ≤ X h r ∧ X h r ≤ Radius h := by
  rcases r with ⟨i,u⟩
  cases i <;> simp [Valid,X,Radius] at * <;> omega

theorem X_inj (h : Int) (hh : 0 ≤ h) (r s : Row) (hr : Valid h r) (hs : Valid h s)
    (he : X h r = X h s) : r = s := by
  rcases r with ⟨i,u⟩
  rcases s with ⟨j,v⟩
  cases i <;> cases j <;> simp [Valid,X] at * <;> omega

theorem X_surj (h t : Int) (hh : 0 ≤ h) (ht : -Radius h ≤ t ∧ t ≤ Radius h) :
    ∃ r : Row, Valid h r ∧ X h r = t := by
  simp [Radius] at ht
  by_cases g0 : (18)*h + (4) ≤ t ∧ t ≤ (30)*h + (4) ∧ (t - ((24)*h + (4))) % 2 = 0
  · exact ⟨(.s0, ((24)*h + (4) - t) / 2), by simp [Valid,X]; omega⟩
  by_cases g1 : (-18)*h + (-2) ≤ t ∧ t ≤ (-12)*h + (-2)
  · exact ⟨(.s1, t - ((-15)*h + (-2))), by simp [Valid,X]; omega⟩
  by_cases g2 : (-6)*h + (0) ≤ t ∧ t ≤ (0)*h + (0)
  · exact ⟨(.s2, t - ((-3)*h + (0))), by simp [Valid,X]; omega⟩
  by_cases g3 : (18)*h + (5) ≤ t ∧ t ≤ (30)*h + (5) ∧ (t - ((24)*h + (5))) % 2 = 0
  · exact ⟨(.s3, ((24)*h + (5) - t) / 2), by simp [Valid,X]; omega⟩
  by_cases g4 : (12)*h + (3) ≤ t ∧ t ≤ (18)*h + (3)
  · exact ⟨(.s4, t - ((15)*h + (3))), by simp [Valid,X]; omega⟩
  by_cases g5 : (0)*h + (1) ≤ t ∧ t ≤ (6)*h + (1)
  · exact ⟨(.s5, t - ((3)*h + (1))), by simp [Valid,X]; omega⟩
  by_cases g6 : (-30)*h + (-4) ≤ t ∧ t ≤ (-24)*h + (-4)
  · exact ⟨(.s6, t - ((-27)*h + (-4))), by simp [Valid,X]; omega⟩
  by_cases g7 : (-24)*h + (-3) ≤ t ∧ t ≤ (-18)*h + (-3)
  · exact ⟨(.s7, t - ((-21)*h + (-3))), by simp [Valid,X]; omega⟩
  by_cases g8 : (-12)*h + (-1) ≤ t ∧ t ≤ (-6)*h + (-1)
  · exact ⟨(.s8, t - ((-9)*h + (-1))), by simp [Valid,X]; omega⟩
  by_cases g9 : (30)*h + (6) ≤ t ∧ t ≤ (36)*h + (6)
  · exact ⟨(.s9, t - ((33)*h + (6))), by simp [Valid,X]; omega⟩
  by_cases g10 : (-36)*h + (-6) ≤ t ∧ t ≤ (-30)*h + (-6)
  · exact ⟨(.s10, t - ((-33)*h + (-6))), by simp [Valid,X]; omega⟩
  by_cases g11 : (6)*h + (2) ≤ t ∧ t ≤ (12)*h + (2)
  · exact ⟨(.s11, t - ((9)*h + (2))), by simp [Valid,X]; omega⟩
  by_cases g12 : t = (-30)*h + (-5)
  · exact ⟨(.s12, 0), by simp [Valid,X]; omega⟩
  omega

theorem Y_bounds (h : Int) (hh : 0 ≤ h) (r : Row) (hr : Valid h r) :
    -Radius h ≤ Y h r ∧ Y h r ≤ Radius h := by
  rcases r with ⟨i,u⟩
  cases i <;> simp [Valid,Y,Radius] at * <;> omega

theorem Y_inj (h : Int) (hh : 0 ≤ h) (r s : Row) (hr : Valid h r) (hs : Valid h s)
    (he : Y h r = Y h s) : r = s := by
  rcases r with ⟨i,u⟩
  rcases s with ⟨j,v⟩
  cases i <;> cases j <;> simp [Valid,Y] at * <;> omega

theorem Y_surj (h t : Int) (hh : 0 ≤ h) (ht : -Radius h ≤ t ∧ t ≤ Radius h) :
    ∃ r : Row, Valid h r ∧ Y h r = t := by
  simp [Radius] at ht
  by_cases g0 : (-36)*h + (-6) ≤ t ∧ t ≤ (-30)*h + (-6)
  · exact ⟨(.s0, t - ((-33)*h + (-6))), by simp [Valid,Y]; omega⟩
  by_cases g1 : (-24)*h + (-4) ≤ t ∧ t ≤ (-12)*h + (-4) ∧ (t - ((-18)*h + (-4))) % 2 = 0
  · exact ⟨(.s1, ((-18)*h + (-4) - t) / 2), by simp [Valid,Y]; omega⟩
  by_cases g2 : (0)*h + (0) ≤ t ∧ t ≤ (6)*h + (0)
  · exact ⟨(.s2, t - ((3)*h + (0))), by simp [Valid,Y]; omega⟩
  by_cases g3 : (6)*h + (1) ≤ t ∧ t ≤ (12)*h + (1)
  · exact ⟨(.s3, t - ((9)*h + (1))), by simp [Valid,Y]; omega⟩
  by_cases g4 : (-12)*h + (-1) ≤ t ∧ t ≤ (0)*h + (-1) ∧ (t - ((-6)*h + (-1))) % 2 = 0
  · exact ⟨(.s4, ((-6)*h + (-1) - t) / 2), by simp [Valid,Y]; omega⟩
  by_cases g5 : (18)*h + (3) ≤ t ∧ t ≤ (24)*h + (3)
  · exact ⟨(.s5, t - ((21)*h + (3))), by simp [Valid,Y]; omega⟩
  by_cases g6 : (24)*h + (5) ≤ t ∧ t ≤ (30)*h + (5)
  · exact ⟨(.s6, t - ((27)*h + (5))), by simp [Valid,Y]; omega⟩
  by_cases g7 : (-12)*h + (-2) ≤ t ∧ t ≤ (0)*h + (-2) ∧ (t - ((-6)*h + (-2))) % 2 = 0
  · exact ⟨(.s7, ((-6)*h + (-2) - t) / 2), by simp [Valid,Y]; omega⟩
  by_cases g8 : (30)*h + (6) ≤ t ∧ t ≤ (36)*h + (6)
  · exact ⟨(.s8, t - ((33)*h + (6))), by simp [Valid,Y]; omega⟩
  by_cases g9 : (-24)*h + (-3) ≤ t ∧ t ≤ (-12)*h + (-3) ∧ (t - ((-18)*h + (-3))) % 2 = 0
  · exact ⟨(.s9, ((-18)*h + (-3) - t) / 2), by simp [Valid,Y]; omega⟩
  by_cases g10 : (12)*h + (2) ≤ t ∧ t ≤ (18)*h + (2)
  · exact ⟨(.s10, t - ((15)*h + (2))), by simp [Valid,Y]; omega⟩
  by_cases g11 : (-30)*h + (-5) ≤ t ∧ t ≤ (-24)*h + (-5)
  · exact ⟨(.s11, t - ((-27)*h + (-5))), by simp [Valid,Y]; omega⟩
  by_cases g12 : t = (24)*h + (4)
  · exact ⟨(.s12, 0), by simp [Valid,Y]; omega⟩
  omega

theorem Z_bounds (h : Int) (hh : 0 ≤ h) (r : Row) (hr : Valid h r) :
    -Radius h ≤ Z h r ∧ Z h r ≤ Radius h := by
  rcases r with ⟨i,u⟩
  cases i <;> simp [Valid,Z,Radius] at * <;> omega

theorem Z_inj (h : Int) (hh : 0 ≤ h) (r s : Row) (hr : Valid h r) (hs : Valid h s)
    (he : Z h r = Z h s) : r = s := by
  rcases r with ⟨i,u⟩
  rcases s with ⟨j,v⟩
  cases i <;> cases j <;> simp [Valid,Z] at * <;> omega

theorem Z_surj (h t : Int) (hh : 0 ≤ h) (ht : -Radius h ≤ t ∧ t ≤ Radius h) :
    ∃ r : Row, Valid h r ∧ Z h r = t := by
  simp [Radius] at ht
  by_cases g0 : (6)*h + (2) ≤ t ∧ t ≤ (12)*h + (2)
  · exact ⟨(.s0, t - ((9)*h + (2))), by simp [Valid,Z]; omega⟩
  by_cases g1 : (30)*h + (6) ≤ t ∧ t ≤ (36)*h + (6)
  · exact ⟨(.s1, t - ((33)*h + (6))), by simp [Valid,Z]; omega⟩
  by_cases g2 : (-6)*h + (0) ≤ t ∧ t ≤ (6)*h + (0) ∧ (t - ((0)*h + (0))) % 2 = 0
  · exact ⟨(.s2, ((0)*h + (0) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g3 : (-36)*h + (-6) ≤ t ∧ t ≤ (-30)*h + (-6)
  · exact ⟨(.s3, t - ((-33)*h + (-6))), by simp [Valid,Z]; omega⟩
  by_cases g4 : (-12)*h + (-2) ≤ t ∧ t ≤ (-6)*h + (-2)
  · exact ⟨(.s4, t - ((-9)*h + (-2))), by simp [Valid,Z]; omega⟩
  by_cases g5 : (-30)*h + (-4) ≤ t ∧ t ≤ (-18)*h + (-4) ∧ (t - ((-24)*h + (-4))) % 2 = 0
  · exact ⟨(.s5, ((-24)*h + (-4) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g6 : (-6)*h + (-1) ≤ t ∧ t ≤ (6)*h + (-1) ∧ (t - ((0)*h + (-1))) % 2 = 0
  · exact ⟨(.s6, ((0)*h + (-1) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g7 : (24)*h + (5) ≤ t ∧ t ≤ (30)*h + (5)
  · exact ⟨(.s7, t - ((27)*h + (5))), by simp [Valid,Z]; omega⟩
  by_cases g8 : (-30)*h + (-5) ≤ t ∧ t ≤ (-18)*h + (-5) ∧ (t - ((-24)*h + (-5))) % 2 = 0
  · exact ⟨(.s8, ((-24)*h + (-5) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g9 : (-18)*h + (-3) ≤ t ∧ t ≤ (-12)*h + (-3)
  · exact ⟨(.s9, t - ((-15)*h + (-3))), by simp [Valid,Z]; omega⟩
  by_cases g10 : (12)*h + (4) ≤ t ∧ t ≤ (24)*h + (4) ∧ (t - ((18)*h + (4))) % 2 = 0
  · exact ⟨(.s10, ((18)*h + (4) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g11 : (12)*h + (3) ≤ t ∧ t ≤ (24)*h + (3) ∧ (t - ((18)*h + (3))) % 2 = 0
  · exact ⟨(.s11, ((18)*h + (3) - t) / 2), by simp [Valid,Z]; omega⟩
  by_cases g12 : t = (6)*h + (1)
  · exact ⟨(.s12, 0), by simp [Valid,Z]; omega⟩
  omega

def r0 (u : Int) : Row := (.s0,u)
def r1 (u : Int) : Row := (.s1,u)
def r2 (u : Int) : Row := (.s2,u)
def r3 (u : Int) : Row := (.s3,u)
def r4 (u : Int) : Row := (.s4,u)
def r5 (u : Int) : Row := (.s5,u)

theorem switch0 (h u v w : Int) (hs : u+v+w=3*h) :
    X h (r0 u) + Y h (r1 v) + Z h (r2 w) = 0 ∧
    X h (r1 v) + Y h (r2 w) + Z h (r0 u) = 0 ∧
    X h (r2 w) + Y h (r0 u) + Z h (r1 v) = 0 := by
  simp [X,Y,Z,r0,r1,r2]
  omega

theorem switch1 (h u v w : Int) (hs : u+v+w= -3*h) :
    X h (r3 u) + Y h (r4 v) + Z h (r5 w) = 0 ∧
    X h (r4 v) + Y h (r5 w) + Z h (r3 u) = 0 ∧
    X h (r5 w) + Y h (r3 u) + Z h (r4 v) = 0 := by
  simp [X,Y,Z,r3,r4,r5]
  omega

theorem positive_domain (h a b c : Int) (hh : 0 ≤ h)
    (ha : -2*h ≤ a ∧ a ≤ 2*h) (hb : -2*h ≤ b ∧ b ≤ 2*h)
    (hc : -2*h ≤ c ∧ c ≤ 2*h) (hs : a+b+c=0) :
    Valid h (r0 (a+h)) ∧ Valid h (r1 (b+h)) ∧ Valid h (r2 (c+h)) ∧
    X h (r0 (a+h)) + Y h (r1 (b+h)) + Z h (r2 (c+h)) = 0 ∧
    X h (r1 (b+h)) + Y h (r2 (c+h)) + Z h (r0 (a+h)) = 0 ∧
    X h (r2 (c+h)) + Y h (r0 (a+h)) + Z h (r1 (b+h)) = 0 := by
  have H := switch0 h (a+h) (b+h) (c+h) (by omega)
  simp [Valid,r0,r1,r2] at *
  omega

theorem negative_domain (h a b c : Int) (hh : 0 ≤ h)
    (ha : -2*h ≤ a ∧ a ≤ 2*h) (hb : -2*h ≤ b ∧ b ≤ 2*h)
    (hc : -2*h ≤ c ∧ c ≤ 2*h) (hs : a+b+c=0) :
    Valid h (r3 (a-h)) ∧ Valid h (r4 (b-h)) ∧ Valid h (r5 (c-h)) ∧
    X h (r3 (a-h)) + Y h (r4 (b-h)) + Z h (r5 (c-h)) = 0 ∧
    X h (r4 (b-h)) + Y h (r5 (c-h)) + Z h (r3 (a-h)) = 0 ∧
    X h (r5 (c-h)) + Y h (r3 (a-h)) + Z h (r4 (b-h)) = 0 := by
  have H := switch1 h (a-h) (b-h) (c-h) (by omega)
  simp [Valid,r3,r4,r5] at *
  omega

#print axioms baseline_sum
#print axioms X_inj
#print axioms Y_inj
#print axioms Z_inj
#print axioms X_surj
#print axioms Y_surj
#print axioms Z_surj
#print axioms positive_domain
#print axioms negative_domain

end A45
namespace TradeSwitch
variable {R : Type}

-- A selected triple is oriented; any row belongs to at most one triple,
-- and the three rows in each triple are distinct.
def Member (T : R → R → R → Prop) (a : R) : Prop :=
  (∃ b c, T a b c) ∨ (∃ b c, T b a c) ∨ (∃ b c, T b c a)

def Edge (T : R → R → R → Prop) (a b : R) : Prop :=
  (∃ c, T a b c) ∨ (∃ c, T c a b) ∨ (∃ c, T b c a)

def Next (T : R → R → R → Prop) (a b : R) : Prop :=
  Edge T a b ∨ (a = b ∧ ¬ Member T a)

structure Good (T : R → R → R → Prop) : Prop where
  distinct : ∀ a b c, T a b c → a ≠ b ∧ a ≠ c ∧ b ≠ c
  disjoint : ∀ a b c a' b' c', T a b c → T a' b' c' →
    (a = a' ∨ a = b' ∨ a = c' ∨ b = a' ∨ b = b' ∨ b = c' ∨ c = a' ∨ c = b' ∨ c = c') →
    a = a' ∧ b = b' ∧ c = c'

theorem edge_mem {T : R → R → R → Prop} {a b : R} (H : Edge T a b) : Member T a ∧ Member T b := by
  unfold Edge Member at *
  rcases H with H|H|H <;> rcases H with ⟨c,H⟩ <;> grind

theorem next_fun {T : R → R → R → Prop} (G : Good T) {a b c : R} (H : Next T a b) (J : Next T a c) : b = c := by
  unfold Next at H J
  rcases H with H|⟨rfl,H⟩ <;> rcases J with J|⟨rfl,J⟩
  · unfold Edge at H J
    rcases H with H|H|H <;> rcases H with ⟨x,H⟩ <;> rcases J with J|J|J <;> rcases J with ⟨y,J⟩
    all_goals
      have D := G.disjoint
      have S := G.distinct
      grind
  · exact False.elim (J (edge_mem H).1)
  · exact False.elim (H (edge_mem J).1)
  · rfl

theorem next_inj {T : R → R → R → Prop} (G : Good T) {a b c : R} (H : Next T a c) (J : Next T b c) : a = b := by
  unfold Next at H J
  rcases H with H|⟨rfl,H⟩ <;> rcases J with J|⟨rfl,J⟩
  · unfold Edge at H J
    rcases H with H|H|H <;> rcases H with ⟨x,H⟩ <;> rcases J with J|J|J <;> rcases J with ⟨y,J⟩
    all_goals
      have D := G.disjoint
      have S := G.distinct
      grind
  · exact False.elim (J (edge_mem H).2)
  · exact False.elim (H (edge_mem J).2)
  · rfl

theorem next_total (T : R → R → R → Prop) (a : R) : ∃ b, Next T a b := by
  by_cases H : Member T a
  · unfold Member at H
    rcases H with ⟨b,c,H⟩|⟨b,c,H⟩|⟨b,c,H⟩
    · exact ⟨b,Or.inl (Or.inl ⟨c,H⟩)⟩
    · exact ⟨c,Or.inl (Or.inr (Or.inl ⟨b,H⟩))⟩
    · exact ⟨b,Or.inl (Or.inr (Or.inr ⟨c,H⟩))⟩
  · exact ⟨a,Or.inr ⟨rfl,H⟩⟩

theorem next_surj (T : R → R → R → Prop) (a : R) : ∃ b, Next T b a := by
  by_cases H : Member T a
  · unfold Member at H
    rcases H with ⟨b,c,H⟩|⟨b,c,H⟩|⟨b,c,H⟩
    · exact ⟨c,Or.inl (Or.inr (Or.inr ⟨b,H⟩))⟩
    · exact ⟨b,Or.inl (Or.inl ⟨c,H⟩)⟩
    · exact ⟨c,Or.inl (Or.inr (Or.inl ⟨b,H⟩))⟩
  · exact ⟨a,Or.inr ⟨rfl,H⟩⟩

theorem next_valid {T : R → R → R → Prop} (V : R → Prop)
    (hv : ∀ a b c, T a b c → V a ∧ V b ∧ V c) {a b : R} (H : Next T a b) : V a ↔ V b := by
  rcases H with H|⟨rfl,_⟩
  · unfold Edge at H
    rcases H with ⟨c,H⟩|⟨c,H⟩|⟨c,H⟩ <;> grind
  · rfl

theorem moved_sum {T : R → R → R → Prop} (G : Good T) (X Y Z : R → Int)
    (hs : ∀ a, X a + Y a + Z a = 0)
    (ht : ∀ a b c, T a b c → X a + Y b + Z c = 0 ∧ X b + Y c + Z a = 0 ∧ X c + Y a + Z b = 0)
    {a b c : R} (hb : Next T a b) (hc : Next T c a) : X a + Y b + Z c = 0 := by
  rcases hb with Hb|⟨rfl,H⟩
  · unfold Edge at Hb
    rcases Hb with ⟨d,H⟩|⟨d,H⟩|⟨d,H⟩
    · have hda : Next T d a := Or.inl (Or.inr (Or.inr ⟨b,H⟩))
      have E := next_inj G hc hda
      subst c
      exact (ht a b d H).1
    · have hda : Next T d a := Or.inl (Or.inl ⟨b,H⟩)
      have E := next_inj G hc hda
      subst c
      exact (ht d a b H).2.1
    · have hda : Next T d a := Or.inl (Or.inr (Or.inl ⟨b,H⟩))
      have E := next_inj G hc hda
      subst c
      exact (ht b d a H).2.2
  · have E := next_inj G hc (Or.inr ⟨rfl,H⟩)
    subst c
    exact hs a

#print axioms next_fun
#print axioms next_inj
#print axioms next_total
#print axioms next_surj
#print axioms next_valid
#print axioms moved_sum
end TradeSwitch
namespace A45
open TradeSwitch

def Family := Int → Int → Int → Prop

structure FamilyGood (h off : Int) (S : Family) : Prop where
  bounds : ∀ u v w, S u v w → (-3*h ≤ u ∧ u ≤ 3*h) ∧ (-3*h ≤ v ∧ v ≤ 3*h) ∧
    (-3*h ≤ w ∧ w ≤ 3*h) ∧ u+v+w=off
  unique : ∀ u v w u' v' w', S u v w → S u' v' w' →
    (u=u' ∨ v=v' ∨ w=w') → u=u' ∧ v=v' ∧ w=w'

def Selected (S0 S1 : Family) (a b c : Row) : Prop :=
  (a.1 = .s0 ∧ b.1 = .s1 ∧ c.1 = .s2 ∧ S0 a.2 b.2 c.2) ∨
  (a.1 = .s3 ∧ b.1 = .s4 ∧ c.1 = .s5 ∧ S1 a.2 b.2 c.2)

theorem selected_good {h : Int} {S0 S1 : Family} (G0 : FamilyGood h (3*h) S0)
    (G1 : FamilyGood h (-3*h) S1) : Good (Selected S0 S1) := by
  constructor
  · intro a b c H
    unfold Selected at H
    rcases H with H|H <;> grind
  · intro a b c a' b' c' H J E
    unfold Selected at H J
    have U0 := G0.unique
    have U1 := G1.unique
    rcases H with H|H <;> rcases J with J|J <;> grind

theorem selected_valid {h : Int} {S0 S1 : Family} (G0 : FamilyGood h (3*h) S0)
    (G1 : FamilyGood h (-3*h) S1) {a b c : Row} (H : Selected S0 S1 a b c) :
    Valid h a ∧ Valid h b ∧ Valid h c := by
  rcases a with ⟨i,u⟩; rcases b with ⟨j,v⟩; rcases c with ⟨k,w⟩
  unfold Selected at H
  simp at H
  rcases H with ⟨rfl,rfl,rfl,H⟩|⟨rfl,rfl,rfl,H⟩
  · have B := G0.bounds u v w H
    simp [Valid]
    omega
  · have B := G1.bounds u v w H
    simp [Valid]
    omega

theorem selected_sum {h : Int} {S0 S1 : Family} (G0 : FamilyGood h (3*h) S0)
    (G1 : FamilyGood h (-3*h) S1) {a b c : Row} (H : Selected S0 S1 a b c) :
    X h a + Y h b + Z h c = 0 ∧ X h b + Y h c + Z h a = 0 ∧ X h c + Y h a + Z h b = 0 := by
  rcases a with ⟨i,u⟩; rcases b with ⟨j,v⟩; rcases c with ⟨k,w⟩
  unfold Selected at H
  simp at H
  rcases H with ⟨rfl,rfl,rfl,H⟩|⟨rfl,rfl,rfl,H⟩
  · exact switch0 h u v w (G0.bounds u v w H).2.2.2
  · exact switch1 h u v w (G1.bounds u v w H).2.2.2

def InRange (h x : Int) : Prop := -Radius h ≤ x ∧ x ≤ Radius h

def Out (h : Int) (T : Row → Row → Row → Prop) (x y z : Int) : Prop :=
  ∃ a b c, Valid h a ∧ Next T a b ∧ Next T c a ∧ X h a = x ∧ Y h b = y ∧ Z h c = z

structure Perfect (h : Int) (O : Int → Int → Int → Prop) : Prop where
  sound : ∀ x y z, O x y z → InRange h x ∧ InRange h y ∧ InRange h z ∧ x+y+z=0
  coverX : ∀ x, InRange h x → ∃ y z, O x y z
  coverY : ∀ y, InRange h y → ∃ x z, O x y z
  coverZ : ∀ z, InRange h z → ∃ x y, O x y z
  uniqX : ∀ x y z y' z', O x y z → O x y' z' → y=y' ∧ z=z'
  uniqY : ∀ x y z x' z', O x y z → O x' y z' → x=x' ∧ z=z'
  uniqZ : ∀ x y z x' y', O x y z → O x' y' z → x=x' ∧ y=y'

theorem out_perfect (h : Int) (hh : 0 ≤ h) (T : Row → Row → Row → Prop) (G : Good T)
    (V : ∀ a b c, T a b c → Valid h a ∧ Valid h b ∧ Valid h c)
    (S : ∀ a b c, T a b c → X h a + Y h b + Z h c = 0 ∧ X h b + Y h c + Z h a = 0 ∧ X h c + Y h a + Z h b = 0) :
    Perfect h (Out h T) := by
  have nv {a b : Row} (H : Next T a b) := next_valid (Valid h) V H
  constructor
  · intro x y z H
    rcases H with ⟨a,b,c,ha,hab,hca,rfl,rfl,rfl⟩
    have hb := (nv hab).mp ha
    have hc := (nv hca).mpr ha
    exact ⟨X_bounds h hh a ha, Y_bounds h hh b hb, Z_bounds h hh c hc, moved_sum G (X h) (Y h) (Z h) (baseline_sum h) S hab hca⟩
  · intro x hx
    obtain ⟨a,ha,he⟩ := X_surj h x hh hx
    obtain ⟨b,hab⟩ := next_total T a
    obtain ⟨c,hca⟩ := next_surj T a
    exact ⟨Y h b,Z h c,a,b,c,ha,hab,hca,he,rfl,rfl⟩
  · intro y hy
    obtain ⟨b,hb,he⟩ := Y_surj h y hh hy
    obtain ⟨a,hab⟩ := next_surj T b
    obtain ⟨c,hca⟩ := next_surj T a
    exact ⟨X h a,Z h c,a,b,c,(nv hab).mpr hb,hab,hca,rfl,he,rfl⟩
  · intro z hz
    obtain ⟨c,hc,he⟩ := Z_surj h z hh hz
    obtain ⟨a,hca⟩ := next_total T c
    obtain ⟨b,hab⟩ := next_total T a
    exact ⟨X h a,Y h b,a,b,c,(nv hca).mp hc,hab,hca,rfl,rfl,he⟩
  · intro x y z y' z' H J
    rcases H with ⟨a,b,c,ha,hab,hca,hx,hy,hz⟩
    rcases J with ⟨a',b',c',ha',hab',hca',hx',hy',hz'⟩
    have e := X_inj h hh a a' ha ha' (hx.trans hx'.symm)
    subst a'
    have e := next_fun G hab hab'
    subst b'
    have e := next_inj G hca hca'
    subst c'
    exact ⟨hy.symm.trans hy', hz.symm.trans hz'⟩
  · intro x y z x' z' H J
    rcases H with ⟨a,b,c,ha,hab,hca,hx,hy,hz⟩
    rcases J with ⟨a',b',c',ha',hab',hca',hx',hy',hz'⟩
    have e := Y_inj h hh b b' ((nv hab).mp ha) ((nv hab').mp ha') (hy.trans hy'.symm)
    subst b'
    have e := next_inj G hab hab'
    subst a'
    have e := next_inj G hca hca'
    subst c'
    exact ⟨hx.symm.trans hx', hz.symm.trans hz'⟩
  · intro x y z x' y' H J
    rcases H with ⟨a,b,c,ha,hab,hca,hx,hy,hz⟩
    rcases J with ⟨a',b',c',ha',hab',hca',hx',hy',hz'⟩
    have e := Z_inj h hh c c' ((nv hca).mpr ha) ((nv hca').mpr ha') (hz.trans hz'.symm)
    subst c'
    have e := next_fun G hca hca'
    subst a'
    have e := next_fun G hab hab'
    subst b'
    exact ⟨hx.symm.trans hx', hy.symm.trans hy'⟩

theorem construction (h : Int) (hh : 0 ≤ h) (S0 S1 : Family)
    (G0 : FamilyGood h (3*h) S0) (G1 : FamilyGood h (-3*h) S1) :
    Perfect h (Out h (Selected S0 S1)) :=
  out_perfect h hh _ (selected_good G0 G1) (fun _ _ _ => selected_valid G0 G1) (fun _ _ _ => selected_sum G0 G1)

-- A selected triple is recoverable from the output row anchored at a first slot.
theorem recover {h : Int} (hh : 0 ≤ h) {S0 S1 U0 U1 : Family}
    (G0 : FamilyGood h (3*h) S0) (G1 : FamilyGood h (-3*h) S1)
    (H0 : FamilyGood h (3*h) U0) (H1 : FamilyGood h (-3*h) U1)
    {a b c : Row} (H : Selected S0 S1 a b c)
    (E : Out h (Selected U0 U1) (X h a) (Y h b) (Z h c)) : Selected U0 U1 a b c := by
  rcases E with ⟨a',b',c',ha',hab',hca',hx',hy',hz'⟩
  obtain ⟨ha,hb,hc⟩ := selected_valid G0 G1 H
  have V := fun a b c => @selected_valid h U0 U1 H0 H1 a b c
  have e := X_inj h hh a' a ha' ha hx'
  subst a'
  have hb' := (next_valid (Valid h) V hab').mp ha'
  have hc' := (next_valid (Valid h) V hca').mpr ha'
  have e := Y_inj h hh b' b hb' hb hy'
  subst b'
  have e := Z_inj h hh c' c hc' hc hz'
  subst c'
  have GD := (selected_good G0 G1).distinct a b c H
  have HGU := selected_good H0 H1
  rcases hab' with hab'|⟨E,_⟩
  · unfold Edge at hab'
    rcases hab' with ⟨d,J⟩|⟨d,J⟩|⟨d,J⟩
    · have hda : Next (Selected U0 U1) d a := Or.inl (Or.inr (Or.inr ⟨b,J⟩))
      have e := next_inj HGU hca' hda
      subst d
      exact J
    · unfold Selected at H J
      rcases H with H|H <;> rcases J with J|J <;> grind
    · unfold Selected at H J
      rcases H with H|H <;> rcases J with J|J <;> grind
  · exact False.elim (GD.1 E)

theorem selection_inj (h : Int) (hh : 0 ≤ h) (S0 S1 U0 U1 : Family)
    (G0 : FamilyGood h (3*h) S0) (G1 : FamilyGood h (-3*h) S1)
    (H0 : FamilyGood h (3*h) U0) (H1 : FamilyGood h (-3*h) U1)
    (E : ∀ x y z, Out h (Selected S0 S1) x y z ↔ Out h (Selected U0 U1) x y z) :
    (∀ u v w, S0 u v w ↔ U0 u v w) ∧ (∀ u v w, S1 u v w ↔ U1 u v w) := by
  have R : ∀ a b c, Selected S0 S1 a b c → Selected U0 U1 a b c := by
    intro a b c H
    have V := (selected_valid G0 G1 H).1
    have O : Out h (Selected S0 S1) (X h a) (Y h b) (Z h c) :=
      ⟨a,b,c,V,Or.inl (Or.inl ⟨c,H⟩),Or.inl (Or.inr (Or.inr ⟨b,H⟩)),rfl,rfl,rfl⟩
    exact recover hh G0 G1 H0 H1 H ((E _ _ _).mp O)
  have R' : ∀ a b c, Selected U0 U1 a b c → Selected S0 S1 a b c := by
    intro a b c H
    have V := (selected_valid H0 H1 H).1
    have O : Out h (Selected U0 U1) (X h a) (Y h b) (Z h c) :=
      ⟨a,b,c,V,Or.inl (Or.inl ⟨c,H⟩),Or.inl (Or.inr (Or.inr ⟨b,H⟩)),rfl,rfl,rfl⟩
    exact recover hh H0 H1 G0 G1 H ((E _ _ _).mpr O)
  constructor <;> intro u v w
  · constructor <;> intro H
    · have J := R (r0 u) (r1 v) (r2 w) (Or.inl ⟨rfl,rfl,rfl,H⟩)
      simpa [Selected,r0,r1,r2] using J
    · have J := R' (r0 u) (r1 v) (r2 w) (Or.inl ⟨rfl,rfl,rfl,H⟩)
      simpa [Selected,r0,r1,r2] using J
  · constructor <;> intro H
    · have J := R (r3 u) (r4 v) (r5 w) (Or.inr ⟨rfl,rfl,rfl,H⟩)
      simpa [Selected,r3,r4,r5] using J
    · have J := R' (r3 u) (r4 v) (r5 w) (Or.inr ⟨rfl,rfl,rfl,H⟩)
      simpa [Selected,r3,r4,r5] using J

#print axioms construction
#print axioms selection_inj
end A45
