import Std

namespace AdaptiveReciprocal54
abbrev R := Fin 30
abbrev K := Fin 4
abbrev V := Int × Int × Int

-- K=0 baseline, K=1 small, K=2 leaf repair, K=3 exceptional triangle.
def residue (d : Nat) : R := ⟨d % 30, by omega⟩
def valid (k : K) (r : R) : Prop :=
  k = 0 ∨ (r.val % 2 = 0 ∧ (k ≠ 3 ∨ r.val ≠ 2))
instance (k : K) (r : R) : Decidable (valid k r) := by unfold valid; infer_instance

def A (k : K) (r : R) : Int :=
  if k = 0 then 7 else if k = 2 then
    if r.val % 3 ≠ 2 then 3 else if r.val % 5 ≠ 1 ∧ r.val % 5 ≠ 2 then 5 else 13
  else 1

def B (k : K) (r : R) : Int :=
  if k = 0 then
    if r.val % 2 = 0 then 11 else if r.val % 3 = 2 then 4 else 6
  else if k = 1 then
    if r.val % 3 ≠ 1 ∧ r.val % 5 ≠ 4 then 1
    else if r.val % 3 ≠ 2 ∧ r.val % 5 ≠ 1 then 3 else 5
  else if k = 2 then 5
  else if r.val % 3 ≠ 2 then 3 else 5

def localVec (k : K) (r : R) (d low : Int) (i j : Nat) : V :=
  (d-A k r-B k r-(low-(i:Int)-(j:Int)), A k r-(i:Int), B k r-(j:Int))

-- Ordered bulk b followed by bulk f(b); coordinates in cyclic order b,f,g.
def direct (k : K) (r : R) (d : Int) (l : K) (s : R) (e : Int) : V :=
  (d-A k r-B k r-B l s, A k r-(e-A l s-B l s), B k r-A l s)

def Primitive (v : V) : Prop := ∀ p : Nat, 2≤p →
  ¬ ((p:Int) ∣ v.1 ∧ (p:Int) ∣ v.2.1 ∧ (p:Int) ∣ v.2.2)
def ModOK (v : V) (m : Int) : Prop :=
  ¬ (v.1%m=0 ∧ v.2.1%m=0 ∧ v.2.2%m=0)
def Cert (v : V) (g : Nat) : Prop :=
  g∣60 ∧ ModOK v 2 ∧ ModOK v 3 ∧ ModOK v 5
instance (v : V) (g : Nat) : Decidable (Cert v g) := by unfold Cert ModOK; infer_instance

def LocalCert (k : K) (r : R) (low : Int) (i j : Nat) : Prop :=
  let v  := localVec k r r.val low i j
  Cert v (Int.gcd v.2.1 v.2.2)
instance (k : K) (r : R) (low : Int) (i j : Nat) : Decidable (LocalCert k r low i j) := by
  unfold LocalCert; infer_instance

def DirectCert (k : K) (r : R) (l : K) (s : R) : Prop :=
  let v := direct k r r.val l s s.val
  Cert v v.2.2.natAbs
instance (k : K) (r : R) (l : K) (s : R) : Decidable (DirectCert k r l s) := by
  unfold DirectCert; infer_instance

theorem divisor60 (p : Nat) (hp : 2≤p) (h : p∣60) : 2∣p ∨ 3∣p ∨ 5∣p := by
  have hle : p≤60 := Nat.le_of_dvd (by decide) h
  have fincheck : ∀ q : Fin 61, 2≤q.val → q.val∣60 → 2∣q.val ∨ 3∣q.val ∨ 5∣q.val := by decide
  exact fincheck ⟨p, by omega⟩ hp h

def SameMods (v w : V) : Prop := ∀ m : Int, m=2 ∨ m=3 ∨ m=5 →
  v.1%m=w.1%m ∧ v.2.1%m=w.2.1%m ∧ v.2.2%m=w.2.2%m

