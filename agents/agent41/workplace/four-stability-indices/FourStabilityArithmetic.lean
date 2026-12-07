import Std

namespace FourStabilityReview

def RPos (A k p : Nat) : Prop :=
  ∃ i t : Nat, i ≤ k ∧ t ≤ k ∧ p = A * i + t

def VPos (v k p : Nat) : Prop :=
  ∃ b c : Nat, b + c ≤ k ∧ p = 2 * b + (2*v+1)*c

def NextGap (P : Nat → Prop) (p q : Nat) : Prop :=
  P p ∧ P q ∧ p < q ∧ ∀ x, p < x → x < q → ¬ P x

theorem r_gap_upper (A k p q : Nat) (h : NextGap (RPos A k) p q) :
    q-p ≤ max 1 (A-k) := by
  rcases h with ⟨⟨i,t,hi,ht,hp⟩,⟨j,u,hj,hu,hq⟩,hpq,hn⟩
  by_cases hh : t < k
  · have hm : RPos A k (p+1) := ⟨i,t+1,hi,by omega,by omega⟩
    have he : q = p+1 := by
      apply Classical.byContradiction
      intro he
      exact hn (p+1) (by omega) (by omega) hm
    omega
  · have ht' : t=k := by omega
    have hi' : i<k := by
      apply Classical.byContradiction
      intro hh
      have hik : i=k := by omega
      have hm := Nat.mul_le_mul_left A hj
      subst i
      omega
    by_cases hA : A ≤ k
    · have hmul : A*(i+1) = A*i+A := by rw [Nat.mul_succ]
      have hm : RPos A k (p+1) := by
        refine ⟨i+1,k+1-A,by omega,?_,?_⟩
        · by_cases hz : A=0
          · subst A
            simp at hp hq
            omega
          · omega
        · omega
      have he : q=p+1 := by
        apply Classical.byContradiction
        intro he
        exact hn (p+1) (by omega) (by omega) hm
      omega
    · have hmul : A*(i+1) = A*i+A := by rw [Nat.mul_succ]
      have hm : RPos A k (A*(i+1)) := ⟨i+1,0,by omega,by omega,by omega⟩
      have hle : q ≤ A*(i+1) := by
        apply Classical.byContradiction
        intro hle
        exact hn (A*(i+1)) (by omega) (by omega) hm
      omega

theorem r_big_gap (A k : Nat) (hk : 0<k) (h : k<A) :
    NextGap (RPos A k) k A := by
  refine ⟨⟨0,k,by omega,by omega,by simp⟩,⟨1,0,by omega,by omega,by simp⟩,h,?_⟩
  intro x hxk hxA ⟨i,t,hi,ht,hx⟩
  by_cases hi0 : i=0
  · simp [hi0] at hx
    omega
  · have hh : A*1 ≤ A*i := Nat.mul_le_mul_left A (by omega)
    simp at hh
    omega

theorem r_small_gap (A k : Nat) (hk : 0<k) : NextGap (RPos A k) 0 1 := by
  refine ⟨⟨0,0,by omega,by omega,by simp⟩,⟨0,1,by omega,by omega,by simp⟩,by omega,?_⟩
  intro x h1 h2
  omega

theorem v_no_adjacent_before (v k p : Nat) (hk : k<v)
    (hp : VPos v k p) (hq : VPos v k (p+1)) : False := by
  rcases hp with ⟨b,c,hbc,hp⟩
  rcases hq with ⟨d,e,hde,hq⟩
  by_cases hce : c=e
  · subst e
    omega
  · by_cases hlt : c<e
    · have hm := Nat.mul_le_mul_left (2*v+1) (show c+1≤e by omega)
      rw [Nat.mul_succ] at hm
      omega
    · have hm := Nat.mul_le_mul_left (2*v+1) (show e+1≤c by omega)
      rw [Nat.mul_succ] at hm
      omega

theorem v_adjacent_after (v k : Nat) (hv : 0<v) (hk : v≤k) :
    NextGap (VPos v k) (2*v) (2*v+1) := by
  refine ⟨⟨v,0,by omega,by simp⟩,⟨0,1,by omega,by simp⟩,by omega,?_⟩
  intro x h1 h2
  omega

