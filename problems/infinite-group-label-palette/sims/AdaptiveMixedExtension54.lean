import Std

namespace AdaptiveMixed54
abbrev C := Fin 3
abbrev R := Fin 6
abbrev Profile := C → Int
structure State where
  r : R
  a : Fin 3
  b : Fin 3
  deriving DecidableEq, Repr

def states : List State := (List.finRange 6).flatMap fun r =>
  (List.finRange 3).flatMap fun a => (List.finRange 3).map fun b => ⟨r,a,b⟩

def qa (s : State) : Nat := s.a.val+1
def qb (s : State) : Nat := s.b.val+1

def f (b : C) : C := ⟨(b.val+1)%3, by omega⟩
def g (b : C) : C := ⟨(b.val+2)%3, by omega⟩
def count (bulk : C) (s : State) (d : Int) (i : C) : Int :=
  if i=bulk then d-(qa s : Int)-(qb s : Int)
  else if i=f bulk then qa s else qb s

def base (bulk : C) (s : State) : Profile := count bulk s s.r.val
def actual (bulk : C) (s : State) (d : Nat) : Profile := count bulk s d

def hit (a i : C) : Int := if i=a then 1 else 0
def pair (a z : C) (i : C) : Int := hit a i + hit z i
def triple (a z l : C) (i : C) : Int := hit a i + hit z i + hit l i

def Primitive (P Q : Profile) : Prop :=
  ∀ p : Nat, 2≤p → ¬ ∀ i : C, (p : Int) ∣ P i-Q i
def Cert (P Q : Profile) (s : C) : Prop :=
  P s-Q s ≠ 0 ∧ -3 ≤ P s-Q s ∧ P s-Q s ≤ 3 ∧
  (∃ i : C, (P i-Q i)%2 ≠ 0) ∧ (∃ i : C, (P i-Q i)%3 ≠ 0)
instance (P Q : Profile) (s : C) : Decidable (Cert P Q s) := by unfold Cert; infer_instance

def LocalOK (bulk : C) (s : State) (Q : Profile) : Prop :=
  ∃ i : C, i≠bulk ∧ Cert (base bulk s) Q i
instance (bulk : C) (s : State) (Q : Profile) : Decidable (LocalOK bulk s Q) := by unfold LocalOK; infer_instance

def HasTwo (A : C → Prop) : Prop := ∀ x : C, ∃ y : C, A y ∧ y≠x

def Good (s : State) : Prop :=
  LocalOK 0 s (hit 0) ∧ LocalOK 0 s (pair 0 1) ∧ LocalOK 0 s (pair 0 2) ∧
  (∀ a : C, HasTwo (fun z => LocalOK 0 s (pair a z))) ∧
  ¬ (s.r.val=3 ∧ ((qa s=1 ∧ qb s=3) ∨ (qa s=3 ∧ qb s=1)))
instance (s : State) : Decidable (Good s) := by unfold Good HasTwo; infer_instance

def BothDecor (p q : State) : Prop :=
  ∀ a z : C, a≠z → ∃ l : C, LocalOK 0 p (triple a z l) ∧ LocalOK 1 q (triple a z l)
instance (p q : State) : Decidable (BothDecor p q) := by unfold BothDecor; infer_instance

-- Oriented edge is from bulk i to bulk i+1, in its cyclic colour frame.
-- d=1 means the direct skeleton edge exists; d=0 means it does not.
def Rel (p q : State) (d : Bool) : Prop :=
  Good p ∧ Good q ∧ (d=true → Cert (base 0 p) (base 1 q) 2) ∧ BothDecor p q ∧
  ¬ (d=false ∧ p.r.val%2=1 ∧ q.r.val%2=1 ∧ qb p=2 ∧ qa q=2 ∧
      qa p%2=1 ∧ qb q%2=1 ∧ (qa p=1 ∨ qb q=1))
instance (p q : State) (d : Bool) : Decidable (Rel p q d) := by unfold Rel; infer_instance

def cap (d : Bool) : Nat := if d then 3 else 2
-- New hub has bulk 2. A is marker of 0; B of 1.
-- q->z has flag h1; z->p has flag h0. Parent direct credits are h0 and h1.
def Ext (p q z : State) (h0 h1 : Bool) : Prop :=
  qa z≤cap h0 ∧ qb z≤cap h1 ∧ Rel q z h1 ∧ Rel z p h0
instance (p q z : State) (h0 h1 : Bool) : Decidable (Ext p q z h0 h1) := by unfold Ext; infer_instance

