import Std

namespace RelativeRational35

variable {H L G : Type}

/-- A normal form in H * FreeMonoid(L); identity H factors are permitted. -/
inductive Form (H L : Type) where
  | done : H → Form H L
  | more : H → L → Form H L → Form H L

def eval (base : H → G) (step : H → L → G → G) : Form H L → G
  | .done h => base h
  | .more h l t => step h l (eval base step t)

/-- Equality of evaluated forms reduces to their first different factor.
    The rational-subset tests establish zero and first-factor separation;
    left cancellation supplies the last hypothesis. -/
theorem first_factor_injective (base : H → G) (step : H → L → G → G)
    (hb : Function.Injective base)
    (hz : ∀ h l t h', step h l (eval base step t) ≠ base h')
    (hf : ∀ h l t h' l' t',
      step h l (eval base step t) = step h' l' (eval base step t') → h = h' ∧ l = l')
    (hc : ∀ h l, Function.Injective (step h l)) : Function.Injective (eval base step) := by
  intro x y heq
  induction x generalizing y with
  | done h =>
    cases y with
    | done h' =>
      change base h = base h' at heq
      rw [hb heq]
    | more h' l' t' =>
      exact False.elim (hz h' l' t' h heq.symm)
  | more h l t ih =>
    cases y with
    | done h' => exact False.elim (hz h l t h' heq)
    | more h' l' t' =>
      change step h l (eval base step t) = step h' l' (eval base step t') at heq
      obtain ⟨hh, hl⟩ := hf h l t h' l' t' heq
      subst h'
      subst l'
      rw [ih (hc h l heq)]

variable {A Q : Type}

/-- Word-problem grammar for free cancellation, with silent NFA letters. -/
inductive Null (bar : A → A) : List (Option A) → Prop where
  | nil : Null bar []
  | silent : Null bar [none]
  | join {u v} : Null bar u → Null bar v → Null bar (u ++ v)
  | wrap (a) {u} : Null bar u → Null bar ([some a] ++ u ++ [some (bar a)])

def Path (edge : Q → Option A → Q → Prop) : List (Option A) → Q → Q → Prop
  | [], p, q => p = q
  | a :: w, p, q => ∃ r, edge p a r ∧ Path edge w r q

theorem path_append (edge : Q → Option A → Q → Prop)
    (u v : List (Option A)) (p q : Q) :
    Path edge (u ++ v) p q ↔ ∃ r, Path edge u p r ∧ Path edge v r q := by
  induction u generalizing p with
  | nil =>
    simp [Path]
  | cons a u ih =>
    simp only [List.cons_append, Path]
    constructor
    · rintro ⟨s, hs, hp⟩
      obtain ⟨r, hr, hq⟩ := (ih s).mp hp
      exact ⟨r, ⟨s, hs, hr⟩, hq⟩
    · rintro ⟨r, ⟨s, hs, hr⟩, hq⟩
      exact ⟨s, hs, (ih s).mpr ⟨r, hr, hq⟩⟩

/-- Exactly the generated epsilon closure in Benois saturation. -/
inductive Eps (edge : Q → Option A → Q → Prop) (bar : A → A) : Q → Q → Prop where
  | refl (p) : Eps edge bar p p
  | silent {p q} : edge p none q → Eps edge bar p q
  | trans {p r q} : Eps edge bar p r → Eps edge bar r q → Eps edge bar p q
  | wrap {p r s q} (a) : edge p (some a) r → Eps edge bar r s → edge s (some (bar a)) q → Eps edge bar p q

theorem path_single (edge : Q → Option A → Q → Prop) (a : Option A) (p q : Q) :
    Path edge [a] p q ↔ edge p a q := by
  simp [Path]

theorem eps_sound (edge : Q → Option A → Q → Prop) (bar : A → A)
    (p q : Q) (h : Eps edge bar p q) :
    ∃ w, Null bar w ∧ Path edge w p q := by
  induction h with
  | refl p => exact ⟨[], .nil, rfl⟩
  | silent he => exact ⟨[none], .silent, (path_single _ _ _ _).mpr he⟩
  | trans _ _ ih1 ih2 =>
    obtain ⟨u, hu, pu⟩ := ih1
    obtain ⟨v, hv, pv⟩ := ih2
    exact ⟨u ++ v, .join hu hv, (path_append _ _ _ _ _).mpr ⟨_, pu, pv⟩⟩
  | wrap a h1 _ h2 ih =>
    obtain ⟨u, hu, pu⟩ := ih
    refine ⟨[some a] ++ u ++ [some (bar a)], .wrap a hu, ?_⟩
    apply (path_append _ _ _ _ _).mpr
    refine ⟨_, (path_append _ _ _ _ _).mpr ⟨_, (path_single _ _ _ _).mpr h1, pu⟩, ?_⟩
    exact (path_single _ _ _ _).mpr h2

theorem eps_complete (edge : Q → Option A → Q → Prop) (bar : A → A)
    (w : List (Option A)) (h : Null bar w) (p q : Q) (hp : Path edge w p q) :
    Eps edge bar p q := by
  induction h generalizing p q with
  | nil =>
    change p = q at hp
    subst q
    exact .refl p
  | silent => exact .silent ((path_single _ _ _ _).mp hp)
  | join _ _ ih1 ih2 =>
    obtain ⟨r, pr, rq⟩ := (path_append _ _ _ _ _).mp hp
    exact .trans (ih1 p r pr) (ih2 r q rq)
  | wrap a _ ih =>
    obtain ⟨s, ps, sq⟩ := (path_append _ _ _ _ _).mp hp
    obtain ⟨r, pr, rs⟩ := (path_append _ _ _ _ _).mp ps
    exact .wrap a ((path_single _ _ _ _).mp pr) (ih r s rs) ((path_single _ _ _ _).mp sq)

theorem eps_exact (edge : Q → Option A → Q → Prop) (bar : A → A) (p q : Q) :
    Eps edge bar p q ↔ ∃ w, Null bar w ∧ Path edge w p q := by
  constructor
  · exact eps_sound edge bar p q
  · rintro ⟨w, hw, hp⟩
    exact eps_complete edge bar w hw p q hp

#print axioms first_factor_injective
#print axioms path_append
#print axioms path_single
#print axioms eps_sound
#print axioms eps_complete
#print axioms eps_exact

end RelativeRational35
