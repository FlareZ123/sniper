import Std

/-! Agent26, Desai bounded-cycle rationality: independent arithmetic core.
    Exact Rat, no Mathlib. The probabilistic and asymptotic steps are in
    bounded-cycle-rationality-agent26.md. -/
namespace DesaiRationalityAgent26
set_option maxHeartbeats 1000000

def moment (xs : List (Rat × Rat)) (j : Nat) : Rat :=
  match xs with
  | [] => 0
  | (x,w)::ys => w*x^j + moment ys j

def tilt (a : Rat) (xs : List (Rat × Rat)) : List (Rat × Rat) :=
  xs.map (fun p => (p.1, p.2*(p.1-a)))

theorem moment_tilt (xs : List (Rat × Rat)) (a : Rat) (j : Nat) :
    moment (tilt a xs) j = moment xs (j+1) - a*moment xs j := by
  induction xs with
  | nil => simp [moment,tilt,Rat.sub_self]
  | cons p ys ih =>
    rcases p with ⟨x,w⟩
    simp only [tilt,List.map_cons,moment] at ih ⊢
    rw [ih,Rat.pow_succ]
    grind

theorem distinct_tilt (xs : List (Rat × Rat)) (a : Rat)
    (h : xs.Pairwise (fun p q => p.1 ≠ q.1)) :
    (tilt a xs).Pairwise (fun p q => p.1 ≠ q.1) := by
  unfold tilt
  rw [List.pairwise_map]
  exact h

theorem moment_zero_weights (xs : List (Rat × Rat)) (j : Nat)
    (h : ∀ p ∈ xs, p.2=0) : moment xs j=0 := by
  induction xs with
  | nil => rfl
  | cons p ys ih =>
    rcases p with ⟨x,w⟩
    have hw : w=0 := h (x,w) (by simp)
    have hy : ∀ q ∈ ys, q.2=0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [moment,hw,ih hy,Rat.zero_mul,Rat.zero_add]

-- A finite signed measure with s distinct atoms and vanishing moments of
-- degrees 0,...,s-1 is identically zero. No positivity assumption.
theorem moments_separate (xs : List (Rat × Rat))
    (hd : xs.Pairwise (fun p q => p.1 ≠ q.1))
    (hz : ∀ j, j<xs.length → moment xs j=0) :
    ∀ p ∈ xs, p.2=0 := by
  cases xs with
  | nil => simp
  | cons p ys =>
    rcases p with ⟨x,w⟩
    have hp := List.pairwise_cons.mp hd
    have hl : (tilt x ys).length=ys.length := by simp [tilt]
    have ht : ∀ j, j<(tilt x ys).length → moment (tilt x ys) j=0 := by
      intro j hj
      have h0 := hz j (by simp; omega)
      have h1 := hz (j+1) (by simp; omega)
      simp only [moment] at h0 h1
      rw [moment_tilt,Rat.pow_succ] at *
      grind
    have htail := moments_separate (tilt x ys) (distinct_tilt ys x hp.2) ht
    have hy : ∀ q ∈ ys, q.2=0 := by
      intro q hq
      have hmem : (q.1,q.2*(q.1-x)) ∈ tilt x ys := by
        unfold tilt
        exact List.mem_map.mpr ⟨q,hq,rfl⟩
      have hh := htail _ hmem
      have hne := hp.1 q hq
      grind
    have hw := hz 0 (by simp)
    have hsum := moment_zero_weights ys 0 hy
    simp only [moment,Rat.pow_zero,Rat.mul_one,hsum,Rat.add_zero] at hw
    intro q hq
    rcases List.mem_cons.mp hq with hq|hq
    · subst q; exact hw
    · exact hy q hq
termination_by xs.length
decreasing_by simp [tilt]; subst xs; simp

-- Antidifference maps the zero at n+1 to the zero at n.
def op (n : Rat) (R : Rat → Rat) (j : Rat) : Rat :=
  (n-j)*R j+(j+1)*R (j+1)

theorem op_root (n : Rat) (R : Rat → Rat) (hn : n+1 ≠ 0)
    (h : op n R n=0) : R (n+1)=0 := by
  unfold op at h
  grind

def R2 (n j : Rat) : Rat := (n+1-j)/(n+2)
def R3 (n j : Rat) : Rat :=
  (n+1-j)*((n+2)*j+n*n-10)/(2*(n+2)*(n+3))

theorem r2_op (n j : Rat) (h : n+2 ≠ 0) :
    op n (R2 n) j=n-j := by
  unfold op R2
  grind [Rat.div_def]