theorem v_initial_gap (v k : Nat) (hv : 0<v) (hk : 0<k) :
    NextGap (VPos v k) 0 2 := by
  refine ⟨⟨0,0,by omega,by simp⟩,⟨1,0,by omega,by simp⟩,by omega,?_⟩
  intro x h1 h2 ⟨b,c,hbc,hx⟩
  by_cases hc : c=0
  · simp [hc] at hx
    omega
  · have hm := Nat.mul_le_mul_left (2*v+1) (show 1≤c by omega)
    simp at hm
    omega

theorem v_gap_upper (v k p q : Nat) (hv : 0<v) (h : NextGap (VPos v k) p q) :
    q-p ≤ max 2 (2*v-1) := by
  rcases h with ⟨⟨b,c,hbc,hp⟩,⟨d,e,hde,hq⟩,hpq,hn⟩
  by_cases hlt : b+c<k
  · have hm : VPos v k (p+2) := ⟨b+1,c,by omega,by omega⟩
    have hle : q≤p+2 := by
      apply Classical.byContradiction
      intro hle
      exact hn (p+2) (by omega) (by omega) hm
    omega
  · have hb : 0<b := by
      apply Classical.byContradiction
      intro hb
      have hb0 : b=0 := by omega
      have hc : c=k := by omega
      have hm := Nat.mul_le_mul_left (2*v+1) (show d+e≤k from hde)
      rw [Nat.mul_add] at hm
      have hd := Nat.mul_le_mul_right d (show 2≤2*v+1 by omega)
      rw [← hc] at hm
      omega
    have hm : VPos v k (p+(2*v-1)) := by
      refine ⟨b-1,c+1,by omega,?_⟩
      rw [Nat.mul_succ]
      omega
    have hle : q≤p+(2*v-1) := by
      apply Classical.byContradiction
      intro hle
      exact hn (p+(2*v-1)) (by omega) (by omega) hm
    omega

theorem v_final_gap (v k : Nat) (hv : 0<v) (hk : 0<k) :
    NextGap (VPos v k) (2+(2*v+1)*(k-1)) ((2*v+1)*k) := by
  have hD : (2*v+1)*k = (2*v+1)*(k-1)+(2*v+1) := by
    have he : k=(k-1)+1 := by omega
    calc
      (2*v+1)*k = (2*v+1)*((k-1)+1) := congrArg (fun t => (2*v+1)*t) he
      _ = _ := Nat.mul_succ _ _
  refine ⟨⟨1,k-1,by omega,by omega⟩,⟨0,k,by omega,by simp⟩,by omega,?_⟩
  intro x hp hq ⟨b,c,hbc,hx⟩
  by_cases hc : c=k
  · have hb : b=0 := by omega
    subst c
    simp [hb] at hx
    omega
  · have hc' : c≤k-1 := by omega
    have hh := Nat.mul_le_mul_left (2*v-1) hc'
    have hD1 : (2*v+1)*c = (2*v-1)*c+2*c := by
      have he : 2*v+1=(2*v-1)+2 := by omega
      calc
        (2*v+1)*c = ((2*v-1)+2)*c := congrArg (fun t => t*c) he
        _ = _ := Nat.add_mul _ _ _
    have hD2 : (2*v+1)*(k-1) = (2*v-1)*(k-1)+2*(k-1) := by
      have he : 2*v+1=(2*v-1)+2 := by omega
      calc
        (2*v+1)*(k-1) = ((2*v-1)+2)*(k-1) := congrArg (fun t => t*(k-1)) he
        _ = _ := Nat.add_mul _ _ _
    omega

-- Literal exponent support of an ordinary monomial power: n generator choices.
def PowerPos (G : Nat → Prop) : Nat → Nat → Prop
  | 0, p => p = 0
  | k+1, p => ∃ a b, PowerPos G k a ∧ G b ∧ p=a+b

def RGens (A p : Nat) : Prop := p=0 ∨ p=1 ∨ p=A ∨ p=A+1

def VGens (v p : Nat) : Prop := p=0 ∨ p=2 ∨ p=2*v+1

