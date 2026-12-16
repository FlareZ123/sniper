import Std

namespace SquareSumBoundaryAgent65

abbrev SqSum (xs : List Int) : Int := (xs.map fun x => x*x).sum

def Attains (s : Nat) (n Q : Int) : Prop :=
  ∃ xs : List Int, xs.length = s ∧ xs.sum = n ∧ SqSum xs = Q ∧ ∀ x ∈ xs, 0 ≤ x

theorem prepend {s : Nat} {n Q x : Int} (hx : 0 ≤ x) (h : Attains s n Q) :
    Attains (s+1) (n+x) (Q+x*x) := by
  obtain ⟨xs,hl,hs,hq,hp⟩ := h
  refine ⟨x::xs, by simp [hl], ?_, ?_, ?_⟩
  · simp [hs, Int.add_comm]
  · simp [SqSum, hq, Int.add_comm]
  · intro y hy
    rcases List.mem_cons.mp hy with h | h
    · simpa [h] using hx
    · exact hp y h

theorem square_mod_four (x : Int) : (x*x)%4 = x%2 := by
  have hr : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases hr with h | h
  · have hx : x = 2*(x/2) := by omega
    have he : x*x = 4*((x/2)*(x/2)) := by grind
    rw [he]
    omega
  · have hx : x = 2*(x/2)+1 := by omega
    have he : x*x = 4*((x/2)*(x/2)+x/2)+1 := by grind
    rw [he]
    omega

theorem odd_three {u v w D : Int} (he : u*u+v*v+w*w=D) (hm : D%4=3) :
    u%2=1 ∧ v%2=1 ∧ w%2=1 := by
  have hu := square_mod_four u
  have hv := square_mod_four v
  have hw := square_mod_four w
  omega

theorem sign_adjust {S u v w : Int} (hS : S%2=1) (hu : u%2=1)
    (hv : v%2=1) (hw : w%2=1) :
    ∃ U : Int, U*U=u*u ∧ U%2=1 ∧ (S+U+v+w)%4=0 := by
  by_cases h : (S+u+v+w)%4=0
  · exact ⟨u,rfl,hu,h⟩
  · refine ⟨-u,by grind,by omega,?_⟩
    omega



theorem sign_sum_bound {S u v w : Int} (hS : 0 ≤ S)
    (h : 3*(u*u+v*v+w*w) ≤ S*S) : 0 ≤ S+u+v+w := by
  have h1 := Int.sq_nonneg (u-v)
  have h2 := Int.sq_nonneg (u-w)
  have h3 := Int.sq_nonneg (v-w)
  have hc : (u+v+w)*(u+v+w) ≤ 3*(u*u+v*v+w*w) := by grind
  by_cases hn : 0 ≤ S+u+v+w
  · exact hn
  · have ha : 0 < -(u+v+w)-S := by omega
    have hb : 0 < -(u+v+w)+S := by omega
    have hp := Int.mul_pos ha hb
    grind

theorem inverse_four {S Q u v w : Int} (hS : 0 ≤ S)
    (hu : u%2=1) (hv : v%2=1) (hw : w%2=1)
    (hm : (S+u+v+w)%4=0)
    (he : u*u+v*v+w*w=4*Q-S*S)
    (hb : 3*(4*Q-S*S) ≤ S*S) : Attains 4 S Q := by
  let a := (S+u+v+w)/4
  let b := (S+u-v-w)/4
  let c := (S-u+v-w)/4
  let d := (S-u-v+w)/4
  have ha : 4*a = S+u+v+w := by dsimp [a]; omega
  have hbb : 4*b = S+u-v-w := by dsimp [b]; omega
  have hc : 4*c = S-u+v-w := by dsimp [c]; omega
  have hd : 4*d = S-u-v+w := by dsimp [d]; omega
  have hb' : 3*(u*u+v*v+w*w) ≤ S*S := by omega
  have h1 := sign_sum_bound hS hb'
  have h2 : 0 ≤ S+u-v-w := by
    have H : 3*(u*u+(-v)*(-v)+(-w)*(-w)) ≤ S*S := by grind
    have h := sign_sum_bound hS H
    omega
  have h3 : 0 ≤ S-u+v-w := by
    have H : 3*((-u)*(-u)+v*v+(-w)*(-w)) ≤ S*S := by grind
    have h := sign_sum_bound hS H
    omega
  have h4 : 0 ≤ S-u-v+w := by
    have H : 3*((-u)*(-u)+(-v)*(-v)+w*w) ≤ S*S := by grind
    have h := sign_sum_bound hS H
    omega
  have hsum : a+b+c+d = S := by omega
  have hsquares : a*a+b*b+c*c+d*d = Q := by
    have hA : 16*(a*a)=(S+u+v+w)*(S+u+v+w) := by grind
    have hB : 16*(b*b)=(S+u-v-w)*(S+u-v-w) := by grind
    have hC : 16*(c*c)=(S-u+v-w)*(S-u+v-w) := by grind
    have hD : 16*(d*d)=(S-u-v+w)*(S-u-v+w) := by grind
    grind
  refine ⟨[a,b,c,d], rfl, ?_, ?_, ?_⟩
  · simp; omega
  · simp [SqSum]; omega
  · intro x hx
    simp at hx
    rcases hx with rfl | rfl | rfl | rfl <;> omega

