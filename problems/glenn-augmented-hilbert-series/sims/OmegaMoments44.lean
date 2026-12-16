import Std

namespace OmegaMoments44

/-- The order on rays is exactly larger length, then smaller labelled index. -/
def Better (score : Nat → Int) (a b : Nat) : Prop :=
  score b < score a ∨ (score a = score b ∧ a < b)

instance (score : Nat → Int) (a b : Nat) : Decidable (Better score a b) :=
  inferInstanceAs (Decidable (score b < score a ∨ (score a = score b ∧ a < b)))

theorem better_irrefl (s : Nat → Int) (i : Nat) : ¬ Better s i i := by
  simp [Better]

theorem better_trans (s : Nat → Int) {i j k : Nat}
    (h : Better s i j) (g : Better s j k) : Better s i k := by
  unfold Better at *
  rcases h with h | ⟨h,h'⟩ <;> rcases g with g | ⟨g,g'⟩ <;> omega

theorem better_total (s : Nat → Int) {i j : Nat} (h : i ≠ j) :
    Better s i j ∨ Better s j i := by
  unfold Better
  omega

theorem better_asym (s : Nat → Int) {i j : Nat} (h : Better s i j) :
    ¬ Better s j i := fun g => better_irrefl s i (better_trans s h g)

def IsBest (s : Nat → Int) (l : List Nat) (i : Nat) : Prop :=
  i ∈ l ∧ ∀ j ∈ l, j ≠ i → Better s i j

theorem best_exists (s : Nat → Int) (l : List Nat) (h : l ≠ []) : ∃ i, IsBest s l i := by
  induction l with
  | nil => exact False.elim (h rfl)
  | cons a t ih =>
    by_cases ht : t = []
    · subst t
      exact ⟨a, by simp [IsBest]⟩
    · obtain ⟨i,hi,hbest⟩ := ih ht
      by_cases hai : a=i
      · subst a
        exact ⟨i, List.mem_cons_self, fun j hj hji => hbest j (by
          rcases List.mem_cons.mp hj with h | h
          · exact False.elim (hji h)
          · exact h) hji⟩
      · rcases better_total s hai with ha | hb
        · refine ⟨a,List.mem_cons_self,?_⟩
          intro j hj hja
          rcases List.mem_cons.mp hj with hj | hj
          · exact False.elim (hja hj)
          · by_cases hji : j=i
            · subst j; exact ha
            · exact better_trans s ha (hbest j hj hji)
        · refine ⟨i,List.mem_cons_of_mem _ hi,?_⟩
          intro j hj hji
          rcases List.mem_cons.mp hj with hj | hj
          · subst j; exact hb
          · exact hbest j hj hji

/-- Enumerate exactly all faces of the simplex on the true flags, with the
    empty face having sign +1. The integer is the signed cardinality sum. -/
def faceSigns : List Bool → List Int
  | [] => [1]
  | b::l => if b then faceSigns l ++ (faceSigns l).map (fun x => -x) else faceSigns l

theorem sum_neg (l : List Int) : (l.map fun x => -x).sum = -l.sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp [List.sum_cons,ih]; omega

theorem face_sign_sum (l : List Bool) :
    (faceSigns l).sum = if true ∈ l then 0 else 1 := by
  induction l with
  | nil => simp [faceSigns]
  | cons b t ih =>
    cases b
    · simpa [faceSigns] using ih
    · simp [faceSigns,List.sum_append,sum_neg]
      omega

def faces (s : Nat → Int) (l : List Nat) (i : Nat) : List Int :=
  faceSigns (l.map fun j => decide (Better s j i))

def contribution (s : Nat → Int) (l : List Nat) (i : Nat) : Int :=
  ((faces s l i).map fun v => v * s i).sum

theorem sum_mul (l : List Int) (c : Int) : (l.map fun x => x*c).sum = l.sum*c := by
  induction l with
  | nil => simp
  | cons a t ih => simp [List.sum_cons,ih,Int.add_mul]

theorem flag_mem (s : Nat → Int) (l : List Nat) (i : Nat) :
    true ∈ (l.map fun j => decide (Better s j i)) ↔ ∃ j ∈ l, Better s j i := by
  simp [List.mem_map]

theorem contribution_formula (s : Nat → Int) (l : List Nat) (i : Nat) :
    contribution s l i = if ∃ j ∈ l, Better s j i then 0 else s i := by
  unfold contribution faces
  rw [sum_mul,face_sign_sum]
  by_cases h : true ∈ (l.map fun j => decide (Better s j i))
  · have hh := (flag_mem s l i).mp h
    rw [ite_eq_left h,ite_eq_left hh,Int.zero_mul]
  · have hh : ¬ ∃ j∈l, Better s j i := fun g => h ((flag_mem s l i).mpr g)
    rw [ite_eq_right h,ite_eq_right hh,Int.one_mul]

theorem zero_sum (f : Nat → Int) (l : List Nat) (h : ∀ i∈l, f i=0) :
    (l.map f).sum=0 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := ih (fun i hi => h i (List.mem_cons_of_mem _ hi))
    simp [ha,ht]