def goodStates : List State := states.filter fun s => decide (Good s)
def possible (r : R) : List State := goodStates.filter fun s => s.r=r

def checkExtend (p q : State) (d : Bool) : Bool :=
  if decide (Rel p q d) then
    (List.finRange 6).all fun r => [false,true].all fun h0 => [false,true].all fun h1 =>
      (possible r).any fun z => decide (Ext p q z h0 h1)
  else true

def checkRow (p : State) : Bool :=
  goodStates.all fun q => [false,true].all fun d => checkExtend p q d

-- Avoid unfolding a massive quantified proposition: kernel evaluate six residue rows.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_0 : (possible 0).all checkRow = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_1 : (possible 1).all checkRow = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_2 : (possible 2).all checkRow = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_3 : (possible 3).all checkRow = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_4 : (possible 4).all checkRow = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem finite_extension_5 : (possible 5).all checkRow = true := by decide

 theorem states_complete (s : State) : s ∈ states := by
  rcases s with ⟨r,a,b⟩
  simp [states]

 theorem good_mem (s : State) (h : Good s) : s ∈ goodStates := by
  simp [goodStates, states_complete s, h]

 theorem possible_mem (s : State) (h : Good s) : s ∈ possible s.r := by
  simp [possible,good_mem s h]

 theorem row_true (p : State) (hp : Good p) : checkRow p = true := by
  have h : (possible p.r).all checkRow = true := by
    have hs : ∀ r : R, r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 := by decide
    rcases hs p.r with h|h|h|h|h|h
    · rw [h]; exact finite_extension_0
    · rw [h]; exact finite_extension_1
    · rw [h]; exact finite_extension_2
    · rw [h]; exact finite_extension_3
    · rw [h]; exact finite_extension_4
    · rw [h]; exact finite_extension_5
  exact List.all_eq_true.mp h p (possible_mem p hp)

 theorem extension (p q : State) (d h0 h1 : Bool) (r : R) (h : Rel p q d) :
    ∃ z : State, z.r=r ∧ Ext p q z h0 h1 := by
  have hp := row_true p h.1
  unfold checkRow at hp
  have hq := List.all_eq_true.mp hp q (good_mem q h.2.1)
  have hd := List.all_eq_true.mp hq d (by cases d <;> simp)
  simp only [checkExtend, h, decide_true, ite_true] at hd
  have hr := List.all_eq_true.mp hd r (by simp)
  have hh0 := List.all_eq_true.mp hr h0 (by cases h0 <;> simp)
  have hh1 := List.all_eq_true.mp hh0 h1 (by cases h1 <;> simp)
  obtain ⟨z,hz,hz'⟩ := List.any_eq_true.mp hh1
  have hres : z.r=r := by simpa [possible] using (List.mem_filter.mp hz).2
  exact ⟨z,hres,of_decide_eq_true hz'⟩

-- All-parameter primitive-difference lift of the finite nonbulk/mod-6 certificate.
theorem small_divisor {p : Nat} {z : Int} (hp : 2≤p) (hne : z≠0)
    (hlo : -3≤z) (hhi : z≤3) (hd : (p : Int) ∣ z) : p=2 ∨ p=3 := by
  have hdiv := Int.natAbs_dvd_natAbs.mpr hd
  have hpos : 0 < z.natAbs := Int.natAbs_pos.mpr hne
  have hle := Nat.le_of_dvd hpos hdiv
  have habs : z.natAbs ≤ 3 := by omega
  simp at hle
  omega

theorem cert_lift {P Q X Y : Profile} {s : C} (h : Cert P Q s)
    (hs : X s-Y s=P s-Q s)
    (h2 : ∀ i, (X i-Y i)%2=(P i-Q i)%2)
    (h3 : ∀ i, (X i-Y i)%3=(P i-Q i)%3) : Primitive X Y := by
  intro p hp hdiv
  have hd := hdiv s
  rw [hs] at hd
  rcases small_divisor hp h.1 h.2.1 h.2.2.1 hd with htwo | hthree
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.1
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h2 i).symm.trans he)
  · subst p
    obtain ⟨i,hi⟩ := h.2.2.2.2
    have he := Int.emod_eq_zero_of_dvd (hdiv i)
    exact hi ((h3 i).symm.trans he)

theorem actual_nonbulk (b : C) (s : State) (d : Nat) (i : C) (h : i≠b) :
    actual b s d i=base b s i := by simp [actual,base,count,h]