/-- The classical Legendre three-square theorem, restricted to D = 3 mod 8. -/
def ThreeSquareInput : Prop := ∀ D : Int, 0 ≤ D → D%8=3 →
  ∃ u v w : Int, u*u+v*v+w*w=D

theorem realize_four_odd (legendre : ThreeSquareInput) {S Q : Int}
    (hS : 0 ≤ S) (ho : S%2=1) (hp : Q%2=S%2)
    (hl : S*S ≤ 4*Q) (hh : 3*Q ≤ S*S) : Attains 4 S Q := by
  have hD : (4*Q-S*S)%8=3 := by
    have hr : S = 2*(S/2)+1 := by omega
    have hss : S*S=4*((S/2)*(S/2)+(S/2))+1 := by grind
    have hpar : ((S/2)*(S/2)+(S/2))%2=0 := by
      have hm := square_mod_four (S/2)
      omega
    rw [hss]
    omega
  obtain ⟨u,v,w,he⟩ := legendre (4*Q-S*S) (by omega) hD
  obtain ⟨hu,hv,hw⟩ := odd_three he (by omega)
  obtain ⟨U,hU,hUo,hUm⟩ := sign_adjust ho hu hv hw
  apply inverse_four hS hUo hv hw hUm
  · omega
  · omega

/-- Exact scaled overlap inequalities for consecutive odd-remainder four-part shells. -/
theorem odd_shell_overlap {n q S : Int} (hn : n=q+S) (hq : 0 ≤ q)
    (hS : 16 ≤ S) (hwide : 48*n ≤ S*S) :
    3*(4*(q+2)^2+(S-2)^2+3) ≤ 4*(3*q^2+S^2) ∧
    3*(4*q^2+S^2+3)+24 ≤ 4*(3*(q+2)^2+(S-2)^2) := by
  have hh : 0 ≤ S*(S-16) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- The exact gap between the minimum of shell r and the maximum of shell r+1. -/
theorem shell_gap_identity (n r b : Int) :
    (n-r)^2+b-((n-r-1)^2+(r+1)^2) = 2*n-4*r-2-r^2+b := by grind


theorem sqsum_append (xs ys : List Int) : SqSum (xs++ys) = SqSum xs + SqSum ys := by
  simp [SqSum, List.sum_append]