theorem singleton_sum (f : Nat → Int) (l : List Nat) (w : Nat) (hn : l.Nodup)
    (hw : w∈l) (hz : ∀ i∈l, i≠w → f i=0) : (l.map f).sum=f w := by
  induction l with
  | nil => simp at hw
  | cons a t ih =>
    have hnt := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hw with ha | ht
    · subst a
      have hh : ∀ i∈t, f i=0 := by
        intro i hi
        apply hz i (List.mem_cons_of_mem _ hi)
        intro e
        subst i
        exact hnt.1 hi
      have hs := zero_sum f t hh
      simp [hs]
    · have ha : a≠w := fun he => hnt.1 (he ▸ ht)
      simp [hz a List.mem_cons_self ha,ih hnt.2 ht (fun i hi hn => hz i (List.mem_cons_of_mem _ hi) hn)]

/-- For nonempty active rays with distinct labels, the full weighted Euler sum
    equals the actual maximum score. No hypothesis about generic ties. -/
theorem weighted_winner (s : Nat → Int) (l : List Nat) (hn : l.Nodup) (h : l≠[]) :
    ∃ i∈l, (∀ j∈l, s j≤s i) ∧ (l.map (contribution s l)).sum=s i := by
  obtain ⟨i,hi,hbest⟩ := best_exists s l h
  have hno : ¬ ∃ j∈l, Better s j i := by
    rintro ⟨j,hj,hji⟩
    by_cases he : j=i
    · subst j; exact better_irrefl s i hji
    · exact better_asym s (hbest j hj he) hji
  refine ⟨i,hi,?_,?_⟩
  · intro j hj
    by_cases e : j=i
    · subst j; omega
    · have hb := hbest j hj e
      unfold Better at hb; omega
  · rw [singleton_sum (contribution s l) l i hn hi]
    · rw [contribution_formula,ite_eq_right hno]
    · intro j hj hji
      rw [contribution_formula,ite_eq_left ⟨i,hi,hbest j hj hji⟩]

/-- Cross multiplication on active rays preserves the strict comparison
    and the integer threshold 1 exactly, even for signed target indices. -/
theorem ray_comparison (a b n c d x y : Int) (ha : 0<a) (hb : 0<b)
    (hx : a*x=n+c) (hy : b*y=n+d) :
    (x<y ↔ 1≤(a-b)*n+a*d-b*c) ∧
    (x≤y ↔ 0≤(a-b)*n+a*d-b*c) := by
  have hprod : 0<a*b := Int.mul_pos ha hb
  have he : (a-b)*n+a*d-b*c = (a*b)*(y-x) := by
    calc (a-b)*n+a*d-b*c = a*(n+d)-b*(n+c) := by
          simp [Int.sub_mul,Int.mul_add]; omega
      _ = a*(b*y)-b*(a*x) := by rw [hx,hy]
      _ = (a*b)*(y-x) := by
        rw [← Int.mul_assoc,← Int.mul_assoc,Int.mul_sub,Int.mul_comm b a]
  rw [he]
  constructor <;> constructor <;> intro h
  · have hm := Int.mul_pos hprod (show 0<y-x by omega); omega
  · apply Classical.byContradiction
    intro hn
    have hm := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hprod) (show y-x≤0 by omega)
    omega
  · exact Int.mul_nonneg (Int.le_of_lt hprod) (by omega)
  · apply Classical.byContradiction
    intro hn
    have hm := Int.mul_neg_of_pos_of_neg hprod (show y-x<0 by omega)
    omega

/-- Literal coefficient of (1-t^m)^2 H: no positivity restriction on n. -/
def secondDiff (f : Int → Int) (m n : Int) : Int := f n - 2*f (n-m) + f (n-2*m)

theorem prior_finite_numerator (f : Int → Int) (m lo hi : Int) (hm : 0<m)
    (hl : ∀ n, n<lo → f n=0) (hh : ∀ n, hi≤n → f (n+m)=f n+1) :
    ∀ n, n<lo ∨ hi+2*m≤n → secondDiff f m n=0 := by
  intro n hn
  unfold secondDiff
  rcases hn with h | h
  · rw [hl n h,hl (n-m) (by omega),hl (n-2*m) (by omega)]
    omega
  · have h1 := hh (n-m) (by omega)
    have h2 := hh (n-2*m) (by omega)
    have e1 : n-m+m=n := by omega
    have e2 : n-2*m+m=n-m := by omega
    rw [e1] at h1
    rw [e2] at h2
    omega

/-- A four-vertex CRT contrast cannot vanish in both first and second
    moments when the four intercepts have distinct residues. -/
theorem four_contrast (x00 x01 x10 x11 : Int) (h01 : x00≠x01) (h10 : x00≠x10)
    (h : x00+x11=x01+x10) :
    x00*x00+x11*x11≠x01*x01+x10*x10 := by
  intro he
  have hx : x11=x01+x10-x00 := by omega
  have hid : x00*x00+x11*x11-x01*x01-x10*x10=2*((x00-x01)*(x00-x10)) := by
    rw [hx]
    grind
  have hz : (x00-x01)*(x00-x10)=0 := by omega
  rcases Int.mul_eq_zero.mp hz with h | h
  · exact h01 (by omega)
  · exact h10 (by omega)

#print axioms best_exists
#print axioms face_sign_sum
#print axioms weighted_winner
#print axioms ray_comparison
#print axioms prior_finite_numerator
#print axioms four_contrast
end OmegaMoments44
