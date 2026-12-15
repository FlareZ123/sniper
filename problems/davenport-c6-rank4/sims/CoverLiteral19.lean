import CoverShapes19
import OriginalDavenport42
open Lean.Grind

/-! Relate the occurrence model to the original coordinatewise CRT group.
No choice of an ordering, distinctness assumption or multiset-to-set
conversion is used. -/
namespace DavenportLiteral19
open DavenportCover19 DavenportTags19 DavenportMask19 DavenportShapes19 DavenportCoefficient117 DavenportExact42

def encode4 (a b c d : Fin 2) : B := BitVec.ofNat 4 (a.val+2*b.val+4*c.val+8*d.val)
def encodeBin (v : Vec 2) : B := encode4 (v 0) (v 1) (v 2) (v 3)
def decodeBin (b : B) : Vec 2 := fun k => if b.getLsbD k.val then 1 else 0

theorem encode4_bits : ∀ a b c d : Fin 2,
    (encode4 a b c d).getLsbD 0 = (a==1) ∧
    (encode4 a b c d).getLsbD 1 = (b==1) ∧
    (encode4 a b c d).getLsbD 2 = (c==1) ∧
    (encode4 a b c d).getLsbD 3 = (d==1) := by decide

theorem encodeBin_bit (v : Vec 2) (k : Fin 4) : (encodeBin v).getLsbD k.val = (v k==1) := by
  have h := encode4_bits (v 0) (v 1) (v 2) (v 3)
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases hk with h0|h1|h2|h3
  · subst k; exact h.1
  · subst k; exact h.2.1
  · subst k; exact h.2.2.1
  · subst k; exact h.2.2.2

theorem decode_encode (v : Vec 2) : decodeBin (encodeBin v) = v := by
  funext k
  unfold decodeBin
  rw [encodeBin_bit]
  have h : ∀ x : Fin 2, (if x==1 then 1 else 0) = x := by decide
  exact h (v k)

theorem encode_decode : ∀ b : B, encodeBin (decodeBin b)=b := by decide

def encodeEntry (v : CRTVec) : Entry := ⟨encodeBin v.1,v.2,false⟩

