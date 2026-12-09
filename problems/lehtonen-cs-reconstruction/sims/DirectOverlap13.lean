import Std

namespace DirectOverlap13

-- All certificates concern local arithmetic, not Frasnay or the full theorem.

theorem common_unit_reserve (r L C v : Nat) (hr : 1 ≤ r) (hL : 1 ≤ L)
    (hc : r*(L-1)+1 ≤ C) (hv : v ≤ L) :
    (r-1)*(L-1) ≤ C-v := by
  have he : r = (r-1)+1 := by omega
  have h : r*(L-1) = (r-1)*(L-1)+(L-1) := by
    calc
      r*(L-1) = ((r-1)+1)*(L-1) := congrArg (fun x => x*(L-1)) he
      _ = (r-1)*(L-1)+(L-1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

theorem common_unit_pair_mass (r L N h d : Nat) (hr : 2 ≤ r)
    (hL : 2 ≤ L) (hd : 1 ≤ d) (hh : 1 ≤ h) (hhL : h+d ≤ L)
    (hN : r*(L-1)+1+L ≤ N) : 2*L+d-1 ≤ N-(r-2)*(h+d-1) := by
  have he : r = (r-2)+2 := by omega
  have h₁ : r*(L-1) = (r-2)*(L-1)+2*(L-1) := by
    calc
      r*(L-1) = ((r-2)+2)*(L-1) := congrArg (fun x => x*(L-1)) he
      _ = (r-2)*(L-1)+2*(L-1) := by rw [Nat.add_mul]
  have h₂ : (r-2)*(h+d-1) ≤ (r-2)*(L-1) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem order_reservation (k B C l v : Nat) (hk : 2 ≤ k) (hB : 2 ≤ B)
    (hl : l<k) (hv : v≤B) (hc : k*(2*B-1)+1≤C) :
    (k-l-1)*(2*B-1) ≤ C-v-l := by
  let L := 2*B-1
  have he : k = (k-l-1)+(l+1) := by omega
  have h₁ : k*L = (k-l-1)*L+(l+1)*L := by
    calc
      k*L = ((k-l-1)+(l+1))*L := congrArg (fun x => x*L) he
      _ = (k-l-1)*L+(l+1)*L := by rw [Nat.add_mul]
  have h₂ : (l+1)*L = l*L+L := by rw [Nat.add_mul,Nat.one_mul]
  have h₃ : l≤l*L := by
    calc
      l=l*1 := by rw [Nat.mul_one]
      _≤l*L := Nat.mul_le_mul_left _ (by dsimp [L]; omega)
  have h₄ : v ≤ L+1 := by dsimp [L]; omega
  change k*L+1≤C at hc
  change (k-l-1)*L ≤ C-v-l
  omega

theorem residue_tuning_budget (k B C u d : Nat) (hk : 2≤k) (hB : 2≤B)
    (hu : u≤2*B) (hd : d≤B-1) (hc : k*(2*B-1)+1≤C) :
    k*d ≤ C-u := by
  have he : k=(k-2)+2 := by omega
  have h₁ : k*(2*B-1) = (k-2)*(2*B-1)+2*(2*B-1) := by
    calc
      k*(2*B-1) = ((k-2)+2)*(2*B-1) := congrArg (fun x => x*(2*B-1)) he
      _ = (k-2)*(2*B-1)+2*(2*B-1) := by rw [Nat.add_mul]
  have h₂ : k*d = (k-2)*d+2*d := by
    calc
      k*d = ((k-2)+2)*d := congrArg (fun x => x*d) he
      _ = (k-2)*d+2*d := by rw [Nat.add_mul]
  have h₃ : (k-2)*d ≤ (k-2)*(2*B-1) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem promotion_donor (n k d : Nat) (hk : 1≤k) (hn : k*(d+1)+1≤n) :
    d+2 ≤ n-(k-1)*(d+1) := by
  have he : k=(k-1)+1 := by omega
  have h : k*(d+1) = (k-1)*(d+1)+(d+1) := by
    calc
      k*(d+1) = ((k-1)+1)*(d+1) := congrArg (fun x => x*(d+1)) he
      _ = (k-1)*(d+1)+(d+1) := by rw [Nat.add_mul,Nat.one_mul]
  omega

theorem fixed_singleton_E_budget (m k l B : Nat) (hl : l<k) (hB : 1≤B)
    (hm : k*B+2≤m) : (k-l)*B+1≤m-1-l := by
  have he : k=(k-l)+l := by omega
  have h₁ : k*B=(k-l)*B+l*B := by
    calc
      k*B=((k-l)+l)*B := congrArg (fun x => x*B) he
      _=(k-l)*B+l*B := by rw [Nat.add_mul]
  have h₂ : l≤l*B := by
    calc
      l=l*1 := by rw [Nat.mul_one]
      _≤l*B := Nat.mul_le_mul_left _ hB
  omega

theorem final_paired_budget (m k l B : Nat) (hl : l<k) (hB : 2≤B)
    (hm : k*B+2≤m) : (k-l)*(B-1)+1≤m-l := by
  have h₁ := fixed_singleton_E_budget m k l B hl (by omega) hm
  have h₂ : (k-l)*(B-1) ≤ (k-l)*B := Nat.mul_le_mul_left _ (by omega)
  omega

theorem E_common_count (n S t J : Nat) (h : S+1≤n) (hJ : J≤3*t) :
    n-S-2*t-1 ≤ n-S+t-1-J := by omega

theorem R_common_count (n S t b J : Nat) (h : S+b≤n) (hJ : J≤3*t+1) :
    n-S-2*t-b ≤ n-S+t-b+1-J := by omega

theorem whole_bound_implies_good (n S B t k : Nat) (hB : 2≤B)
    (hn : S+B+2*t+k*(2*B-1)+1≤n) : S+k*B+2≤n := by
  have hh : k*B≤k*(2*B-1) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem bundle_same_other (u v p q : Nat) (hp : u≤p) (hq : u≤q) :
    p-u+u=p ∧ q-u+u=q := by omega

theorem bundle_positive_after (u v p q : Nat) (hu : 1≤u) (hv : 1≤v)
    (hp : v≤p) (hq : u≤q) : 1≤p-v+u ∧ 1≤q-u+v := by omega

#print axioms common_unit_reserve
#print axioms common_unit_pair_mass
#print axioms order_reservation
#print axioms residue_tuning_budget
#print axioms promotion_donor
#print axioms fixed_singleton_E_budget
#print axioms final_paired_budget
#print axioms E_common_count
#print axioms R_common_count
#print axioms whole_bound_implies_good
#print axioms bundle_same_other
#print axioms bundle_positive_after

end DirectOverlap13
