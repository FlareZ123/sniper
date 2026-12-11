import Std

namespace CylinderLDP7

abbrev Set (X : Type) := X → Prop
abbrev Cylinder (X : Type) := X × Nat

def Eventually (p : Nat → Prop) : Prop := ∃ n0, ∀ n, n0 ≤ n → p n
def Subset {X : Type} (A B : Set X) : Prop := ∀ x, A x → B x

theorem eventually_and {p q : Nat → Prop} (hp : Eventually p) (hq : Eventually q) :
    Eventually (fun n => p n ∧ q n) := by
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hq
  exact ⟨max a b, fun n hn => ⟨ha n (Nat.le_trans (Nat.le_max_left ..) hn),
    hb n (Nat.le_trans (Nat.le_max_right ..) hn)⟩⟩

theorem eventually_mono {p q : Nat → Prop} (hp : Eventually p)
    (h : ∀ n, p n → q n) : Eventually q := by
  obtain ⟨a, ha⟩ := hp
  exact ⟨a, fun n hn => h n (ha n hn)⟩

theorem finite_common_tail {A : Type} (xs : List A) (p : A → Nat → Prop)
    (h : ∀ a, a ∈ xs → Eventually (p a)) :
    Eventually (fun n => ∀ a, a ∈ xs → p a n) := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons a xs ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun b hb => h b (by simp [hb]))
    apply eventually_mono (eventually_and h1 h2)
    intro n hn b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact hn.1
    · exact hn.2 b hb

/-- `costLT n S q` means the negative scaled log probability of S is <q;
    `costGT` is the reverse strict comparison, including +infinity.
    `limLT` and `limGT` describe exact extended-real cylinder limits.
    `rateLT`/`rateGT` describe I(x)=sup_r limit of its radius-r cylinder.
    Q can be the rationals, with no numerical representation of real costs. -/
structure Model (X Q : Type) [LT Q] where
  cyl : X → Nat → Set X
  isOpen : Set X → Prop
  isClosed : Set X → Prop
  costLT : Nat → Set X → Q → Prop
  costGT : Nat → Set X → Q → Prop
  limLT : Set X → Q → Prop
  limGT : Set X → Q → Prop
  rateLT : X → Q → Prop
  rateGT : X → Q → Prop
  basis : ∀ O, isOpen O → ∀ x, O x → ∃ r, Subset (cyl x r) O
  compactCover : ∀ C, isClosed C → ∀ good : Cylinder X → Prop,
    (∀ x, C x → ∃ r, good (x,r)) →
    ∃ cs : List (Cylinder X),
      (∀ a, a ∈ cs → good a) ∧
      (∀ x, C x → ∃ a, a ∈ cs ∧ cyl a.1 a.2 x)
  lowerMono : ∀ n A B q, Subset A B → costLT n A q → costLT n B q
  limitLower : ∀ x r q, limLT (cyl x r) q → Eventually (fun n => costLT n (cyl x r) q)
  limitUpper : ∀ x r q, limGT (cyl x r) q → Eventually (fun n => costGT n (cyl x r) q)
  supLower : ∀ x q, rateLT x q → ∀ r, limLT (cyl x r) q
  supUpper : ∀ x q, rateGT x q → ∃ r, limGT (cyl x r) q
  supUpperBack : ∀ x r q, limGT (cyl x r) q → rateGT x q
  stableCylinder : ∀ x y r, cyl x r y → cyl y r = cyl x r
  /-- The finite-union probability bound, with strict threshold slack.
      Analytic bridge: P(C) ≤ sum_i P(c_i) and log(length)/v_n →0. -/
  unionSlack : ∀ C (cs : List (Cylinder X)) q s, q < s →
    (∀ x, C x → ∃ a, a ∈ cs ∧ cyl a.1 a.2 x) →
    Eventually (fun n => (∀ a, a ∈ cs → costGT n (cyl a.1 a.2) s) → costGT n C q)

/-- For q>inf_O I, the scaled negative log cost is eventually below q. -/
def LowerBound {X Q : Type} [LT Q] (M : Model X Q) : Prop :=
  ∀ O q, M.isOpen O → (∃ x, O x ∧ M.rateLT x q) →
    Eventually (fun n => M.costLT n O q)

/-- For q<inf_C I choose a strict intermediate s. This formulation is
    equivalent to the usual upper LDP inequality over real costs with
    rational threshold tests; it also covers empty C and infinite infimum. -/
def UpperBound {X Q : Type} [LT Q] (M : Model X Q) : Prop :=
  ∀ C q, M.isClosed C → (∃ s, q < s ∧ ∀ x, C x → M.rateGT x s) →
    Eventually (fun n => M.costGT n C q)

theorem cylinder_lower {X Q : Type} [LT Q] (M : Model X Q) : LowerBound M := by
  intro O q ho h
  obtain ⟨x, hx, hi⟩ := h
  obtain ⟨r, hr⟩ := M.basis O ho x hx
  apply eventually_mono (M.limitLower x r q (M.supLower x q hi r))
  exact fun n hn => M.lowerMono n (M.cyl x r) O q hr hn

theorem cylinder_upper {X Q : Type} [LT Q] (M : Model X Q) : UpperBound M := by
  intro C q hc h
  obtain ⟨s, hqs, hs⟩ := h
  have hgood : ∀ x, C x → ∃ r, M.limGT (M.cyl x r) s :=
    fun x hx => M.supUpper x s (hs x hx)
  obtain ⟨cs, hcs, cover⟩ := M.compactCover C hc
    (fun a => M.limGT (M.cyl a.1 a.2) s) hgood
  have ht := finite_common_tail cs (fun a n => M.costGT n (M.cyl a.1 a.2) s)
    (fun a ha => M.limitUpper a.1 a.2 s (hcs a ha))
  have hu := M.unionSlack C cs q s hqs cover
  exact eventually_mono (eventually_and ht hu) (fun n hn => hn.2 hn.1)

/-- The superlevel I>q contains a whole cylinder around each of its points,
    giving lower semicontinuity when the cylinders are open. -/
theorem cylinder_rate_lsc {X Q : Type} [LT Q] (M : Model X Q) :
    ∀ x q, M.rateGT x q → ∃ r, Subset (M.cyl x r) (fun y => M.rateGT y q) := by
  intro x q hx
  obtain ⟨r, hr⟩ := M.supUpper x q hx
  refine ⟨r, ?_⟩
  intro y hy
  apply M.supUpperBack y r q
  rw [M.stableCylinder x y r hy]
  exact hr

/-- The logical finite-cylinder sufficiency theorem: no graph-specific facts
    or imported probability theorem are postulated as Lean axioms. -/
theorem cylinder_limits_imply_ldp {X Q : Type} [LT Q] (M : Model X Q) :
    LowerBound M ∧ UpperBound M ∧
    (∀ x q, M.rateGT x q → ∃ r, Subset (M.cyl x r) (fun y => M.rateGT y q)) :=
  ⟨cylinder_lower M, cylinder_upper M, cylinder_rate_lsc M⟩

#print axioms eventually_and
#print axioms finite_common_tail
#print axioms cylinder_lower
#print axioms cylinder_upper
#print axioms cylinder_rate_lsc
#print axioms cylinder_limits_imply_ldp

end CylinderLDP7
