import Std

namespace ModularCore91

-- A literal slot carries one alphabet label and the two presentation weights.
structure Slot (k : Nat) where
  left : Nat
  right : Nat
  label : Fin k

def weights (l : List (Slot k)) : List (Nat × Nat) :=
  l.map fun s => (s.left, s.right)

def leftMass (a : Fin k) : List (Slot k) → Nat
  | [] => 0
  | s :: l => (if s.label = a then s.left else 0) + leftMass a l

def rightMass (a : Fin k) : List (Slot k) → Nat
  | [] => 0
  | s :: l => (if s.label = a then s.right else 0) + rightMass a l

def MinorEqual (P : List (Nat × Nat)) (F G : (Fin k → Nat) → β) : Prop :=
  ∀ l : List (Slot k), weights l = P → F (fun a => leftMass a l) = G (fun a => rightMass a l)

def total (x : Fin k → Nat) : Nat := (List.ofFn x).sum

def Reconstructs (k : Nat) (P : List (Nat × Nat)) (N : Nat) : Prop :=
  ∀ (β : Type) (F G : (Fin k → Nat) → β), MinorEqual P F G →
    ∀ x, total x = N → F x = G x

-- Every labelled assignment preserves the common modular multiplier.
theorem profile_mod (d c : Int) (a : Fin k) (l : List (Slot k))
    (h : ∀ s ∈ l, d ∣ (s.right : Int) - c * (s.left : Int)) :
    d ∣ (rightMass a l : Int) - c * (leftMass a l : Int) := by
  induction l with
  | nil => simp [leftMass, rightMass]
  | cons s l ih =>
    have ht := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
    have hs := h s (List.mem_cons_self)
    by_cases he : s.label = a
    · simp [leftMass, rightMass, he, Int.natCast_add]
      have hr : (s.right : Int) + (rightMass a l : Int) - c * ((s.left : Int) + (leftMass a l : Int)) =
          ((s.right : Int) - c * (s.left : Int)) + ((rightMass a l : Int) - c * (leftMass a l : Int)) := by grind
      rw [hr]
      exact Int.dvd_add hs ht
    · simpa [leftMass, rightMass, he] using ht

-- Invertibility is recorded by a genuine inverse certificate, not assumed from
-- a numerical comparison of residues.
theorem modular_iff (d c inv x y : Int) (hi : d ∣ inv*c - 1)
    (h : d ∣ y-c*x) : (d ∣ x-1) ↔ (d ∣ y-c) := by
  constructor
  · intro hx
    have h' : y-c = (y-c*x) + c*(x-1) := by grind
    rw [h']
    exact Int.dvd_add h (Int.dvd_mul_of_dvd_right hx)
  · intro hy
    have hp : d ∣ c*(x-1) := by
      have he : c*(x-1) = (y-c)-(y-c*x) := by grind
      rw [he]
      exact Int.dvd_sub hy h
    have he : x-1 = inv*(c*(x-1)) - (inv*c-1)*(x-1) := by grind
    rw [he]
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_right hp) (Int.dvd_mul_of_dvd_left hi)

def modF (d : Int) (a : Fin k) (x : Fin k → Nat) : Bool :=
  decide (d ∣ (x a : Int)-1)

def modG (d c : Int) (a : Fin k) (x : Fin k → Nat) : Bool :=
  decide (d ∣ (x a : Int)-c)

theorem modular_minor (P : List (Nat × Nat)) (d c inv : Int) (a : Fin k)
    (hi : d ∣ inv*c - 1)
    (h : ∀ p ∈ P, d ∣ (p.2 : Int) - c*(p.1 : Int)) :
    MinorEqual P (modF d a) (modG d c a) := by
  intro l hl
  have hp := profile_mod d c a l (fun s hs => h (s.left,s.right) (by
    rw [← hl]; exact List.mem_map_of_mem hs))
  have he := modular_iff d c inv (leftMass a l) (rightMass a l) hi hp
  simp [modF, modG, he]