theorem mod_contradiction {v w : V} {p m : Nat} (h : ModOK w (m:Int))
    (he : v.1%(m:Int)=w.1%(m:Int) ∧ v.2.1%(m:Int)=w.2.1%(m:Int) ∧ v.2.2%(m:Int)=w.2.2%(m:Int))
    (hmp : m∣p) (hd : (p:Int)∣v.1 ∧ (p:Int)∣v.2.1 ∧ (p:Int)∣v.2.2) : False := by
  have hcast : (m:Int)∣(p:Int) := Int.natCast_dvd_natCast.mpr hmp
  apply h
  exact ⟨he.1.symm.trans (Int.emod_eq_zero_of_dvd (Int.dvd_trans hcast hd.1)),
         he.2.1.symm.trans (Int.emod_eq_zero_of_dvd (Int.dvd_trans hcast hd.2.1)),
         he.2.2.symm.trans (Int.emod_eq_zero_of_dvd (Int.dvd_trans hcast hd.2.2))⟩

theorem cert_lift {v w : V} {g : Nat} (hc : Cert w g) (hm : SameMods v w)
    (hg : ∀ p : Nat, ((p:Int)∣v.1 ∧ (p:Int)∣v.2.1 ∧ (p:Int)∣v.2.2) → p∣g) : Primitive v := by
  intro p hp hd
  rcases divisor60 p hp (Nat.dvd_trans (hg p hd) hc.1) with h2|h3|h5
  · exact mod_contradiction hc.2.1 (hm 2 (by decide)) h2 hd
  · exact mod_contradiction hc.2.2.1 (hm 3 (by decide)) h3 hd
  · exact mod_contradiction hc.2.2.2 (hm 5 (by decide)) h5 hd

theorem local_lift (k : K) (d : Nat) (low : Int) (i j : Nat)
    (h : LocalCert k (residue d) low i j) : Primitive (localVec k (residue d) d low i j) := by
  apply cert_lift h
  · intro m hm
    rcases hm with hm|hm|hm <;> subst m <;> simp [localVec, residue] <;> omega
  · intro p hd
    have hy := Int.natAbs_dvd_natAbs.mpr hd.2.1
    have hz := Int.natAbs_dvd_natAbs.mpr hd.2.2
    rw [Int.natAbs_natCast] at hy hz
    exact Nat.dvd_gcd hy hz

theorem direct_lift (k l : K) (d e : Nat)
    (h : DirectCert k (residue d) l (residue e)) :
    Primitive (direct k (residue d) d l (residue e) e) := by
  apply cert_lift h
  · intro m hm
    rcases hm with hm|hm|hm <;> subst m <;> simp [direct, residue] <;> omega
  · intro p hd
    have hz := Int.natAbs_dvd_natAbs.mpr hd.2.2
    rw [Int.natAbs_natCast] at hz
    exact hz

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pairs_table : ∀ k : K, ∀ r : R, valid k r → ∀ i j : Fin 3,
    i.val=0 ∨ j.val=0 → LocalCert k r 2 i.val j.val := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem bulk_leaf_table : ∀ k : K, ∀ r : R, valid k r → LocalCert k r 1 0 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem even_base_leaf_table : ∀ r : R, r.val%2=0 → ∀ i j : Fin 2,
    i.val+j.val≤1 → LocalCert 0 r 1 i.val j.val := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem base_base_table : ∀ r s : R, DirectCert 0 r 0 s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_base_table : ∀ r s : R, r.val%2=0 → DirectCert 1 r 0 s ∧ DirectCert 0 s 1 r := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem small_small_table : ∀ r s : R, r.val%2=0 → s.val%2=0 → B 1 r≠1 → DirectCert 1 r 1 s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem repair_table : ∀ r s : R, r.val%2=0 → s.val%2=0 → B 1 r=1 → DirectCert 1 r 2 s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem repair_base_table : ∀ r s : R, r.val%2=0 → DirectCert 2 r 0 s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem triangle_table : ∀ r s : R, valid 3 r → valid 3 s → DirectCert 3 r 3 s := by decide

