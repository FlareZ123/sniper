import Std

/- Arithmetic interface for the exact all-girth K5-minor-free theorem.
   The graph-theoretic minimum-length theorem is proved separately.
   All quantities are natural numbers; ceiling halves are explicit. -/
namespace GirthStaircase

def ceilHalf (x : Nat) : Nat := (x+1)/2

def halfG (g : Nat) : Nat := (g+1)/2

def coeff (g : Nat) : Nat :=
  if g%2=0 then 2*(ceilHalf (3*halfG g)-2)
  else 3*halfG g-4

def evenOffset (g : Nat) : Nat :=
  if g%2=0 then 2*(3-halfG g%2) else 3

def oddOffset (g : Nat) : Nat :=
  if g%2=0 then 2*(halfG g+2-halfG g%2) else 2*halfG g

def wagner (g : Nat) : Nat :=
  (8*g+2)/3 + (if g%6=1 ∨ g%6=3 then 1 else 0)

def evenLen (g t : Nat) : Nat :=
  if g%2=0 then ceilHalf (3*halfG g)*t-halfG g%2
  else ceilHalf (3*halfG g*t-3)

def oddLen (g t : Nat) : Nat :=
  if g%2=0 then ceilHalf (3*halfG g)*t+halfG g-halfG g%2
  else ceilHalf (3*halfG g*t+2*halfG g-4)

def minLen (g r : Nat) : Nat :=
  if r=0 then 0 else if r=1 then g
  else if g≥5 ∧ r=5 then wagner g
  else if r%2=0 then evenLen g ((r+2)/2)
  else oddLen g ((r+1)/2)

def minOrder (g r : Nat) : Nat := minLen g r-r+1

/-- Largest parameter in a nonempty affine family, or 0 if no t≥2 fits. -/
def cap (p c n : Nat) : Nat :=
  let t := (2*n-c)/p
  if 2≤t then t else 0

def evenRank (g n : Nat) : Nat := 2*cap (coeff g) (evenOffset g) n-2

def oddRank (g n : Nat) : Nat := 2*cap (coeff g) (oddOffset g) n-1

def baseRank (g n : Nat) : Nat := if g≤n then 1 else 0

def specialRank (g n : Nat) : Nat :=
  if 5≤g ∧ wagner g+1≤n+5 then 5 else 0

def best (g n : Nat) : Nat :=
  max (max (baseRank g n) (specialRank g n)) (max (evenRank g n) (oddRank g n))

theorem cap_upper {p c n t : Nat} (hp : 0<p) (ht : 2≤t)
    (h : p*t+c≤2*n) : t≤cap p c n := by
  have hm : t*p≤2*n-c := by rw [Nat.mul_comm t p]; omega
  have hdiv := (Nat.le_div_iff_mul_le hp).2 hm
  unfold cap
  simp [show 2≤(2*n-c)/p by omega, hdiv]

theorem cap_feasible {p c n : Nat} (hp : 0<p) (h : cap p c n≠0) :
    2≤cap p c n ∧ p*cap p c n+c≤2*n := by
  unfold cap at *
  by_cases h2 : 2≤(2*n-c)/p
  · simp only [ite_eq_left h2] at h ⊢
    have hm := Nat.mul_div_le (2*n-c) p
    have hpos : 0<p*((2*n-c)/p) := Nat.mul_pos hp (by omega)
    omega
  · simp [h2] at h

theorem coeff_pos {g : Nat} (hg : 4≤g) : 0<coeff g := by
  unfold coeff halfG ceilHalf
  split <;> omega

/-- Ordinary even-rank threshold, literally from the published candidate length. -/
theorem even_threshold {g t n : Nat} (hg : 4≤g) (ht : 2≤t) :
    evenLen g t+1≤n+(2*t-2) ↔ coeff g*t+evenOffset g≤2*n := by
  unfold evenLen coeff evenOffset
  by_cases hpar : g%2=0
  · simp only [ite_eq_left hpar]
    let q := halfG g
    let A := ceilHalf (3*q)
    change A*t-q%2+1≤n+(2*t-2) ↔ (2*(A-2))*t+2*(3-q%2)≤2*n
    have hq : 2≤q := by dsimp [q,halfG]; omega
    have hA : 3≤A := by dsimp [A,ceilHalf]; omega
    have hmul := Nat.mul_le_mul_right t hA
    rw [Nat.mul_assoc, Nat.sub_mul]
    omega
  · simp only [ite_eq_right hpar]
    let q := halfG g
    change ceilHalf (3*q*t-3)+1≤n+(2*t-2) ↔ (3*q-4)*t+3≤2*n
    have hq : 3≤q := by dsimp [q,halfG]; omega
    have hm := Nat.mul_le_mul_right t (show 9≤3*q by omega)
    rw [Nat.sub_mul]
    unfold ceilHalf
    omega