def witness (k N : Nat) : Fin (k+2) → Nat :=
  Fin.cases 1 (fun i => Fin.cases (N-1) (fun _ => 0) i)

theorem zeroTotal (k : Nat) : total (fun _ : Fin k => 0) = 0 := by
  induction k with
  | zero => simp [total]
  | succ k ih => simpa [total, List.ofFn_succ] using ih

theorem witness_total (k N : Nat) (hN : 1 ≤ N) : total (witness k N) = N := by
  have hz := zeroTotal k
  simp [total, witness, List.ofFn_succ] at hz ⊢
  omega

theorem modular_nonreconstruction (P : List (Nat × Nat)) (k N : Nat)
    (d c inv : Int) (hN : 1 ≤ N) (hi : d ∣ inv*c - 1)
    (hn : ¬ d ∣ 1-c)
    (h : ∀ p ∈ P, d ∣ (p.2 : Int) - c*(p.1 : Int)) :
    ¬ Reconstructs (k+2) P N := by
  intro hr
  have he := hr Bool (modF d 0) (modG d c 0) (modular_minor P d c inv 0 hi h)
    (witness k N) (witness_total k N hN)
  simp [modF, modG, witness, hn] at he

-- Integer combinations of literal pair generators. This is the actual lattice
-- used for central edge completion; the reverse direction uses a vertical
-- Bezout certificate, not just necessary modular conditions.
inductive Span (P : List (Int × Int)) : Int × Int → Prop where
  | zero : Span P (0,0)
  | gen {p : Int × Int} : p ∈ P → Span P p
  | add {p q : Int × Int} : Span P p → Span P q → Span P (p.1+q.1,p.2+q.2)
  | smul (z : Int) {p : Int × Int} : Span P p → Span P (z*p.1,z*p.2)

theorem span_mod (P : List (Int × Int)) (d c : Int)
    (h : ∀ p ∈ P, d ∣ p.2-c*p.1) {p : Int × Int} (hp : Span P p) : d ∣ p.2-c*p.1 := by
  induction hp with
  | zero => simp
  | gen hp => exact h _ hp
  | @add p q hp hq ip iq =>
    change d ∣ (p.2+q.2)-c*(p.1+q.1)
    have he : (p.2+q.2)-c*(p.1+q.1) = (p.2-c*p.1)+(q.2-c*q.1) := by grind
    rw [he]
    exact Int.dvd_add ip iq
  | @smul z p hp ih =>
    change d ∣ z*p.2-c*(z*p.1)
    have he : z*p.2-c*(z*p.1) = z*(p.2-c*p.1) := by grind
    rw [he]
    exact Int.dvd_mul_of_dvd_right ih

theorem vertical_difference (P : List (Int × Int)) (c a b : Int)
    (hunit : Span P (1,c)) (hp : Span P (a,b)) : Span P (0,b-c*a) := by
  have h := Span.add hp (Span.smul (-a) hunit)
  have he : (a + (-a)*1, b + (-a)*c) = (0,b-c*a) := by congr 1 <;> grind
  exact he ▸ h

theorem span_iff (P : List (Int × Int)) (d c x y : Int)
    (hunit : Span P (1,c)) (hvert : Span P (0,d))
    (h : ∀ p ∈ P, d ∣ p.2-c*p.1) : Span P (x,y) ↔ d ∣ y-c*x := by
  constructor
  · exact span_mod P d c h
  · rintro ⟨q,hq⟩
    have hs := Span.add (Span.smul x hunit) (Span.smul q hvert)
    have he : (x*1+q*0,x*c+q*d) = (x,y) := by congr 1 <;> grind
    exact he ▸ hs

