import Std
namespace ShiftSupport

def ideal (a i : Nat) : Bool := decide (i/a % 2 = 1)
def badVertices (b : Nat → Bool) (a d : Nat) : List Nat :=
  (List.range (d+1)).filter (fun i => decide (b i ≠ ideal a i))
def badEdges (b : Nat → Bool) (a d : Nat) : List Nat :=
  (List.range (d+1)).filter (fun i => decide (a ≤ i ∧ b i = b (i-a)))
def transitions (b : Nat → Bool) (d : Nat) : List Nat :=
  (List.range (d+1)).filter (fun i => decide (0 < i ∧ b i ≠ b (i-1)))

private theorem ideal_zero (a i : Nat) (h : i<a) : ideal a i = false := by
  simp [ideal, Nat.div_eq_of_lt h]

private theorem ideal_flip (a i : Nat) (ha : 0<a) (hi : a≤i) :
    ideal a i = !(ideal a (i-a)) := by
  have hdiv : i/a = (i-a)/a+1 := by
    calc
      i/a = ((i-a)+a)/a := congrArg (fun x => x/a) (by omega)
      _ = (i-a)/a+1 := Nat.add_div_right _ ha
  unfold ideal
  rw [hdiv]
  have hmod : (i-a)/a % 2 = 0 ∨ (i-a)/a % 2 = 1 := by omega
  rcases hmod with h|h
  · have h' : ((i-a)/a+1)%2=1 := by omega
    simp [h,h']
  · have h' : ((i-a)/a+1)%2=0 := by omega
    simp [h,h']

/-- Every departure from the ideal alternating length-a blocks is downstream
    along its residue chain of an actual failure of shift-a complementation. -/
theorem mismatch_witness (b : Nat → Bool) (a i : Nat) (ha : 0<a)
    (h0 : ∀ j, j<a → b j=false) (h : b i ≠ ideal a i) :
    ∃ j t, a≤j ∧ i=j+a*t ∧ b j=b (j-a) := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases hi : i<a
    · exact False.elim (h ((h0 i hi).trans (ideal_zero a i hi).symm))
    · have hia : a≤i := by omega
      by_cases hb : b i = b (i-a)
      · exact ⟨i,0,hia,by simp,hb⟩
      · have hb' : b i = !(b (i-a)) := by
          cases h1 : b i <;> cases h2 : b (i-a) <;> simp_all
        have hbad : b (i-a) ≠ ideal a (i-a) := by
          intro heq
          apply h
          rw [hb', ideal_flip a i ha hia, heq]
        obtain ⟨j,t,hj,heq,hbadj⟩ := ih (i-a) (by omega) hbad
        refine ⟨j,t+1,hj,?_,hbadj⟩
        rw [Nat.mul_add,Nat.mul_one]
        omega

private theorem cover_length (xs : List Nat) (a L : Nat) :
    (xs.flatMap (fun j => (List.range L).map (fun t => j+a*t))).length = xs.length*L := by
  induction xs with
  | nil => simp
  | cons j xs ih => simp [List.flatMap_cons, ih, Nat.succ_mul, Nat.add_comm]

/-- Exact finite counting bound, with no assumption that the covering chains
    are disjoint. The counted bad vertices are distinct, and the cover may repeat. -/
theorem bad_vertices_bound (b : Nat → Bool) (a d : Nat) (ha : 0<a)
    (h0 : ∀ j, j<a → b j=false) :
    (badVertices b a d).length ≤ (badEdges b a d).length*(d/a) := by
  have hn : (badVertices b a d).Nodup := by
    unfold badVertices
    exact List.nodup_range.filter _
  have hsub : badVertices b a d ⊆
      (badEdges b a d).flatMap (fun j => (List.range (d/a)).map (fun t => j+a*t)) := by
    intro i hi
    have hi' := List.mem_filter.mp hi
    have hid : i≤d := by have := List.mem_range.mp hi'.1; omega
    have hb : b i ≠ ideal a i := of_decide_eq_true hi'.2
    obtain ⟨j,t,hj,heq,hbad⟩ := mismatch_witness b a i ha h0 hb
    apply List.mem_flatMap.mpr
    refine ⟨j,?_,?_⟩
    · apply List.mem_filter.mpr
      exact ⟨List.mem_range.mpr (by omega),decide_eq_true ⟨hj,hbad⟩⟩
    · apply List.mem_map.mpr
      refine ⟨t,List.mem_range.mpr ?_,heq.symm⟩
      have hmul : (t+1)*a ≤ d := by
        rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm t a]
        omega
      have := (Nat.le_div_iff_mul_le ha).2 hmul
      omega
  have h := hn.length_le_of_subset hsub
  rwa [cover_length] at h

private theorem ideal_transition_divisible (a i : Nat) (ha : 0<a) (hi : 0<i)
    (h : ideal a i ≠ ideal a (i-1)) : i%a=0 := by
  by_cases hn : i%a=0
  · exact hn
  · exfalso
    have hmod : 0<i%a := by omega
    have hEq := Nat.div_add_mod i a
    have hd : (i-1)/a=i/a := by
      calc
        (i-1)/a = (a*(i/a)+(i%a-1))/a := congrArg (fun x => x/a) (by omega)
        _ = i/a+(i%a-1)/a := Nat.mul_add_div ha _ _
        _ = i/a := by
          have hsmall : (i%a-1)/a=0 := Nat.div_eq_of_lt (by have := Nat.mod_lt i ha; omega)
          rw [hsmall,Nat.add_zero]
    exact h (by simp [ideal, hd])

/-- Actual adjacent support transitions are bounded by ideal block boundaries
    and at most two edges per bad vertex. -/
theorem transitions_bound (b : Nat → Bool) (a d : Nat) (ha : 0<a)
    (h0 : ∀ j, j<a → b j=false) :
    (transitions b d).length ≤ (2*(badEdges b a d).length+1)*(d/a) := by
  let cover := (List.range (d/a)).map (fun t => a*(t+1)) ++
    badVertices b a d ++ (badVertices b a d).map (fun i => i+1)
  have hn : (transitions b d).Nodup := by
    unfold transitions
    exact List.nodup_range.filter _
  have hsub : transitions b d ⊆ cover := by
    intro i hi
    have hdata := List.mem_filter.mp hi
    have hid : i≤d := by have := List.mem_range.mp hdata.1; omega
    obtain ⟨hip,hneq⟩ : 0<i ∧ b i≠b (i-1) := of_decide_eq_true hdata.2
    unfold cover
    by_cases hb : b i ≠ ideal a i
    · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr (Or.inr
        (List.mem_filter.mpr ⟨hdata.1,decide_eq_true hb⟩))))
    by_cases hb' : b (i-1) ≠ ideal a (i-1)
    · apply List.mem_append.mpr; right
      apply List.mem_map.mpr
      exact ⟨i-1,List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),decide_eq_true hb'⟩,by omega⟩
    · have hne : ideal a i ≠ ideal a (i-1) := by
        intro he
        exact hneq ((Decidable.of_not_not hb).trans (he.trans (Decidable.of_not_not hb').symm))
      have hr := ideal_transition_divisible a i ha hip hne
      have hdiv := Nat.div_add_mod i a
      have hle : i/a≤d/a := Nat.div_le_div_right hid
      have hp : 0<i/a := Nat.div_pos (Nat.le_of_dvd hip (Nat.dvd_iff_mod_eq_zero.mpr hr)) ha
      apply List.mem_append.mpr; left
      apply List.mem_append.mpr; left
      apply List.mem_map.mpr
      refine ⟨i/a-1,List.mem_range.mpr (by omega),?_⟩
      rw [show i/a-1+1=i/a by omega,hr,Nat.add_zero] at *
      exact hdiv
  have h := hn.length_le_of_subset hsub
  have hv := bad_vertices_bound b a d ha h0
  simp [cover,List.length_append,List.length_map,List.length_range] at h
  rw [Nat.add_mul,Nat.one_mul,Nat.mul_assoc]
  omega

/-- Arithmetic endpoint of the image-shift commutator and generic rank comparison. -/
theorem leading_zero_square (a d e t T : Nat)
    (ha : 0<a) (had : a≤d) (he : 0<e)
    (ht : t≤(2*e+1)*(d/a)) (hT : T≤2*e+3*t)
    (hgap : a≤2*e+4*T) : a*a≤46*e*d := by
  have ht' : t≤3*e*(d/a) := by
    apply Nat.le_trans ht
    exact Nat.mul_le_mul_right _ (by omega)
  have h1 : a≤10*e+12*t := by omega
  have h2 := Nat.mul_le_mul_right a h1
  have h3 := Nat.mul_le_mul_right a ht'
  have hdiv := Nat.div_mul_le_self d a
  have h4 := Nat.mul_le_mul_left (3*e) hdiv
  rw [Nat.add_mul] at h2
  rw [Nat.mul_assoc] at h3
  have h5 : t*a≤3*e*d := Nat.le_trans h3 h4
  have h6 := Nat.mul_le_mul_left 12 h5
  have h7 := Nat.mul_le_mul_left (10*e) had
  simp only [Nat.mul_assoc] at h2 h6 h7 ⊢
  omega

/-- Literal coefficient form of the shift commutator (rational values). -/
theorem commutator (g h : Nat → Rat) (i : Nat)
    (hs : g i*(h (i-1)+h (i+1))=g (i-1)*h (i-1)+g (i+1)*h (i+1)) :
    (g i-g (i-1))*h (i-1)+(g i-g (i+1))*h (i+1)=0 := by
  grind

#print axioms mismatch_witness
#print axioms bad_vertices_bound
#print axioms transitions_bound
#print axioms leading_zero_square
#print axioms commutator
end ShiftSupport
