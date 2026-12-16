import Std

namespace PaletteLocalInterval27

-- A residue of a vertex is in Z/4. The child cavity pair (u,v) has
-- equal parity; bit 0 forbids r=u, bit 1 forbids r=v+1.
abbrev Pair := Fin 4 × Fin 4

abbrev sameParity (p : Pair) : Prop := p.1.val % 2 = p.2.val % 2

def forceOne (p : Pair) (r : Fin 4) : Nat := if p.1 = r then 1 else 0

def forceZero (p : Pair) (r : Fin 4) : Nat := if (p.2.val + 1) % 4 = r.val then 1 else 0

def load (ps : List Pair) (r : Fin 4) : Nat :=
  (ps.map (fun p => forceOne p r + forceZero p r)).sum

def lower (ps : List Pair) (r : Fin 4) : Nat := (ps.map (fun p => forceOne p r)).sum

def upper (ps : List Pair) (r : Fin 4) : Nat := ps.length - (ps.map (fun p => forceZero p r)).sum

def bmod (a r : Fin 4) (s : Nat) : Nat := (r.val + 8 - a.val + 4 - s % 4) % 4

def opp (r : Fin 4) : Fin 4 := ⟨(r.val+2)%4, Nat.mod_lt _ (by decide)⟩

-- A single child forbids exactly one bit at one of two same-parity residues.
theorem one_of_two (p : Pair) (r : Fin 4) (h : sameParity p) :
    forceOne p r + forceZero p r + forceOne p (opp r) + forceZero p (opp r) = 1 := by
  rcases p with ⟨u,v⟩
  revert u v r
  decide

theorem one_bound (p : Pair) (r : Fin 4) (h : sameParity p) :
    forceOne p r + forceZero p r ≤ 1 := by
  rcases p with ⟨u,v⟩
  revert u v r
  decide

theorem loads (ps : List Pair) (h : ∀ p ∈ ps, sameParity p) (r : Fin 4) :
    load ps r + load ps (opp r) = ps.length := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp := one_of_two p r (h p (by simp))
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp [load] at ht ⊢
    omega

theorem load_bound (ps : List Pair) (h : ∀ p ∈ ps, sameParity p) (r : Fin 4) : load ps r ≤ ps.length := by
  have := loads ps h r
  omega

theorem load_split (ps : List Pair) (r : Fin 4) :
    load ps r = lower ps r + (ps.map (fun p => forceZero p r)).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [load, lower] at ih ⊢; omega

theorem width (ps : List Pair) (h : ∀ p ∈ ps, sameParity p) (r : Fin 4) :
    upper ps r = lower ps r + (ps.length - load ps r) := by
  have hb := load_bound ps h r
  have hs := load_split ps r
  unfold upper
  omega

-- Three consecutive allowed child sums realize both residues of some parity.
theorem three_consecutive (a r : Fin 4) (s : Nat) :
    ∃ p : Fin 2, ∀ b : Fin 4, b.val % 2 = p.val →
      ∃ j : Fin 3, bmod a r (s+j.val) = b.val := by
  have hm : ∀ j : Fin 3, bmod a r (s+j.val) = bmod a r (s%4+j.val) := by
    intro j
    unfold bmod
    omega
  let t : Fin 4 := ⟨s%4, Nat.mod_lt _ (by decide)⟩
  have finite : ∀ a r t : Fin 4, ∃ p : Fin 2, ∀ b : Fin 4, b.val % 2 = p.val →
      ∃ j : Fin 3, bmod a r (t.val+j.val) = b.val := by decide
  obtain ⟨p,hp⟩ := finite a r t
  refine ⟨p,?_⟩
  intro b hb
  obtain ⟨j,hj⟩ := hp b hb
  exact ⟨j, (hm j).trans hj⟩

-- Any two consecutive allowed sums give opposite b-parities.
theorem two_consecutive (a r : Fin 4) (s : Nat) :
    bmod a r s % 2 ≠ bmod a r (s+1) % 2 := by
  unfold bmod
  omega

