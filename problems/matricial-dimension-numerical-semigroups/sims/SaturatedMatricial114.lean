import Std

/-
  Exact combinatorial saturation, local valuation-profile implication,
  and the source ++-avoidance characterization.
  The p-adic root calculation and CRT construction are in the manuscript;
  the abstract profile hypotheses are explicit, not axioms.
-/
namespace SaturatedMatricial114

def gcdList : List Nat → Nat
  | [] => 0
  | a :: xs => Nat.gcd a (gcdList xs)

theorem dvd_gcdList_iff (d : Nat) (xs : List Nat) :
    d ∣ gcdList xs ↔ ∀ x ∈ xs, d ∣ x := by
  induction xs with
  | nil => simp [gcdList]
  | cons a xs ih =>
    constructor
    · intro h x hx
      change d ∣ Nat.gcd a (gcdList xs) at h
      rcases List.mem_cons.mp hx with rfl | hx
      · exact Nat.dvd_trans h (Nat.gcd_dvd_left x (gcdList xs))
      · exact (ih.mp (Nat.dvd_trans h (Nat.gcd_dvd_right a (gcdList xs)))) x hx
    · intro h
      exact Nat.dvd_gcd (h a (by simp)) (ih.mpr (fun x hx => h x (by simp [hx])))

theorem gcdList_dvd_of_mem (xs : List Nat) (x : Nat) (hx : x ∈ xs) :
    gcdList xs ∣ x :=
  (dvd_gcdList_iff (gcdList xs) xs).mp (Nat.dvd_refl _) x hx

/-- The intrinsic statement: all positive earlier members whose gcd divides n
    force n to belong. The empty-list gcd is zero. -/
def PrefixSat (S : Nat → Prop) : Prop :=
  ∀ (xs : List Nat) (n : Nat), 0 < n →
    (∀ x ∈ xs, 0 < x ∧ x < n ∧ S x) → gcdList xs ∣ n → S n

/-- Each positive gap admits a divisor of every positive earlier member,
    but not of the gap itself. -/
def GapSeparator (S : Nat → Prop) : Prop :=
  ∀ n : Nat, 0 < n → ¬ S n → ∃ d : Nat, 0 < d ∧ ¬ d ∣ n ∧
    ∀ x : Nat, 0 < x → x < n → S x → d ∣ x

theorem prefixSat_iff_gapSeparator (S : Nat → Prop) :
    PrefixSat S ↔ GapSeparator S := by
  classical
  constructor
  · intro hs n hn hgap
    let xs := (List.range n).filter (fun x => decide (0 < x ∧ S x))
    have hx : ∀ x ∈ xs, 0 < x ∧ x < n ∧ S x := by
      intro x hx
      have h := List.mem_filter.mp hx
      exact ⟨(of_decide_eq_true h.2).1, List.mem_range.mp h.1, (of_decide_eq_true h.2).2⟩
    have hg : ¬ gcdList xs ∣ n := fun h => hgap (hs xs n hn hx h)
    have hmem : ∀ x, 0 < x → x < n → S x → x ∈ xs := by
      intro x hp hl hS
      exact List.mem_filter.mpr ⟨List.mem_range.mpr hl, decide_eq_true ⟨hp,hS⟩⟩
    by_cases hz : gcdList xs = 0
    · refine ⟨n+1, by omega, ?_, ?_⟩
      · intro hd
        have := Nat.le_of_dvd hn hd
        omega
      · intro x hp hl hS
        have h := gcdList_dvd_of_mem xs x (hmem x hp hl hS)
        rw [hz, Nat.zero_dvd] at h
        omega
    · exact ⟨gcdList xs, by omega, hg,
        fun x hp hl hS => gcdList_dvd_of_mem xs x (hmem x hp hl hS)⟩
  · intro hs xs n hn hx hd
    apply Classical.byContradiction
    intro hgap
    obtain ⟨d, _, hdn, hall⟩ := hs n hn hgap
    have hdx : d ∣ gcdList xs := (dvd_gcdList_iff d xs).mpr (fun x h =>
      hall x (hx x h).1 (hx x h).2.1 (hx x h).2.2)
    exact hdn (Nat.dvd_trans hdx hd)

def TailCycle (a b n : Nat) : Prop := a ∣ n ∨ b ≤ n

