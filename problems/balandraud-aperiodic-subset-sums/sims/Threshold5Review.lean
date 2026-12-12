import Std

namespace Threshold5Review

def g (n : Nat) : Nat := ((n + 1) / 2) * ((n + 2) / 2)

theorem g_eq_floor (n : Nat) : g n = (n+1)*(n+1)/4 := by
  let r := n/2
  by_cases hn : n % 2 = 0
  · have h1 : (n+1)/2 = r := by omega
    have h2 : (n+2)/2 = r+1 := by omega
    have h3 : n+1 = 2*r+1 := by omega
    unfold g
    rw [h1,h2,h3]
    have he : (2*r+1)*(2*r+1)=4*(r*(r+1))+1 := by
      grind
    rw [he]
    omega
  · have h1 : (n+1)/2 = r+1 := by omega
    have h2 : (n+2)/2 = r+1 := by omega
    have h3 : n+1 = 2*(r+1) := by omega
    unfold g
    rw [h1,h2,h3]
    have he : (2*(r+1))*(2*(r+1))=4*((r+1)*(r+1)) := by
      grind
    rw [he]
    omega

theorem g_step (n : Nat) : g (n+1) = g n + n/2+1 := by
  let r := n/2
  by_cases hn : n % 2 = 0
  · have h1 : (n+1)/2 = r := by omega
    have h2 : (n+2)/2 = r+1 := by omega
    have h4 : (n+1+2)/2 = r+1 := by omega
    unfold g
    rw [h1,h2,h4]
    change (r+1)*(r+1) = r*(r+1)+r+1
    simp [Nat.add_mul, Nat.mul_add, Nat.add_assoc]
  · have h1 : (n+1)/2 = r+1 := by omega
    have h2 : (n+2)/2 = r+1 := by omega
    have h4 : (n+1+2)/2 = r+2 := by omega
    unfold g
    rw [h1,h2,h4]
    change (r+1)*(r+2) = (r+1)*(r+1)+r+1
    rw [show r+2=(r+1)+1 by omega, Nat.mul_add, Nat.mul_one, Nat.add_assoc]

theorem transfer_even (r x y : Nat) (hx : x < 2*r) (hy : 2*r ≤ y) :
    g (x+1) + g y + 1 ≤ g x + g (y+1) := by
  rw [g_step, g_step y]
  omega

theorem transfer_weak (x y : Nat) (h : x ≤ y) : g (x+1) + g y ≤ g x + g (y+1) := by
  rw [g_step, g_step y]
  omega

-- A supporting line with slope r+1/2 is strict away from the even centre.
-- The inequality is written without subtraction or rational casts.
theorem supporting_high (r d : Nat) :
    2*g (2*r+d) ≥ 2*g (2*r) + (2*r+1)*d + d := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [show 2*r+(d+1)=2*r+d+1 by omega, g_step]
    have hd : (2*r+d)/2 ≥ r := by omega
    have he : (2*r+1)*(d+1) = (2*r+1)*d+(2*r+1) := by
      rw [Nat.mul_add, Nat.mul_one]
    omega

theorem supporting_low (r d : Nat) (h : d ≤ 2*r) :
    2*g (2*r-d) + (2*r+1)*d ≥ 2*g (2*r) + d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hd : d ≤ 2*r := by omega
    have hrec : 2*r-d = (2*r-(d+1))+1 := by omega
    have hp : (2*r-(d+1))/2+1 ≤ r := by omega
    specialize ih hd
    rw [hrec,g_step] at ih
    rw [Nat.mul_add]
    omega

theorem support (r n : Nat) :
    2*g n + (2*r+1)*(2*r) ≥ 2*g (2*r) + (2*r+1)*n + (if n = 2*r then 0 else 1) := by
  by_cases h : 2*r ≤ n
  · let d := n-2*r
    have hd : n=2*r+d := by omega
    have hh := supporting_high r d
    have he : (2*r+1)*n = (2*r+1)*(2*r)+(2*r+1)*d := by rw [hd,Nat.mul_add]
    rw [← hd] at hh
    split <;> omega
  · let d := 2*r-n
    have hd : d ≤ 2*r := by omega
    have hn : n+d=2*r := by omega
    have hh := supporting_low r d hd
    have he : (2*r+1)*(2*r) = (2*r+1)*n+(2*r+1)*d := by rw [←hn,Nat.mul_add]
    have hnd : 2*r-d=n := by omega
    rw [hnd] at hh
    split <;> omega

