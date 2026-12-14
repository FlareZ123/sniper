import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 4096

namespace Prime739

-- The arithmetic input from the coprime atom-module theorem.
theorem atom_parameters (m a r k e : Nat)
    (hm : 2 ≤ m) (hr : 1 ≤ r) (ha : r + 1 ≤ a)
    (hk : k = m * a) (hp : k + r = 739) (hcut : k < 555)
    (hhand : a * r = 2 * e) :
    m = 2 ∧ a % 2 = 0 ∧ 248 ≤ a ∧ a ≤ 276 := by
  have hm2 : m = 2 := by
    by_cases h : m = 2
    · exact h
    · have hma : 3 ≤ m := by omega
      have hmul := Nat.mul_le_mul_right a hma
      omega
  subst m
  have hodd : r % 2 = 1 := by omega
  have hpar : a * r % 2 = 0 := by omega
  rw [Nat.mul_mod, hodd, Nat.mul_one, Nat.mod_mod] at hpar
  have h_even : a % 2 = 0 := by omega
  omega

def Allowed (r s b : Nat) : Prop := 1 ≤ b ∧ b ≤ s ∧ r / Nat.gcd r b ≤ s - 1

instance (r s b : Nat) : Decidable (Allowed r s b) :=
  inferInstanceAs (Decidable (1 ≤ b ∧ b ≤ s ∧ r / Nat.gcd r b ≤ s - 1))

-- The actual local orbit incidence equation b*t=r*c implies Allowed.
theorem incidence_allowed (r s b t c : Nat)
    (hr : 0 < r) (hb : 1 ≤ b) (hbs : b ≤ s)
    (ht : 1 ≤ t) (hts : t ≤ s-1) (he : b*t=r*c) : Allowed r s b := by
  have hd : r ∣ b*t := ⟨c,he⟩
  have hdg : r ∣ Nat.gcd r b * t := Nat.dvd_gcd_mul_iff_dvd_mul.mpr hd
  have hg := Nat.gcd_pos_of_pos_left b hr
  have heq : r / Nat.gcd r b * Nat.gcd r b = r :=
    Nat.div_mul_cancel (Nat.gcd_dvd_left r b)
  have hdiv : r / Nat.gcd r b ∣ t := by
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rw [Nat.mul_comm (Nat.gcd r b), heq]
    exact hdg
  exact ⟨hb,hbs,Nat.le_trans (Nat.le_of_dvd (by omega) hdiv) hts⟩

-- A finite certificate set closed under adding every allowed positive summand.
def Closed (r s : Nat) (R : List Nat) : Prop :=
  0 ∈ R ∧ s ∉ R ∧
  ∀ (n b : Fin (s+1)), n.val ∈ R → Allowed r s b.val →
    n.val + b.val ≤ s → n.val + b.val ∈ R

instance (r s : Nat) (R : List Nat) : Decidable (Closed r s R) := by
  unfold Closed
  infer_instance

theorem no_profile (r s : Nat) (R bs : List Nat)
    (hc : Closed r s R) (hall : ∀ b ∈ bs, Allowed r s b) : bs.sum ≠ s := by
  have aux : ∀ cs : List Nat, (∀ b ∈ cs, Allowed r s b) → cs.sum ≤ s → cs.sum ∈ R := by
    intro cs
    induction cs with
    | nil => intro _ _; exact hc.1
    | cons b cs ih =>
      intro h hsum
      have hb := h b (by simp)
      have ht : ∀ x ∈ cs, Allowed r s x := by
        intro x hx
        exact h x (List.mem_cons.mpr (Or.inr hx))
      have hbnd : cs.sum ≤ s := by simp only [List.sum_cons] at hsum; omega
      have hR := ih ht hbnd
      have hbb : b ≤ s := hb.2.1
      let n : Fin (s+1) := ⟨cs.sum, by omega⟩
      let j : Fin (s+1) := ⟨b, by omega⟩
      have hle : n.val + j.val ≤ s := by
        simp only [n,j]
        simp only [List.sum_cons] at hsum
        omega
      have hmem := hc.2.2 n j hR hb hle
      simpa only [n,j,List.sum_cons,Nat.add_comm] using hmem
  intro h
  have hm := aux bs hall (by omega)
  exact hc.2.1 (h ▸ hm)

