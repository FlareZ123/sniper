import Std
namespace UnreservedReciprocal54
abbrev R := Fin 30
abbrev V := Int × Int × Int
abbrev K := Fin 6
-- N, S/E1, O, E3, E5, J (old B=5; only parity used for J/E).
def residue (d : Nat) : R := ⟨d % 30, by omega⟩
def a (k : K) (_r : R) : Int :=
  if k=0 then 7 else if k=1 then 1 else if k=2 then 2 else if k=3 then 3 else 5

def b (k : K) (r : R) : Int :=
  if k=0 then (if r.val%2=0 then 11 else if r.val%3=2 then 4 else 6)
  else if k=1 then (if r.val%3≠1 ∧ r.val%5≠4 then 1 else if r.val%3≠2 ∧ r.val%5≠1 then 3 else 5)
  else if k=2 then (if r.val%3=1 then 3 else 1)
  else if k=3 then 1
  else if k=4 then (if r.val%3=1 then 3 else if r.val%5=2 then 13 else 1)
  else 5

def valid (k : K) (r : R) : Prop :=
  k=0 ∨ (k=2 ∧ r.val%2=1) ∨ (r.val%2=0 ∧ (k=1 ∨ (k=3 ∧ r.val%3≠2) ∨ k=4))
instance (k : K) (r : R) : Decidable (valid k r) := by unfold valid; infer_instance

def localVec (d A B low i j : Int) : V := (d-A-B-(low-i-j), A-i, B-j)
def direct (d A B e C D : Int) : V := (d-A-B-D,A-(e-C-D),B-C)
def Primitive (v : V) : Prop := ∀ p : Nat, 2≤p → ¬ ((p:Int) ∣ v.1 ∧ (p:Int) ∣ v.2.1 ∧ (p:Int) ∣ v.2.2)
def ModOK (v : V) (m : Int) : Prop := ¬ (v.1%m=0 ∧ v.2.1%m=0 ∧ v.2.2%m=0)
def Cert (v : V) (g : Nat) : Prop := g∣360 ∧ ModOK v 2 ∧ ModOK v 3 ∧ ModOK v 5
instance (v : V) (g : Nat) : Decidable (Cert v g) := by unfold Cert ModOK; infer_instance

def LC (k : K) (r : R) (low i j : Int) : Prop :=
  let v := localVec r.val (a k r) (b k r) low i j
  Cert v (Int.gcd v.2.1 v.2.2)
instance (k : K) (r : R) (low i j : Int) : Decidable (LC k r low i j) := by unfold LC; infer_instance

def DC (k : K) (r : R) (l : K) (s : R) : Prop :=
  let v := direct r.val (a k r) (b k r) s.val (a l s) (b l s)
  Cert v v.2.2.natAbs
instance (k : K) (r : R) (l : K) (s : R) : Decidable (DC k r l s) := by unfold DC; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem divisor360 (p : Nat) (hp : 2≤p) (h : p∣360) : 2∣p ∨ 3∣p ∨ 5∣p := by
  have hle : p≤360 := Nat.le_of_dvd (by decide) h
  have hc : ∀ q : Fin 361, 2≤q.val → q.val∣360 → 2∣q.val ∨ 3∣q.val ∨ 5∣q.val := by decide
  exact hc ⟨p, by omega⟩ hp h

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
  rcases divisor360 p hp (Nat.dvd_trans (hg p hd) hc.1) with h2|h3|h5
  · exact mod_contradiction hc.2.1 (hm 2 (by decide)) h2 hd
  · exact mod_contradiction hc.2.2.1 (hm 3 (by decide)) h3 hd
  · exact mod_contradiction hc.2.2.2 (hm 5 (by decide)) h5 hd

theorem local_lift (k : K) (d : Nat) (low i j : Int) (h : LC k (residue d) low i j) :
    Primitive (localVec d (a k (residue d)) (b k (residue d)) low i j) := by
  apply cert_lift h
  · intro m hm
    rcases hm with hm|hm|hm <;> subst m <;> simp [localVec, residue] <;> omega
  · intro p hd
    exact Int.dvd_gcd hd.2.1 hd.2.2