theorem bit_parity_add (a : Fin 2) (n : Nat) : ((a==1) ^^ decide (n%2=1)) = decide ((a.val+n)%2=1) := by
  have ha : a=0 ∨ a=1 := by omega
  rcases ha with h|h <;> subst a
  · simp
  · by_cases hn : n%2=1
    · have h' : ¬ (1+n)%2=1 := by omega
      simp [hn,h']
    · have h' : (1+n)%2=1 := by omega
      simp [hn,h']

theorem sumB_coord (xs : List CRTVec) (k : Fin 4) :
    (sumB (xs.map encodeEntry)).getLsbD k.val = decide (coordSum (xs.map Prod.fst) k % 2 = 1) := by
  induction xs with
  | nil => simp [sumB,coordSum]
  | cons a xs ih =>
    simp only [List.map_cons,sumB,encodeEntry,BitVec.getLsbD_xor,encodeBin_bit,ih,coordSum,List.sum_cons]
    exact bit_parity_add (a.1 k) _

theorem sumY_coord (xs : List CRTVec) (k : Fin 4) :
    (sumY (xs.map encodeEntry) k).val = coordSum (xs.map Prod.snd) k % 5 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons,sumY,encodeEntry,addV,Fin.val_add,coordSum,List.sum_cons] at ih ⊢
    rw [ih]
    omega

theorem all_bits_zero : ∀ b : B, (∀ k : Fin 4, b.getLsbD k.val=false) → b=0 := by decide

theorem sumB_zero_iff (xs : List CRTVec) : sumB (xs.map encodeEntry)=0 ↔ zeroSum (xs.map Prod.fst) := by
  constructor
  · intro h k
    have hb := sumB_coord xs k
    rw [h] at hb
    have hz : (0:B).getLsbD k.val=false := by simp
    rw [hz] at hb
    have hn : ¬ coordSum (xs.map Prod.fst) k%2=1 := by simpa using hb.symm
    omega
  · intro h
    apply all_bits_zero
    intro k
    rw [sumB_coord,h k]
    decide

theorem sumY_zero_iff (xs : List CRTVec) : sumY (xs.map encodeEntry)=zeroV ↔ zeroSum (xs.map Prod.snd) := by
  constructor
  · intro h k
    rw [←sumY_coord,h]
    rfl
  · intro h
    funext k
    apply Fin.ext
    rw [sumY_coord,h k]
    rfl

theorem encoded_zero_iff (xs : List CRTVec) :
    (sumB (xs.map encodeEntry)=0 ∧ sumY (xs.map encodeEntry)=zeroV) ↔ zeroSumCRT xs := by
  exact and_congr (sumB_zero_iff xs) (sumY_zero_iff xs)

theorem encoded_zsf_of_atom_tail (a : CRTVec) (xs : List CRTVec) (ha : atomCRT (a::xs)) :
    ZeroSumFree (xs.map encodeEntry) := by
  intro us hs hn hb hy
  obtain ⟨vs,hvs,he⟩ := List.sublist_map_iff.mp hs
  have hv : vs≠[] := by
    intro hnil; subst vs; exact hn (by simpa using he.symm)
  have hz : zeroSumCRT vs := (encoded_zero_iff vs).mp ⟨he ▸ hb,he ▸ hy⟩
  have heq := ha.2.2 vs (hvs.cons a) hv hz
  have hlen := hvs.length_le
  rw [heq,List.length_cons] at hlen
  omega

-- The XOR of the odd-support mask equals the sum of all binary columns.
def maskXorOn (ls : List Nat) (s : Nat) : B :=
  match ls with
  | [] => 0
  | i::is => (if s.testBit i then BitVec.ofNat 4 (i+1) else 0) ^^^ maskXorOn is s

def maskXor (s : Nat) : B := maskXorOn (List.range 15) s

theorem xor_distribute_flags : ∀ (a b c : B) (s t : Bool),
    (if s ^^ t then a else 0) ^^^ (b ^^^ c) =
      ((if s then a else 0) ^^^ b) ^^^ ((if t then a else 0) ^^^ c) := by decide

theorem maskXorOn_add (ls : List Nat) (s t : Nat) :
    maskXorOn ls (s ^^^ t)=maskXorOn ls s ^^^ maskXorOn ls t := by
  induction ls with
  | nil => simp [maskXorOn]
  | cons i is ih =>
    simp only [maskXorOn,Nat.testBit_xor,ih]
    exact xor_distribute_flags _ _ _ _ _

theorem maskXor_add (s t : Nat) : maskXor (s ^^^ t)=maskXor s ^^^ maskXor t := maskXorOn_add _ _ _
theorem maskXor_oneHot : ∀ b : B, maskXor (oneHot b)=b := by decide
theorem maskXor_row : ∀ a : B, maskXor (rowMask a)=0 := by decide
theorem maskXor_plane : ∀ p ∈ planes, maskXor (planeFull p)=0 := by decide

theorem maskXor_oddMask (ts : List Entry) : maskXor (oddMask ts)=sumB ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih => rw [oddMask,maskXor_add,maskXor_oneHot,ih,sumB]

theorem head_A (t : Entry) (ts : List Entry) (hz : sumB (t::ts)=0)
    (a h : B) (hm : oddMask ts=aSupport a h) : t.bin=h := by
  have he := maskXor_oddMask ts
  rw [hm,aSupport,maskXor_add,maskXor_row,maskXor_oneHot] at he
  have he' : h=sumB ts := by simpa using he
  rw [sumB,←he'] at hz
  exact BitVec.xor_eq_zero_iff.mp hz

theorem head_B (t : Entry) (ts : List Entry) (hz : sumB (t::ts)=0)
    (p : Nat) (hp : p∈planes) (h : B) (hm : oddMask ts=bSupport p h) : t.bin=h := by
  have he := maskXor_oddMask ts
  rw [hm,bSupport,maskXor_add,maskXor_plane p hp,maskXor_oneHot] at he
  have he' : h=sumB ts := by simpa using he
  rw [sumB,←he'] at hz
  exact BitVec.xor_eq_zero_iff.mp hz

-- The full atom has every permitted binary fiber odd and positive.
def AtomFamilyA (ts : List Entry) : Prop :=
  ∃ a : B, a≠0 ∧ ∀ v : B, if dot a v then countB v ts%2=1 else countB v ts=0

def AtomFamilyB (ts : List Entry) : Prop :=
  ∃ p ∈ planes, ∀ v : B, if v=0 ∨ p.testBit (v.toNat-1)=true then countB v ts=0 else countB v ts%2=1

theorem atomA_of_tail (t : Entry) (ts : List Entry) (hz : sumB (t::ts)=0)
    (hA : FamilyA ts) : AtomFamilyA (t::ts) := by
  obtain ⟨a,h,ha,hh,hm,hforbid⟩ := hA
  have ht := head_A t ts hz a h hm
  have hfull : oddMask (t::ts)=rowMask a := by
    rw [oddMask,ht,hm,aSupport,←Nat.xor_assoc,Nat.xor_comm (oneHot h) (rowMask a),Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
  refine ⟨a,ha,?_⟩
  intro v
  cases hd : dot a v with
  | false =>
    have hne : t.bin≠v := by intro he; rw [ht] at he; rw [he,hd] at hh; contradiction
    rw [countB_cons,ite_eq_right hne,Nat.add_zero]
    exact hforbid v hd
  | true =>
    simp only [hd,ite_true]
    have hv := dot_nonzero a v hd
    have hb := oddMask_bit_type (t::ts) v hv
    rw [hfull,rowMask_bit_type a v hv,hd] at hb
    exact of_decide_eq_true hb.symm

theorem atomB_of_tail (t : Entry) (ts : List Entry) (hz : sumB (t::ts)=0)
    (hB : FamilyB ts) : AtomFamilyB (t::ts) := by
  obtain ⟨p,hp,h,hh,hph,hm,hzero,hforbid⟩ := hB
  have ht := head_B t ts hz p hp h hm
  have hfull : oddMask (t::ts)=planeFull p := by
    rw [oddMask,ht,hm,bSupport,←Nat.xor_assoc,Nat.xor_comm (oneHot h) (planeFull p),Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
  refine ⟨p,hp,?_⟩
  intro v
  by_cases hv : v=0
  · subst v; change countB 0 (t::ts)=0
    rw [countB_cons,ht,ite_eq_right hh,hzero,Nat.add_zero]
  · cases hvp : p.testBit (v.toNat-1) with
    | true =>
      have hne : t.bin≠v := by intro he; rw [ht] at he; rw [he,hvp] at hph; contradiction
      simp [hvp,countB_cons,hne,hforbid v hv hvp]
    | false =>
      simp only [hv,hvp,or_false,false_or,ite_false,Bool.false_eq_true]
      obtain ⟨i,hi,_⟩ := index_roundtrip v hv
      have hf : (32767:Nat).testBit (v.toNat-1)=true := by rw [←hi,full_bit]
      have hb := oddMask_bit_type (t::ts) v hv
      rw [hfull] at hb
      simp [planeFull,Nat.testBit_xor,hf,hvp] at hb
      exact hb

theorem atom38_classify (oracle : CoverageOracle) (xs : List CRTVec) (hl : xs.length=38) (ha : atomCRT xs) :
    AtomFamilyA (xs.map encodeEntry) ∨ AtomFamilyB (xs.map encodeEntry) := by
  cases xs with
  | nil => simp at hl
  | cons a xs =>
    have hz := ((encoded_zero_iff (a::xs)).mpr ha.2.1).1
    have hzs := encoded_zsf_of_atom_tail a xs ha
    have hl' : (xs.map encodeEntry).length=37 := by simp at hl ⊢; omega
    rcases classify37 oracle (xs.map encodeEntry) hzs hl' with hA|hB
    · exact Or.inl (atomA_of_tail _ _ hz hA)
    · exact Or.inr (atomB_of_tail _ _ hz hB)

#print axioms encoded_zero_iff
#print axioms encoded_zsf_of_atom_tail
#print axioms maskXor_oddMask
#print axioms atom38_classify
end DavenportLiteral19