-- These are closed certificates, not solver-produced negative answers.
-- The list records the reachable sums through the given bound s.
theorem closed_rows :
    Closed 243 4 [0] ∧ Closed 239 10 [0] ∧ Closed 235 16 [0] ∧
    Closed 227 28 [0] ∧ Closed 223 34 [0] ∧ Closed 219 40 [0] ∧
    Closed 215 46 [0,5,10,15,20,25,30,35,40,43,45] ∧
    Closed 211 52 [0] ∧
    Closed 207 58 [0,9,18,23,27,32,36,41,45,46,50,54,55] ∧
    Closed 199 70 [0] ∧ Closed 191 82 [0] := by decide

theorem residual_orders (a : Nat) (bs : List Nat)
    (ha1 : 248 ≤ a) (ha2 : a ≤ 276) (he : a % 2 = 0)
    (hs : bs.sum = 3*a-740)
    (hb : ∀ b ∈ bs, Allowed (739-2*a) (3*a-740) b) :
    a = 254 ∨ a = 268 ∨ a = 272 ∨ a = 276 := by
  rcases closed_rows with ⟨h248,h250,h252,h256,h258,h260,h262,h264,h266,h270,h274⟩
  have heq : a=248 ∨ a=250 ∨ a=252 ∨ a=254 ∨ a=256 ∨ a=258 ∨
    a=260 ∨ a=262 ∨ a=264 ∨ a=266 ∨ a=268 ∨ a=270 ∨ a=272 ∨ a=274 ∨ a=276 := by omega
  rcases heq with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a
  · exact False.elim (no_profile 243 4 [0] bs h248 hb hs)
  · exact False.elim (no_profile 239 10 [0] bs h250 hb hs)
  · exact False.elim (no_profile 235 16 [0] bs h252 hb hs)
  · omega
  · exact False.elim (no_profile 227 28 [0] bs h256 hb hs)
  · exact False.elim (no_profile 223 34 [0] bs h258 hb hs)
  · exact False.elim (no_profile 219 40 [0] bs h260 hb hs)
  · exact False.elim (no_profile 215 46 [0,5,10,15,20,25,30,35,40,43,45] bs h262 hb hs)
  · exact False.elim (no_profile 211 52 [0] bs h264 hb hs)
  · exact False.elim (no_profile 207 58 [0,9,18,23,27,32,36,41,45,46,50,54,55] bs h266 hb hs)
  · omega
  · exact False.elim (no_profile 199 70 [0] bs h270 hb hs)
  · omega
  · exact False.elim (no_profile 191 82 [0] bs h274 hb hs)
  · omega

-- Exact divisor list for the residual order 254.
theorem allowed254 : ∀ b : Fin 23, Allowed 231 22 b.val →
    b.val = 11 ∨ b.val = 21 ∨ b.val = 22 := by decide

theorem profile254 (bs : List Nat) (hs : bs.sum = 22)
    (hb : ∀ b ∈ bs, Allowed 231 22 b) : bs = [22] ∨ bs = [11,11] := by
  have helper : ∀ cs : List Nat, (∀ b ∈ cs, Allowed 231 22 b) →
      cs.sum ≤ 22 → cs = [] ∨ cs = [11] ∨ cs = [21] ∨ cs = [22] ∨ cs = [11,11] := by
    intro cs
    induction cs with
    | nil => intro _ _; exact Or.inl rfl
    | cons b cs ih =>
      intro h hh
      have hab := h b (by simp)
      have hlt : b < 23 := by have := hab.2.1; omega
      have hv := allowed254 ⟨b,hlt⟩ hab
      have hsum : cs.sum ≤ 22 := by simp only [List.sum_cons] at hh; omega
      have hrest := ih (fun x hx => h x (List.mem_cons.mpr (Or.inr hx))) hsum
      rcases hv with h1|h1|h1 <;> simp only at h1 <;> subst b <;>
        rcases hrest with h2|h2|h2|h2|h2 <;> subst cs <;> simp_all <;> omega
  have h := helper bs hb (by omega)
  rcases h with h|h|h|h|h <;> subst bs <;> simp_all

-- Block-size, number-of-blocks, local number met, valency per met block,
-- quotient degree, active vertices per incident ordered block pair.
abbrev Tuple := Nat × Nat × Nat × Nat × Nat × Nat

def tuples (a r : Nat) : List Tuple :=
  ((List.range (a+1)).filter (fun h => 2 ≤ h && a % h == 0 && 2 ≤ a/h)).flatMap fun h =>
    let q := a/h
    ((List.range q).filter (fun l => 1 ≤ l && r % l == 0 && 1 ≤ r/l && r/l ≤ h)).flatMap fun l =>
      let v := r/l
      ((List.range q).filter (fun L => l ≤ L && (h*l)%L == 0 && v ≤ h*l/L && h*l/L ≤ h && (q*L)%2 == 0)).map fun L =>
        (h,q,l,v,L,h*l/L)

