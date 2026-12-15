import Std
namespace MinusThreeTwo68

def err (p j : Nat) : Nat := (3*j) % p

theorem err_first (h j : Nat) (hh : 3 <= h) (_hj : 1 <= j) (hju : j <= h-1) :
    err (3*h-1) j = 3*j := by
  have hlt : 3*j < 3*h-1 := by omega
  simp [err, Nat.mod_eq_of_lt hlt]

theorem err_middle (h : Nat) (hh : 3 <= h) : err (3*h-1) h = 1 := by
  have hmod : 3*h % (3*h-1) = 1 := by
    rw [Nat.mod_eq_sub_mod (by omega : 3*h >= 3*h-1)]
    have : 3*h-(3*h-1)=1 := by omega
    rw [this, Nat.mod_eq_of_lt (by omega : 1 < 3*h-1)]
  exact hmod

theorem err_other (h j : Nat) (hh : 3 <= h) (hj : h+1 <= j) (hju : j <= 3*h-2) :
    2 <= err (3*h-1) j := by
  let p := 3*h-1
  let q := (3*j)/p
  let r := (3*j)%p
  have hp : p > 0 := by dsimp [p]; omega
  have hr : r < p := Nat.mod_lt _ hp
  have hdiv : r + p*q = 3*j := by
    dsimp [q, r]
    exact Nat.mod_add_div _ _
  have hqlo : 1 <= q := Nat.div_pos (by dsimp [p]; omega) hp
  have hqhi : q < 3 := (Nat.div_lt_iff_lt_mul hp).2 (by dsimp [p]; omega)
  have hq : q = 1 \/ q = 2 := by omega
  rcases hq with hq1 | hq2
  · rw [hq1] at hdiv
    change 2 <= r
    dsimp [p] at hdiv
    omega
  · rw [hq2] at hdiv
    change 2 <= r
    dsimp [p] at hdiv
    omega

theorem err_last (h : Nat) (_hh : 3 <= h) : err (3*h-1) (3*h-1) = 0 := by
  simp [err]

theorem record_positions (h j : Nat) (hh : 3 <= h) (hj : 1 <= j) (hju : j <= 3*h-1) :
    j = 1 \/ j = h \/ j = 3*h-1 \/
      (err (3*h-1) j > 3 \/ err (3*h-1) j > 1) := by
  by_cases hfirst : j = 1
  · exact Or.inl hfirst
  · by_cases hmiddle : j = h
    · exact Or.inr (Or.inl hmiddle)
    · by_cases hlast : j = 3*h-1
      · exact Or.inr (Or.inr (Or.inl hlast))
      · right; right; right
        by_cases hsmall : j <= h-1
        · have hv := err_first h j hh hj hsmall
          omega
        · have hv := err_other h j hh (by omega) (by omega)
          omega

theorem bad_residue_iff (h t : Nat) (hh : 3 <= h) (ht : t < 3*h-1) :
    (3*t) % (3*h-1) >= 3*h-4 ↔
      t = h-1 \/ t = 2*h-1 \/ t = 3*h-2 := by
  constructor
  · intro hbad
    let p := 3*h-1
    let q := (3*t)/p
    let r := (3*t)%p
    have hp : p > 0 := by dsimp [p]; omega
    have hdiv : r+p*q=3*t := by
      dsimp [q,r]
      exact Nat.mod_add_div _ _
    have hrlt : r < p := Nat.mod_lt _ hp
    have hqnonneg : 0 <= q := Nat.zero_le _
    have hqhi : q < 3 := (Nat.div_lt_iff_lt_mul hp).2 (by dsimp [p]; omega)
    have hq : q=0 \/ q=1 \/ q=2 := by omega
    have hr : r >= p-3 := by dsimp [p]; omega
    rcases hq with hq0 | hq12
    · rw [hq0] at hdiv
      dsimp [p] at hdiv
      omega
    · rcases hq12 with hq1 | hq2
      · rw [hq1] at hdiv
        dsimp [p] at hdiv
        omega
      · rw [hq2] at hdiv
        dsimp [p] at hdiv
        omega
  · rintro (ht1 | ht2 | ht3)
    · subst t
      have hv : 3*(h-1)=3*h-3 := by omega
      rw [hv, Nat.mod_eq_of_lt (by omega : 3*h-3 < 3*h-1)]
      omega
    · subst t
      have hmod : 3*(2*h-1) % (3*h-1) = 3*h-2 := by
        rw [Nat.mod_eq_sub_mod (by omega : 3*(2*h-1) >= 3*h-1)]
        have hv : 3*(2*h-1)-(3*h-1)=3*h-2 := by omega
        rw [hv, Nat.mod_eq_of_lt (by omega : 3*h-2 < 3*h-1)]
      rw [hmod]
      omega
    · subst t
      have hmod : 3*(3*h-2) % (3*h-1) = 3*h-4 := by
        rw [Nat.mod_eq_sub_mod (by omega : 3*(3*h-2) >= 3*h-1)]
        have hmid : 3*(3*h-2)-(3*h-1) >= 3*h-1 := by omega
        rw [Nat.mod_eq_sub_mod hmid]
        have hv : (3*(3*h-2)-(3*h-1))-(3*h-1)=3*h-4 := by omega
        rw [hv, Nat.mod_eq_of_lt (by omega : 3*h-4 < 3*h-1)]
      rw [hmod]
      omega

#print axioms err_first
#print axioms err_middle
#print axioms err_other
#print axioms err_last
#print axioms bad_residue_iff
#print axioms record_positions
end MinusThreeTwo68