-- Euclidean algorithm over natural inputs, with integer Bezout coefficients.
theorem nat_bezout (m n : Nat) : ∃ u v : Int, u*(m:Int) + v*(n:Int) = (m.gcd n : Int) := by
  induction m using Nat.strongRecOn generalizing n with
  | ind m ih =>
    by_cases hm : m = 0
    · subst m
      exact ⟨0,1,by simp⟩
    · obtain ⟨u,v,huv⟩ := ih (n % m) (Nat.mod_lt n (by omega)) m
      refine ⟨v-u*(n/m : Nat),u,?_⟩
      have hd : ((n%m : Nat):Int) + (m:Int)*((n/m : Nat):Int) = (n:Int) := by
        exact_mod_cast Nat.mod_add_div n m
      rw [Nat.gcd_rec]
      grind

theorem int_bezout (m n : Int) : ∃ u v : Int, u*m + v*n = (m.gcd n : Int) := by
  obtain ⟨u,v,huv⟩ := nat_bezout m.natAbs n.natAbs
  have habs (z : Int) : ∃ t : Int, (z.natAbs : Int) = t*z := by
    by_cases hz : 0 ≤ z
    · exact ⟨1,by simpa using (Int.eq_natAbs_of_nonneg hz).symm⟩
    · refine ⟨-1,?_⟩
      have hn := Int.eq_natAbs_of_nonneg (a := -z) (by omega)
      simpa using hn.symm
  obtain ⟨a,ha⟩ := habs m
  obtain ⟨b,hb⟩ := habs n
  refine ⟨u*a,v*b,?_⟩
  unfold Int.gcd
  grind

theorem vertical_gcd (P : List (Int × Int)) (a b : Int)
    (ha : Span P (0,a)) (hb : Span P (0,b)) : Span P (0,(a.gcd b : Int)) := by
  obtain ⟨u,v,h⟩ := int_bezout a b
  have hs := Span.add (Span.smul u ha) (Span.smul v hb)
  simpa [h] using hs

def diffGcd (c : Int) : List (Int × Int) → Nat
  | [] => 0
  | p :: l => Int.gcd (p.2-c*p.1) (diffGcd c l : Int)

theorem diffGcd_dvd (c : Int) (P : List (Int × Int)) :
    ∀ p ∈ P, (diffGcd c P : Int) ∣ p.2-c*p.1 := by
  induction P with
  | nil => simp
  | cons q l ih =>
    intro p hp
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      exact Int.gcd_dvd_left _ _
    · exact Int.dvd_trans (Int.gcd_dvd_right _ _) (ih p hm)

theorem vertical_diffGcd (P Q : List (Int × Int)) (c : Int)
    (hunit : Span P (1,c)) (h : ∀ p ∈ Q, Span P p) : Span P (0,(diffGcd c Q : Int)) := by
  induction Q with
  | nil => exact Span.zero
  | cons q l ih =>
    exact vertical_gcd P _ _ (vertical_difference P c q.1 q.2 hunit (h q (List.mem_cons_self)))
      (ih (fun p hp => h p (List.mem_cons_of_mem _ hp)))

theorem exact_lattice (P : List (Int × Int)) (c x y : Int)
    (hunit : (1,c) ∈ P) : Span P (x,y) ↔ (diffGcd c P : Int) ∣ y-c*x :=
  span_iff P _ c x y (Span.gen hunit)
    (vertical_diffGcd P P c (Span.gen hunit) (fun _ hp => Span.gen hp)) (diffGcd_dvd c P)

theorem lattice_inverse (P : List (Int × Int)) (c a : Int) (h : (a,1) ∈ P) :
    (diffGcd c P : Int) ∣ a*c-1 := by
  have h' := diffGcd_dvd c P (a,1) h
  have he : a*c-1 = -(1-c*a) := by grind
  rw [he, Int.dvd_neg]
  exact h'