theorem direct_lift (k l : K) (d e : Nat) (h : DC k (residue d) l (residue e)) :
    Primitive (direct d (a k (residue d)) (b k (residue d)) e (a l (residue e)) (b l (residue e))) := by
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
    i.val=0 ∨ j.val=0 → LC k r 2 i.val j.val := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem leaf_table : ∀ k : K, ∀ r : R, valid k r → LC k r 1 0 0 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem N_to_new_table : ∀ k : K, ∀ r s : R, valid k s → k≠0 → DC 0 r k s := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem S_to_O_table : ∀ r s : R, r.val%2=0 → s.val%2=1 → DC 1 r 2 s := by decide

theorem pair_safe (k : K) (d : Nat) (h : valid k (residue d)) (i j : Fin 3)
    (hij : i.val=0 ∨ j.val=0) : Primitive (localVec d (a k (residue d)) (b k (residue d)) 2 i.val j.val) :=
  local_lift k d 2 i.val j.val (pairs_table k (residue d) h i j hij)
theorem bulk_leaf_safe (k : K) (d : Nat) (h : valid k (residue d)) :
    Primitive (localVec d (a k (residue d)) (b k (residue d)) 1 0 0) := local_lift k d 1 0 0 (leaf_table k _ h)
theorem N_to_new (k : K) (d e : Nat) (h : valid k (residue e)) (hk : k≠0) :
    Primitive (direct d (a 0 (residue d)) (b 0 (residue d)) e (a k (residue e)) (b k (residue e))) :=
  direct_lift 0 k d e (N_to_new_table k _ _ h hk)
theorem S_to_O (d e : Nat) (hd : d%2=0) (he : e%2=1) :
    Primitive (direct d (a 1 (residue d)) (b 1 (residue d)) e (a 2 (residue e)) (b 2 (residue e))) := by
  apply direct_lift
  apply S_to_O_table <;> simp [residue] <;> omega

-- A common divisor >=2 cannot divide a unit.
theorem no_unit (p : Nat) (hp : 2≤p) (h : (p:Int)∣(1:Int)) : False := by
  have hn := Int.natCast_dvd_natCast.mp h
  have hle := Nat.le_of_dvd (by decide : 0<1) hn
  omega

theorem unit_coord (v : V) (h : v.2.2=1 ∨ v.2.2= -1) : Primitive v := by
  intro p hp hd
  apply no_unit p hp
  rcases h with h|h
  · simpa [h] using hd.2.2
  · have hh := hd.2.2
    rw [h] at hh
    exact Int.dvd_neg.mp (by simpa using hh)

-- If the shared difference is ±2 or ±4, an odd first coordinate suffices.
theorem even_edge (d A B e C D : Int) (hd : d%2=0) (ha : A%2=1)
    (hb : B%2=1) (hD : D%2=1) (hc : B-C=2 ∨ B-C= -2 ∨ B-C=4 ∨ B-C= -4) :
    Primitive (direct d A B e C D) := by
  intro p hp h
  have hz : (p:Int)∣(B-C) := h.2.2
  have hn : p∣4 := by
    have h' := Int.natAbs_dvd_natAbs.mpr hz
    rw [Int.natAbs_natCast] at h'
    rcases hc with h0|h0|h0|h0 <;> rw [h0] at h' <;> simp at h'
    · exact Nat.dvd_trans h' (by decide)
    · exact Nat.dvd_trans h' (by decide)
    · exact h'
    · exact h'
  have hle := Nat.le_of_dvd (by decide : 0<4) hn
  have hp2 : 2∣p := by
    have hc : ∀ q : Fin 5, 2≤q.val → q.val∣4 → 2∣q.val := by decide
    exact hc ⟨p, by omega⟩ hp hn
  have htwo : (2:Int)∣(p:Int) := Int.natCast_dvd_natCast.mpr hp2
  have hh := Int.emod_eq_zero_of_dvd (Int.dvd_trans htwo h.1)
  simp [direct] at hh
  omega

