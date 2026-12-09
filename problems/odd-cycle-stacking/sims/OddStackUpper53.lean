import Std

/-! Independent signed-path arithmetic for the odd-cycle stacking candidate.
    Lean 4.36.0-rc2; no imported graph facts, no native_decide. -/
namespace OddStackUpper53

def F (s : Int) : Int := if s ≤ 1 then 2*s-3 else s/2-s%2
def G (s : Int) : Int := if s ≤ 1 then 2*s-3 else s/2-1
def I (z : Int) : Int := 2*z+3*max 0 ((2-z)/2)

theorem F_neg (s : Int) (h : F s < 0) : s ≤ 1 ∧ F s = 2*s-3 := by
  unfold F at *
  split at h <;> split <;> omega

theorem F_nonneg (s : Int) (h : 0 ≤ F s) : 2 ≤ s ∧ s ≤ 2*F s+3 := by
  unfold F at *
  split at h <;> split <;> omega

theorem F_lower (s L : Int) (hL : L ≤ 0) (hs : L ≤ s) : 2*L-3 ≤ F s := by
  unfold F
  split <;> omega

theorem G_le_F (s : Int) : G s ≤ F s := by
  unfold G F
  split <;> simp_all <;> omega

theorem G_monotone (s t : Int) (h : s ≤ t) : G s ≤ G t := by
  unfold G
  split <;> split <;> omega

theorem F_residue (s : Int) : (F s+s)%3 = 0 := by
  unfold F
  split <;> omega