-- Large branch families: at least one residue of each parity has width >= 2.
theorem large_width (ps : List Pair) (h : ∀ p ∈ ps, sameParity p) (r : Fin 4)
    (hk : 3 ≤ ps.length) :
    lower ps r + 2 ≤ upper ps r ∨ lower ps (opp r) + 2 ≤ upper ps (opp r) := by
  have h1 := width ps h r
  have h2 := width ps h (opp r)
  have h3 := loads ps h r
  omega

-- At least one of the two same-parity residue intervals has positive width
-- as soon as the branch family is nonempty.
theorem positive_width (ps : List Pair) (h : ∀ p ∈ ps, sameParity p) (r : Fin 4)
    (hk : 0 < ps.length) :
    lower ps r + 1 ≤ upper ps r ∨ lower ps (opp r) + 1 ≤ upper ps (opp r) := by
  have h1 := width ps h r
  have h2 := width ps h (opp r)
  have h3 := loads ps h r
  omega

-- This is literal child-bit feasibility, not merely a bound on the sum.
inductive Realizes : List Pair → Fin 4 → Nat → Prop
  | nil (r : Fin 4) : Realizes [] r 0
  | zero {ps : List Pair} {r : Fin 4} {s : Nat} {p : Pair}
      (ok : p.1 ≠ r) (rest : Realizes ps r s) : Realizes (p::ps) r s
  | one {ps : List Pair} {r : Fin 4} {s : Nat} {p : Pair}
      (ok : (p.2.val+1)%4 ≠ r.val) (rest : Realizes ps r s) : Realizes (p::ps) r (s+1)

theorem realize_interval (ps : List Pair) (r : Fin 4) (s : Nat)
    (h : ∀ p ∈ ps, sameParity p) (hl : lower ps r ≤ s) (hu : s ≤ upper ps r) :
    Realizes ps r s := by
  induction ps generalizing s with
  | nil =>
    have hs : s = 0 := by simpa [upper] using hu
    subst s
    exact .nil r
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, sameParity q := fun q hq => h q (by simp [hq])
    have hb := one_bound p r hp
    have hb2 := load_bound ps ht r
    have hb3 := load_split ps r
    have hlower : lower (p::ps) r = forceOne p r + lower ps r := by simp [lower]
    have hupper : upper (p::ps) r = 1 - forceZero p r + upper ps r := by
      simp [upper]
      have hz : forceZero p r ≤ 1 := by unfold forceZero; split <;> omega
      omega
    by_cases hz : p.1 = r
    · have h1 : forceOne p r = 1 := by simp [forceOne,hz]
      have h0 : forceZero p r = 0 := by omega
      have hs : s = s-1+1 := by omega
      have ok : (p.2.val+1)%4 ≠ r.val := by
        intro he; simp [forceZero,he] at h0
      have rr := ih (s-1) ht (by omega) (by omega)
      rw [hs]
      exact .one ok rr
    · by_cases hs : s ≤ upper ps r
      · exact .zero hz (ih s ht (by simp [forceOne,hz] at hlower; omega) hs)
      · have h1 : forceZero p r = 0 := by omega
        have hs1 : s = s-1+1 := by omega
        have ok : (p.2.val+1)%4 ≠ r.val := by
          intro he; simp [forceZero,he] at h1
        have rr := ih (s-1) ht (by have hw := width ps ht r; omega) (by omega)
        rw [hs1]
        exact .one ok rr

-- The three quantities below are the local root's actual final parity,
-- core incident-bit residue, and the number of red child edges.
def Supports (ps : List Pair) (a : Fin 4) (c : Fin 2) (b : Fin 4) : Prop :=
  ∃ r : Fin 4, ∃ s : Nat, r.val%2 = c.val ∧ Realizes ps r s ∧
    bmod a r s = b.val

theorem opp_parity (r : Fin 4) : (opp r).val % 2 = r.val % 2 := by
  unfold opp
  simp

