import Std
namespace SimisCounter103

-- The four generators are be, ad, c^r de, c^s ab.
def Pack (r s A B C D E k : Nat) : Prop :=
  ∃ p q u v : Nat,
    p+q+u+v=k ∧ q+v≤A ∧ p+v≤B ∧ r*u+s*v≤C ∧ q+u≤D ∧ p+u≤E

-- These are exactly the power-membership tests for (b,d), (a,e),
-- (a,b,c^r), and (c^s,d,e), respectively.
def Cuts (r s A B C D E k : Nat) : Prop :=
  k≤B+D ∧ k≤A+E ∧ k≤A+B+C/r ∧ k≤D+E+C/s

theorem pack_implies_cuts (r s A B C D E k : Nat) (hr : 0<r) (hs : 0<s)
    (h : Pack r s A B C D E k) : Cuts r s A B C D E k := by
  rcases h with ⟨p,q,u,v,hk,ha,hb,hc,hd,he⟩
  have hu : u≤C/r := (Nat.le_div_iff_mul_le hr).2 (by rw [Nat.mul_comm u r]; omega)
  have hv : v≤C/s := (Nat.le_div_iff_mul_le hs).2 (by rw [Nat.mul_comm v s]; omega)
  unfold Cuts
  omega

theorem cuts_imply_pack (r s A B C D E k : Nat) (hr : 0<r) (hs : 0<s)
    (h : Cuts r s A B C D E k) : Pack r s A B C D E k := by
  rcases h with ⟨hBD,hAE,hABC,hDEC⟩
  let u := k-(A+B)
  let v := k-(D+E)
  have huD : u≤D := by dsimp [u]; omega
  have huE : u≤E := by dsimp [u]; omega
  have hvA : v≤A := by dsimp [v]; omega
  have hvB : v≤B := by dsimp [v]; omega
  have huv : u+v≤k := by dsimp [u,v]; omega
  have hzero : u=0 ∨ v=0 := by dsimp [u,v]; omega
  have hur : u≤C/r := Nat.sub_le_iff_le_add'.2 hABC
  have hvs : v≤C/s := Nat.sub_le_iff_le_add'.2 hDEC
  have hc : r*u+s*v≤C := by
    rcases hzero with hu0 | hv0
    · rw [hu0, Nat.mul_zero, Nat.zero_add, Nat.mul_comm s v]
      exact (Nat.le_div_iff_mul_le hs).1 hvs
    · rw [hv0, Nat.mul_zero, Nat.add_zero, Nat.mul_comm r u]
      exact (Nat.le_div_iff_mul_le hr).1 hur
  let P := min (B-v) (E-u)
  let Q := min (A-v) (D-u)
  have hPQ : k-u-v≤P+Q := by
    dsimp [P,Q]
    have hAB : k+v≤A+B+u := by dsimp [u,v]; omega
    have hDE : k+u≤D+E+v := by dsimp [u,v]; omega
    omega
  let p := min (k-u-v) P
  let q := k-u-v-p
  have hp : p≤P := Nat.min_le_right _ _
  have hpk : p≤k-u-v := Nat.min_le_left _ _
  have hq : q≤Q := by dsimp [q,p]; omega
  have hpB : p≤B-v := Nat.le_trans hp (Nat.min_le_left _ _)
  have hpE : p≤E-u := Nat.le_trans hp (Nat.min_le_right _ _)
  have hqA : q≤A-v := Nat.le_trans hq (Nat.min_le_left _ _)
  have hqD : q≤D-u := Nat.le_trans hq (Nat.min_le_right _ _)
  refine ⟨p,q,u,v,?_,?_,?_,hc,?_,?_⟩
  · dsimp [q]; omega
  · omega
  · omega
  · omega
  · omega

theorem all_powers (r s A B C D E k : Nat) (hr : 0<r) (hs : 0<s) :
    Pack r s A B C D E k ↔ Cuts r s A B C D E k :=
  ⟨pack_implies_cuts r s A B C D E k hr hs,
   cuts_imply_pack r s A B C D E k hr hs⟩

-- A standard diagonal weighting of a square-free ideal has a single
-- positive exponent in each coordinate across its minimal generators.
theorem incompatible_c_weights (r s d : Nat) (hne : r≠s) :
    ¬ (r=d ∧ s=d) := by omega

#print axioms pack_implies_cuts
#print axioms cuts_imply_pack
#print axioms all_powers
#print axioms incompatible_c_weights
end SimisCounter103
