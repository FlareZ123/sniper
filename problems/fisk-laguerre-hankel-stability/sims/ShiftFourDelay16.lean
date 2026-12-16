import Std
namespace ShiftFourDelay16

-- Transfer rates for the ordered pair with fixed total i+j.
def rate (B i j : Rat) : Rat := j*(i+1/2)*(B-i*(i+1))
def stat (B l t : Rat) : Rat :=
  -B*l*(l-1)/2+(4*B-l*l*l-5*l*l/2-3*l/2-1)*t+(4*l+8)*t*t

theorem transfer_balance (B i j p pi1 pj pjm1 : Rat)
    (hi : (i+1)*pi1 = 2*(2*i+1)*(B-i*(i+1))*p)
    (hj : j*pj = 2*(2*j-1)*(B-(j-1)*j)*pjm1) :
    p*pj*rate B i j = pi1*pjm1*rate B (j-1) (i+1) := by
  unfold rate
  have h1 : p*pj*(i+1/2)*(B-i*(i+1))*j =
      (i+1)*pi1*pj*j/4 := by grind
  have h2 : pi1*pjm1*(j-1+1/2)*(B-(j-1)*j)*(i+1) =
      pi1*(i+1)*j*pj/4 := by grind
  grind

theorem stationarity_kernel (B i j : Rat) :
    rate B i j*(i-j+1)+rate B j i*(j-i+1) =
      stat B (i+j) (i*j) := by
  unfold rate stat
  grind

-- From fixed-total birth/deletion balance.
theorem deletion_kernel (B i j : Rat) :
    2*(2*i+1)*(B-i*(i+1))+2*(2*j+1)*(B-j*(j+1)) =
    (i+j+1)*(4*B-4*(i+j)*(i+j)-2*(i+j)+12*i*j) := by grind

theorem deletion_weighted_kernel (B i j : Rat) :
    2*(2*i+1)*(B-i*(i+1))*(i+1)*j +
    2*(2*j+1)*(B-j*(j+1))*i*(j+1) =
    (i+j+1)*(4*B-4*(i+j)*(i+j)-2*(i+j)+12*i*j)*i*j +
    2*(2*i+1)*(B-i*(i+1))*j+2*(2*j+1)*(B-j*(j+1))*i := by grind

-- Polynomial certificate for the elimination of all explicit B terms.
-- The first equality is the coefficient recurrence from the Riccati identities.
-- The second is weighted deletion; the third is stationary transfer.
theorem eliminate (B l Z T U Tp E : Rat)
    (hE : l*(l+1)*E = l*(l+1)*B*Z +
      (l+1)*(8*B-2*(l+1)*(l+1)+(l+1)+1)*T-2*l*Tp)
    (hd : (l-1)*Tp=(l+1)*((4*B-4*l*l-2*l)*T+12*U))
    (hs : B*l*(l-1)*Z=2*(4*B-l*l*l-5*l*l/2-3*l/2-1)*T+2*(4*l+8)*U) :
    (l-1)*(l+1)*(l*E-2*((2*l*l+l+1)*T-8*U))=0 := by
  have h1 := congrArg (fun x : Rat => (l-1)*x) hE
  have h2 := congrArg (fun x : Rat => 2*l*x) hd
  have h3 := congrArg (fun x : Rat => (l+1)*x) hs
  grind

theorem pair_identity (i j : Rat) :
    i*j*(2*(i+j)*(i+j)+(i+j)+1)-8*(i*j)*(i*j) =
    i*j*(2*(i-j)*(i-j)+i+j+1) := by grind

theorem pair_pos (i j : Rat) (hi : 0 < i) (hj : 0 < j) :
    0 < i*j*(2*(i-j)*(i-j)+i+j+1) := by
  have hsq : 0 ≤ (i-j)*(i-j) := by
    rcases (Rat.le_total (a:=0) (b:=i-j)) with h|h
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ j-i := by grind
      have := Rat.mul_nonneg h' h'
      grind
  have h : 0 < 2*(i-j)*(i-j)+i+j+1 := by grind
  exact Rat.mul_pos (Rat.mul_pos hi hj) h

theorem pair_nonneg (i j : Rat) (hi : 0 ≤ i) (hj : 0 ≤ j) :
    0 ≤ i*j*(2*(i-j)*(i-j)+i+j+1) := by
  by_cases h : 0 < i
  · by_cases h' : 0 < j
    · have := pair_pos i j h h'; grind
    · grind
  · grind

structure Term where
  i : Rat
  j : Rat
  w : Rat

def Good (e : Term) : Prop := 0 ≤ e.i ∧ 0 ≤ e.j ∧ 0 ≤ e.w
def Positive (e : Term) : Prop := 0 < e.i ∧ 0 < e.j ∧ 0 < e.w
def value (e : Term) : Rat := e.w*(e.i*e.j*(2*(e.i-e.j)*(e.i-e.j)+e.i+e.j+1))
def total : List Term → Rat
  | [] => 0
  | e::l => value e+total l

theorem total_nonneg (l : List Term) (h : ∀ e ∈ l, Good e) : 0 ≤ total l := by
  induction l with
  | nil => simp [total] <;> grind
  | cons e l ih =>
    have he := h e (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    have hv : 0 ≤ value e := Rat.mul_nonneg he.2.2 (pair_nonneg e.i e.j he.1 he.2.1)
    simp only [total]
    grind

theorem total_pos (l : List Term) (h : ∀ e ∈ l, Good e)
    (hpos : ∃ e ∈ l, Positive e) : 0 < total l := by
  induction l with
  | nil => simp at hpos
  | cons e l ih =>
    have he := h e (by simp)
    have hg : ∀ a ∈ l, Good a := fun a ha => h a (by simp [ha])
    obtain ⟨a, ha, hp⟩ := hpos
    rcases List.mem_cons.mp ha with hEq|hmem
    · subst a
      have hv : 0 < value e := Rat.mul_pos hp.2.2 (pair_pos e.i e.j hp.1 hp.2.1)
      have ht := total_nonneg l hg
      simp only [total]
      grind
    · have ht := ih hg ⟨a,hmem,hp⟩
      have hv : 0 ≤ value e := Rat.mul_nonneg he.2.2 (pair_nonneg e.i e.j he.1 he.2.1)
      simp only [total]
      grind

#print axioms transfer_balance
#print axioms stationarity_kernel
#print axioms deletion_kernel
#print axioms deletion_weighted_kernel
#print axioms eliminate
#print axioms pair_identity
#print axioms pair_pos
#print axioms pair_nonneg
#print axioms total_nonneg
#print axioms total_pos
end ShiftFourDelay16