theorem supports_large_robust (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (c : Fin 2) (hk : 3 ≤ ps.length) :
    ∃ p : Fin 2, ∀ b : Fin 4, b.val%2=p.val → Supports ps a c b := by
  let r : Fin 4 := ⟨c.val, by have := c.isLt; omega⟩
  have main (r' : Fin 4) (hr : r'.val%2=c.val)
      (hw : lower ps r' + 2 ≤ upper ps r') :
      ∃ p : Fin 2, ∀ b : Fin 4, b.val%2=p.val → Supports ps a c b := by
    obtain ⟨p,hp⟩ := three_consecutive a r' (lower ps r')
    refine ⟨p,?_⟩
    intro b hb
    obtain ⟨j,hj⟩ := hp b hb
    refine ⟨r',lower ps r'+j.val,hr,?_,hj⟩
    apply realize_interval ps r' _ h
    · omega
    · have := j.isLt; omega
  have hr : r.val%2=c.val := by dsimp [r]; have := c.isLt; omega
  cases large_width ps h r hk with
  | inl hw => exact main r hr hw
  | inr hw => exact main (opp r) ((opp_parity r).trans hr) hw

theorem supports_both_parities (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (c : Fin 2) (hk : 0 < ps.length) :
    ∃ b0 b1 : Fin 4, b0.val%2 ≠ b1.val%2 ∧
      Supports ps a c b0 ∧ Supports ps a c b1 := by
  let r : Fin 4 := ⟨c.val, by have := c.isLt; omega⟩
  have main (r' : Fin 4) (hr : r'.val%2=c.val)
      (hw : lower ps r' + 1 ≤ upper ps r') :
      ∃ b0 b1 : Fin 4, b0.val%2 ≠ b1.val%2 ∧
        Supports ps a c b0 ∧ Supports ps a c b1 := by
    let s := lower ps r'
    let b0 : Fin 4 := ⟨bmod a r' s, Nat.mod_lt _ (by decide)⟩
    let b1 : Fin 4 := ⟨bmod a r' (s+1), Nat.mod_lt _ (by decide)⟩
    refine ⟨b0,b1,two_consecutive a r' s,?_,?_⟩
    · exact ⟨r',s,hr,realize_interval ps r' s h (by omega) (by omega),rfl⟩
    · exact ⟨r',s+1,hr,realize_interval ps r' (s+1) h (by omega) hw,rfl⟩
  have hr : r.val%2=c.val := by dsimp [r]; have := c.isLt; omega
  cases positive_width ps h r hk with
  | inl hw => exact main r hr hw
  | inr hw => exact main (opp r) ((opp_parity r).trans hr) hw

-- For the only small exceptional lengths (0,1,2), the sum bound is
-- small enough that the finite interval witness is kernel-evaluable.
def SmallSupport (ps : List Pair) (a : Fin 4) (c : Fin 2) (b : Fin 4) : Prop :=
  ∃ r : Fin 4, ∃ s : Fin 3, r.val%2=c.val ∧ lower ps r ≤ s.val ∧
    s.val ≤ upper ps r ∧ bmod a r s.val=b.val

instance (ps : List Pair) (a : Fin 4) (c : Fin 2) (b : Fin 4) : Decidable (SmallSupport ps a c b) :=
  inferInstanceAs (Decidable (∃ r : Fin 4, ∃ s : Fin 3, r.val%2=c.val ∧ lower ps r ≤ s.val ∧ s.val ≤ upper ps r ∧ bmod a r s.val=b.val))

theorem small0 : ∀ a : Fin 4, ∀ c : Fin 2, ∃ p : Fin 2,
    ∀ b : Fin 4, b.val%2=p.val → SmallSupport [] a c b := by decide

theorem small1 : ∀ u v a : Fin 4, ∀ c : Fin 2, sameParity (u,v) → ∃ p : Fin 2,
    ∀ b : Fin 4, b.val%2=p.val → SmallSupport [(u,v)] a c b := by decide

theorem small2 : ∀ u v x y a : Fin 4, ∀ c : Fin 2, sameParity (u,v) → sameParity (x,y) → ∃ p : Fin 2,
    ∀ b : Fin 4, b.val%2=p.val → SmallSupport [(u,v),(x,y)] a c b := by decide

theorem robust (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (c : Fin 2) :
    ∃ p : Fin 2, ∀ b : Fin 4, b.val%2=p.val → Supports ps a c b := by
  by_cases hk : 3 ≤ ps.length
  · exact supports_large_robust ps h a c hk
  have ss : ∃ p : Fin 2, ∀ b : Fin 4, b.val%2=p.val → SmallSupport ps a c b := by
    rcases ps with _ | ⟨⟨u,v⟩,rest⟩
    · exact small0 a c
    rcases rest with _ | ⟨⟨x,y⟩,rest⟩
    · exact small1 u v a c (h (u,v) (by simp))
    rcases rest with _ | ⟨z,rest⟩
    · exact small2 u v x y a c (h (u,v) (by simp)) (h (x,y) (by simp))
    · simp at hk
  obtain ⟨p,hp⟩ := ss
  refine ⟨p,?_⟩
  intro b hb
  obtain ⟨r,s,hr,hl,hu,he⟩ := hp b hb
  exact ⟨r,s.val,hr,realize_interval ps r _ h hl hu,he⟩

-- Strong local repair: for either chosen final parity, all sums of one
-- core parity are supported, and at least one sum of the other is supported.
theorem repair (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (c : Fin 2) (hk : 0 < ps.length) :
    ∃ p : Fin 2, (∀ b : Fin 4, b.val%2=p.val → Supports ps a c b) ∧
      ∃ b : Fin 4, b.val%2≠p.val ∧ Supports ps a c b := by
  obtain ⟨p,hp⟩ := robust ps h a c
  obtain ⟨b0,b1,hne,h0,h1⟩ := supports_both_parities ps h a c hk
  refine ⟨p,hp,?_⟩
  by_cases he : b0.val%2=p.val
  · exact ⟨b1,fun e => hne (he.trans e.symm),h1⟩
  · exact ⟨b0,he,h0⟩

theorem four_consecutive (a r : Fin 4) (s : Nat) (b : Fin 4) :
    ∃ j : Fin 4, bmod a r (s+j.val) = b.val := by
  have hm : ∀ j : Fin 4, bmod a r (s+j.val) = bmod a r (s%4+j.val) := by
    intro j
    unfold bmod
    omega
  let t : Fin 4 := ⟨s%4, Nat.mod_lt _ (by decide)⟩
  have finite : ∀ a r t b : Fin 4, ∃ j : Fin 4, bmod a r (t.val+j.val) = b.val := by decide
  obtain ⟨j,hj⟩ := finite a r t b
  exact ⟨j,(hm j).trans hj⟩

theorem large_width_all (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (r : Fin 4) (hk : 5 ≤ ps.length) :
    lower ps r + 3 ≤ upper ps r ∨ lower ps (opp r) + 3 ≤ upper ps (opp r) := by
  have h1 := width ps h r
  have h2 := width ps h (opp r)
  have h3 := loads ps h r
  omega

theorem full_width_support (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a r b : Fin 4) (hw : lower ps r + 3 ≤ upper ps r) :
    ∃ c : Fin 2, Supports ps a c b := by
  obtain ⟨j,hj⟩ := four_consecutive a r (lower ps r) b
  refine ⟨⟨r.val%2,Nat.mod_lt _ (by decide)⟩,r,lower ps r+j.val,rfl,?_,hj⟩
  apply realize_interval ps r _ h
  · omega
  · have := j.isLt; omega

theorem support_at_any_b_large (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a b : Fin 4) (hk : 4 ≤ ps.length) : ∃ c : Fin 2, Supports ps a c b := by
  by_cases hh : ∃ r : Fin 4, lower ps r + 3 ≤ upper ps r
  · obtain ⟨r,hr⟩ := hh
    exact full_width_support ps h a r b hr
  have hn : ps.length = 4 := by
    by_cases ht : ps.length = 4
    · exact ht
    · have hl : 5 ≤ ps.length := by omega
      exfalso
      cases large_width_all ps h 0 hl with
      | inl he => exact hh ⟨0,he⟩
      | inr he => exact hh ⟨opp 0,he⟩
  let r : Fin 4 := ⟨(a.val+b.val+2)%4,Nat.mod_lt _ (by decide)⟩
  have h1 := width ps h r
  have h2 := width ps h (opp r)
  have h3 := loads ps h r
  have h4 : ¬ lower ps r + 3 ≤ upper ps r := fun he => hh ⟨r,he⟩
  have h5 : ¬ lower ps (opp r) + 3 ≤ upper ps (opp r) := fun he => hh ⟨opp r,he⟩
  have h6 := load_split ps r
  have h7 : lower ps r ≤ 2 := by omega
  have h8 : 2 ≤ upper ps r := by omega
  have he : bmod a r 2 = b.val := by
    unfold bmod
    dsimp [r]
    omega
  exact ⟨⟨r.val%2,Nat.mod_lt _ (by decide)⟩,r,2,rfl,realize_interval ps r 2 h h7 h8,he⟩

theorem small2_any_b : ∀ u v x y a b : Fin 4, sameParity (u,v) → sameParity (x,y) →
    ∃ c : Fin 2, SmallSupport [(u,v),(x,y)] a c b := by decide

theorem support_at_any_b_two (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a b : Fin 4) (hk : ps.length = 2) : ∃ c : Fin 2, Supports ps a c b := by
  rcases ps with _ | ⟨⟨u,v⟩,rest⟩
  · simp at hk
  rcases rest with _ | ⟨⟨x,y⟩,rest⟩
  · simp at hk
  have he : rest = [] := by simpa using hk
  subst rest
  obtain ⟨c,r,s,hr,hl,hu,he⟩ := small2_any_b u v x y a b (h (u,v) (by simp)) (h (x,y) (by simp))
  exact ⟨c,r,s.val,hr,realize_interval [(u,v),(x,y)] r _ h hl hu,he⟩

-- Degree two in the core: actual sums are only 0,1,2. A root with two
-- or at least four attached odd-tree branches permits b=1 for some c,
-- and that same c permits at least one even b by supports_both_parities.
theorem degree_two_repair (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (hk : ps.length = 2 ∨ 4 ≤ ps.length) :
    ∃ c : Fin 2, Supports ps a c 1 ∧
      ∃ b : Fin 4, b.val%2=0 ∧ Supports ps a c b := by
  have he : ∃ c : Fin 2, Supports ps a c 1 := by
    cases hk with
    | inl h2 => exact support_at_any_b_two ps h a 1 h2
    | inr h4 => exact support_at_any_b_large ps h a 1 h4
  obtain ⟨c,hc⟩ := he
  have hp : 0 < ps.length := by cases hk <;> omega
  obtain ⟨b0,b1,hne,h0,h1⟩ := supports_both_parities ps h a c hp
  refine ⟨c,hc,?_⟩
  by_cases hb : b0.val%2=0
  · exact ⟨b0,hb,h0⟩
  · exact ⟨b1,by omega,h1⟩

-- Self-contained cavity induction for nonleaf odd-degree tree vertices.
-- At b=0 and b=1 choose opposite final parities, hence equal cavity parities.
theorem common_cavity (ps : List Pair) (h : ∀ p ∈ ps, sameParity p)
    (a : Fin 4) (hk : ps.length = 2 ∨ 4 ≤ ps.length) :
    ∃ c d : Fin 2, c ≠ d ∧ Supports ps a c 0 ∧ Supports ps a d 1 := by
  have he (b : Fin 4) : ∃ c : Fin 2, Supports ps a c b := by
    cases hk with
    | inl h2 => exact support_at_any_b_two ps h a b h2
    | inr h4 => exact support_at_any_b_large ps h a b h4
  obtain ⟨c,hc⟩ := he 0
  obtain ⟨d,hd⟩ := he 1
  by_cases hcd : c=d
  · subst d
    let e : Fin 2 := ⟨1-c.val,by omega⟩
    have hne : c ≠ e := by
      intro heq
      have hh := congrArg Fin.val heq
      dsimp [e] at hh
      omega
    obtain ⟨p,hp⟩ := robust ps h a e
    by_cases hz : p.val=0
    · exact ⟨e,c,hne.symm,hp 0 (by simpa using hz.symm),hd⟩
    · exact ⟨c,e,hne,hc,hp 1 (by have := p.isLt; omega)⟩
  · exact ⟨c,d,hcd,hc,hd⟩

theorem bmod_correct (a r b : Fin 4) (s : Nat) :
    bmod a r s=b.val ↔ (a.val+s+b.val)%4=r.val := by
  unfold bmod
  omega

#print axioms common_cavity
#print axioms bmod_correct
#print axioms degree_two_repair
#print axioms repair
#print axioms robust
#print axioms realize_interval

end PaletteLocalInterval27
