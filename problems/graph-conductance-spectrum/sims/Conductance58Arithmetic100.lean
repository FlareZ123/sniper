import ConductanceReview100
namespace Conductance100

-- Minimum integer margin at imbalance t for the 5/8 invariant.
def Good58 (a b c : Int) : Prop :=
  0<a ∧ 0<b ∧
  ((a=b ∧ 3*c+9≤10*a) ∨
    (b=a+1 ∧ 3*c+5≤10*a) ∨
    (b=a+2 ∧ 3*c+3≤10*a) ∨
    (b=a+3 ∧ 3*c+2≤10*a) ∨
    (b=a+4 ∧ 3*c+1≤10*a) ∨
    (a+5≤b ∧ 3*c≤10*a) ∨
    (a=b+1 ∧ 3*c+5≤10*b) ∨
    (a=b+2 ∧ 3*c+3≤10*b) ∨
    (a=b+3 ∧ 3*c+2≤10*b) ∨
    (a=b+4 ∧ 3*c+1≤10*b) ∨
    (b+5≤a ∧ 3*c≤10*b))

theorem robust58_cut (a b c : Int) (h : Good58 a b c) :
    3*c≤10*a ∧ 3*c≤10*b := by
  unfold Good58 at h
  omega

theorem ratio_bridge58 (a c : Int) : 8*c≤5*(c+2*a) ↔ 3*c≤10*a := by omega

def threshold58 (t : Nat) : Nat := [9,5,3,2,1][t]?.getD 0

def good58B (a b c : Nat) : Bool :=
  a>0 && b>0 && 3*c + threshold58 (max a b - min a b) ≤ 10*min a b

theorem good58_bool_exact (a b c : Nat) : good58B a b c = true ↔ Good58 a b c := by
  by_cases hab : a≤b
  · have cases : b=a ∨ b=a+1 ∨ b=a+2 ∨ b=a+3 ∨ b=a+4 ∨ a+5≤b := by omega
    rcases cases with h0 | h1 | h2 | h3 | h4 | h5
    · subst b; simp [good58B,threshold58,Good58]; omega
    · subst b; simp [good58B,threshold58,Good58,Nat.min_eq_left hab,Nat.max_eq_right hab]; omega
    · subst b; simp [good58B,threshold58,Good58,Nat.min_eq_left hab,Nat.max_eq_right hab]; omega
    · subst b; simp [good58B,threshold58,Good58,Nat.min_eq_left hab,Nat.max_eq_right hab]; omega
    · subst b; simp [good58B,threshold58,Good58,Nat.min_eq_left hab,Nat.max_eq_right hab]; omega
    · have hnone : ([9,5,3,2,1] : List Nat)[b-a]? = none := List.getElem?_eq_none (by simp; omega)
      simp [good58B,threshold58,Good58,Nat.min_eq_left hab,Nat.max_eq_right hab,hnone]; omega
  · have hba : b≤a := by omega
    have cases : a=b+1 ∨ a=b+2 ∨ a=b+3 ∨ a=b+4 ∨ b+5≤a := by omega
    rcases cases with h1 | h2 | h3 | h4 | h5
    · subst a; simp [good58B,threshold58,Good58,Nat.min_eq_right hba,Nat.max_eq_left hba]; omega
    · subst a; simp [good58B,threshold58,Good58,Nat.min_eq_right hba,Nat.max_eq_left hba]; omega
    · subst a; simp [good58B,threshold58,Good58,Nat.min_eq_right hba,Nat.max_eq_left hba]; omega
    · subst a; simp [good58B,threshold58,Good58,Nat.min_eq_right hba,Nat.max_eq_left hba]; omega
    · have hnone : ([9,5,3,2,1] : List Nat)[a-b]? = none := List.getElem?_eq_none (by simp; omega)
      simp [good58B,threshold58,Good58,Nat.min_eq_right hba,Nat.max_eq_left hba,hnone]; omega

def transition58 (t k l : Nat) : Prop :=
  3*l + threshold58 (max t k - min t k) ≤ threshold58 t + 10*min t k ∨
    3*k + threshold58 (t+l) ≤ threshold58 t

instance (t k l : Nat) : Decidable (transition58 t k l) := by
  unfold transition58
  infer_instance