theorem valid_even (k : K) (d : Nat) (h : d%2=0) (hk : k≠3) : valid k (residue d) := by
  right; constructor
  · simp [residue]; omega
  · exact Or.inl hk

theorem triangle_valid (d : Nat) (hl : 14≤d) (hu : d≤24) (h : d%2=0) : valid 3 (residue d) := by
  right; constructor
  · simp [residue]; omega
  · right; simp [residue]; omega

-- Literal all-degree arithmetic conclusions, no modular surrogate.
theorem pair_safe (k : K) (d : Nat) (h : valid k (residue d)) (i j : Fin 3)
    (hij : i.val=0 ∨ j.val=0) : Primitive (localVec k (residue d) d 2 i.val j.val) :=
  local_lift k d 2 i.val j.val (pairs_table k (residue d) h i j hij)

theorem bulk_leaf_safe (k : K) (d : Nat) (h : valid k (residue d)) :
    Primitive (localVec k (residue d) d 1 0 0) := local_lift k d 1 0 0 (bulk_leaf_table k (residue d) h)

theorem even_base_leaf_safe (d : Nat) (h : d%2=0) (i j : Fin 2) (hij : i.val+j.val≤1) :
    Primitive (localVec 0 (residue d) d 1 i.val j.val) := by
  apply local_lift
  apply even_base_leaf_table
  · simp [residue]; omega
  · exact hij

theorem base_direct (d e : Nat) : Primitive (direct 0 (residue d) d 0 (residue e) e) :=
  direct_lift 0 0 d e (base_base_table (residue d) (residue e))

theorem small_direct (d e : Nat) (h : d%2=0) :
    Primitive (direct 1 (residue d) d 0 (residue e) e) ∧
    Primitive (direct 0 (residue e) e 1 (residue d) d) := by
  have hr : (residue d).val%2=0 := by simp [residue]; omega
  obtain ⟨h1,h2⟩ := small_base_table (residue d) (residue e) hr
  exact ⟨direct_lift 1 0 d e h1,direct_lift 0 1 e d h2⟩

theorem small_small_direct (d e : Nat) (hd : d%2=0) (he : e%2=0)
    (h : B 1 (residue d)≠1) : Primitive (direct 1 (residue d) d 1 (residue e) e) := by
  apply direct_lift; apply small_small_table
  · simp [residue]; omega
  · simp [residue]; omega
  · exact h

theorem center_repair_direct (d e : Nat) (hd : d%2=0) (he : e%2=0)
    (h : B 1 (residue d)=1) : Primitive (direct 1 (residue d) d 2 (residue e) e) := by
  apply direct_lift; apply repair_table
  · simp [residue]; omega
  · simp [residue]; omega
  · exact h

theorem repair_forward_direct (d e : Nat) (hd : d%2=0) : Primitive (direct 2 (residue d) d 0 (residue e) e) := by
  apply direct_lift; apply repair_base_table; simp [residue]; omega

theorem triangle_direct (d e : Nat) (hd : valid 3 (residue d)) (he : valid 3 (residue e)) :
    Primitive (direct 3 (residue d) d 3 (residue e) e) := direct_lift 3 3 d e (triangle_table _ _ hd he)

-- The quota-13 repair is only selected at degrees at least 26.
theorem repair_quota (d : Nat) (hd : d%2=0) (hmin : 14≤d) :
    (1≤A 2 (residue d) ∧ A 2 (residue d)≤5) ∨ (A 2 (residue d)=13 ∧ 26≤d) := by
  unfold A residue
  simp only [show (2:K)≠0 by decide, ite_false, ite_true]
  split
  · omega
  · split
    · omega
    · right; omega

#print axioms pair_safe
#print axioms bulk_leaf_safe
#print axioms even_base_leaf_safe
#print axioms base_direct
#print axioms small_direct
#print axioms small_small_direct
#print axioms center_repair_direct
#print axioms repair_forward_direct
#print axioms triangle_direct
#print axioms triangle_valid
#print axioms repair_quota
end AdaptiveReciprocal54