/-- Ordinary odd-rank threshold, including the ordinary r=5 bound. -/
theorem odd_threshold {g t n : Nat} (hg : 4≤g) (ht : 2≤t) :
    oddLen g t+1≤n+(2*t-1) ↔ coeff g*t+oddOffset g≤2*n := by
  unfold oddLen coeff oddOffset
  by_cases hpar : g%2=0
  · simp only [ite_eq_left hpar]
    let q := halfG g
    let A := ceilHalf (3*q)
    change A*t+q-q%2+1≤n+(2*t-1) ↔ (2*(A-2))*t+2*(q+2-q%2)≤2*n
    have hq : 2≤q := by dsimp [q,halfG]; omega
    have hA : 3≤A := by dsimp [A,ceilHalf]; omega
    have hm := Nat.mul_le_mul_right t hA
    rw [Nat.mul_assoc, Nat.sub_mul]
    omega
  · simp only [ite_eq_right hpar]
    let q := halfG g
    change ceilHalf (3*q*t+2*q-4)+1≤n+(2*t-1) ↔ (3*q-4)*t+2*q≤2*n
    have hq : 3≤q := by dsimp [q,halfG]; omega
    have hm := Nat.mul_le_mul_right t (show 9≤3*q by omega)
    rw [Nat.sub_mul]
    unfold ceilHalf
    omega

/-- The exceptional rank-five threshold only makes that rank easier. -/
theorem wagner_le_ordinary {g : Nat} (hg : 5≤g) :
    wagner g≤oddLen g 3 := by
  unfold wagner oddLen
  let q := halfG g
  have hq : q=(g+1)/2 := rfl
  by_cases hpar : g%2=0
  · have hres : ¬(g%6=1 ∨ g%6=3) := by omega
    simp only [ite_eq_left hpar, ite_eq_right hres]
    change (8*g+2)/3+0≤ceilHalf (3*q)*3+q-q%2
    unfold ceilHalf
    have hqg : g=2*q := by omega
    have hq3 : q≥3 := by omega
    have hb : 2*((3*q+1)/2)=3*q+q%2 := by omega
    have hw : 3*((8*g+2)/3)≤8*g+2 := by omega
    by_cases hsmall : q=3
    · have hqv : g=6 := by omega
      simp [hqv,hsmall]
    · omega
  · simp only [ite_eq_right hpar]
    change (8*g+2)/3+(if g%6=1 ∨ g%6=3 then 1 else 0)≤ceilHalf (3*q*3+2*q-4)
    unfold ceilHalf
    have hqg : g=2*q-1 := by omega
    by_cases hres : g%6=1 ∨ g%6=3
    · simp only [ite_eq_left hres]
      omega
    · simp only [ite_eq_right hres]
      omega

/-- Exact ordinary length on even ranks t≥2. -/
theorem minLen_even {g t : Nat} (ht : 2≤t) :
    minLen g (2*t-2)=evenLen g t := by
  unfold minLen
  have h0 : 2*t-2≠0 := by omega
  have h1 : 2*t-2≠1 := by omega
  have h5 : 2*t-2≠5 := by omega
  have hp : (2*t-2)%2=0 := by omega
  have hparam : (2*t-2+2)/2=t := by omega
  simp [h0,h1,h5,hp,hparam]

/-- Ordinary odd ranks, unless the rank-five correction applies. -/
theorem minLen_odd {g t : Nat} (ht : 2≤t) :
    minLen g (2*t-1) = if g≥5 ∧ t=3 then wagner g else oddLen g t := by
  unfold minLen
  have h0 : 2*t-1≠0 := by omega
  have h1 : 2*t-1≠1 := by omega
  have hp : (2*t-1)%2≠0 := by omega
  have hparam : (2*t-1+1)/2=t := by omega
  have heq : 2*t-1=5 ↔ t=3 := by omega
  simp [h0,h1,hp,hparam,heq]

/-- Feasibility at any positive order is equivalent to a length inequality. -/
theorem minOrder_iff {g r n : Nat} (hn : 1≤n) :
    minOrder g r≤n ↔ minLen g r+1≤n+r := by
  unfold minOrder
  omega

theorem base_feasible {g n : Nat} (hn : 1≤n) : minOrder g (baseRank g n)≤n := by
  rw [minOrder_iff hn]
  unfold baseRank
  split <;> simp [minLen] <;> omega

theorem special_feasible {g n : Nat} (hn : 1≤n) : minOrder g (specialRank g n)≤n := by
  rw [minOrder_iff hn]
  unfold specialRank
  split <;> rename_i h
  · have hg := h.1
    have hw := h.2
    simp [minLen,hg,hw]
  · simp [minLen,hn]