-- Symbolic J' profile: B=1; all localVec pairs reduce to units or coprimality.
def repairA (d : Int) : Int :=
  if (d-2)%3≠0 then 3 else if (d-2)%5≠0 then 5
  else if (d-2)%4=0 then (d-2)/2+1 else (d-2)/2+2

-- State the exact two divisibility obligations without relying on a library gcd convention.
def NoCommon (a b : Int) : Prop := ∀ p : Nat, 2≤p → ¬ ((p:Int)∣a ∧ (p:Int)∣b)

theorem repair_local (d A : Int) (h : NoCommon A (d-2)) (i j : Fin 3)
    (hij : i.val=0 ∨ j.val=0) : Primitive (localVec d A 1 2 i.val j.val) := by
  intro p hp hpv
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 := by omega
  rcases hj with hj|hj|hj
  · apply no_unit p hp
    have h' := hpv.2.2
    simp [localVec, hj] at h'
    exact h'
  · have hi : i.val=0 := by omega
    apply h p hp
    have hx := hpv.1
    have hy := hpv.2.1
    simp [localVec, hi, hj] at hx hy
    exact ⟨hy, by have h' := Int.dvd_add hx hy; rw [show (d-A-1-1)+A = d-2 by omega] at h'; exact h'⟩
  · apply no_unit p hp
    have h' := hpv.2.2
    simp [localVec, hj] at h'
    exact Int.dvd_neg.mp (by simpa using h')

theorem repair_leaf (d A : Int) : Primitive (localVec d A 1 1 0 0) := by
  intro p hp h
  apply no_unit p hp
  simpa [localVec] using h.2.2

theorem repair_center (c d A : Int) (h : NoCommon (A-1) (d-3)) :
    Primitive (direct c 1 1 d A 1) := by
  intro p hp hd
  apply h p hp
  have hz : (p:Int)∣(1-A) := hd.2.2
  have hy : (p:Int)∣(1-(d-A-1)) := hd.2.1
  exact ⟨by have hh := Int.dvd_neg.mpr hz; rw [show -(1-A)=A-1 by omega] at hh; exact hh,
    by have hh := Int.dvd_add hz hy; have hh' := Int.dvd_neg.mpr hh; rw [show -((1-A)+(1-(d-A-1)))=d-3 by omega] at hh'; exact hh'⟩

-- Exact capacity gate for unbounded branch of J'.
theorem repair_bounds (d : Int) (hd : d%2=0) (hmin : 12≤d) :
    (repairA d=3 ∨ repairA d=5) ∨ (32≤d ∧ 1≤repairA d ∧ repairA d≤d-13) := by
  unfold repairA
  split
  · omega
  · split
    · omega
    · split <;> omega

theorem repair_odd (d : Int) (hd : d%2=0) : (repairA d)%2=1 := by
  unfold repairA
  split
  · omega
  · split
    · omega
    · split <;> omega

-- Small integer divisors, proved by bounded ordinary decide.
theorem div4_even (p : Nat) (hp : 2≤p) (h : (p:Int)∣(4:Int)) : (2:Int)∣(p:Int) := by
  have hn : p∣4 := Int.natCast_dvd_natCast.mp h
  have hle := Nat.le_of_dvd (by decide : 0<4) hn
  have hc : ∀ q : Fin 5, 2≤q.val → q.val∣4 → 2∣q.val := by decide
  exact Int.natCast_dvd_natCast.mpr (hc ⟨p, by omega⟩ hp hn)
theorem div3_eq (p : Nat) (hp : 2≤p) (h : (p:Int)∣(3:Int)) : p=3 := by
  have hn : p∣3 := Int.natCast_dvd_natCast.mp h
  have hle := Nat.le_of_dvd (by decide : 0<3) hn
  have hc : ∀ q : Fin 4, 2≤q.val → q.val∣3 → q.val=3 := by decide
  exact hc ⟨p, by omega⟩ hp hn
theorem div5_eq (p : Nat) (hp : 2≤p) (h : (p:Int)∣(5:Int)) : p=5 := by
  have hn : p∣5 := Int.natCast_dvd_natCast.mp h
  have hle := Nat.le_of_dvd (by decide : 0<5) hn
  have hc : ∀ q : Fin 6, 2≤q.val → q.val∣5 → q.val=5 := by decide
  exact hc ⟨p, by omega⟩ hp hn

theorem repair_coprime (d : Int) (hd : d%2=0) : NoCommon (repairA d) (d-2) := by
  intro p hp h
  unfold repairA at h
  split at h
  · rename_i h3
    have he := div3_eq p hp h.1
    subst p
    exact h3 (Int.emod_eq_zero_of_dvd h.2)
  · rename_i h3
    split at h
    · rename_i h5
      have he := div5_eq p hp h.1
      subst p
      exact h5 (Int.emod_eq_zero_of_dvd h.2)
    · rename_i h5
      split at h
      · rename_i h4
        have hx := Int.dvd_mul_of_dvd_right (b:=2) h.1
        have hh := Int.dvd_sub hx h.2
        rw [show 2*((d-2)/2+1)-(d-2)=2 by omega] at hh
        have hfour : (p:Int)∣(4:Int) := Int.dvd_trans hh (by decide)
        have htwo := Int.emod_eq_zero_of_dvd (Int.dvd_trans (div4_even p hp hfour) h.1)
        omega
      · rename_i h4
        have hx := Int.dvd_mul_of_dvd_right (b:=2) h.1
        have hh := Int.dvd_sub hx h.2
        rw [show 2*((d-2)/2+2)-(d-2)=4 by omega] at hh
        have htwo := Int.emod_eq_zero_of_dvd (Int.dvd_trans (div4_even p hp hh) h.1)
        omega

theorem repair_center_coprime (d : Int) (hd : d%2=0) : NoCommon (repairA d-1) (d-3) := by
  intro p hp h
  unfold repairA at h
  split at h
  · have hh : (p:Int)∣(4:Int) := Int.dvd_trans h.1 (by decide)
    have he := Int.emod_eq_zero_of_dvd (Int.dvd_trans (div4_even p hp hh) h.2)
    omega
  · rename_i h3
    split at h
    · have hh : (p:Int)∣(4:Int) := h.1
      have he := Int.emod_eq_zero_of_dvd (Int.dvd_trans (div4_even p hp hh) h.2)
      omega
    · rename_i h5
      split at h
      · rename_i h4
        have hx := Int.dvd_mul_of_dvd_right (b:=2) h.1
        have hh := Int.dvd_sub hx h.2
        rw [show 2*((d-2)/2+1-1)-(d-3)=1 by omega] at hh
        exact no_unit p hp hh
      · rename_i h4
        have hx := Int.dvd_mul_of_dvd_right (b:=2) h.1
        have hh := Int.dvd_sub hx h.2
        rw [show 2*((d-2)/2+2-1)-(d-3)=3 by omega] at hh
        have he := div3_eq p hp hh
        subst p
        have he := Int.emod_eq_zero_of_dvd h.2
        omega

-- Residual B capacity when unreservable even U has B=13.
theorem E5_capacity (d C q delta : Int) (hd : d%2=0) (hmin : 18≤d)
    (_hm3 : d%3≠1) (hm5 : d%5=2) (hq : 0≤q ∧ q≤1)
    (hdelta : 0≤delta ∧ 6*delta≤C) (hdeg : d=6+C+q+delta) : 13≤C := by omega

#print axioms pair_safe
#print axioms bulk_leaf_safe
#print axioms N_to_new
#print axioms S_to_O
#print axioms unit_coord
#print axioms even_edge
#print axioms repair_local
#print axioms repair_leaf
#print axioms repair_center
#print axioms repair_bounds
#print axioms repair_odd
#print axioms repair_coprime
#print axioms repair_center_coprime
#print axioms E5_capacity
end UnreservedReciprocal54
