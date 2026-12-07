import Std
namespace PairFixed81

theorem lower_total (a s p : Int) (h : s+p=a-1) :
    (a+1)*s+2*p=(a-1)*(s+2) := by
  simp [Int.mul_add,Int.sub_mul,Int.add_mul]
  omega

theorem upper_total (a s p : Int) (h : s+p=a) :
    (a+1)*s+2*p=(a-1)*(s+2)+2 := by
  simp [Int.mul_add,Int.sub_mul,Int.add_mul]
  omega

theorem layer_coordinate (a r q i j l : Int)
    (h : i+j+2*l=r+(a-1)*q) :
    i+a*j+2*l=r+(a-1)*(j+q) ∧
    a*i+j+2*l=r+(a-1)*(i+q) := by
  simp [Int.mul_add,Int.sub_mul] at *
  omega

theorem layer_sum (a r q i j l : Int)
    (h : i+j+2*l=r+(a-1)*q) :
    (i+q)+(j+q)=r+(a+1)*q-2*l := by
  simp [Int.add_mul,Int.sub_mul] at *
  omega

theorem odd_switch (d i j l : Int) (hd : d%2=1)
    (h : i+j+2*l=d) : (i+1)%2 ≠ (j+1)%2 := by omega

theorem overlap_bounds (a r s : Int) (ha : 4≤a) (hs : 1≤s)
    (hs' : s≤a-1) (hr : 1≤r) (hr' : r<a-1) :
    let k := min s r
    let p := a-s
    1≤k ∧ k≤s ∧ k≤r ∧
    (k=r ∨ k+1≤r) ∧ k+s-1≥r-2*p ∧
    k+2≤r+a+1 ∧ k+s≥r+a+1-2*p := by
  dsimp
  by_cases h : s≤r
  · rw [Int.min_def]; split <;> omega
  · rw [Int.min_def]; split <;> omega

theorem two_parities (L U A B : Int) (hLU : L+1≤U)
    (hAB : A≤B) (hp : A%2=B%2)
    (hl : L≤B-1 ∨ (L=B ∧ L%2=A%2))
    (hu : A≤U-1 ∨ (A=U ∧ U%2=A%2)) :
    ∃ t : Int, L≤t ∧ t≤U ∧ A≤t ∧ t≤B ∧ t%2=A%2 := by
  let t := max L A
  by_cases h : t%2=A%2
  · refine ⟨t, ?_, ?_, ?_, ?_, h⟩ <;> dsimp [t] at * <;> omega
  · refine ⟨t+1, ?_, ?_, ?_, ?_, ?_⟩ <;> dsimp [t] at * <;> omega

theorem complement_layer (d s r k : Int) :
    d*(s+2)+2-(r+d*k)=(2-r)+d*(s+2-k) := by
  simp [Int.mul_add,Int.mul_sub]
  omega

theorem visibility_margin (a s p : Int) (hs : s≤a-1) (h : s+p=a) :
    a≤s+2*p+1 := by omega

theorem low_growth (a b x i : Int) (ha : 2≤a) (_hb : 2≤b)
    (hi : 1≤i) (hi' : i≤b-1) (hx : x<(a+1)*(b-1)) :
    x<x+(a-1)*i ∧ x+(a-1)*i<2*a*(b-1) := by
  constructor
  · have h := Int.mul_pos (show 0<a-1 by omega) (show 0<i by omega)
    omega
  · have h := Int.mul_le_mul_of_nonneg_left hi' (show 0≤a-1 by omega)
    simp [Int.sub_mul,Int.add_mul,Int.mul_assoc] at *
    grind

#print axioms lower_total
#print axioms upper_total
#print axioms layer_coordinate
#print axioms layer_sum
#print axioms odd_switch
#print axioms overlap_bounds
#print axioms two_parities
#print axioms complement_layer
#print axioms visibility_margin
#print axioms low_growth
end PairFixed81
