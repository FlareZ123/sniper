import Std

namespace ThreeExtra111

/-- The two paired boundary loads in the three-start residue bound. -/
theorem pair_clip (m r x : Nat) (hx : x ≤ m) :
    min r x + min r (m-x) ≤ min m (2*r) := by omega

/-- The remaining reverse-side interval is a unique quotient lane. -/
theorem reverse_lane (r a d : Nat) (ha : 0 < a) :
    r+a < d*a ∧ d*a ≤ r+2*a ↔ d = r/a+2 := by
  have hdiv := Nat.div_add_mod r a
  have hmod := Nat.mod_lt r ha
  have hga : (r/a)*a + r%a = r := by simpa [Nat.mul_comm] using hdiv
  constructor
  · rintro ⟨hl,hu⟩
    have hlo : r/a+2 ≤ d := by
      by_cases hn : r/a+2 ≤ d
      · exact hn
      · have hh : d ≤ r/a+1 := by omega
        have h := Nat.mul_le_mul_right a hh
        rw [Nat.add_mul, Nat.one_mul] at h
        omega
    have hhi : d ≤ r/a+2 := by
      by_cases hn : d ≤ r/a+2
      · exact hn
      · have hh : r/a+3 ≤ d := by omega
        have h := Nat.mul_le_mul_right a hh
        rw [Nat.add_mul] at h
        omega
    omega
  · intro hd
    rw [hd,Nat.add_mul]
    omega

/-- Exact last carry and quotient for the split-column construction. -/
theorem final_carry (r a q : Nat) (ha : 0<a) (_har : a<r)
    (hq : q+2+r/a=r) : (q+2)*a = (a-1)*r + r%a := by
  have hga : (r/a)*a+r%a=r := by simpa [Nat.mul_comm] using Nat.div_add_mod r a
  have h1 := congrArg (fun x : Nat => x*a) hq
  rw [Nat.add_mul] at h1
  have h2 : (a-1)*r+r = r*a := by
    calc
      (a-1)*r+r = (a-1)*r+1*r := by simp
      _ = (a-1+1)*r := by rw [Nat.add_mul]
      _ = a*r := by
        have hz : a-1+1=a := by omega
        rw [hz]
      _ = r*a := Nat.mul_comm a r
  omega

theorem final_divmod (r a q : Nat) (ha : 0<a) (har : a<r)
    (hq : q+2+r/a=r) :
    ((q+2)*a)/r=a-1 ∧ ((q+2)*a)%r=r%a := by
  have hr : 0<r := by omega
  have hmod : r%a<r := by have := Nat.mod_lt r ha; omega
  rw [final_carry r a q ha har hq, Nat.mul_comm (a-1) r]
  rw [Nat.mul_add_div hr, Nat.mul_add_mod, Nat.div_eq_of_lt hmod, Nat.mod_eq_of_lt hmod, Nat.add_zero]
  exact ⟨rfl,rfl⟩

/-- The first whole group or first split group both have enough holes. -/
theorem initial_whole (r a : Nat) (h1 : 2*a<r) (h2 : r≤3*a) :
    (r-a)+a=r ∧ (r-2*a)+(r-2*a)+a=r-(3*a-r) ∧
    a≤r-a ∧ r-2*a≤r-a := by omega

theorem initial_split (r a : Nat) (h : 3*a<r) :
    a+(r-2*a)=r-a ∧ (r-a)-(r-2*a)=a ∧
    r-a-(r-2*a)≥a := by omega

/-- Both-split carry: the early group's holes stay unspent; the late group
    forwards (k+1)*a, and the next overlap is exactly filled. -/
theorem split_quota (r a k : Nat) (h : (k+3)*a<r) :
    k*a+a+(r-(k+2)*a)=r-a ∧
    (r-a)-(r-(k+2)*a)=(k+1)*a ∧ k*a≤r-a := by
  simp only [Nat.add_mul] at h ⊢
  omega

/-- Transition from split to unsplit groups. -/
theorem transition_quota (r a k : Nat)
    (hl : (k+2)*a<r) (hu : r≤(k+3)*a) :
    let x := (k+3)*a-r
    x<a ∧ a+(r-a)=r ∧ k*a+a+(a-x)=r-a ∧
      (r-a)+(a-x)=r-x := by
  dsimp
  simp only [Nat.add_mul] at hl hu ⊢
  omega

/-- Integral swap conserves both group totals and color totals. -/
theorem exchange (a r oldH newH delta : Nat)
    (ha : delta≤a) (ht : delta+oldH+newH=r) :
    a-delta≤a ∧ delta≤r-newH ∧
      (a-delta)+delta=a ∧ delta+(a-delta)=a := by omega

/-- Complete three-extra lower threshold, expressed as the two clipped
    capacities instead of a case split. -/
theorem threshold_scalar (m r d : Nat) (hm : r≤m) :
    m*d ≤ (d-1)*r+2*(min m (2*r)) ↔
    d*(m-r) ≤ min (3*r) (2*m-r) := by
  by_cases hd : d=0
  · simp [hd]
  have hmr : m-r+r=m := by omega
  have hd1 : d-1+1=d := by omega
  have h1 := congrArg (fun x : Nat => d*x) hmr
  rw [Nat.mul_add] at h1
  have h2 := congrArg (fun x : Nat => x*r) hd1
  rw [Nat.add_mul,Nat.one_mul] at h2
  rw [Nat.mul_comm m d]
  omega

#print axioms pair_clip
#print axioms reverse_lane
#print axioms final_carry
#print axioms final_divmod
#print axioms initial_whole
#print axioms initial_split
#print axioms split_quota
#print axioms transition_quota
#print axioms exchange
#print axioms threshold_scalar
end ThreeExtra111