-- This arithmetic is exactly the two-edge transfer condition for the two
-- residual assignments. Moving one extra slot changes its K by delta.
theorem two_step_congruence (d c x y K K' t : Int)
    (h : d ∣ y-c*x-K) (hs : d ∣ c*t+K'-K) :
    d ∣ y-c*(x+t)-K' := by
  have he : y-c*(x+t)-K' = (y-c*x-K) - (c*t+K'-K) := by grind
  rw [he]
  exact Int.dvd_sub h hs

-- Last coordinate congruence: balanced totals remove the apparent freedom
-- in completing a residue assignment.
theorem reservoir_congruence (d c N X Y K KR : Int)
    (hTotal : d ∣ N-c*N-(K+KR)) (hRest : d ∣ Y-c*X-K) :
    d ∣ (N-Y)-c*(N-X)-KR := by
  have he : (N-Y)-c*(N-X)-KR = (N-c*N-(K+KR))-(Y-c*X-K) := by grind
  rw [he]
  exact Int.dvd_sub hTotal hRest

-- The fixed-core growth reserve: if all other coordinates increase by at
-- most D in total, the designated reservoir remains above R.
theorem reservoir_growth (N oldOther newOther R D : Nat)
    (hOld : N ≥ oldOther + R + D) (hGrow : newOther ≤ oldOther + D) :
    N ≥ newOther + R := by omega

-- The base quotas after floor allocation. A sum of integer corrections
-- bounded by C per other coordinate cannot exhaust a reservoir of that size.
theorem quota_completion (s t c q C : Int)
    (hSlack : s-t ≥ q*C) (hCorrections : c ≤ q*C) : 0 ≤ s-t-c := by omega

-- Literal diagonal-cycle padding, valid for an arbitrary codomain.
theorem leftMass_append (a : Fin k) (l r : List (Slot k)) :
    leftMass a (l++r) = leftMass a l + leftMass a r := by
  induction l with
  | nil => simp [leftMass]
  | cons s l ih => simp [leftMass, ih, Nat.add_assoc]

theorem rightMass_append (a : Fin k) (l r : List (Slot k)) :
    rightMass a (l++r) = rightMass a l + rightMass a r := by
  induction l with
  | nil => simp [rightMass]
  | cons s l ih => simp [rightMass, ih, Nat.add_assoc]

def allLabel (P : List (Nat × Nat)) (a : Fin k) : List (Slot k) :=
  P.map fun p => ⟨p.1,p.2,a⟩

theorem allLabel_weights (P : List (Nat × Nat)) (a : Fin k) : weights (allLabel P a) = P := by
  simp [weights, allLabel, List.map_map, Function.comp_def]

theorem allLabel_left (P : List (Nat × Nat)) (a b : Fin k) :
    leftMass b (allLabel P a) = if a=b then (P.map Prod.fst).sum else 0 := by
  induction P with
  | nil => simp [allLabel, leftMass]
  | cons p l ih =>
    change (if a=b then p.1 else 0)+leftMass b (allLabel l a) = _
    rw [ih]
    by_cases h : a=b <;> simp [h]

theorem allLabel_right (P : List (Nat × Nat)) (a b : Fin k) :
    rightMass b (allLabel P a) = if a=b then (P.map Prod.snd).sum else 0 := by
  induction P with
  | nil => simp [allLabel, rightMass]
  | cons p l ih =>
    change (if a=b then p.2 else 0)+rightMass b (allLabel l a) = _
    rw [ih]
    by_cases h : a=b <;> simp [h]

theorem total_add (k : Nat) (x y : Fin k → Nat) :
    total (fun a => x a + y a) = total x + total y := by
  induction k with
  | zero => simp [total]
  | succ k ih =>
    simp [total, List.ofFn_succ] at ih ⊢
    rw [ih]
    omega

def single (a : Fin k) (w : Nat) : Fin k → Nat := fun b => if a=b then w else 0

theorem total_single (k : Nat) (a : Fin k) (w : Nat) : total (single a w) = w := by
  induction k with
  | zero => exact Fin.elim0 a
  | succ k ih =>
    refine Fin.cases ?_ (fun i => ?_) a
    · have htail : (fun i : Fin k => single (0 : Fin (k+1)) w i.succ) = (fun _ => 0) := by
        funext i
        simp [single, Ne.symm (Fin.succ_ne_zero i)]
      change (List.ofFn (single (0 : Fin (k+1)) w)).sum = w
      rw [List.ofFn_succ, htail, List.sum_cons]
      change single (0 : Fin (k+1)) w 0 + total (fun _ : Fin k => 0) = w
      simp [single, zeroTotal]
    · have htail : (fun j : Fin k => single i.succ w j.succ) = single i w := by
        funext j
        simp [single]
      change (List.ofFn (single i.succ w)).sum = w
      rw [List.ofFn_succ, htail, List.sum_cons]
      change single i.succ w 0 + total (single i w) = w
      simp [single, Fin.succ_ne_zero, ih]

theorem total_le_const (k : Nat) (x : Fin k → Nat) (w : Nat)
    (h : ∀ a, x a ≤ w) : total x ≤ k*w := by
  induction k with
  | zero => simp [total]
  | succ k ih =>
    have ht := ih (fun i => x i.succ) (fun i => h i.succ)
    simp [total, List.ofFn_succ, Nat.succ_mul]
    simp [total] at ht
    have hz := h 0
    omega

theorem exists_large_coordinate (k : Nat) (x : Fin k → Nat) (w : Nat)
    (h : total x > k*(w-1)) : ∃ a, w ≤ x a := by
  classical
  by_cases he : ∃ a, w ≤ x a
  · exact he
  · exfalso
    have hb : ∀ a, x a ≤ w-1 := by
      intro a
      have ha : ¬ w ≤ x a := fun h' => he ⟨a,h'⟩
      omega
    have ht := total_le_const k x (w-1) hb
    omega

theorem diagonal_padding (k : Nat) (P Q : List (Nat × Nat)) (N W : Nat)
    (hP : Reconstructs k P N) (hl : (Q.map Prod.fst).sum = W)
    (hr : (Q.map Prod.snd).sum = W) (hbound : N+W > k*(W-1)) :
    Reconstructs k (P++Q) (N+W) := by
  intro β F G hFG x hx
  obtain ⟨a,ha⟩ := exists_large_coordinate k x W (by omega)
  let z : Fin k → Nat := fun b => x b - single a W b
  have hz : (fun b => z b + single a W b) = x := by
    funext b
    by_cases he : a=b
    · subst b; simp [z, single]; omega
    · simp [z, single, he]
  have htotal := total_add k z (single a W)
  rw [hz, total_single, hx] at htotal
  have hzn : total z = N := by omega
  let F' : (Fin k → Nat) → β := fun v => F (fun b => v b+single a W b)
  let G' : (Fin k → Nat) → β := fun v => G (fun b => v b+single a W b)
  have hminor : MinorEqual P F' G' := by
    intro l hw
    have hp : weights (l++allLabel Q a) = P++Q := by
      have hApp : weights (l++allLabel Q a) = weights l ++ weights (allLabel Q a) := by simp [weights]
      rw [hApp, hw, allLabel_weights]
    have he := hFG (l++allLabel Q a) hp
    simpa [F', G', leftMass_append, rightMass_append, allLabel_left, allLabel_right, hl, hr, single] using he
  have he := hP β F' G' hminor z hzn
  change F (fun b => z b+single a W b) = G (fun b => z b+single a W b) at he
  simpa [hz] using he

#print axioms profile_mod
#print axioms modular_iff
#print axioms modular_minor
#print axioms witness_total
#print axioms modular_nonreconstruction
#print axioms span_mod
#print axioms vertical_difference
#print axioms span_iff
#print axioms nat_bezout
#print axioms int_bezout
#print axioms exact_lattice
#print axioms lattice_inverse
#print axioms diagonal_padding
#print axioms two_step_congruence
#print axioms reservoir_congruence
#print axioms reservoir_growth
#print axioms quota_completion

end ModularCore91