theorem even_feasible {g n : Nat} (hg : 4≤g) (hn : 1≤n) :
    minOrder g (evenRank g n)≤n := by
  rw [minOrder_iff hn]
  unfold evenRank
  by_cases hc : cap (coeff g) (evenOffset g) n=0
  · simp [hc,minLen,hn]
  · obtain ⟨ht,h⟩ := cap_feasible (coeff_pos hg) hc
    rw [minLen_even ht]
    exact (even_threshold hg ht).2 h

theorem odd_feasible {g n : Nat} (hg : 4≤g) (hn : 1≤n) :
    minOrder g (oddRank g n)≤n := by
  rw [minOrder_iff hn]
  unfold oddRank
  by_cases hc : cap (coeff g) (oddOffset g) n=0
  · simp [hc,minLen,hn]
  · obtain ⟨ht,h⟩ := cap_feasible (coeff_pos hg) hc
    rw [minLen_odd ht]
    have hs := (odd_threshold hg ht).2 h
    split <;> rename_i he
    · have hw := wagner_le_ordinary he.1
      rw [← he.2] at hw
      omega
    · exact hs

/-- Maximum of feasible candidates is feasible, without assuming monotonicity. -/
theorem max_feasible {g n a b : Nat} (ha : minOrder g a≤n) (hb : minOrder g b≤n) :
    minOrder g (max a b)≤n := by
  rw [Nat.max_def]
  split <;> assumption

theorem best_feasible {g n : Nat} (hg : 4≤g) (hn : 1≤n) :
    minOrder g (best g n)≤n := by
  unfold best
  exact max_feasible (max_feasible (base_feasible hn) (special_feasible hn))
    (max_feasible (even_feasible hg hn) (odd_feasible hg hn))

theorem best_upper {g n r : Nat} (hg : 4≤g) (hn : 1≤n)
    (h : minOrder g r≤n) : r≤best g n := by
  rw [minOrder_iff hn] at h
  have hb : baseRank g n≤best g n := by unfold best; omega
  have hw : specialRank g n≤best g n := by unfold best; omega
  have he : evenRank g n≤best g n := by unfold best; omega
  have ho : oddRank g n≤best g n := by unfold best; omega
  by_cases hr0 : r=0
  · omega
  by_cases hr1 : r=1
  · subst r
    simp [minLen] at h
    unfold baseRank at hb
    simp [show g≤n by omega] at hb
    exact hb
  by_cases hr5 : g≥5 ∧ r=5
  · have h5 := hr5.2
    subst r
    simp [minLen,hr5.1] at h
    unfold specialRank at hw
    simp [hr5.1,h] at hw
    exact hw
  by_cases hp : r%2=0
  · let t := (r+2)/2
    have ht : 2≤t := by dsimp [t]; omega
    have hr : r=2*t-2 := by dsimp [t]; omega
    rw [hr,minLen_even ht] at h
    have hu := cap_upper (coeff_pos hg) ht ((even_threshold hg ht).1 h)
    unfold evenRank at he
    omega
  · let t := (r+1)/2
    have ht : 2≤t := by dsimp [t]; omega
    have hr : r=2*t-1 := by dsimp [t]; omega
    rw [hr,minLen_odd ht] at h
    have hn5 : ¬(g≥5 ∧ t=3) := by omega
    rw [ite_eq_right hn5] at h
    have hu := cap_upper (coeff_pos hg) ht ((odd_threshold hg ht).1 h)
    unfold oddRank at ho
    omega

/-- The closed arithmetic expression equals the maximum feasible rank. -/
theorem best_spec {g n : Nat} (hg : 4≤g) (hn : 1≤n) :
    minOrder g (best g n)≤n ∧ ∀ r, minOrder g r≤n → r≤best g n :=
  ⟨best_feasible hg hn, fun _ h => best_upper hg hn h⟩

/-- Double of the even-girth coefficient times t, with exact parity. -/
theorem doubledA (q t : Nat) :
    2*(ceilHalf (3*q)*t)=3*q*t+(q%2)*t := by
  have h : 2*ceilHalf (3*q)=3*q+q%2 := by unfold ceilHalf; omega
  rw [← Nat.mul_assoc,h,Nat.add_mul]

