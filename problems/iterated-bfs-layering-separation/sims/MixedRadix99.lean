import Std

namespace MixedRadix99

-- Each radix is positive; radix 1 means that its sole digit is zero.
def product : List Nat → Nat
  | [] => 1
  | b::bs => b * product bs

def ages : List Nat → Nat → Nat → List Nat
  | [], _, _ => []
  | b::bs,w,s => ((s%b)*w)::ages bs (w*b) (s/b)

theorem ages_length (bs : List Nat) (w s : Nat) : (ages bs w s).length = bs.length := by
  induction bs generalizing w s with
  | nil => rfl
  | cons b bs ih => simp [ages,ih]

theorem mixed_sum (bs : List Nat) (w s : Nat)
    (hp : ∀ b ∈ bs, 0 < b) (hs : s < product bs) : (ages bs w s).sum = s*w := by
  induction bs generalizing w s with
  | nil =>
    have hz : s=0 := by simp [product] at hs; omega
    simp [ages,hz]
  | cons b bs ih =>
    have hb : 0 < b := hp b (by simp)
    have hbs : ∀ c ∈ bs, 0<c := by intro c hc; exact hp c (by simp [hc])
    have hd : s/b < product bs := (Nat.div_lt_iff_lt_mul hb).2 (by simpa [product,Nat.mul_comm] using hs)
    rw [ages,List.sum_cons,ih (w*b) (s/b) hbs hd]
    calc
      _ = (s%b)*w + ((s/b)*b)*w := by ac_rfl
      _ = ((s%b)+(s/b)*b)*w := (Nat.add_mul ..).symm
      _ = s*w := by rw [Nat.mul_comm (s/b) b,Nat.mod_add_div]

theorem unit_radix_zero (s : Nat) : s%1=0 := by omega

theorem digit_bound (b s : Nat) (hb : 0<b) : s%b < b := Nat.mod_lt _ hb

theorem append_top (bs : List Nat) (b : Nat) : product (bs++[b]) = product bs*b := by
  induction bs with
  | nil => simp [product]
  | cons c bs ih => simp [product,ih,Nat.mul_assoc]

theorem truncated_top (bs : List Nat) (q s : Nat) (hp : 0<product bs)
    (hs : s < product (bs++[q])) : s / product bs < q := by
  apply (Nat.div_lt_iff_lt_mul hp).2
  simpa [append_top,Nat.mul_comm] using hs

theorem alternating_product (a b : Nat) (k : Nat) :
    product (List.flatten (List.replicate k [b,a])) = (a*b)^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp [List.replicate_succ,product,ih,Nat.pow_succ]
    ac_rfl

-- Abstract rank comparison via move simulation. The rank recursions enter only
-- through an optimal F move and the lower guarantee for every H move.
-- In pendant extension, a move on F either projects to a legal H move and
-- simulates every child, or retains all H (e.g. deletion of an added leaf or
-- a root legal in F but not in H).
theorem rank_simulation {F H : Type} (FM : F → Type) (HM : H → Type)
    (FC : (f : F) → FM f → F → Prop) (HC : (h : H) → HM h → H → Prop)
    (size : F → Nat) (rf : F → Nat) (rh : H → Nat) (R : F → H → Prop)
    (smaller : ∀ f m f', FC f m f' → size f' < size f)
    (base : ∀ f h, R f h → 0<rh h → 0<rf f)
    (optimal : ∀ f, 0<rf f → ∃ m : FM f, ∀ f', FC f m f' → rf f' < rf f)
    (lower : ∀ h, 0<rh h → ∀ m : HM h, ∃ h', HC h m h' ∧ rh h ≤ rh h'+1)
    (sim : ∀ f h, R f h → 0<rh h → ∀ m : FM f,
      (∃ n : HM h, ∀ h', HC h n h' → ∃ f', FC f m f' ∧ R f' h') ∨
      (∃ f', FC f m f' ∧ R f' h))
    (f : F) (h : H) (hr : R f h) : rh h ≤ rf f := by
  by_cases hz : rh h = 0
  · omega
  have hp : 0<rh h := Nat.pos_of_ne_zero hz
  obtain ⟨m, hm⟩ := optimal f (base f h hr hp)
  rcases sim f h hr hp m with ⟨n,hs⟩ | ⟨f',hc,hr'⟩
  · obtain ⟨h',hhc,hh⟩ := lower h hp n
    obtain ⟨f',hc,hr'⟩ := hs h' hhc
    have hb := rank_simulation FM HM FC HC size rf rh R smaller base optimal lower sim f' h' hr'
    have hf := hm f' hc
    omega
  · have hb := rank_simulation FM HM FC HC size rf rh R smaller base optimal lower sim f' h hr'
    have hf := hm f' hc
    omega
termination_by size f
decreasing_by all_goals exact smaller f m f' hc

-- Actual captured component containment, given the literal core/late-leaf
-- boundary conditions of the graph construction.
inductive Reach {V : Type} (adj : V → V → Prop) (W : V → Prop) : V → V → Prop
  | refl (v : V) (hv : W v) : Reach adj W v v
  | tail {u v z : V} : Reach adj W u v → adj v z → W z → Reach adj W u z

theorem captured_component {V : Type} (adj : V → V → Prop) (W core late : V → Prop)
    (bd : ∀ u v, core u → adj u v → W v → core v ∨ late v)
    (pend : ∀ u v, late u → adj u v → W v → core v)
    (u v : V) (hu : core u) (hr : Reach adj W u v) : core v ∨ late v := by
  induction hr with
  | refl => exact Or.inl hu
  | tail hr hadj hv ih =>
    rcases ih with hc | hl
    · exact bd _ _ hc hadj hv
    · exact Or.inl (pend _ _ hl hadj hv)

theorem capture_width (D p d e : Nat) (hp : 0<p) (hd : d<p) (he : e≤1) :
    D ≤ D+e+d ∧ D+e+d < D+(p+1) := by omega

theorem early_late_boundary (D e : Nat) (hD : 0<D) (he : e≤1) :
    (D+e-1 ≥ D ↔ e=1) ∧ D+e-2 < D := by omega

#print axioms ages_length
#print axioms mixed_sum
#print axioms unit_radix_zero
#print axioms digit_bound
#print axioms append_top
#print axioms truncated_top
#print axioms alternating_product
#print axioms rank_simulation
#print axioms captured_component
#print axioms capture_width
#print axioms early_late_boundary

end MixedRadix99
