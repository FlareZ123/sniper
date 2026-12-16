import UniformPrime25

/- Exact semantic bridge from an all-residue bitset witness list to the
   source statement (bijection onto every positive consecutive interval).
   This is independent of the enumeration/search and does not formalize
   the 32508 certificate rows. -/
namespace UniformPrimeReview5
open UniformPrime25

def period (n : Nat) : Nat := (ps.filter (fun p => decide (p<n))).prod

theorem product_positive (xs : List Nat) (h : ∀ p ∈ xs, 0<p) : 0 < xs.prod := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
    rw [List.prod_cons]
    exact Nat.mul_pos (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem member_dvd_product (xs : List Nat) (p : Nat) (h : p∈xs) : p ∣ xs.prod := by
  induction xs with
  | nil => simp at h
  | cons q xs ih =>
    rw [List.prod_cons]
    rcases List.mem_cons.mp h with he | hm
    · subst q; exact Nat.dvd_mul_right _ _
    · exact Nat.dvd_trans (ih hm) (Nat.dvd_mul_left _ _)

theorem period_pos (n : Nat) : 0 < period n := by
  apply product_positive
  intro p hp
  have hp' := (List.mem_filter.mp hp).1
  have := (ps_properties p hp').1
  omega

theorem prime_dvd_period (n p : Nat) (hp : p∈ps) (hn : p<n) : p ∣ period n := by
  apply member_dvd_product
  exact List.mem_filter.mpr ⟨hp, decide_eq_true hn⟩

theorem ordered_edge_period (n a b i j : Nat) (hn : n≤16) (hij : i<j) (hj : j<n)
    (hab : a % period n = b % period n) :
    Nat.gcd (a+i) (a+j)=1 ↔ Nat.gcd (b+i) (b+j)=1 := by
  rw [interval_edge a i j hij, interval_edge b i j hij]
  rw [coprime_small (a+i) (j-i) (by omega) (by omega),
      coprime_small (b+i) (j-i) (by omega) (by omega)]
  have transfer (p : Nat) (hp : p∈ps) (hd : p∣(j-i)) : p ∣ (a+i) ↔ p ∣ (b+i) := by
    have hpn : p<n := by
      have := Nat.le_of_dvd (show 0<j-i by omega) hd
      omega
    have hpd := prime_dvd_period n p hp hpn
    have hs : (a+i)%period n=(b+i)%period n := by
      rw [Nat.add_mod a i, Nat.add_mod b i, hab]
    have he : (a+i)%p=(b+i)%p := by
      rw [← Nat.mod_mod_of_dvd (a+i) hpd, ← Nat.mod_mod_of_dvd (b+i) hpd, hs]
    rw [Nat.dvd_iff_mod_eq_zero, Nat.dvd_iff_mod_eq_zero, he]
  constructor <;> intro h p hp hd
  · exact fun hb => h p hp hd ((transfer p hp hd).mpr hb)
  · exact fun ha => h p hp hd ((transfer p hp hd).mp ha)

theorem edge_period (n a b : Nat) (i j : Fin n) (hn : n≤16) (hij : i≠j)
    (hab : a % period n = b % period n) :
    Nat.gcd (a+i.val) (a+j.val)=1 ↔ Nat.gcd (b+i.val) (b+j.val)=1 := by
  have hne : i.val ≠ j.val := fun h => hij (Fin.ext h)
  have hi := i.isLt
  have hj := j.isLt
  by_cases h : i.val<j.val
  · exact ordered_edge_period n a b i.val j.val hn h hj hab
  · rw [Nat.gcd_comm (a+i.val) (a+j.val),Nat.gcd_comm (b+i.val) (b+j.val)]
    exact ordered_edge_period n a b j.val i.val hn (by omega) hi hab

abbrev Edges (n : Nat) := List (Fin n × Fin n)
abbrev Perm (n : Nat) := Fin n → Fin n

def valid (es : Edges n) (a : Nat) (pi : Perm n) : Prop :=
  ∀ e∈es, Nat.gcd (a+(pi e.1).val) (a+(pi e.2).val)=1

def goodOffset (es : Edges n) (a : Nat) : Prop :=
  ∃ pi : Perm n, (Function.Injective pi ∧ Function.Surjective pi) ∧ valid es a pi

def goodLabeling (es : Edges n) (a : Nat) : Prop :=
  ∃ f : Fin n → Nat, Function.Injective f ∧
    (∀ v, a≤f v ∧ f v<a+n) ∧
    (∀ k, a≤k → k<a+n → ∃ v, f v=k) ∧
    (∀ e∈es, Nat.gcd (f e.1) (f e.2)=1)

def uniformPrime (es : Edges n) : Prop := ∀ a : Nat, 0<a → goodLabeling es a

theorem offset_iff_labeling (es : Edges n) (a : Nat) :
    goodOffset es a ↔ goodLabeling es a := by
  constructor
  · rintro ⟨pi, ⟨hinj, hsurj⟩, hvalid⟩
    refine ⟨fun v => a+(pi v).val, ?_, ?_, ?_, ?_⟩
    · intro v w h
      change a+(pi v).val=a+(pi w).val at h
      apply hinj
      apply Fin.ext
      omega
    · intro v
      change a≤a+(pi v).val ∧ a+(pi v).val<a+n
      have := (pi v).isLt
      omega
    · intro k hk hk'
      let x : Fin n := ⟨k-a, by omega⟩
      obtain ⟨v,hv⟩ := hsurj x
      refine ⟨v, ?_⟩
      change a+(pi v).val=k
      rw [hv]
      dsimp [x]
      omega
    · exact hvalid
  · rintro ⟨f,hinj,hrange,hsurj,hvalid⟩
    let pi : Perm n := fun v => ⟨f v-a, by have := hrange v; omega⟩
    have hval (v : Fin n) : a+(pi v).val=f v := by
      have := (hrange v).1
      dsimp [pi]
      omega
    refine ⟨pi, ⟨?_, ?_⟩, ?_⟩
    · intro v w h
      apply hinj
      rw [← hval v, ← hval w,h]
    · intro x
      obtain ⟨v,hv⟩ := hsurj (a+x.val) (by omega) (by have := x.isLt; omega)
      refine ⟨v, Fin.ext ?_⟩
      dsimp [pi]
      omega
    · intro e he
      rw [hval,hval]
      exact hvalid e he

theorem uniform_iff_positive_period (es : Edges n) (hn : n≤16)
    (hloop : ∀ e∈es, e.1≠e.2) :
    uniformPrime es ↔ ∀ r : Nat, r < period n → goodOffset es (r+1) := by
  constructor
  · intro h r _
    exact (offset_iff_labeling es (r+1)).mpr (h (r+1) (by omega))
  · intro h a ha
    let r := (a-1)%period n
    have hr : r<period n := Nat.mod_lt _ (period_pos n)
    have hmod : (r+1)%period n=a%period n := by
      have he : a=(a-1)+1 := by omega
      rw [he,Nat.add_mod (a-1) 1]
      dsimp [r]
      rw [Nat.add_mod ((a-1)%period n) 1, Nat.mod_mod]
    obtain ⟨pi,hbij,hgood⟩ := h r hr
    apply (offset_iff_labeling es a).mp
    refine ⟨pi,hbij,?_⟩
    intro e he
    have hne : pi e.1 ≠ pi e.2 := fun hh => hloop e he (hbij.1 hh)
    exact (edge_period n (r+1) a (pi e.1) (pi e.2) hn hne hmod).mp (hgood e he)

-- The review checker builds edge masks by literal gcd evaluations at starts
-- 1..period, then intersects for each permutation and unions over witnesses.
-- This theorem formalizes that exact set algebra independent of Python.
def maskFor (P : Nat) (mask : Fin n → Fin n → Nat) (pi : Perm n) : Edges n → Nat
  | [] => 2^P-1
  | e::es => mask (pi e.1) (pi e.2) &&& maskFor P mask pi es

def masksUnion (P : Nat) (mask : Fin n → Fin n → Nat) (es : Edges n) : List (Perm n) → Nat
  | [] => 0
  | pi::pis => maskFor P mask pi es ||| masksUnion P mask es pis

theorem maskFor_spec (P : Nat) (mask : Fin n → Fin n → Nat) (pi : Perm n)
    (es : Edges n) (r : Nat) (hr : r<P)
    (hmask : ∀ i j, (mask i j).testBit r=true ↔ Nat.gcd (r+1+i.val) (r+1+j.val)=1) :
    (maskFor P mask pi es).testBit r=true ↔ valid es (r+1) pi := by
  induction es with
  | nil => simp [maskFor, valid, Nat.testBit_two_pow_sub_one,hr]
  | cons e es ih =>
    rw [maskFor,Nat.testBit_and,Bool.and_eq_true,hmask,ih]
    simp [valid]

theorem union_spec (P : Nat) (mask : Fin n → Fin n → Nat) (es : Edges n)
    (pis : List (Perm n)) (r : Nat) (hr : r<P)
    (hmask : ∀ i j, (mask i j).testBit r=true ↔ Nat.gcd (r+1+i.val) (r+1+j.val)=1) :
    (masksUnion P mask es pis).testBit r=true ↔ ∃ pi∈pis, valid es (r+1) pi := by
  induction pis with
  | nil => simp [masksUnion]
  | cons pi pis ih =>
    rw [masksUnion,Nat.testBit_or,Bool.or_eq_true,maskFor_spec P mask pi es r hr hmask,ih]
    simp

theorem complete_certificate (es : Edges n) (hn : n≤16)
    (hloop : ∀ e∈es, e.1≠e.2) (mask : Fin n → Fin n → Nat) (pis : List (Perm n))
    (hmask : ∀ r, r<period n → ∀ i j,
      (mask i j).testBit r=true ↔ Nat.gcd (r+1+i.val) (r+1+j.val)=1)
    (hbij : ∀ pi∈pis, (Function.Injective pi ∧ Function.Surjective pi))
    (hcoverage : masksUnion (period n) mask es pis = 2^(period n)-1) : uniformPrime es := by
  apply (uniform_iff_positive_period es hn hloop).mpr
  intro r hr
  have hbit : (masksUnion (period n) mask es pis).testBit r=true := by
    rw [hcoverage,Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hr
  obtain ⟨pi,hpi,hvalid⟩ := (union_spec (period n) mask es pis r hr (hmask r hr)).mp hbit
  exact ⟨pi,hbij pi hpi,hvalid⟩

theorem exact_periods : (List.range 17).map period =
    [1,1,1,2,6,6,30,30,210,210,210,210,2310,2310,30030,30030,30030] := by decide

#print axioms product_positive
#print axioms member_dvd_product
#print axioms period_pos
#print axioms prime_dvd_period
#print axioms ordered_edge_period
#print axioms edge_period
#print axioms offset_iff_labeling
#print axioms uniform_iff_positive_period
#print axioms maskFor_spec
#print axioms union_spec
#print axioms complete_certificate
#print axioms exact_periods
end UniformPrimeReview5