/-- The ordinary even-rank minimum length is strictly increasing with girth. -/
theorem evenLen_strict {g t : Nat} (hg : 4≤g) (ht : 2≤t) :
    evenLen g t < evenLen (g+1) t := by
  unfold evenLen
  let q := halfG g
  have hq : q=(g+1)/2 := rfl
  have hd := doubledA q t
  have ha : 3≤ceilHalf (3*q) := by unfold ceilHalf; omega
  have hm := Nat.mul_le_mul_right t ha
  have hqmul := Nat.mul_le_mul_right t (show 6≤3*q by omega)
  by_cases hp : g%2=0
  · have hp' : (g+1)%2≠0 := by omega
    have hnext : halfG (g+1)=q+1 := by unfold halfG; omega
    simp only [ite_eq_left hp,ite_eq_right hp',hnext]
    change ceilHalf (3*q)*t-q%2 < ceilHalf (3*(q+1)*t-3)
    rw [Nat.mul_add,Nat.add_mul]
    unfold ceilHalf at hd ha hm ⊢
    by_cases hpar : q%2=0
    · simp only [hpar,Nat.zero_mul,Nat.add_zero,Nat.sub_zero] at hd ⊢
      omega
    · have hpar' : q%2=1 := by omega
      simp only [hpar',Nat.one_mul] at hd ⊢
      omega
  · have hp' : (g+1)%2=0 := by omega
    have hnext : halfG (g+1)=q := by unfold halfG; omega
    simp only [ite_eq_right hp,ite_eq_left hp',hnext]
    change ceilHalf (3*q*t-3)<ceilHalf (3*q)*t-q%2
    unfold ceilHalf at hd ha hm ⊢
    by_cases hpar : q%2=0
    · simp only [hpar,Nat.zero_mul,Nat.add_zero,Nat.sub_zero] at hd ⊢
      omega
    · have hpar' : q%2=1 := by omega
      simp only [hpar',Nat.one_mul] at hd ⊢
      omega

/-- The ordinary odd-rank minimum length is strictly increasing with girth. -/
theorem oddLen_strict {g t : Nat} (hg : 4≤g) (ht : 2≤t) :
    oddLen g t < oddLen (g+1) t := by
  unfold oddLen
  let q := halfG g
  have hq : q=(g+1)/2 := rfl
  have hd := doubledA q t
  have ha : 3≤ceilHalf (3*q) := by unfold ceilHalf; omega
  have hm := Nat.mul_le_mul_right t ha
  have hqmul := Nat.mul_le_mul_right t (show 6≤3*q by omega)
  by_cases hp : g%2=0
  · have hp' : (g+1)%2≠0 := by omega
    have hnext : halfG (g+1)=q+1 := by unfold halfG; omega
    simp only [ite_eq_left hp,ite_eq_right hp',hnext]
    change ceilHalf (3*q)*t+q-q%2 < ceilHalf (3*(q+1)*t+2*(q+1)-4)
    rw [Nat.mul_add,Nat.add_mul,Nat.mul_add]
    unfold ceilHalf at hd ha hm ⊢
    by_cases hpar : q%2=0
    · simp only [hpar,Nat.zero_mul,Nat.add_zero,Nat.sub_zero] at hd ⊢
      omega
    · have hpar' : q%2=1 := by omega
      simp only [hpar',Nat.one_mul] at hd ⊢
      omega
  · have hp' : (g+1)%2=0 := by omega
    have hnext : halfG (g+1)=q := by unfold halfG; omega
    simp only [ite_eq_right hp,ite_eq_left hp',hnext]
    change ceilHalf (3*q*t+2*q-4)<ceilHalf (3*q)*t+q-q%2
    unfold ceilHalf at hd ha hm ⊢
    by_cases hpar : q%2=0
    · simp only [hpar,Nat.zero_mul,Nat.add_zero,Nat.sub_zero] at hd ⊢
      omega
    · have hpar' : q%2=1 := by omega
      simp only [hpar',Nat.one_mul] at hd ⊢
      omega

theorem wagner_strict (g : Nat) : wagner g < wagner (g+1) := by
  unfold wagner
  split <;> split <;> omega

/-- Strict girth monotonicity at fixed positive cycle rank.
Consequently a sharp minimum for girth at least g cannot have girth >g. -/
theorem minLen_girth_strict {g r : Nat} (hg : 4≤g) (hr : 1≤r) :
    minLen g r < minLen (g+1) r := by
  by_cases hr1 : r=1
  · simp [hr1,minLen]
  by_cases hr5 : r=5
  · subst r
    by_cases hg5 : 5≤g
    · simp [minLen,hg5,show 5≤g+1 by omega]
      exact wagner_strict g
    · have h4 : g=4 := by omega
      subst g
      decide
  have hnonzero : r≠0 := by omega
  unfold minLen
  simp [hnonzero,hr1,hr5]
  by_cases hp : r%2=0
  · simp only [ite_eq_left hp]
    exact evenLen_strict hg (by omega)
  · simp only [ite_eq_right hp]
    exact oddLen_strict hg (by omega)

#print axioms even_threshold
#print axioms odd_threshold
#print axioms wagner_le_ordinary
#print axioms best_spec
#print axioms minLen_girth_strict
end GirthStaircase
