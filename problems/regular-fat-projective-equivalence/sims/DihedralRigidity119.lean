import Std
namespace DihedralRigidity119

def imb8 (n : Nat) : Int :=
  (Int.ofNat (n % 2) - Int.ofNat (n / 2 % 2)) +
  (Int.ofNat (n / 4 % 2) - Int.ofNat (n / 8 % 2)) +
  (Int.ofNat (n / 16 % 2) - Int.ofNat (n / 32 % 2)) +
  (Int.ofNat (n / 64 % 2) - Int.ofNat (n / 128 % 2))

-- U has its lower eight bits 10101010. The modified low block is U+16.
theorem low_table :
  imb8 168 - imb8 170 = 1 ∧ -- l-18
  imb8 174 - imb8 170 = 1 ∧ -- l-12
  imb8 180 - imb8 170 = 4 ∧ -- l-6
  imb8 186 - imb8 170 = 1 ∧ -- l
  imb8 192 - imb8 170 = 4 := by decide -- l+6

theorem high_flip1 : imb8 168 - imb8 170 = 1 ∧
  imb8 171 - imb8 170 = 1 := by decide

theorem high_flip4 : imb8 186 - imb8 170 = 1 ∧
  imb8 189 - imb8 170 = 4 ∧ imb8 192 - imb8 170 = 4 := by decide

-- For p>=7 the flipped digit is untouched by +3,+6 to the high block.
theorem high_far : imb8 173 - imb8 170 = 3 ∧
  imb8 176 - imb8 170 = 3 := by decide

theorem minus_six : imb8 164 - imb8 170 = 3 := by decide

-- Unclipped interval endpoints. Clipping is an arbitrary function on Int.
def lo (s K d : Int) : Int := (s-K)/d + 1
def hi (s d : Int) : Int := s/d + 1

theorem replacement_even (s K : Int) (hs : s % 3 = 1) (hk : K % 3 = 2) :
    lo (s-1) K 3 = lo s K 3 ∧ hi (s-1) 3 = hi s 3 := by
  unfold lo hi
  omega

theorem replacement_fifteen (s K : Int) (hs : s % 5 = 3) (hk : K % 5 = 4) :
    lo (s-1) K 5 = lo s K 5 ∧ hi (s-1) 5 = hi s 5 := by
  unfold lo hi
  omega

theorem replacement_plus (s K : Int) (hs : s % 3 = 1) (hk : K % 3 = 1) :
    lo (s+1) K 3 = lo s K 3 ∧ hi (s+1) 3 = hi s 3 := by
  unfold lo hi
  omega

theorem replacement_minus (s K : Int) (hs : s % 3 = 2) (hk : K % 3 = 1) :
    lo (s-1) K 3 = lo s K 3 ∧ hi (s-1) 3 = hi s 3 := by
  unfold lo hi
  omega

def Edge {α : Type} (P : Int → α) (s K d : Int) : Prop := P (lo s K d) = P (hi s d)

theorem three_edge_detour {α : Type} (P : Int → α) (s K : Int)
    (hs : s % 3 = 0) (hk : K % 3 = 1)
    (h0 : Edge P (s-1) K 3) (h1 : Edge P (s+K-1) K 3)
    (h2 : Edge P (s+K+1) K 3) : Edge P s K 3 := by
  unfold Edge lo hi at *
  have a : (s-1-K)/3+1 = (s-K)/3+1 := by omega
  have b : (s-1)/3+1 = (s+K-1-K)/3+1 := by omega
  have c : (s+K-1)/3+1 = (s+K+1)/3+1 := by omega
  have d : (s+K+1-K)/3+1 = s/3+1 := by omega
  rw [a,b] at h0
  rw [c] at h1
  rw [d] at h2
  exact h0.trans (h1.trans h2.symm)

theorem five_edge_detour {α : Type} (P : Int → α) (s K : Int)
    (hs : s % 3 = 0) (hk : K % 3 = 1)
    (h0 : Edge P (s-1) K 3) (h1 : Edge P (s+K-3) K 3)
    (h2 : Edge P (s+2*K-2) K 3) (h3 : Edge P (s+2*K) K 3)
    (h4 : Edge P (s+K) K 3) : Edge P s K 3 := by
  unfold Edge lo hi at *
  have a : (s-1-K)/3+1 = (s-K)/3+1 := by omega
  have b : (s-1)/3+1 = (s+K-3-K)/3+1 := by omega
  have c : (s+K-3)/3+1 = (s+2*K-2-K)/3+1 := by omega
  have d : (s+2*K-2)/3+1 = (s+2*K)/3+1 := by omega
  have e : (s+2*K-K)/3+1 = (s+K)/3+1 := by omega
  have f : (s+K-K)/3+1 = s/3+1 := by omega
  rw [a,b] at h0
  rw [c] at h1
  rw [d] at h2
  rw [e] at h3
  rw [f] at h4
  exact h0.trans (h1.trans (h2.trans (h3.symm.trans h4.symm)))

#print axioms low_table
#print axioms high_flip1
#print axioms high_flip4
#print axioms high_far
#print axioms minus_six
#print axioms replacement_even
#print axioms replacement_fifteen
#print axioms replacement_plus
#print axioms replacement_minus
#print axioms three_edge_detour
#print axioms five_edge_detour
end DihedralRigidity119