theorem finite_transition58 : ∀ (t : Fin 9) (k l : Fin 5),
    k.val+l.val≤4 → transition58 t.val k.val l.val := by decide

theorem threshold58_zero (t : Nat) (ht : 5≤t) : threshold58 t = 0 := by
  have hn : ([9,5,3,2,1] : List Nat)[t]? = none := List.getElem?_eq_none (by simp; omega)
  simp [threshold58,hn]

theorem all_transition58 (t k l : Nat) (hd : k+l≤4) : transition58 t k l := by
  by_cases ht : t<9
  · exact finite_transition58 ⟨t,ht⟩ ⟨k,by omega⟩ ⟨l,by omega⟩ hd
  · unfold transition58
    by_cases hk : k=0
    · right
      subst k
      rw [threshold58_zero t (by omega),threshold58_zero (t+l) (by omega)]
      omega
    · left
      have hkt : k≤t := by omega
      rw [Nat.min_eq_right hkt,Nat.max_eq_left hkt,threshold58_zero t (by omega),threshold58_zero (t-k) (by omega)]
      omega

theorem good58_symm (a b c : Nat) : good58B a b c = good58B b a c := by
  simp [good58B,Nat.min_comm,Nat.max_comm,Bool.and_comm]

theorem robust58_degree4_ordered (a b c k l : Nat) (hab : a≤b)
    (h : good58B a b c = true) (hd : k+l≤4) :
    good58B (a+k) b (c+l) = true ∨ good58B a (b+l) (c+k) = true := by
  simp only [good58B,Bool.and_eq_true,decide_eq_true_eq,Nat.min_eq_left hab,Nat.max_eq_right hab] at h
  have htrans := all_transition58 (b-a) k l hd
  unfold transition58 at htrans
  rcases h with ⟨⟨ha,hb⟩,hm⟩
  rcases htrans with hL | hR
  · left
    by_cases hkb : a+k≤b
    · have hkt : k≤b-a := by omega
      simp only [good58B,Bool.and_eq_true,decide_eq_true_eq,Nat.min_eq_left hkb,Nat.max_eq_right hkb]
      rw [Nat.max_eq_left hkt,Nat.min_eq_right hkt] at hL
      have heq : b-(a+k)=b-a-k := by omega
      rw [heq]
      omega
    · have hbk : b≤a+k := by omega
      have htk : b-a≤k := by omega
      simp only [good58B,Bool.and_eq_true,decide_eq_true_eq,Nat.min_eq_right hbk,Nat.max_eq_left hbk]
      rw [Nat.max_eq_right htk,Nat.min_eq_left htk] at hL
      have heq : a+k-b=k-(b-a) := by omega
      rw [heq]
      omega
  · right
    have hb2 : a≤b+l := by omega
    simp only [good58B,Bool.and_eq_true,decide_eq_true_eq,Nat.min_eq_left hb2,Nat.max_eq_right hb2]
    have heq : b+l-a=b-a+l := by omega
    rw [heq]
    omega

theorem robust58_degree4 (a b c k l : Nat) (h : good58B a b c = true) (hd : k+l≤4) :
    good58B (a+k) b (c+l) = true ∨ good58B a (b+l) (c+k) = true := by
  by_cases hab : a≤b
  · exact robust58_degree4_ordered a b c k l hab h hd
  · have hs : good58B b a c = true := by rw [good58_symm]; exact h
    have hh := robust58_degree4_ordered b a c l k (by omega) hs (by omega)
    rcases hh with hh | hh
    · right; rw [good58_symm]; exact hh
    · left; rw [good58_symm]; exact hh

theorem large_star_cut58 (p t s e : Int) (hp : 3≤p) (ht : 0≤t) (hs : 0≤s)
    (he : 0≤e ∧ e≤1) (hk : 1≤t+e ∧ t+e+s≤4) (hn : 1≤t+s) :
    let i := if t=2 then 0 else t/2
    0≤i ∧ i≤t ∧ Good58 (p+i) (s+t-i) (t+e) := by
  dsimp
  unfold Good58
  have cases : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases cases with h0 | h1 | h2 | h3 | h4 <;> simp_all <;> omega

#print axioms finite_transition58
#print axioms all_transition58
#print axioms robust58_degree4
#print axioms robust58_cut
#print axioms ratio_bridge58
#print axioms good58_bool_exact
#print axioms large_star_cut58
end Conductance100
