import Std
namespace PrimePower112
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) := (m+1)^2/4+1

-- The weighted symmetric difference identity is the exact strict/weak leader test.
theorem weighted_leader (wI wW wIW wDiff : Nat) (h : wDiff+2*wIW=wI+wW) :
  (wI<wDiff ↔ 2*wIW<wW) ∧ (wI≤wDiff ↔ 2*wIW≤wW) := by omega

theorem primitive_leader (k k' w' : Nat) (h : k<k') (hw : k'≤w') : k<w' := by omega

theorem strict_gate (m a D : Nat) (hm : 7*D≤m) (ha : 7*a<5*m) :
  m-a>2*D ∧ m-D≥a := by omega

-- An annihilator of s short and t long coordinate directions uses degree >=2s+8t.
theorem annihilator_rank (s t b j : Nat) (hs : s≤b) (h : 2*s+8*t≤j) :
  s+t≤min b (j/2)+(j-2*b)/8 := by
  by_cases hb : 2*b≤j
  · have hh : b≤j/2 := by omega
    rw [Nat.min_eq_left hh]
    omega
  · have hh : j/2≤b := by omega
    rw [Nat.min_eq_right hh]
    omega

theorem rank_cut (r : Nat) (hr : 11≤r) : 784*r^2+1<3^r := by
  induction r using Nat.strongRecOn with
  | ind r ih =>
    by_cases h : r=11
    · subst r; decide
    · have hprev : 11≤r-1 := by omega
      have hh := ih (r-1) (by omega) hprev
      have hnext : 784*r^2+1≤3*(784*(r-1)^2+1) := by
        obtain ⟨t, rfl⟩ : ∃ t : Nat, r=t+12 := ⟨r-12, by omega⟩
        simp only [show ∀ t : Nat, t+12-1=t+11 by omega, Nat.pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one]
        omega
      have he : (r-1).succ=r := by omega
      calc
        784*r^2+1≤3*(784*(r-1)^2+1) := hnext
        _<3*3^(r-1) := Nat.mul_lt_mul_of_pos_left hh (by decide)
        _=3^r := by rw [← Nat.pow_succ',he]

theorem cosine_enclosures :
  1000*(24*300^4-12*157^2*300^2+157^4)<867*24*300^4 ∧
  100*(24*450^4-12*157^2*450^2+157^4)<94*24*450^4 ∧
  1000*(24*900^4-12*157^2*900^2+157^4)<985*24*900^4 := by decide

#print axioms weighted_leader
#print axioms primitive_leader
#print axioms strict_gate
#print axioms annihilator_rank
#print axioms rank_cut
#print axioms cosine_enclosures
end PrimePower112