-- General transpose strictness, for every number of layers.
theorem list_support (r : Nat) (L : List Nat) :
    2*(L.map g).sum + L.length*((2*r+1)*(2*r)) ≥
      L.length*(2*g (2*r))+(2*r+1)*L.sum+(L.map (fun n => if n=2*r then 0 else 1)).sum := by
  induction L with
  | nil => simp
  | cons n L ih =>
    have hn := support r n
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    rw [Nat.mul_add 2 (g n) (L.map g).sum,
        Nat.add_mul L.length 1 ((2*r+1)*(2*r)),
        Nat.add_mul L.length 1 (2*g (2*r)),
        Nat.mul_add (2*r+1) n L.sum]
    simp only [Nat.one_mul]
    omega

theorem indicator_positive (r : Nat) (L : List Nat) (h : ∃ n ∈ L, n≠2*r) :
    1 ≤ (L.map (fun n => if n=2*r then 0 else 1)).sum := by
  induction L with
  | nil => simp at h
  | cons n L ih =>
    obtain ⟨x,hx,hne⟩ := h
    simp only [List.mem_cons] at hx
    simp only [List.map_cons,List.sum_cons]
    rcases hx with e|e
    · subst x
      simp [hne]
    · have hp := ih ⟨x,e,hne⟩
      omega

theorem even_mean_strict (r : Nat) (L : List Nat) (hs : L.sum=L.length*(2*r))
    (hne : ∃ n ∈ L, n≠2*r) :
    (L.map g).sum ≥ L.length*g (2*r)+1 := by
  have h := list_support r L
  have hp := indicator_positive r L hne
  have he : (2*r+1)*L.sum=L.length*((2*r+1)*(2*r)) := by
    rw [hs, ← Nat.mul_assoc,Nat.mul_comm (2*r+1) L.length,Nat.mul_assoc]
  have he2 : L.length*(2*g (2*r)) = 2*(L.length*g (2*r)) := by
    rw [← Nat.mul_assoc,Nat.mul_comm L.length 2,Nat.mul_assoc]
  omega

-- Exact five-layer transpose correction (any nonconstant layer lengths).
theorem five_layers (r a b c d e : Nat) (hs : a+b+c+d+e=10*r)
    (hne : a≠2*r ∨ b≠2*r ∨ c≠2*r ∨ d≠2*r ∨ e≠2*r) :
    g a+g b+g c+g d+g e ≥ 5*g (2*r)+1 := by
  have ha := support r a
  have hb := support r b
  have hc := support r c
  have hd := support r d
  have he := support r e
  have heq : (2*r+1)*a+(2*r+1)*b+(2*r+1)*c+(2*r+1)*d+(2*r+1)*e = 5*((2*r+1)*(2*r)) := by
    rw [← Nat.mul_add, ← Nat.mul_add, ← Nat.mul_add, ← Nat.mul_add, hs]
    rw [show 10*r = 5*(2*r) by omega]
    rw [← Nat.mul_assoc,Nat.mul_comm (2*r+1) 5,Nat.mul_assoc]
  rcases hne with h|h|h|h|h
  · simp [h] at ha; omega
  · simp [h] at hb; omega
  · simp [h] at hc; omega
  · simp [h] at hd; omega
  · simp [h] at he; omega

#print axioms g_eq_floor
#print axioms g_step
#print axioms transfer_even
#print axioms transfer_weak
#print axioms supporting_high
#print axioms supporting_low
#print axioms support
#print axioms list_support
#print axioms indicator_positive
#print axioms even_mean_strict
#print axioms five_layers
end Threshold5Review