theorem tailCycle_prefixSat (a b : Nat) : PrefixSat (TailCycle a b) := by
  intro xs n hn hx hd
  by_cases hb : b ≤ n
  · exact Or.inr hb
  · apply Or.inl
    apply Nat.dvd_trans ((dvd_gcdList_iff a xs).mpr ?_) hd
    intro x h
    rcases (hx x h).2.2 with hdiv | htail
    · exact hdiv
    · have hlt := (hx x h).2.1
      omega

theorem intersection_prefixSat {I : Type} (S : I → Nat → Prop)
    (h : ∀ i, PrefixSat (S i)) : PrefixSat (fun n => ∀ i, S i n) := by
  intro xs n hn hx hd i
  exact h i xs n hn (fun x hm => ⟨(hx x hm).1,(hx x hm).2.1,(hx x hm).2.2 i⟩) hd

/-- A monotone threshold with a nonnegative rank-dependent bonus. At a positive
    index n in the rank class, d n is a positive nondivisor of n such that
    earlier indices outside that divisibility class have no larger bonus.
    For the p-adic Lucas application d n = p^(v_p(n)+1).
    Normalize the valuation in a finite extension to integers and truncate
    the bonus at the threshold; the prose checks these exact hypotheses. -/
theorem rankProfile_prefixSat (rank : Nat) (cut : Int)
    (base bonus : Nat → Int) (d : Nat → Nat)
    (hr : 0 < rank)
    (hmono : ∀ s n, 0 < s → s < n → base s ≤ base n)
    (hbonus : ∀ n, 0 < n → 0 ≤ bonus n)
    (hoff : ∀ n, 0 < n → ¬ rank ∣ n → bonus n = 0)
    (hdpos : ∀ n, 0 < n → 0 < d n)
    (hdnot : ∀ n, 0 < n → ¬ d n ∣ n)
    (hdom : ∀ s n, 0 < s → s < n → rank ∣ s → rank ∣ n →
      ¬ d n ∣ s → bonus s ≤ bonus n) :
    PrefixSat (fun n => cut ≤ base n + bonus n) := by
  refine (prefixSat_iff_gapSeparator (fun n => cut ≤ base n + bonus n)).mpr ?_
  intro n hn hgap
  by_cases hnr : rank ∣ n
  · refine ⟨d n, hdpos n hn, hdnot n hn, ?_⟩
    intro s hs hsn hgood
    apply Classical.byContradiction
    intro hsd
    have hb : bonus s ≤ bonus n := by
      by_cases hsr : rank ∣ s
      · exact hdom s n hs hsn hsr hnr hsd
      · rw [hoff s hs hsr]
        exact hbonus n hn
    have hm := hmono s n hs hsn
    omega
  · refine ⟨rank, hr, hnr, ?_⟩
    intro s hs hsn hgood
    apply Classical.byContradiction
    intro hsr
    have hb1 := hoff s hs hsr
    have hb2 := hoff n hn hnr
    have hm := hmono s n hs hsn
    omega

/-- Exact source definition, not an approximation or bounded check. -/
def Avoid (S : Nat → Prop) : Prop := ∀ n, S n → S (n+1) → S (n+2)

theorem pair_forces_tail {S : Nat → Prop} (h : Avoid S) (n : Nat)
    (h0 : S n) (h1 : S (n+1)) : ∀ k, S (n+k) := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hz : k = 0
    · simpa [hz] using h0
    by_cases ho : k = 1
    · simpa [ho] using h1
    have hk : 2 ≤ k := by omega
    have h2 := h (n+(k-2)) (ih (k-2) (by omega)) (by
      have he : n+(k-2)+1 = n+(k-1) := by omega
      rw [he]
      exact ih (k-1) (by omega))
    have he : n+(k-2)+2 = n+k := by omega
    simpa [he] using h2

theorem avoid_iff_no_pair_below_gap (S : Nat → Prop) (F : Nat)
    (hF : ¬ S F) (htail : ∀ n, F < n → S n) :
    Avoid S ↔ ∀ n, n+1 < F → ¬ (S n ∧ S (n+1)) := by
  constructor
  · intro h n hn hp
    have hSf := pair_forces_tail h n hp.1 hp.2 (F-n)
    have he : n+(F-n)=F := by omega
    exact hF (he ▸ hSf)
  · intro h n h0 h1
    by_cases hb : F < n+2
    · exact htail _ hb
    · exact False.elim (h n (by omega) ⟨h0,h1⟩)

def Active (S : Nat → Prop) (m F r : Nat) : Prop :=
  ∃ x, x < F ∧ S x ∧ x % m = r