theorem sum_nonneg_list (xs : List Int) (hp : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht := ih (fun y hy => hp y (by simp [hy]))
    simp
    omega

theorem square_upper (xs : List Int) (hp : ∀ x ∈ xs, 0 ≤ x) : SqSum xs ≤ xs.sum^2 := by
  induction xs with
  | nil => simp [SqSum]
  | cons x xs ih =>
    have hx := hp x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y := fun y hy => hp y (by simp [hy])
    have hs := sum_nonneg_list xs ht
    have hi := ih ht
    have h := Int.mul_nonneg hx hs
    simp [SqSum] at hi ⊢
    grind

theorem sum_diff_sq (x : Int) (xs : List Int) :
    (xs.map (fun y => (x-y)^2)).sum = (xs.length : Int)*x^2-2*x*xs.sum+SqSum xs := by
  induction xs with
  | nil => simp [SqSum]
  | cons y ys ih =>
    simp [SqSum] at ih ⊢
    grind

theorem square_lower (xs : List Int) : xs.sum^2 ≤ (xs.length : Int)*SqSum xs := by
  induction xs with
  | nil => simp [SqSum]
  | cons x xs ih =>
    have hpos : 0 ≤ (xs.map (fun y => (x-y)^2)).sum := by
      apply sum_nonneg_list
      intro y hy
      obtain ⟨z,_,hz⟩ := List.mem_map.mp hy
      rw [← hz]
      exact Int.sq_nonneg _
    rw [sum_diff_sq] at hpos
    simp [SqSum] at ih hpos ⊢
    grind

theorem twice_sqsum_le_if_small (xs : List Int) (n : Int)
    (hp : ∀ x ∈ xs, 0 ≤ x) (hb : ∀ x ∈ xs, 2*x ≤ n) :
    2*SqSum xs ≤ n*xs.sum := by
  induction xs with
  | nil => simp [SqSum]
  | cons x xs ih =>
    have hx := hp x (by simp)
    have hxx := hb x (by simp)
    have hmul := Int.mul_le_mul_of_nonneg_left hxx hx
    have ht := ih (fun y hy => hp y (by simp [hy])) (fun y hy => hb y (by simp [hy]))
    simp [SqSum] at ht ⊢
    grind

theorem large_part_extract {s : Nat} {n Q : Int} (h : Attains (s+1) n Q)
    (hbig : n*n < 2*Q) :
    ∃ r : Int, 0 ≤ r ∧ 2*r < n ∧ Attains s r (Q-(n-r)^2) := by
  obtain ⟨xs,hl,hs,hq,hp⟩ := h
  have hm : ∃ x ∈ xs, n < 2*x := by
    by_cases h : ∃ x ∈ xs, n < 2*x
    · exact h
    · have hsmall : ∀ x ∈ xs, 2*x ≤ n := by
        intro x hx
        by_cases hx' : n < 2*x
        · exact False.elim (h ⟨x,hx,hx'⟩)
        · omega
      have hb := twice_sqsum_le_if_small xs n hp hsmall
      rw [hs,hq] at hb
      omega
  obtain ⟨x,hx,hbigx⟩ := hm
  obtain ⟨pre,post,he⟩ := List.mem_iff_append.mp hx
  have hp' : ∀ y ∈ pre++post, 0 ≤ y := by
    intro y hy
    apply hp y
    rw [he]
    simp at hy ⊢
    exact hy.elim Or.inl (fun h => Or.inr (Or.inr h))
  have hs' : (pre++post).sum = n-x := by
    rw [he] at hs
    simp [List.sum_append] at hs ⊢
    omega
  have hq' : SqSum (pre++post) = Q-x^2 := by
    rw [he] at hq
    simp [SqSum,List.sum_append] at hq ⊢
    grind
  have hl' : (pre++post).length = s := by
    rw [he] at hl
    simp at hl ⊢
    omega
  refine ⟨n-x, ?_, by omega, pre++post,hl',hs',?_,hp'⟩
  · have hh := sum_nonneg_list (pre++post) hp'
    omega
  · grind

theorem lower_shell_monotone {n r z t : Int} (ht : 1 ≤ t) (hz : 0 ≤ z)
    (hzr : z ≤ r) (hr : 2*r ≤ n) :
    t*(n-r)^2+r^2 ≤ t*(n-z)^2+z^2 := by
  have h1 : 0 ≤ 2*n-r-z := by omega
  have h2 : r+z ≤ 2*n-r-z := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right ht h1
  have h4 : 0 ≤ t*(2*n-r-z)-(r+z) := by omega
  have h5 := Int.mul_nonneg (by omega : 0 ≤ r-z) h4
  grind

theorem upper_shell_monotone {n r z : Int} (_hr : 0 ≤ r) (hrz : r ≤ z)
    (hz : 2*z ≤ n) : (n-z)^2+z^2 ≤ (n-r)^2+r^2 := by
  have h := Int.mul_nonneg (by omega : 0 ≤ z-r) (by omega : 0 ≤ 2*n-2*z-2*r)
  grind

/-- A true nonrepresentability certificate using only the two adjacent large-part shells. -/
theorem forbidden_shell_gap {t : Nat} {n r Q : Int} (ht : 1 ≤ t)
    (hr : 0 ≤ r) (hrn : 2*(r+1) ≤ n) (hbig : n*n < 2*Q)
    (hupper : (n-r-1)^2+(r+1)^2 < Q)
    (hlower : (t:Int)*Q < (t:Int)*(n-r)^2+r^2) : ¬ Attains (t+1) n Q := by
  intro h
  obtain ⟨z,hz,hzn,ys,hylen,hysum,hysq,hypos⟩ := large_part_extract h hbig
  have hup := square_upper ys hypos
  have hlo := square_lower ys
  rw [hysum,hysq] at hup hlo
  have ht' : 1 ≤ (t:Int) := by omega
  have hyl : (ys.length : Int) = (t:Int) := by omega
  rw [hyl] at hlo
  by_cases hh : z ≤ r
  · have hmon := lower_shell_monotone ht' hz hh (by omega : 2*r ≤ n)
    grind
  · have hmon := upper_shell_monotone (by omega : 0 ≤ r+1) (by omega : r+1 ≤ z) (by omega : 2*z ≤ n)
    grind

/-- Integer endpoints of the odd-remainder shell. -/
def low (n q : Int) : Int := q*q+((n-q)^2+3)/4

def high (n q : Int) : Int := q*q+(n-q)^2/3-((n-q)^2/3-(n-q))%2

theorem square_mod_eight_odd {S : Int} (h : S%2=1) : S^2%8=1 := by
  have hr : S=2*(S/2)+1 := by omega
  have he : S^2=4*((S/2)*(S/2)+S/2)+1 := by grind
  have hm := square_mod_four (S/2)
  have heven : ((S/2)*(S/2)+S/2)%2=0 := by omega
  rw [he]
  omega

theorem low_scaled {n q : Int} (ho : (n-q)%2=1) :
    4*low n q = 4*(q*q)+(n-q)^2+3 := by
  have h := square_mod_eight_odd ho
  unfold low
  omega

theorem high_bounds (n q : Int) :
    3*high n q ≤ 3*(q*q)+(n-q)^2 ∧
    3*(q*q)+(n-q)^2 < 3*high n q+6 := by
  unfold high
  omega

theorem high_parity (n q : Int) : high n q%2=n%2 := by
  have h := square_mod_four q
  unfold high
  omega

theorem odd_shell_attains (legendre : ThreeSquareInput) {n q Q : Int}
    (hq : 0 ≤ q) (hS : 0 ≤ n-q) (ho : (n-q)%2=1)
    (hpar : Q%2=n%2) (hl : low n q ≤ Q) (hh : Q ≤ high n q) :
    Attains 5 n Q := by
  have h1 := low_scaled ho
  have h2 := (high_bounds n q).1
  have hm := square_mod_four q
  have h : Attains 4 (n-q) (Q-q*q) := by
    apply realize_four_odd legendre hS ho
    · omega
    · have h3 : (n-q)*(n-q)=(n-q)^2 := by grind
      omega
    · have h3 : (n-q)*(n-q)=(n-q)^2 := by grind
      omega
  have h' := prepend hq h
  have hsum : n-q+q=n := by omega
  have hsq : Q-q*q+q*q=Q := by omega
  rwa [hsum,hsq] at h'

theorem low_next_le_high_plus_two {n q : Int} (hq : 0 ≤ q)
    (hS : 16 ≤ n-q) (hwide : 48*n ≤ (n-q)^2) (ho : (n-q)%2=1) :
    low n (q+2) ≤ high n q+2 := by
  have hS' : n=q+(n-q) := by omega
  have he := (odd_shell_overlap hS' hq hS (by grind : 48*n ≤ (n-q)*(n-q))).1
  have hL := low_scaled (n:=n) (q:=q+2) (by omega : (n-(q+2))%2=1)
  have hU := (high_bounds n q).2
  grind

/-- The complete parity-chain argument, for an arbitrary finite number of two-step shells. -/
theorem odd_chain (legendre : ThreeSquareInput) (n q0 : Int) (j : Nat)
    (hq : 0 ≤ q0) (ho : (n-q0)%2=1)
    (hS : 16 ≤ n-(q0+2*(j:Int))) (hwide : 48*n ≤ (n-(q0+2*(j:Int)))^2)
    (Q : Int) (hpar : Q%2=n%2)
    (hl : low n q0 ≤ Q) (hh : Q ≤ high n (q0+2*(j:Int))) : Attains 5 n Q := by
  induction j with
  | zero =>
    simp at hS hh
    apply odd_shell_attains legendre hq (by omega) ho hpar hl hh
  | succ j ih =>
    let q := q0+2*(j:Int)
    have he : q0+2*((j+1:Nat):Int)=q+2 := by dsimp [q]; omega
    rw [he] at hS hwide hh
    have hq' : 0 ≤ q := by dsimp [q]; omega
    have hS' : 16 ≤ n-q := by omega
    have ho' : (n-q)%2=1 := by dsimp [q]; omega
    have hplus : 0 ≤ 4*(n-q-1) := by omega
    have hwide' : 48*n ≤ (n-q)^2 := by grind
    by_cases h : Q ≤ high n q
    · exact ih hS' hwide' h
    · have hm := high_parity n q
      have hnext := low_next_le_high_plus_two hq' hS' hwide' ho'
      have hL : low n (q+2) ≤ Q := by omega
      exact odd_shell_attains legendre (by omega : 0≤q+2) (by omega : 0≤n-(q+2)) (by omega : (n-(q+2))%2=1) hpar hL hh

/-- Padding with zeroes preserves both sums, so a five-part construction works for any s >= 5. -/
theorem pad {s : Nat} {n Q : Int} (h : Attains s n Q) (k : Nat) : Attains (s+k) n Q := by
  induction k with
  | zero => simpa
  | succ k ih =>
    have h' := prepend (x:=0) (by decide : (0:Int)≤0) ih
    simpa [Nat.add_assoc] using h'

/-- Explicit large-range realization conditional only on the classical three-square theorem.
    No asymptotic or real-arithmetic library is needed. The chosen odd remainder l has l^2 >= 48*n. -/
theorem five_part_explicit (legendre : ThreeSquareInput) {n l Q : Int}
    (hn : 64 ≤ n) (hl : 16 ≤ l) (hlo : l%2=1) (hlm : l ≤ n)
    (hw : 48*n ≤ l^2) (hqpar : Q%2=n%2) (hql : n^2 ≤ 4*Q)
    (hqu : Q ≤ high n (n-l)) : Attains 5 n Q := by
  let q0 := 1-n%2
  have hq0 : 0 ≤ q0 := by dsimp [q0]; omega
  have hqo : (n-q0)%2=1 := by dsimp [q0]; omega
  let j : Nat := ((n-l-q0)/2).toNat
  have hj : q0+2*(j:Int)=n-l := by
    dsimp [j,q0]
    omega
  have hL : low n q0 ≤ Q := by
    have h := low_scaled hqo
    have hcases : q0=0 ∨ q0=1 := by dsimp [q0]; omega
    rcases hcases with hq | hq
    · rw [hq] at h
      grind
    · rw [hq] at h
      grind
  have he : n-(n-l)=l := by omega
  exact odd_chain legendre n q0 j hq0 hqo (by rw [hj,he]; exact hl) (by rw [hj,he]; exact hw) Q hqpar hL (by rwa [hj])

/-- A nonattained residual value transfers to the whole sum if its large-part shell is isolated. -/
theorem isolated_shell_gap {t : Nat} {n r Q : Int} (ht : 1 ≤ t)
    (hr : 1 ≤ r) (hrn : 2*(r+1) ≤ n) (hbig : n*n < 2*Q)
    (hupper : (n-r-1)^2+(r+1)^2 < Q)
    (hlower : (t:Int)*Q < (t:Int)*(n-r+1)^2+(r-1)^2)
    (hmiss : ¬ Attains t r (Q-(n-r)^2)) : ¬ Attains (t+1) n Q := by
  intro h
  obtain ⟨z,hz,hzn,ys,hylen,hysum,hysq,hypos⟩ := large_part_extract h hbig
  have hup := square_upper ys hypos
  have hlo := square_lower ys
  rw [hysum,hysq] at hup hlo
  have ht' : 1 ≤ (t:Int) := by omega
  have hyl : (ys.length : Int) = (t:Int) := by omega
  rw [hyl] at hlo
  by_cases hh : z < r
  · have hmon := lower_shell_monotone ht' hz (by omega : z ≤ r-1) (by omega : 2*(r-1) ≤ n)
    grind
  · by_cases hh' : r < z
    · have hmon := upper_shell_monotone (by omega : 0 ≤ r+1) (by omega : r+1 ≤ z) (by omega : 2*z ≤ n)
      grind
    · have he : z=r := by omega
      rw [← he] at hmiss
      exact hmiss ⟨ys,hylen,hysum,hysq,hypos⟩

#print axioms realize_four_odd
#print axioms five_part_explicit
#print axioms forbidden_shell_gap
#print axioms isolated_shell_gap

end SquareSumBoundaryAgent65