theorem tuple_complete (a r h q l v L w : Nat)
    (hh : 2 ≤ h) (hq : 2 ≤ q) (ha : h*q=a)
    (hl : 1 ≤ l) (hL : l ≤ L) (hLq : L < q)
    (hv : 1 ≤ v) (hw : v ≤ w) (hwh : w ≤ h)
    (hr : l*v=r) (hc : h*l=L*w) (hp : (q*L)%2=0) :
    (h,q,l,v,L,w) ∈ tuples a r := by
  have hdq : a/h=q := by rw [← ha, Nat.mul_div_cancel_left _ (by omega)]
  have hdv : r/l=v := by rw [← hr, Nat.mul_div_cancel_left _ (by omega)]
  have hdw : h*l/L=w := by rw [hc, Nat.mul_div_cancel_left _ (by omega)]
  have hhm : a%h=0 := by rw [← ha,Nat.mul_mod]; simp
  have hlm : r%l=0 := by rw [← hr,Nat.mul_mod]; simp
  have hLm : (h*l)%L=0 := by rw [hc,Nat.mul_mod]; simp
  have hha : h ≤ a := by
    have hle := Nat.mul_le_mul_left h (show 1 ≤ q by omega)
    omega
  unfold tuples
  apply List.mem_flatMap.mpr
  refine ⟨h, List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), ?_⟩, ?_⟩
  · simp [hh,hhm,hdq,hq]
  rw [hdq]
  apply List.mem_flatMap.mpr
  refine ⟨l, List.mem_filter.mpr ⟨List.mem_range.mpr (by omega), ?_⟩, ?_⟩
  · have hhh : v ≤ h := by omega
    simp [hl,hlm,hdv,hv,hhh]
  rw [hdv]
  apply List.mem_map.mpr
  refine ⟨L, List.mem_filter.mpr ⟨List.mem_range.mpr hLq, ?_⟩, ?_⟩
  · simp [hL,hLm,hdw,hw,hwh,hp]
  · rw [hdw]

theorem exact_block_rows :
    tuples 268 203 = [] ∧
    tuples 272 195 = [(4,68,65,3,65,4),(16,17,15,13,16,15),
      (17,16,13,15,13,17),(17,16,15,13,15,17),(68,4,3,65,3,68)] ∧
    tuples 276 187 = [(23,12,11,17,11,23)] := by decide

-- The arithmetic necessity of the cubic-clique equality structure.
theorem equality_parameters (m a r : Nat) (hm : 2 ≤ m)
    (_hr : 1 ≤ r) (ha : r+1 ≤ a) (hk : m*a=555) (hp : 555+r=739) :
    m=3 ∧ a=185 ∧ r=184 := by
  have hm4 : m < 4 := by
    by_cases h : m < 4
    · exact h
    · have hma : 4 ≤ m := by omega
      have hh := Nat.mul_le_mul_right a hma
      omega
  have hm2 : m ≠ 2 := by
    intro h
    subst m
    omega
  have h3 : m=3 := by omega
  subst m
  omega

theorem trial_divisors_739 : ∀ i : Fin 28, 2 ≤ i.val → 739%i.val ≠ 0 := by decide

theorem final_integer_checks :
    231*2 = 22*21 ∧ 21 > 11 ∧
    68%3 ≠ 0 ∧ 16%3 ≠ 0 ∧
    17%4 ≠ 0 ∧ 68%3 ≠ 0 ∧ 23%6 ≠ 0 ∧
    13 ∣ 13 ∧ 13 ∣ 65 ∧ 17 ∣ 187 ∧ 17 ∣ 17 ∧
    12144%17 ≠ 0 ∧ 495766656000%17 ≠ 0 ∧ 244823040%17 ≠ 0 ∧
    187 ≠ 44 ∧ 187 ≠ 231 ∧ 555+184=739 ∧ 3*185=555 := by decide

#print axioms atom_parameters
#print axioms incidence_allowed
#print axioms no_profile
#print axioms closed_rows
#print axioms residual_orders
#print axioms profile254
#print axioms tuple_complete
#print axioms exact_block_rows
#print axioms equality_parameters
#print axioms trial_divisors_739
#print axioms final_integer_checks

end Prime739