def CycleIndependent (S : Nat → Prop) (m F : Nat) : Prop :=
  ∀ r, Active S m F r → ¬ Active S m F ((r+1)%m)

theorem shift_multiple {S : Nat → Prop} {m : Nat}
    (hshift : ∀ n, S n → S (n+m)) (n : Nat) (h : S n) :
    ∀ k, S (n+m*k) := by
  intro k
  induction k with
  | zero => simpa using h
  | succ k ih => simpa [Nat.mul_succ, Nat.add_assoc] using hshift _ ih

/-- Every active residue has a representative in the final window. -/
theorem active_window (S : Nat → Prop) (m F r : Nat) (hm : 0 < m)
    (hF : ¬ S F) (hshift : ∀ n, S n → S (n+m)) :
    Active S m F r ↔ ∃ x, F+1-m ≤ x ∧ x < F ∧ S x ∧ x % m = r := by
  constructor
  · rintro ⟨x,hx,hS,hr⟩
    let q := (F-1-x)/m
    let y := x+m*q
    have hdiv := Nat.mod_add_div (F-1-x) m
    have hmod := Nat.mod_lt (F-1-x) hm
    have hsum : y + (F-1-x)%m = F-1 := by
      dsimp [y,q]
      omega
    have hy : y < F := by omega
    have hSy : S y := shift_multiple hshift x hS q
    have heq : y+m ≠ F := fun he => hF (he ▸ hshift y hSy)
    have hb : F+1-m ≤ y := by omega
    refine ⟨y,hb,hy,hSy,?_⟩
    simpa [y] using hr
  · rintro ⟨x,_,hx,hS,hr⟩
    exact ⟨x,hx,hS,hr⟩

/-- Uniqueness of representatives in an interval of length at most m. -/
theorem mod_unique_window (m a x y : Nat) (_hm : 0 < m)
    (hx : a ≤ x ∧ x < a+m) (hy : a ≤ y ∧ y < a+m)
    (hmod : x%m = y%m) : x=y := by
  by_cases hxy : x ≤ y
  · have h : m ∣ y-x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hmod.symm)
    by_cases he : y-x=0
    · omega
    · have hle := Nat.le_of_dvd (by omega : 0 < y-x) h
      omega
  · have h : m ∣ x-y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hmod)
    have hle := Nat.le_of_dvd (by omega : 0 < x-y) h
    omega

/-- Exact all-multiplicity cycle characterization. This is the mathematical
    core of III Problem 8.3, for a semigroup with a final gap F and m in S.
    m ≤ F+1 ensures the final window exists (true for multiplicity m). -/
theorem avoid_iff_cycleIndependent (S : Nat → Prop) (m F : Nat)
    (hm : 2 ≤ m) (hmF : m ≤ F+1) (hF : ¬ S F)
    (htail : ∀ n, F<n → S n) (hshift : ∀ n, S n → S (n+m)) :
    Avoid S ↔ CycleIndependent S m F := by
  rw [avoid_iff_no_pair_below_gap S F hF htail]
  constructor
  · intro h r hr hn
    obtain ⟨x,hxb,hx,hSx,hxr⟩ := (active_window S m F r (by omega) hF hshift).mp hr
    obtain ⟨y,hyb,hy,hSy,hyr⟩ := (active_window S m F ((r+1)%m) (by omega) hF hshift).mp hn
    have hmod : (x+1)%m = y%m := by
      rw [hyr, ← hxr, Nat.mod_add_mod]
    have he := mod_unique_window m (F+1-m) (x+1) y (by omega)
      (by omega) (by omega) hmod
    exact h x (by omega) ⟨hSx, he.symm ▸ hSy⟩
  · intro h n hn hp
    have ha : Active S m F (n%m) := ⟨n,by omega,hp.1,rfl⟩
    apply h _ ha
    exact ⟨n+1,hn,hp.2,by rw [Nat.mod_add_mod]⟩

#print axioms dvd_gcdList_iff
#print axioms prefixSat_iff_gapSeparator
#print axioms tailCycle_prefixSat
#print axioms intersection_prefixSat
#print axioms rankProfile_prefixSat
#print axioms pair_forces_tail
#print axioms avoid_iff_no_pair_below_gap
#print axioms active_window
#print axioms mod_unique_window
#print axioms avoid_iff_cycleIndependent
end SaturatedMatricial114
