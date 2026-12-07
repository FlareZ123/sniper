import Std
namespace TripleFixed81

theorem layer_general (a b r q i j l : Int)
    (H : i+j+b*l=r+(a-1)*q) :
    i+a*j+b*l=r+(a-1)*(j+q) ∧
    a*i+j+b*l=r+(a-1)*(i+q) ∧
    (i+q)+(j+q)=r+(a+1)*q-b*l := by
  simp [Int.mul_add,Int.sub_mul,Int.add_mul] at *
  omega

theorem active_overlap (a b r s δ : Int) (_hb : 2≤b)
    (hs : b-1≤s) (hs' : s≤a-1) (hr : b-1≤r) (hr' : r<a-1)
    (hd : b-1≤δ) :
    min s r - max 1 (r-a+2+s-δ) + 1 ≥ b-1 := by
  rw [Int.min_def,Int.max_def]
  split <;> split <;> omega

theorem small_overlap (a b r s δ : Int) (hb : 2≤b) (_hr : 0≤r)
    (hr' : r≤b-2) (hs : s≤a-1) (hd : 2*b-3≤δ) :
    b-1≤δ-r ∧ r-a+2+s-δ≤1 := by omega

theorem complement_general (d s δ r k : Int) :
    d*(s+2)+δ-(r+d*k)=(δ-r)+d*(s+2-k) := by
  simp [Int.mul_add,Int.mul_sub]
  omega

theorem lower_triple_layers (d r q i j l s p δ : Int)
    (hd : 3≤d) (hr : r=1) (_hq : 0≤q)
    (hi : 0≤i ∧ i≤s) (hj : 0≤j ∧ j≤s) (hl : 0≤l ∧ l≤p)
    (hδ : 0≤δ ∧ δ≤2) (hT : 2*s+3*p=2*d+δ)
    (h : i+j+3*l=r+d*q) : q≤2 := by
  by_cases hn : q ≤ 2
  · exact hn
  · have hq' := Int.mul_le_mul_of_nonneg_left (show 3≤q by omega) (show 0≤d by omega)
    rw [Int.mul_comm d 3] at hq'
    omega

theorem upper_triple_q2 (s p i j l δ : Int)
    (hi : 0≤i ∧ i≤s) (hj : 0≤j ∧ j≤s) (hl : 0≤l ∧ l≤p)
    (hδ : 0≤δ ∧ δ≤2) (h : i+j+3*l=2*s+3*p+1-δ) :
    (δ=1 ∧ i=s ∧ j=s ∧ l=p) ∨
    (δ=2 ∧ l=p ∧ ((i=s-1 ∧ j=s) ∨ (i=s ∧ j=s-1))) := by omega

theorem lower_delta2 (a s p : Int) (h : 2*s+3*p=2*a) : s%3=a%3 := by omega

theorem reflection_rotation (C h c b : Int) :
    ((C+h)-((C-c)%b))%b = (c+h)%b := by
  rw [Int.sub_emod]
  simp
  congr 1 <;> omega

def parent : Nat → Nat
  | 1 => 4 | 2 => 8 | 4 => 7 | 7 => 10 | 9 => 6
  | 12 => 9 | 14 => 8 | 15 => 12 | x => x

def edge (x y : Nat) : Bool :=
  (List.range 3).any fun i => (List.range 3).any fun j =>
    (List.range 3).any fun l => x==i+4*j+3*l && y==4*i+j+3*l

def iterate (k x : Nat) : Nat := match k with
  | 0 => x
  | k+1 => parent (iterate k x)

theorem finite_parent_edges : ∀ x : Fin 17, edge x.val (parent x.val)=true := by decide
theorem finite_loop : ∀ x : Fin 17, edge (iterate 3 x.val) (iterate 3 x.val)=true := by decide

#print axioms layer_general
#print axioms active_overlap
#print axioms small_overlap
#print axioms complement_general
#print axioms lower_triple_layers
#print axioms upper_triple_q2
#print axioms lower_delta2
#print axioms reflection_rotation
#print axioms finite_parent_edges
#print axioms finite_loop
end TripleFixed81
