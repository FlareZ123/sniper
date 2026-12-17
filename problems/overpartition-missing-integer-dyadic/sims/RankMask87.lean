import Std

namespace RankMask87

set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

def tauBit (e : Nat) : Nat := if e % 4 = 1 ∨ e % 4 = 2 then 1 else 0

def tri (e : Nat) : Nat := e * (e + 1) / 2

theorem tri_bit (e : Nat) : tri e % 2 = tauBit e := by
  have hm : e * (e + 1) % 4 = (e % 4) * ((e % 4 + 1) % 4) % 4 := by
    rw [Nat.mul_mod e (e+1) 4, Nat.add_mod e 1 4]
  have hd : (e * (e + 1) / 2) % 2 = (e * (e + 1) % 4) / 2 := by omega
  unfold tri tauBit
  rw [hd, hm]
  have h : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by omega
  rcases h with h | h | h | h <;> simp [h]

theorem tau_add (a b : Nat) :
    tauBit (a+b) = (tauBit a + tauBit b + (a%2)*(b%2))%2 := by
  unfold tauBit
  rw [Nat.add_mod a b 4]
  have ha : a % 4 = 0 ∨ a % 4 = 1 ∨ a % 4 = 2 ∨ a % 4 = 3 := by omega
  have hb : b % 4 = 0 ∨ b % 4 = 1 ∨ b % 4 = 2 ∨ b % 4 = 3 := by omega
  have hpa : a % 2 = (a % 4) % 2 := by omega
  have hpb : b % 2 = (b % 4) % 2 := by omega
  rw [hpa, hpb]
  rcases ha with ha | ha | ha | ha <;> rcases hb with hb | hb | hb | hb <;> simp [ha,hb]

def pairs : List Nat → Nat
  | [] => 0
  | a::xs => a * xs.sum + pairs xs

theorem pair_triangle (xs : List Nat) :
    (pairs xs + (xs.map tauBit).sum) % 2 = tauBit xs.sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [pairs, List.map_cons, List.sum_cons]
    rw [tau_add]
    have hp : (a * xs.sum)%2 = (a%2)*(xs.sum%2)%2 := Nat.mul_mod ..
    omega

theorem linear_triangle (e : Nat) :
    (2*e + 4*tauBit e)%8 = (8-2*(e%2))%8 := by
  unfold tauBit
  have h : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by omega
  rcases h with h | h | h | h <;> simp [h] <;> omega

-- The literal local genus-factor congruence, with a nonnegative sign representative.
theorem local_genus (e : Nat) :
    (1+2*e)%8 = (if e%2=0 then 1+4*tauBit e else 7+4*tauBit e)%8 := by
  unfold tauBit
  have h : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by omega
  split <;> rcases h with h | h | h | h <;> simp_all <;> omega

-- Exact recurrence and literal primitive-factor witnesses, independent of Python.
def L : Nat → Int × Int
  | 0 => (0,1)
  | n+1 => let (a,b) := L n; (b,b-2*a)

def v (n : Nat) := (L n).1.natAbs

theorem witness165 : v 165 = 23*89*2441*439*7369*1319*241959631 := by decide

theorem witness195 : v 195 = 89*79*311*335257649*4289*11717613961 := by decide

theorem first_factors : v 1=1 ∧ v 3=1 ∧ v 5=1 ∧ v 11=23 ∧ v 13=1 ∧
    v 15=89 ∧ v 33=23*2441 ∧ v 39=79*311 ∧ v 55=23*439*7369 ∧
    v 65=335257649 := by decide

-- All exact conductor-support weights, via a separate recursion on rank lists.
def genusCount (t : Nat) (rs : List Nat) (r : Nat) : Nat :=
  match rs with
  | [] => if r=t then 1 else 0
  | s::ss => genusCount t ss r + 2*genusCount t ss (Nat.lcm r s)

theorem genus165 : genusCount 165 [11,15,33,55,55,165,165] 1 = 2152 := by decide

theorem genus195 : genusCount 195 [15,39,39,65,195,195] 1 = 716 := by decide

theorem identical_top_different_residue :
    (2%2 = 0) ∧ ((tauBit 1+tauBit 1)%2=0) ∧
    genusCount 165 [11,15,33,55,55,165,165] 1 % 8 = 0 ∧
    genusCount 195 [15,39,39,65,195,195] 1 % 8 = 4 := by decide

#print axioms tri_bit
#print axioms tau_add
#print axioms pair_triangle
#print axioms linear_triangle
#print axioms local_genus
#print axioms witness165
#print axioms witness195
#print axioms first_factors
#print axioms genus165
#print axioms genus195
#print axioms identical_top_different_residue
end RankMask87