theorem I_pos (s : Int) (h : 1 ≤ s) : I s = 2*s := by
  unfold I
  have h' : (2-s)/2 ≤ 0 := by omega
  rw [Int.max_eq_left h']
  omega

theorem I_nonpos (s : Int) (h : s ≤ 0) : 2*I s ≤ s+6 := by
  unfold I
  have h' : 0 ≤ (2-s)/2 := by omega
  rw [Int.max_eq_right h']
  omega

theorem I_residue (s : Int) : (I s+s)%3 = 0 := by
  unfold I
  omega

-- A balanced signed inward edge can be realized by nonnegative integral counts.
theorem inward_counts (s : Int) : ∃ p q : Int, 1 ≤ p ∧ 0 ≤ q ∧ 2*p-q=s ∧ p-2*q=F s := by
  unfold F
  split
  · rename_i h
    exact ⟨1,2-s,by omega,by omega,by omega,by omega⟩
  · rename_i h
    refine ⟨s/2+s%2,s%2,by omega,by omega,by omega,?_⟩
    omega

theorem outward_counts (z : Int) (j : Int) (hj : 0 ≤ j) :
    ∃ p q : Int, 1 ≤ p ∧ 0 ≤ q ∧ p-2*q=z ∧ 2*p-q=I z+3*j := by
  let q := max 0 ((2-z)/2) + j
  refine ⟨z+2*q,q,?_,?_,by omega,?_⟩
  · dsimp [q]
    by_cases h : 0 ≤ (2-z)/2
    · rw [Int.max_eq_right h]
      omega
    · rw [Int.max_eq_left (by omega : (2-z)/2 ≤ 0)]
      omega
  · dsimp [q]
    have h := Int.le_max_left (0:Int) ((2-z)/2)
    omega
  · unfold I
    dsimp [q]
    omega

structure InEnv (b m M : Int) : Prop where
  b_ge : 2 ≤ b
  mass : 0 ≤ m
  minMsg : 3-2*b ≤ M
  negative : M < 0 → m-M ≤ 2*b-2
  nonnegative : 0 ≤ M → m ≤ b*(M+3)-3
  strong : 4 ≤ b → M ≤ -4 → m ≤ b-2+(M+3)/2

theorem in_empty (b : Int) (hb : 2 ≤ b) : InEnv b 0 0 := by
  constructor <;> omega

theorem in_base (c : Int) (hc : 1 ≤ c) : InEnv 2 c (F c) := by
  constructor
  · omega
  · omega
  · unfold F; split <;> omega
  · intro hn
    obtain ⟨hs,he⟩ := F_neg c hn
    omega
  · intro hn
    obtain ⟨hs,he⟩ := F_nonneg c hn
    omega
  · omega

theorem in_step {b m M c : Int} (h : InEnv b m M) (hc : 0 ≤ c) :
    InEnv (2*b) (m+c) (F (M+c)) := by
  obtain ⟨hb,hm,hmin,hneg,hpos,hstrong⟩ := h
  let s := M+c
  let Z := F s
  change InEnv (2*b) (m+c) Z
  have hsl : M ≤ s := by dsimp [s]; omega
  constructor
  · omega
  · omega
  · have hf := F_lower s (3-2*b) (by omega) (by omega)
    dsimp [Z]
    omega
  · intro hz
    have ⟨hs,he⟩ := F_neg s hz
    change Z = 2*s-3 at he
    by_cases hn : M < 0
    · have h1 := hneg hn
      dsimp [s] at *
      omega
    · have h1 := hpos (by omega : 0 ≤ M)
      have hcases : M = 0 ∨ M = 1 := by omega
      rcases hcases with h0|h1'
      · rw [h0] at h1
        dsimp [s] at *
        omega
      · rw [h1'] at h1
        dsimp [s] at *
        omega
  · intro hz
    have ⟨hs,he⟩ := F_nonneg s hz
    change s ≤ 2*Z+3 at he
    by_cases hn : M < 0
    · have h1 := hneg hn
      have hp := Int.mul_nonneg (show 0 ≤ 2*b-2 by omega) hz
      have h2 : m+c ≤ 2*b+2*Z+1 := by dsimp [s] at *; omega
      grind
    · have h1 := hpos (by omega : 0 ≤ M)
      have hp := Int.mul_le_mul_of_nonneg_left hsl (show 0 ≤ b-1 by omega)
      have hm1 : m+c ≤ b*(s+3)-3 := by
        have hs' : s = M+c := rfl
        grind
      have hp2 := Int.mul_le_mul_of_nonneg_left (show s+3 ≤ 2*(Z+3) by omega) (show 0 ≤ b by omega)
      grind
  · intro _ hz
    have ⟨hs,he⟩ := F_neg s (by omega : Z < 0)
    change Z = 2*s-3 at he
    have hn : M < 0 := by omega
    have h1 := hneg hn
    have hs' : s = M+c := rfl
    omega

-- Closest vertex first, inactive all-zero suffixes send no message.
def armMass : List Nat → Int
  | [] => 0
  | c::cs => (c:Int)+armMass cs
def armB : List Nat → Int
  | [] => 1
  | _::cs => 2*armB cs
def inward : List Nat → Int
  | [] => 0
  | c::cs => if (c:Int)+armMass cs = 0 then 0 else F ((c:Int)+inward cs)

theorem armMass_nonneg (l : List Nat) : 0 ≤ armMass l := by
  induction l with
  | nil => simp [armMass]
  | cons c cs ih => simp [armMass]; omega

theorem armB_pos (l : List Nat) : 1 ≤ armB l := by
  induction l with
  | nil => simp [armB]
  | cons c cs ih => simp [armB]; omega

theorem inward_envelope (c : Nat) (cs : List Nat) : InEnv (armB (c::cs)) (armMass (c::cs)) (inward (c::cs)) := by
  induction cs generalizing c with
  | nil =>
    simp [armB,armMass,inward]
    split
    · rename_i h
      rw [h]
      exact in_empty 2 (by omega)
    · rename_i h
      exact in_base c (by omega)
  | cons d ds ih =>
    have hprev := ih d
    change InEnv (2*armB (d::ds)) ((c:Int)+armMass (d::ds))
      (if (c:Int)+armMass (d::ds)=0 then 0 else F ((c:Int)+inward (d::ds)))
    by_cases h : (c:Int)+armMass (d::ds)=0
    · rw [if_pos h,h]
      exact in_empty _ (by have := armB_pos (d::ds); omega)
    · rw [if_neg h]
      have hnew := in_step (c:=(c:Int)) hprev (by omega)
      simpa [Int.add_comm] using hnew

structure OutEnv (a2 b m C : Int) : Prop where
  a_case : a2=2 ∨ a2=3
  b_ge : 2 ≤ b
  b_case : b=2 ∨ 4 ≤ b
  mass : 0 ≤ m
  cap : 2*C ≤ a2*b
  large : 4 ≤ C → 2*(m+C) ≤ a2*b
  small : C ≤ 3 → 2*m ≤ (6-C)*b-2*(6-a2)
  base_pm : b=2 → a2=2 → C ≤ 2

theorem out_base (z : Int) (hz : z=-1 ∨ z=0 ∨ z=1) : OutEnv (if z=0 then 3 else 2) 2 0 (I z) := by
  rcases hz with h|h|h <;> subst z <;> constructor <;> decide

theorem out_step {a2 b m C c : Int} (h : OutEnv a2 b m C) (hc : 0 ≤ c) :
    OutEnv a2 (2*b) (m+c) (I (C-c)) := by
  obtain ⟨ha,hb,hbcase,hm,hcap,hlarge,hsmall,hbase⟩ := h
  let s := C-c
  let Z := I s
  change OutEnv a2 (2*b) (m+c) Z
  have hsC : s ≤ C := by dsimp [s]; omega
  have hsdef : s = C-c := rfl
  have ha2 : 2 ≤ a2 := by omega
  constructor
  · exact ha
  · omega
  · omega
  · omega
  · by_cases hs : 1 ≤ s
    · have he := I_pos s hs
      change Z = 2*s at he
      grind
    · have he := I_nonpos s (by omega)
      change 2*Z ≤ s+6 at he
      rcases ha with h|h <;> subst a2 <;> omega
  · intro hZ
    have hs : 1 ≤ s := by
      by_cases hh : 1 ≤ s
      · exact hh
      · have he := I_nonpos s (by omega)
        change 2*Z ≤ s+6 at he
        omega
    have he := I_pos s hs
    change Z=2*s at he
    have h2 : 2 ≤ s := by omega
    by_cases hC : 4 ≤ C
    · have h1 := hlarge hC
      grind
    · have hcases : C=2 ∨ C=3 := by omega
      rcases hcases with hC2|hC3
      · have h1 := hsmall (by omega : C ≤ 3)
        rw [hC2] at h1
        rcases ha with h|h <;> subst a2 <;> omega
      · have h1 := hsmall (by omega : C ≤ 3)
        rw [hC3] at h1
        rcases ha with h|h
        · subst a2
          have hb4 : 4 ≤ b := by
            rcases hbcase with hb2|hb4
            · have hh := hbase hb2 rfl
              omega
            · exact hb4
          omega
        · subst a2
          omega
  · intro hZ
    by_cases hs : 1 ≤ s
    · have he := I_pos s hs
      change Z=2*s at he
      have hsz : Z=2 ∧ s=1 := by omega
      rcases hsz with ⟨hZ2,hs1⟩
      rw [hZ2]
      by_cases hC : 4 ≤ C
      · have h1 := hlarge hC
        rcases ha with h|h <;> subst a2 <;> omega
      · have h1 := hsmall (by omega : C ≤ 3)
        have hp := Int.mul_nonneg (show 0 ≤ b-2 by omega) (show 0 ≤ C by omega)
        grind
    · have he := I_nonpos s (by omega)
      change 2*Z ≤ s+6 at he
      by_cases hC : 4 ≤ C
      · have h1 := hlarge hC
        have hp := Int.mul_nonneg (show 0 ≤ b-2 by omega) (show 0 ≤ 6-a2+2*(3-Z) by omega)
        grind
      · have h1 := hsmall (by omega : C ≤ 3)
        have hp := Int.mul_le_mul_of_nonneg_left (show 2*Z-6 ≤ C by omega) (show 0 ≤ b-2 by omega)
        grind
  · omega

def outward (z : Int) : List Nat → Int
  | [] => I z
  | c::cs => I (outward z cs - (c:Int))

theorem outward_envelope (z : Int) (hz : z=-1 ∨ z=0 ∨ z=1) (l : List Nat) :
    OutEnv (if z=0 then 3 else 2) (2*armB l) (armMass l) (outward z l) := by
  induction l with
  | nil => simpa [armB,armMass,outward] using out_base z hz
  | cons c cs ih =>
    have h := out_step (c:=(c:Int)) ih (by omega)
    simpa [armB,armMass,outward,Int.add_comm] using h

#print axioms inward_counts
#print axioms outward_counts
#print axioms inward_envelope
#print axioms outward_envelope
#print axioms G_monotone
#print axioms G_le_F
#print axioms F_residue
#print axioms I_residue
end OddStackUpper53