theorem actual_mod2 (b : C) (s : State) (d : Nat) (i : C) (hd : d%6=s.r.val) :
    actual b s d i % 2 = base b s i % 2 := by
  by_cases h : i=b
  · simp only [actual,base,count,h,ite_true]; omega
  · rw [actual_nonbulk b s d i h]
theorem actual_mod3 (b : C) (s : State) (d : Nat) (i : C) (hd : d%6=s.r.val) :
    actual b s d i % 3 = base b s i % 3 := by
  by_cases h : i=b
  · simp only [actual,base,count,h,ite_true]; omega
  · rw [actual_nonbulk b s d i h]
theorem local_lift (b : C) (s : State) (d : Nat) (Q : Profile) (hd : d%6=s.r.val)
    (h : LocalOK b s Q) : Primitive (actual b s d) Q := by
  obtain ⟨i,hi,hcert⟩ := h
  apply cert_lift hcert
  · rw [actual_nonbulk b s d i hi]
  · intro j; rw [Int.sub_emod, actual_mod2 b s d j hd, ← Int.sub_emod]
  · intro j; rw [Int.sub_emod, actual_mod3 b s d j hd, ← Int.sub_emod]
theorem relation_direct (p q : State) (d e : Nat) (hd : d%6=p.r.val) (he : e%6=q.r.val)
    (h : Rel p q true) : Primitive (actual 0 p d) (actual 1 q e) := by
  apply cert_lift (h.2.2.1 rfl)
  · rw [actual_nonbulk 0 p d 2 (by decide),actual_nonbulk 1 q e 2 (by decide)]
  · intro i; rw [Int.sub_emod,actual_mod2 0 p d i hd,actual_mod2 1 q e i he,← Int.sub_emod]
  · intro i; rw [Int.sub_emod,actual_mod3 0 p d i hd,actual_mod3 1 q e i he,← Int.sub_emod]
theorem relation_decorated (p q : State) (flag : Bool) (d e : Nat)
    (hd : d%6=p.r.val) (he : e%6=q.r.val) (a z : C) (hne : a≠z) (h : Rel p q flag) :
    ∃ l : C, Primitive (actual 0 p d) (triple a z l) ∧
      Primitive (actual 1 q e) (triple a z l) ∧ Primitive (triple a z l) (hit l) := by
  obtain ⟨l,hb,hc⟩ := h.2.2.2.1 a z hne
  refine ⟨l,local_lift 0 p d _ hd hb,local_lift 1 q e _ he hc,?_⟩
  intro j hj hdiv
  have h1 := hdiv a
  have heq : triple a z l a - hit l a = 1 := by simp [triple,hit,hne]
  rw [heq] at h1
  have h2 := Int.eq_one_of_dvd_one (show (0:Int)≤j by omega) h1
  omega

theorem good_local (s : State) (d : Nat) (hd : d%6=s.r.val) (h : Good s) :
    Primitive (actual 0 s d) (hit 0) ∧ Primitive (actual 0 s d) (pair 0 1) ∧
    Primitive (actual 0 s d) (pair 0 2) ∧
    (∀ a : C, HasTwo (fun z => Primitive (actual 0 s d) (pair a z))) := by
  refine ⟨local_lift 0 s d _ hd h.1,local_lift 0 s d _ hd h.2.1,
    local_lift 0 s d _ hd h.2.2.1,?_⟩
  intro a x
  obtain ⟨y,hy,hne⟩ := h.2.2.2.1 a x
  exact ⟨y,local_lift 0 s d _ hd hy,hne⟩

theorem marker_capacity (z : State) (h0 h1 : Bool) (p q : State) (h : Ext p q z h0 h1) :
    qa z-(if h0 then 1 else 0)≤2 ∧ qb z-(if h1 then 1 else 0)≤2 ∧
    (if h0 then 1 else 0)+(qa z-(if h0 then 1 else 0))=qa z ∧
    (if h1 then 1 else 0)+(qb z-(if h1 then 1 else 0))=qb z := by
  have hA : 1≤qa z := by simp [qa]
  have hB : 1≤qb z := by simp [qb]
  have ha := h.1
  have hb := h.2.1
  cases h0 <;> cases h1 <;> simp [cap] at * <;> omega

#print axioms extension
#print axioms relation_direct
#print axioms relation_decorated
#print axioms good_local
#print axioms marker_capacity
end AdaptiveMixed54
