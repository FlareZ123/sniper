/- Abstract set-theoretic core of downward-available guard persistence.
   The manuscript derives the path, boundary-crossing and closure premises
   from AM and NoBad. No mathematical axioms are added. -/
namespace MedicoDownGuard11
abbrev S (X : Type) := X → Prop

def Sub {X : Type} (a b : S X) : Prop := ∀ x, a x → b x

def Del {X : Type} (a : S X) (p : X) : S X := fun x => a x ∧ x ≠ p

def Add {X : Type} (a : S X) (p : X) : S X := fun x => a x ∨ x = p

def Meet {X : Type} (a b : S X) : S X := fun x => a x ∧ b x

def Down {X : Type} (C : S X → Prop) (a : S X) : S X :=
  fun p => a p ∧ C (Del a p)

 theorem sub_trans {X : Type} {a b c : S X} (ab : Sub a b) (bc : Sub b c) : Sub a c :=
  fun x ax => bc x (ab x ax)

 theorem add_sub {X : Type} {a b : S X} {p : X} (ab : Sub a b) (bp : b p) :
    Sub (Add a p) b := by
  intro x hx
  rcases hx with hx | h
  · exact ab x hx
  · exact h.symm ▸ bp

inductive AddPath {X : Type} (R : S X → Prop) : S X → S X → Prop where
| refl (x : S X) (hx : R x) : AddPath R x x
| cons (x y : S X) (p : X) (hx : R x) (hp : ¬ x p)
    (rest : AddPath R (Add x p) y) : AddPath R x y

 theorem path_start {X : Type} {R : S X → Prop} {a b : S X} (h : AddPath R a b) : R a := by
  cases h with
  | refl _ hx => exact hx
  | cons _ _ _ hx _ _ => exact hx

 theorem path_sub {X : Type} {R : S X → Prop} {a b : S X} (h : AddPath R a b) : Sub a b := by
  induction h with
  | refl => exact fun _ hx => hx
  | cons _ _ _ _ _ _ ih => exact fun x hx => ih x (Or.inl hx)

-- First step of a monotone addition path at which all designated bits occur.
 theorem first_cover_step {X : Type} {R : S X → Prop} {v k d : S X}
    (path : AddPath R v k) (miss : ¬ Sub d v) (cover : Sub d k) :
    ∃ x p, R x ∧ R (Add x p) ∧ ¬ x p ∧ ¬ v p ∧ d p ∧
      Sub d (Add x p) ∧ Sub (Add x p) k ∧ Sub v x := by
  classical
  induction path with
  | refl x hx => exact False.elim (miss cover)
  | cons x y p hx hp rest ih =>
    by_cases h : Sub d (Add x p)
    · have dp : d p := by
        apply Classical.byContradiction
        intro hn
        apply miss
        intro q dq
        rcases h q dq with qx | eq
        · exact qx
        · exact False.elim (hn (eq ▸ dq))
      exact ⟨x, p, hx, path_start rest, hp, hp, dp, h, path_sub rest, fun _ z => z⟩
    · obtain ⟨w, q, hw, hwq, hq, hn, dq, cd, ck, av⟩ := ih h cover
      exact ⟨w, q, hw, hwq, hq, fun xq => hn (Or.inl xq), dq, cd, ck,
        fun z hz => av z (Or.inl hz)⟩

-- In an isometric family, a proper actual subset of a necessarily omits
-- some coordinate deletable at a: take the first geodesic step.
 theorem down_determines_subset {X : Type} {C : S X → Prop} {a h : S X}
    (hc : C h) (ha : Sub h a) (dh : Sub (Down C a) h)
    (first : ∀ t, C t → Sub t a → ¬ Sub a t →
      ∃ p, a p ∧ ¬ t p ∧ C (Del a p)) : Sub a h := by
  classical
  apply Classical.byContradiction
  intro hn
  obtain ⟨p, ap, nh, del⟩ := first h hc ha hn
  exact nh (dh p ⟨ap, del⟩)

-- C is the all-tags layer, R the layer after deleting the other tag.
-- The boundary premise is the crossing of that tag on a geodesic in the
-- outside-p edge boundary; the meet and first-step premises concern C.
 theorem persistent_down_bits {X : Type} {C R : S X → Prop} {a b v k : S X}
    (ca : C a) (ak : Sub a k) (vk : Sub v k)
    (path : AddPath R v k)
    (meetClosed : ∀ x y, C x → C y → C (Meet x y))
    (first : ∀ t, C t → Sub t a → ¬ Sub a t →
      ∃ p, a p ∧ ¬ t p ∧ C (Del a p))
    (leastR : ∀ x, R x → Sub b x)
    (closeJoin : ∀ x, C x → Sub a x → Sub b x → Sub k x)
    (closeV : ∀ x, C x → Sub v x → Sub k x)
    (cross : ∀ x p, R x → R (Add x p) → ¬ x p → Down C a p →
      Sub (Add x p) k →
      ∃ z, C z ∧ C (Add z p) ∧ R (Add z p) ∧ ¬ z p ∧
        Sub z k ∧ Sub (Meet x (Del a p)) z) :
    Sub (Down C a) v := by
  classical
  apply Classical.byContradiction
  intro miss
  have dk : Sub (Down C a) k := fun p hp => ak p hp.1
  obtain ⟨x, p, rx, rxp, nxp, nvp, dp, dx, xk, vx⟩ :=
    first_cover_step path miss dk
  obtain ⟨z, cz, czp, rzp, nzp, zk, lo⟩ := cross x p rx rxp nxp dp xk
  have dw : Sub (Down C a) (Add z p) := by
    intro q dq
    by_cases eq : q = p
    · exact Or.inr eq
    · have xq : x q := (dx q dq).resolve_right eq
      exact Or.inl (lo q ⟨xq, dq.1, eq⟩)
  have cm : C (Meet (Add z p) a) := meetClosed _ _ czp ca
  have ma : Sub (Meet (Add z p) a) a := fun _ h => h.2
  have dm : Sub (Down C a) (Meet (Add z p) a) := fun q dq => ⟨dw q dq, dq.1⟩
  have am : Sub a (Meet (Add z p) a) := down_determines_subset cm ma dm first
  have aw : Sub a (Add z p) := fun q aq => (am q aq).1
  have kw : Sub k (Add z p) := closeJoin _ czp aw (leastR _ rzp)
  have vz : Sub v z := by
    intro q vq
    rcases kw q (vk q vq) with zq | eq
    · exact zq
    · exact False.elim (nvp (eq ▸ vq))
  exact nzp (closeV _ cz vz p (ak p dp.1))

 theorem triple_transversal_impossible {X : Type} {C : S X → Prop} {a v w : S X}
    (nonempty : ∃ p, Down C a p)
    (av : Sub (Down C a) v) (aw : Sub (Down C a) w)
    (empty : ∀ p, a p → v p → w p → False) : False := by
  obtain ⟨p, dp⟩ := nonempty
  exact empty p dp.1 (av p dp) (aw p dp)

#print axioms first_cover_step
#print axioms down_determines_subset
#print axioms persistent_down_bits
#print axioms triple_transversal_impossible
end MedicoDownGuard11