theorem r_positions (A k p : Nat) : PowerPos (RGens A) k p ↔ RPos A k p := by
  induction k generalizing p with
  | zero =>
    constructor
    · intro h
      exact ⟨0,0,by omega,by omega,by simpa [PowerPos] using h⟩
    · rintro ⟨i,t,hi,ht,hp⟩
      have hi0 : i=0 := by omega
      have ht0 : t=0 := by omega
      simpa [PowerPos,hi0,ht0] using hp
  | succ k ih =>
    constructor
    · rintro ⟨a,b,ha,hb,hp⟩
      rcases (ih a).mp ha with ⟨i,t,hi,ht,he⟩
      rcases hb with hb | hb | hb | hb
      · exact ⟨i,t,by omega,by omega,by omega⟩
      · exact ⟨i,t+1,by omega,by omega,by omega⟩
      · refine ⟨i+1,t,by omega,by omega,?_⟩
        rw [Nat.mul_succ]
        omega
      · refine ⟨i+1,t+1,by omega,by omega,?_⟩
        rw [Nat.mul_succ]
        omega
    · rintro ⟨i,t,hi,ht,hp⟩
      by_cases hi' : i≤k
      · by_cases ht' : t≤k
        · exact ⟨A*i+t,0,(ih _).mpr ⟨i,t,hi',ht',rfl⟩,Or.inl rfl,by omega⟩
        · have ht1 : t=k+1 := by omega
          exact ⟨A*i+k,1,(ih _).mpr ⟨i,k,hi',by omega,rfl⟩,Or.inr (Or.inl rfl),by omega⟩
      · have hi1 : i=k+1 := by omega
        have hm : A*i=A*k+A := by rw [hi1,Nat.mul_succ]
        by_cases ht' : t≤k
        · exact ⟨A*k+t,A,(ih _).mpr ⟨k,t,by omega,ht',rfl⟩,Or.inr (Or.inr (Or.inl rfl)),by omega⟩
        · have ht1 : t=k+1 := by omega
          exact ⟨A*k+k,A+1,(ih _).mpr ⟨k,k,by omega,by omega,rfl⟩,Or.inr (Or.inr (Or.inr rfl)),by omega⟩

theorem v_positions (v k p : Nat) : PowerPos (VGens v) k p ↔ VPos v k p := by
  induction k generalizing p with
  | zero =>
    constructor
    · intro h
      exact ⟨0,0,by omega,by simpa [PowerPos] using h⟩
    · rintro ⟨b,c,hbc,hp⟩
      have hb : b=0 := by omega
      have hc : c=0 := by omega
      simpa [PowerPos,hb,hc] using hp
  | succ k ih =>
    constructor
    · rintro ⟨a,b,ha,hb,hp⟩
      rcases (ih a).mp ha with ⟨i,t,hit,he⟩
      rcases hb with hb | hb | hb
      · exact ⟨i,t,by omega,by omega⟩
      · exact ⟨i+1,t,by omega,by omega⟩
      · refine ⟨i,t+1,by omega,?_⟩
        rw [Nat.mul_succ]
        omega
    · rintro ⟨b,c,hbc,hp⟩
      by_cases h : b+c≤k
      · exact ⟨2*b+(2*v+1)*c,0,(ih _).mpr ⟨b,c,h,rfl⟩,Or.inl rfl,by omega⟩
      · by_cases hb : 0<b
        · exact ⟨2*(b-1)+(2*v+1)*c,2,(ih _).mpr ⟨b-1,c,by omega,rfl⟩,Or.inr (Or.inl rfl),by omega⟩
        · have hc : c=k+1 := by omega
          have hm : (2*v+1)*c=(2*v+1)*k+(2*v+1) := by rw [hc,Nat.mul_succ]
          exact ⟨(2*v+1)*k,2*v+1,(ih _).mpr ⟨0,k,by omega,by simp⟩,Or.inr (Or.inr rfl),by omega⟩

-- Max-of-slices bound for a dominant extra variable.
theorem dominant_slice (n D M j rj r1 : Nat)
    (hj : 2≤j) (hM : 2*n*D<M) (hr : rj≤n*D*j) :
    rj < M*(j-1)+r1 := by
  have h1 := Nat.mul_le_mul_left (n*D) (show j≤2*(j-1) by omega)
  rw [← Nat.mul_assoc] at h1
  have h2 := Nat.mul_lt_mul_of_pos_right (show (n*D)*2<M by
    simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hM) (show 0<j-1 by omega)
  omega

#print axioms r_gap_upper
#print axioms r_big_gap
#print axioms r_small_gap
#print axioms v_no_adjacent_before
#print axioms v_adjacent_after
#print axioms v_initial_gap
#print axioms v_gap_upper
#print axioms v_final_gap
#print axioms dominant_slice
#print axioms r_positions
#print axioms v_positions
end FourStabilityReview