theorem r3_op (n j : Rat) (h2 : n+2 ≠ 0) (h3 : n+3 ≠ 0) :
    op n (R3 n) j=((n-1)*(n-2)-(j-1)*(j-2))/2 := by
  unfold op R3
  grind [Rat.div_def]

theorem r2_reflect (n j : Rat) (h : n+2 ≠ 0) :
    R2 n j+R2 n (n-j)=1 := by
  unfold R2
  grind [Rat.div_def]

theorem r2_antisym (n j : Rat) (_h : n+2 ≠ 0) :
    R2 n j-R2 n (n-j)=(n-2*j)/(n+2) := by
  unfold R2
  grind [Rat.div_def]

theorem r3_reflect (n j : Rat) (h2 : n+2 ≠ 0) (h3 : n+3 ≠ 0) :
    R3 n j+R3 n (n-j)=(n*n+n-10+2*n*j-2*j*j)/(2*(n+3)) := by
  unfold R3
  grind [Rat.div_def]

theorem r3_pair_difference (n j : Rat) (h2 : n+2 ≠ 0) (h3 : n+3 ≠ 0) :
    (R3 n j+R3 n (n-j))-(R3 n (j+1)+R3 n (n-(j+1)))=
      (2*j+1-n)/(n+3) := by
  rw [r3_reflect n j h2 h3,r3_reflect n (j+1) h2 h3]
  grind [Rat.div_def]

def fac : Nat → Rat
  | 0 => 1
  | t+1 => ((t:Rat)+1)*fac t

theorem fac_pos (t : Nat) : 0<fac t := by
  induction t with
  | zero => decide
  | succ t ih => exact Rat.mul_pos (by grind) ih

def chooseRat (n j : Nat) : Rat := fac n/(fac j*fac (n-j))

theorem choose_nonzero (n j : Nat) : chooseRat n j ≠ 0 := by
  have h1 := Rat.ne_of_gt (fac_pos n)
  have h2 := Rat.ne_of_gt (fac_pos j)
  have h3 := Rat.ne_of_gt (fac_pos (n-j))
  unfold chooseRat
  grind [Rat.div_def]

-- Binomial quotient for the all-growing exceptional triple (d,d+1,d+1).
theorem three_family_ratio (d : Nat) :
    chooseRat (3*d+2) (d+1)=2*chooseRat (3*d+2) d := by
  unfold chooseRat
  rw [show 3*d+2-(d+1)=2*d+1 by omega,show 3*d+2-d=2*d+2 by omega]
  rw [show 2*d+2=(2*d+1)+1 by omega,
    show fac (d+1)=((d:Rat)+1)*fac d from rfl,
    show fac ((2*d+1)+1)=(((2*d+1:Nat):Rat)+1)*fac (2*d+1) from rfl]
  have hd : (d:Rat)+1 ≠ 0 := by grind
  have h2d : ((2*d+1:Nat):Rat)+1=2*((d:Rat)+1) := by grind
  rw [h2d]
  have h1 := Rat.ne_of_gt (fac_pos d)
  have h2 := Rat.ne_of_gt (fac_pos (2*d+1))
  grind [Rat.div_def]

-- Paired interior contribution for odd d (hence odd n and symmetric weights).
theorem three_family_two_cancel (d : Nat) :
    1/chooseRat (3*d+2) d-2/chooseRat (3*d+2) (d+1)=0 := by
  rw [three_family_ratio]
  have h := choose_nonzero (3*d+2) d
  grind [Rat.div_def]

theorem three_family_three_defect (d : Nat) :
    let n : Rat := 3*(d:Rat)+2
    (R3 n (d:Rat)+R3 n (n-(d:Rat)))/chooseRat (3*d+2) d-
      2*(R3 n ((d:Rat)+1)+R3 n (n-((d:Rat)+1)))/chooseRat (3*d+2) (d+1)=
      -((d:Rat)+1)/((n+3)*chooseRat (3*d+2) d) := by
  dsimp only
  rw [three_family_ratio]
  have h := choose_nonzero (3*d+2) d
  have h2 : 3*(d:Rat)+2+2 ≠ 0 := by grind
  have h3 : 3*(d:Rat)+2+3 ≠ 0 := by grind
  have he := r3_pair_difference (3*(d:Rat)+2) (d:Rat) h2 h3
  grind [Rat.div_def]

#print axioms moments_separate
#print axioms op_root
#print axioms r2_op
#print axioms r3_op
#print axioms r2_reflect
#print axioms r2_antisym
#print axioms r3_reflect
#print axioms three_family_ratio
#print axioms three_family_two_cancel
#print axioms three_family_three_defect

end DesaiRationalityAgent26
