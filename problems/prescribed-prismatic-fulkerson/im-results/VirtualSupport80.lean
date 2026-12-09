import Std

namespace PrismVirtual80

abbrev Bits := Bool × Bool

def flip (a : Bits) : Bits := (!a.1, !a.2)
def zero : Bits := (false, false)
def single (c : Bool) : Bits := (c, !c)

def outEdge (z c : Bool) : Bits := if z then zero else single c
def inEdge (z c : Bool) : Bits := if z then single c else zero

-- A gap has d actual edges; every vertex strictly inside the gap is
-- covered once by EACH of the two matchings.  Bit pairs encode incidence
-- in the two matchings, not a single combined edge colour.
def GapRun (d : Nat) (p q : Bits) : Prop :=
  ∃ e : Nat → Bits, e 0 = p ∧ e (d-1) = q ∧
    ∀ j, j+1 < d → e (j+1) = flip (e j)

def alt (p : Bits) (j : Nat) : Bits := if j % 2 = 0 then p else flip p

theorem flip_flip (p : Bits) : flip (flip p) = p := by
  rcases p with ⟨a,b⟩
  cases a <;> cases b <;> decide

theorem alt_zero (p : Bits) : alt p 0 = p := by simp [alt]

theorem alt_succ (p : Bits) (j : Nat) : alt p (j+1) = flip (alt p j) := by
  unfold alt
  by_cases h : j % 2 = 0
  · have h' : (j+1) % 2 ≠ 0 := by omega
    simp [h, h']
  · have h' : (j+1) % 2 = 0 := by omega
    simp [h, h', flip_flip]

theorem gap_run_endpoint {d : Nat} (hd : 0 < d) (p q : Bits) :
    GapRun d p q ↔ q = (if d % 2 = 1 then p else flip p) := by
  have hlast : alt p (d-1) = (if d % 2 = 1 then p else flip p) := by
    unfold alt
    by_cases h : d % 2 = 1
    · have h' : (d-1) % 2 = 0 := by omega
      simp [h, h']
    · have h' : (d-1) % 2 ≠ 0 := by omega
      simp [h, h']
  constructor
  · rintro ⟨e, he0, hend, hstep⟩
    have he : ∀ j, j < d → e j = alt p j := by
      intro j
      induction j with
      | zero => intro _; simpa [alt] using he0
      | succ j ih =>
        intro hj
        rw [hstep j hj, ih (by omega), alt_succ]
    rw [← hend, he (d-1) (by omega), hlast]
  · intro h
    exact ⟨alt p, alt_zero p, hlast.trans h.symm, fun j _ => alt_succ p j⟩

-- z=true means the OUTGOING edge-pair at the anchor has load zero;
-- the incoming edge-pair is then the single required cycle incidence.
-- At a zero gap the length is odd; at a single gap the endpoint class
-- bits agree precisely when the gap length is odd.
theorem endpoint_bits (odd z z' c c' : Bool) :
    inEdge z' c' = (if odd then outEdge z c else flip (outEdge z c)) ↔
    z' = !z ∧ (if z then odd = true else c' = (if odd then c else !c)) := by
  cases odd <;> cases z <;> cases z' <;> cases c <;> cases c' <;> decide

theorem gap_boundary_iff {d : Nat} (hd : 0 < d) (z z' c c' : Bool) :
    GapRun d (outEdge z c) (inEdge z' c') ↔
    z' = !z ∧ (if z then d % 2 = 1 else c' = (if d % 2 = 1 then c else !c)) := by
  rw [gap_run_endpoint hd]
  by_cases h : d % 2 = 1
  · simpa [h] using (endpoint_bits true z z' c c')
  · simpa [h] using (endpoint_bits false z z' c c')

-- Cyclic anchor indices. This is valid for size two as well: the two
-- distinct gaps are retained, even though their unordered endpoints agree.
def next {m : Nat} (i : Fin m) : Fin m := ⟨(i.val+1)%m, Nat.mod_lt _ (by have hi := i.isLt; omega)⟩

def VertexOK (c : Bool) (incoming outgoing : Bits) : Prop :=
  (incoming = zero ∧ outgoing = single c) ∨
  (incoming = single c ∧ outgoing = zero)

-- q is the last edge of each gap, p the first.  Every W-vertex has
-- exactly one of the two cycle incidences, and the other matching uses
-- its spoke; all internal vertices use both cycle incidences (GapRun).
def CycleFeasible {m : Nat} (d : Fin m → Nat) (c : Fin m → Bool) : Prop :=
  ∃ p q : Fin m → Bits,
    (∀ i, GapRun (d i) (p i) (q i)) ∧
    (∀ i, VertexOK (c (next i)) (q i) (p (next i)))

def SignedPattern {m : Nat} (d : Fin m → Nat) (c : Fin m → Bool) (z : Fin m → Bool) : Prop :=
  ∀ i, z (next i) = !z i ∧
    (if z i then d i % 2 = 1 else c (next i) = (if d i % 2 = 1 then c i else !c i))

theorem next_surj {m : Nat} (i : Fin m) : ∃ j : Fin m, next j = i := by
  by_cases h : i.val = 0
  · refine ⟨⟨m-1, by omega⟩, ?_⟩
    apply Fin.ext
    simp only [next]
    have hm : m-1+1 = m := by omega
    simp [hm,h]
  · refine ⟨⟨i.val-1, by omega⟩, ?_⟩
    apply Fin.ext
    simp only [next]
    have hi : i.val-1+1=i.val := by omega
    rw [hi, Nat.mod_eq_of_lt i.isLt]

theorem vertex_choice (c : Bool) (p q : Bits) (h : VertexOK c q p) :
    p = outEdge (decide (p = zero)) c ∧ q = inEdge (decide (p = zero)) c := by
  rcases h with ⟨hq,hp⟩ | ⟨hq,hp⟩
  · cases c <;> simp [hp,hq,outEdge,inEdge,single,zero]
  · simp [hp,hq,outEdge,inEdge]

theorem cycle_signed_iff {m : Nat} (d : Fin m → Nat) (c : Fin m → Bool)
    (hd : ∀ i, 0 < d i) :
    CycleFeasible d c ↔ ∃ z, SignedPattern d c z := by
  constructor
  · rintro ⟨p,q,hg,hv⟩
    let z : Fin m → Bool := fun i => decide (p i = zero)
    have hp : ∀ i, p i = outEdge (z i) (c i) := by
      intro i
      obtain ⟨j,hj⟩ := next_surj i
      have hh := (vertex_choice _ _ _ (hv j)).1
      rw [hj] at hh
      exact hh
    have hq : ∀ i, q i = inEdge (z (next i)) (c (next i)) := by
      intro i
      exact (vertex_choice _ _ _ (hv i)).2
    refine ⟨z, ?_⟩
    intro i
    apply (gap_boundary_iff (hd i) _ _ _ _).1
    rw [←hp i, ←hq i]
    exact hg i
  · rintro ⟨z,hz⟩
    let p : Fin m → Bits := fun i => outEdge (z i) (c i)
    let q : Fin m → Bits := fun i => inEdge (z (next i)) (c (next i))
    refine ⟨p,q,?_,?_⟩
    · intro i
      exact (gap_boundary_iff (hd i) _ _ _ _).2 (hz i)
    · intro i
      unfold p q VertexOK
      cases z (next i) <;> simp [outEdge,inEdge]

-- Two explicit cyclic orders of the same anchors.  The permutations are
-- given externally; here the exact same label-bit is used in both orders.
def TwoCyclesFeasible {m : Nat} (r b : Fin m → Fin m)
    (dr db : Fin m → Nat) : Prop :=
  ∃ c : Fin m → Bool, CycleFeasible dr (c ∘ r) ∧ CycleFeasible db (c ∘ b)

theorem two_cycles_signed_iff {m : Nat} (r b : Fin m → Fin m)
    (dr db : Fin m → Nat) (hr : ∀ i, 0 < dr i) (hb : ∀ i, 0 < db i) :
    TwoCyclesFeasible r b dr db ↔
      ∃ (c : Fin m → Bool) (zr zb : Fin m → Bool),
        SignedPattern dr (c ∘ r) zr ∧ SignedPattern db (c ∘ b) zb := by
  constructor
  · rintro ⟨c,hcr,hcb⟩
    obtain ⟨zr,hr'⟩ := (cycle_signed_iff dr (c ∘ r) hr).1 hcr
    obtain ⟨zb,hb'⟩ := (cycle_signed_iff db (c ∘ b) hb).1 hcb
    exact ⟨c,zr,zb,hr',hb'⟩
  · rintro ⟨c,zr,zb,hr',hb'⟩
    exact ⟨c,(cycle_signed_iff dr (c ∘ r) hr).2 ⟨zr,hr'⟩,
              (cycle_signed_iff db (c ∘ b) hb).2 ⟨zb,hb'⟩⟩

-- The two possible alternating matchings on the cyclic anchor list.
def phase {m : Nat} (a : Bool) (i : Fin m) : Bool := if i.val % 2 = 0 then a else !a

theorem phase_unique {m : Nat} (hm : 0 < m) (z : Fin m → Bool)
    (hz : ∀ i, z (next i) = !z i) : ∀ i, z i = phase (z ⟨0,hm⟩) i := by
  have aux : ∀ j, ∀ hj : j < m, z ⟨j,hj⟩ = phase (z ⟨0,hm⟩) ⟨j,hj⟩ := by
    intro j
    induction j with
    | zero => intro hj; simp [phase]
    | succ j ih =>
      intro hj
      have hj' : j < m := by omega
      have hnext : next (⟨j,hj'⟩ : Fin m) = ⟨j+1,hj⟩ := by
        apply Fin.ext
        exact Nat.mod_eq_of_lt hj
      have hh := hz ⟨j,hj'⟩
      rw [hnext,ih hj'] at hh
      rw [hh]
      unfold phase
      simp only
      by_cases h : j % 2 = 0
      · have h' : (j+1)%2 ≠ 0 := by omega
        simp [h,h']
      · have h' : (j+1)%2 = 0 := by omega
        simp [h,h']
  intro i
  exact aux i.val i.isLt

theorem phase_forced_by_even_gap {m : Nat} (hm : 0 < m)
    (d : Fin m → Nat) (c c' : Fin m → Bool) (z z' : Fin m → Bool)
    (h : SignedPattern d c z) (h' : SignedPattern d c' z')
    (j : Fin m) (hj : d j % 2 = 0) : z = z' := by
  have hz : z j = false := by
    have hh := (h j).2
    cases e : z j <;> simp [e,hj] at hh ⊢
  have hz' : z' j = false := by
    have hh := (h' j).2
    cases e : z' j <;> simp [e,hj] at hh ⊢
  have hp := phase_unique hm z (fun i => (h i).1)
  have hp' := phase_unique hm z' (fun i => (h' i).1)
  have hsame : phase (z ⟨0,hm⟩) j = phase (z' ⟨0,hm⟩) j := by rw [←hp j,←hp' j,hz,hz']
  have h0 : z ⟨0,hm⟩ = z' ⟨0,hm⟩ := by
    unfold phase at hsame
    split at hsame
    · exact hsame
    · simpa only [Bool.not_not] using congrArg Bool.not hsame
  funext i
  rw [hp i,hp' i,h0]

-- For even anchor count, either explicit phase alternates across the
-- wrap-around as well as across the other consecutive gaps.
theorem phase_alternates {m : Nat} (hm : m % 2 = 0) (a : Bool) (i : Fin m) :
    phase a (next i) = !phase a i := by
  have hi := i.isLt
  by_cases h : i.val+1 < m
  · unfold phase next
    simp only
    change (if ((i.val+1)%m)%2 = 0 then a else !a) = !(if i.val%2 = 0 then a else !a)
    rw [Nat.mod_eq_of_lt h]
    by_cases h' : i.val % 2 = 0
    · have h'' : (i.val+1)%2 ≠ 0 := by omega
      simp [h',h'']
    · have h'' : (i.val+1)%2 = 0 := by omega
      simp [h',h'']
  · have he : i.val+1 = m := by omega
    have ho : i.val%2 ≠ 0 := by omega
    unfold phase next
    simp [he,ho]

-- If an explicit phase is known to place some even gap in its single
-- matching, it is the ONLY possible phase. Thus the remaining conditions
-- are exactly parity equalities/disequalities along one fixed matching.
theorem fixed_phase_iff {m : Nat} (hm : m % 2 = 0)
    (d : Fin m → Nat) (c : Fin m → Bool) (hd : ∀ i, 0 < d i)
    (j : Fin m) (hj : d j % 2 = 0) (a : Bool) (ha : phase a j = false) :
    CycleFeasible d c ↔ ∀ i,
      if phase a i then d i % 2 = 1 else c (next i) = (if d i % 2 = 1 then c i else !c i) := by
  constructor
  · intro h
    obtain ⟨z,hz⟩ := (cycle_signed_iff d c hd).1 h
    have hm' : 0 < m := by have hi := j.isLt; omega
    have hp := phase_unique hm' z (fun i => (hz i).1)
    have hzj : z j = false := by
      have hh := (hz j).2
      cases e : z j <;> simp [e,hj] at hh ⊢
    have hsame : phase (z ⟨0,hm'⟩) j = phase a j := by rw [←hp j,hzj,ha]
    have h0 : z ⟨0,hm'⟩ = a := by
      unfold phase at hsame
      split at hsame
      · exact hsame
      · simpa only [Bool.not_not] using congrArg Bool.not hsame
    intro i
    have hh := (hz i).2
    rw [hp i,h0] at hh
    exact hh
  · intro h
    apply (cycle_signed_iff d c hd).2
    exact ⟨phase a, fun i => ⟨phase_alternates hm a i, h i⟩⟩

-- Gap list of even cardinality with odd circumference has an even gap.
theorem even_gap_exists (ds : List Nat) (he : ds.length % 2 = 0)
    (ho : ds.sum % 2 = 1) : ∃ d ∈ ds, d % 2 = 0 := by
  by_cases h : ∃ d ∈ ds, d % 2 = 0
  · exact h
  exfalso
  have hh : ∀ d ∈ ds, d % 2 = 1 := by
    intro d hd
    have hne : d % 2 ≠ 0 := fun hz => h ⟨d,hd,hz⟩
    omega
  have hs : ds.sum % 2 = ds.length % 2 := by
    clear he ho h
    induction ds with
    | nil => decide
    | cons d ds ih =>
      have hd := hh d (by simp)
      have ht := ih (fun x hx => hh x (by simp [hx]))
      simp only [List.sum_cons,List.length_cons]
      omega
  omega

-- Signed cycle propagation: each mark means the adjacent endpoint bits
-- differ. A cycle closes iff the XOR of all marks is false. Both choices
-- of initial bit close in that case.
def prop (c : Bool) (marks : List Bool) : Bool := marks.foldl Bool.xor c

theorem prop_cons (c p : Bool) (ps : List Bool) : prop c (p::ps) = prop (Bool.xor c p) ps := rfl

theorem prop_xor (c : Bool) (ps : List Bool) : prop c ps = Bool.xor c (prop false ps) := by
  induction ps generalizing c with
  | nil => cases c <;> decide
  | cons p ps ih =>
    rw [prop_cons,prop_cons,ih (Bool.xor c p),ih (Bool.xor false p)]
    cases c <;> cases p <;> cases prop false ps <;> decide

theorem prop_cycle (c : Bool) (ps : List Bool) : prop c ps = c ↔ prop false ps = false := by
  rw [prop_xor]
  cases c <;> cases prop false ps <;> decide

#print axioms gap_run_endpoint
#print axioms gap_boundary_iff
#print axioms cycle_signed_iff
#print axioms two_cycles_signed_iff
#print axioms phase_unique
#print axioms phase_forced_by_even_gap
#print axioms phase_alternates
#print axioms fixed_phase_iff
#print axioms even_gap_exists
#print axioms prop_cycle

end PrismVirtual80
