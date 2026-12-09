import Std

namespace ManyHub84

/-- A cover of old sums which might forbid a later inward label. -/
def Cover (B : Nat) (P Q : List Nat) : Prop :=
  ∀ x ∈ P, B < x → x ∈ Q

/-- All two-reply edge constraints, including all earlier hubs. -/
def Legal (k B s b : Nat) (A P : List Nat) : Prop :=
  0 < b ∧ b ≤ k ∧ (∀ a ∈ A, s+b ≠ a) ∧ s+b ≠ B ∧
  B+b ≠ s ∧ B+b ∉ P

/-- Finite interval avoidance without native reflection. -/
theorem choose_interval (lo len : Nat) (F : List Nat) (h : F.length < len) :
    ∃ x, lo ≤ x ∧ x < lo+len ∧ x ∉ F := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range' lo len ⊆ F := by
    intro x hx
    rw [List.mem_range'_1] at hx
    by_cases hm : x ∈ F
    · exact hm
    · exact False.elim (hn ⟨x, by omega, by omega, hm⟩)
  have hlen := (List.nodup_range' (s := lo) (n := len)).length_le_of_subset sub
  simp at hlen
  omega

/-- In target coordinates T=s+b, a single local comparison forbids
    both the current inward and the current outward equality. -/
def targetForbidden (B s : Nat) (Q D : List Nat) : List Nat :=
  (s + max (B-s) (s-B)) :: (Q ++ D).map (fun x => s+(x-B))

theorem target_legal (k B s T : Nat) (A P Q D : List Nat)
    (hc : Cover B P Q) (hlo : s < T) (hhi : T ≤ s+k)
    (ha : T ∉ A) (hf : T ∉ targetForbidden B s Q D) :
    Legal k B s (T-s) A P ∧ B+(T-s) ∉ D := by
  have he : s+(T-s)=T := by omega
  have hlocal : T ≠ s+max (B-s) (s-B) := by
    intro h
    apply hf
    simp [targetForbidden, h]
  have avoid : ∀ x ∈ Q++D, B+(T-s) ≠ x := by
    intro x hx heq
    apply hf
    apply List.mem_cons_of_mem
    apply List.mem_map.mpr
    exact ⟨x,hx,by omega⟩
  refine ⟨⟨by omega,by omega,?_,?_,?_,?_⟩,?_⟩
  · intro a hm e
    exact ha (he ▸ e ▸ hm)
  · intro h
    apply hlocal
    omega
  · intro h
    apply hlocal
    omega
  · intro hm
    have hq := hc _ hm (by omega)
    exact avoid _ (List.mem_append_left _ hq) rfl
  · intro hm
    exact avoid _ (List.mem_append_right _ hm) rfl

/-- Simultaneous pair targets: either first reply is inward, or the
    second edge can use the same outward target; both inward sums avoid D. -/
theorem simultaneous_pair (k B s t lo len : Nat) (A P Q D : List Nat)
    (hc : Cover B P Q) (ht : B ≠ t)
    (hlo : s < lo ∧ t < lo)
    (hhi : lo+len ≤ s+k+1 ∧ lo+len ≤ t+k+1)
    (hcount : A.length+2+2*Q.length+2*D.length < len) :
    ∃ T, lo ≤ T ∧ T < lo+len ∧
      Legal k B s (T-s) A P ∧ B+(T-s) ∉ D ∧
      Legal k B t (T-t) A (T::P) ∧ B+(T-t) ∉ D := by
  let F := A ++ targetForbidden B s Q D ++ targetForbidden B t Q D
  have hF : F.length < len := by
    simp [F, targetForbidden]
    omega
  rcases choose_interval lo len F hF with ⟨T,hTlo,hThi,hT⟩
  have ha : T ∉ A := by
    intro h; exact hT (by simp [F,h])
  have hs : T ∉ targetForbidden B s Q D := by
    intro h; exact hT (by simp [F,h])
  have htf : T ∉ targetForbidden B t Q D := by
    intro h; exact hT (by simp [F,h])
  rcases target_legal k B s T A P Q D hc (by omega) (by omega) ha hs with ⟨h1,d1⟩
  rcases target_legal k B t T A P Q D hc (by omega) (by omega) ha htf with ⟨h2,d2⟩
  rcases h2 with ⟨hb,hbk,hA,hout,hin,hP⟩
  refine ⟨T,hTlo,hThi,h1,d1,⟨hb,hbk,hA,hout,hin,?_⟩,d2⟩
  simp only [List.mem_cons,not_or]
  exact ⟨by omega,hP⟩

/-- With q cover entries and j previous hubs, q+j+1 forbidden tags suffice. -/
theorem greedy_label (k B s : Nat) (A P Q : List Nat) (hc : Cover B P Q)
    (h : A.length+Q.length+1 < k) : ∃ b, Legal k B s b A P := by
  let F := A ++ targetForbidden B s Q []
  have hF : F.length < k := by simpa [F,targetForbidden,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h
  rcases choose_interval (s+1) k F hF with ⟨T,hlo,hhi,hT⟩
  have ha : T ∉ A := by intro hm; exact hT (by simp [F,hm])
  have hf : T ∉ targetForbidden B s Q [] := by intro hm; exact hT (by simp [F,hm])
  exact ⟨T-s,(target_legal k B s T A P Q [] hc (by omega) (by omega) ha hf).1⟩

theorem savings_budget (n m j q r : Nat) (h : q+r+m ≤ n) (hj : j < m) (hr : 0 < r) :
    q+j+1 < n := by omega

theorem bin_width (n m : Nat) (hm : 2 ≤ m) (hn : 40*m ≤ n) :
    0 < n/20 ∧ n ≤ 25*(n/20) := by omega

theorem pair_budget (m n a i j q d w : Nat)
    (hm : 2 ≤ m) (hn : 40*m ≤ n) (ha : a < 3*m) (hi : i ≤ 2*m)
    (hj : j < m) (hq : q ≤ a+i) (hd : d ≤ 3*m) (hw : w ≤ n/20) :
    j+2+2*q+2*d < n/2+2-w := by omega

theorem pairs_force (m successes attempts inward : Nat)
    (h : attempts=3*m) (hcover : attempts ≤ successes+inward) (hs : successes<m) :
    2*m+1 ≤ inward := by omega

theorem large_jump (m n h i : Nat) (hh : 0<h) (hhalf : n≤2*h) (hi : 2*m+1≤i) :
    m*n < i*h := by
  calc
    m*n ≤ m*(2*h) := Nat.mul_le_mul_left m hhalf
    _ = (2*m)*h := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    _ < i*h := Nat.mul_lt_mul_of_pos_right (by omega) hh

theorem small_final_high (m n d : Nat) (hm : 2≤m) (hn : 40*m≤n) (hd : d=n-31*m) :
    m*n < d*d := by
  have h₁ : n≤5*d := by omega
  have h₂ : 5*m<d := by omega
  have h₃ : 0<d := by omega
  calc
    m*n ≤ m*(5*d) := Nat.mul_le_mul_left m h₁
    _ = (5*m)*d := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    _ < d*d := Nat.mul_lt_mul_of_pos_right h₂ h₃

#print axioms choose_interval
#print axioms target_legal
#print axioms simultaneous_pair
#print axioms greedy_label
#print axioms savings_budget
#print axioms bin_width
#print axioms pair_budget
#print axioms pairs_force
#print axioms large_jump
#print axioms small_final_high

end ManyHub84
