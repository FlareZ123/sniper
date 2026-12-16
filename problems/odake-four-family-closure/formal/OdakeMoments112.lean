import Std
namespace OdakeMoments112

-- Finite rational moment inversion, without a matrix determinant or Mathlib.
def weighted (xs : List (Rat × Rat)) (f : Rat → Rat) : Rat :=
  (xs.map (fun p => p.2 * f p.1)).sum

def moment (xs : List (Rat × Rat)) (j : Nat) : Rat :=
  weighted xs (fun x => x^j)

def vanish (roots : List Rat) (x : Rat) : Rat :=
  match roots with
  | [] => 1
  | r :: rs => (x-r)*vanish rs x

theorem weighted_cons (p : Rat × Rat) (xs : List (Rat × Rat)) (f : Rat → Rat) :
  weighted (p::xs) f = p.2*f p.1 + weighted xs f := by
  simp [weighted]

theorem weighted_zero (xs : List (Rat × Rat)) (f : Rat → Rat)
    (h : ∀ p ∈ xs, f p.1=0) : weighted xs f=0 := by
  induction xs with
  | nil => simp [weighted]
  | cons p xs ih =>
    rw [weighted_cons, h p (by simp), ih (by intro a ha; exact h a (by simp [ha]))]
    grind

theorem weighted_step (xs : List (Rat × Rat)) (roots : List Rat) (r : Rat) (j : Nat) :
  weighted xs (fun x => vanish (r::roots) x * x^j) =
  weighted xs (fun x => vanish roots x * x^(j+1)) -
  r * weighted xs (fun x => vanish roots x * x^j) := by
  induction xs with
  | nil => simp [weighted]; grind
  | cons p xs ih =>
    simp only [weighted_cons, vanish, Rat.pow_succ] at *
    grind

theorem filter_moments (xs : List (Rat × Rat)) (roots : List Rat) (j : Nat)
    (h : ∀ k : Nat, k < xs.length → moment xs k=0)
    (hj : j+roots.length < xs.length) :
    weighted xs (fun x => vanish roots x*x^j)=0 := by
  induction roots generalizing j with
  | nil => simpa [vanish, moment] using h j (by simpa using hj)
  | cons r rs ih =>
    rw [weighted_step, ih (j+1) (by simp at hj; omega), ih j (by simp at hj; omega)]
    grind

theorem vanish_mem (roots : List Rat) (x : Rat) (h : x ∈ roots) : vanish roots x=0 := by
  induction roots with
  | nil => simp at h
  | cons r rs ih =>
    rcases List.mem_cons.mp h with he|hm
    · subst r; simp [vanish]; grind
    · simp [vanish, ih hm]

theorem vanish_not_mem (roots : List Rat) (x : Rat) (h : x ∉ roots) : vanish roots x≠0 := by
  induction roots with
  | nil => simp [vanish]
  | cons r rs ih =>
    have hx : x≠r := by intro he; exact h (by simp [he])
    have hn : x∉rs := by intro hm; exact h (by simp [hm])
    rw [vanish]
    intro he
    rcases Rat.mul_eq_zero.mp he with hz|hz
    · grind
    · exact ih hn hz

theorem isolation (p : Rat × Rat) (xs : List (Rat × Rat)) :
    weighted (p::xs) (vanish (xs.map Prod.fst)) =
    p.2*vanish (xs.map Prod.fst) p.1 := by
  rw [weighted_cons, weighted_zero xs _ (by
    intro a ha
    exact vanish_mem (xs.map Prod.fst) a.1 (List.mem_map.mpr ⟨a, ha, rfl⟩))]
  grind

-- N moments (orders 0,...,N-1) determine the N weights on distinct nodes.
theorem finite_moment_zero (xs : List (Rat × Rat))
    (hd : xs.Pairwise (fun a b => a.1 ≠ b.1))
    (h : ∀ j : Nat, j < xs.length → moment xs j=0) :
    ∀ p ∈ xs, p.2=0 := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    obtain ⟨hhead, htail⟩ := List.pairwise_cons.mp hd
    have hfilter := filter_moments (p::xs) (xs.map Prod.fst) 0 h (by simp)
    have hzero : weighted (p::xs) (vanish (xs.map Prod.fst))=0 := by simpa using hfilter
    rw [isolation] at hzero
    have hn : p.1 ∉ xs.map Prod.fst := by
      intro hm
      obtain ⟨a, ha, he⟩ := List.mem_map.mp hm
      exact hhead a ha he.symm
    have hp : p.2=0 := by
      rcases Rat.mul_eq_zero.mp hzero with he|he
      · exact he
      · exact False.elim (vanish_not_mem _ _ hn he)
    have hm : ∀ j : Nat, j<xs.length → moment xs j=0 := by
      intro j hj
      have hh := h j (by simp; omega)
      simp only [moment, weighted_cons, hp, Rat.zero_mul, Rat.zero_add] at hh
      exact hh
    intro a ha
    rcases List.mem_cons.mp ha with he|he
    · subst a; exact hp
    · exact ih htail hm a he

-- Algebra of the rational chart of the Laguerre leading Hamiltonian.
theorem laguerre_chart (x p w wi : Rat) (h1 : w*(1-p)=p) (h2 : w*wi=1) :
    (4*x*p*(1-p))*(w+2+wi)=4*x := by grind

theorem laguerre_flow (p w r : Rat) (h1 : w*(1-p)=p) (h2 : r*(1-p)=1) :
    (-4*p*(1-p))*r*r = -4*w := by grind

theorem jacobi_chart (w wi : Rat) (hi : w*wi=1) :
    4*(((w+wi)/2)^2-1)=(w-wi)^2 := by grind

-- Wilson: y^2 is the shift symbol; e=t*(y-y^{-1})/2;
-- v=(y-1)/(y+1), vi=v^{-1}, and zeta=-v^2.
theorem wilson_chart (t y yi e v vi : Rat)
    (hy : y*yi=1) (he : 2*e=t*(y-yi))
    (hv : v*(y+1)=y-1) (hvi : v*vi=1) :
    e^2*(2-v^2-vi^2) = -4*t^2 := by grind

theorem wilson_flow (e y v r : Rat) (hv : v*(y+1)=y-1) (hr : r*(y+1)=1) :
    (-e*(y^2-1)/2)*2*r*r = -e*v := by grind

theorem wilson_zeta_flow (e v : Rat) : -2*v*(-e*v)=(-2*e)*(-v^2) := by grind

#print axioms weighted_cons
#print axioms weighted_zero
#print axioms weighted_step
#print axioms filter_moments
#print axioms vanish_mem
#print axioms vanish_not_mem
#print axioms isolation
#print axioms finite_moment_zero
#print axioms laguerre_chart
#print axioms laguerre_flow
#print axioms jacobi_chart
#print axioms wilson_chart
#print axioms wilson_flow
#print axioms wilson_zeta_flow
end OdakeMoments112
