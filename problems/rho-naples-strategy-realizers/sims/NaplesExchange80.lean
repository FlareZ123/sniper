import Std
namespace NaplesExchange80
set_option maxHeartbeats 0

-- Free spots are represented by a Boolean predicate on the half-open street [0,n).
def better (a x y : Nat) : Prop :=
  (x ≤ a ∧ (a < y ∨ y < x)) ∨ (a < x ∧ a < y ∧ x < y)

def Choice (n : Nat) (H : Nat → Bool) (a r p : Nat) : Prop :=
  p < n ∧ H p = true ∧ a-r ≤ p ∧
  ∀ q, q<n → H q=true → a-r≤q → ¬better a q p

def erase (H : Nat → Bool) (p : Nat) : Nat → Bool := fun q => if q=p then false else H q

def swap (H : Nat → Bool) (x y : Nat) : Nat → Bool :=
  fun q => if q=x then true else if q=y then false else H q

def NextRight (n : Nat) (H : Nat → Bool) (p z : Nat) : Prop :=
  p<z ∧ z<n ∧ H z=true ∧ ∀ q, p<q → q<z → H q=false

theorem better_total (a p q : Nat) (hne : p≠q) : better a p q ∨ better a q p := by
  unfold better; omega

theorem better_trans (a x y z : Nat) (hxy : better a x y) (hyz : better a y z) : better a x z := by
  unfold better at *; omega

theorem better_asymm (a x y : Nat) (hxy : better a x y) : ¬better a y x := by
  unfold better at *; omega

theorem choice_unique (n : Nat) (H : Nat→Bool) (a r p q : Nat)
    (hp : Choice n H a r p) (hq : Choice n H a r q) : p=q := by
  apply Classical.byContradiction
  intro hn
  rcases better_total a p q hn with hb|hb
  · exact hq.2.2.2 p hp.1 hp.2.1 hp.2.2.1 hb
  · exact hp.2.2.2 q hq.1 hq.2.1 hq.2.2.1 hb

-- The exact parking position is determined by whether this car moves backward.
theorem support_choice (n : Nat) (H : Nat→Bool) (a r s p q : Nat)
    (hp : Choice n H a r p) (hq : Choice n H a s q) (hs : p<a ↔ q<a) : p=q := by
  have hpr := hp.2.2.1
  have hqs := hq.2.2.1
  apply Classical.byContradiction
  intro hn
  rcases Nat.lt_or_gt_of_ne hn with hlt|hlt
  · by_cases h : q<a
    · exact hp.2.2.2 q hq.1 hq.2.1 (by omega) (by unfold better; omega)
    · have hpa : a≤p := by omega
      exact hq.2.2.2 p hp.1 hp.2.1 (by omega) (by unfold better; omega)
  · by_cases h : p<a
    · exact hq.2.2.2 p hp.1 hp.2.1 (by omega) (by unfold better; omega)
    · have hqa : a≤q := by omega
      exact hp.2.2.2 q hq.1 hq.2.1 (by omega) (by unfold better; omega)

-- A canonical choice is the least eligible free spot. Every other eligible
-- free spot is strictly above both the chosen spot and the preference.
theorem canonical_other (n : Nat) (H : Nat→Bool) (a p q : Nat)
    (hp : Choice n H a (a-p) p) (hq : q<n) (hf : H q=true)
    (he : a-(a-p)≤q) (hne : q≠p) : p<q ∧ a<q := by
  have hnb := hp.2.2.2 q hq hf he
  unfold better at hnb
  omega

theorem above_eligible (a p q : Nat) (h : p<q) : a-(a-p)≤q := by omega

theorem next_right_choice (n : Nat) (H : Nat→Bool) (a p z : Nat)
    (hp : Choice n H a (a-p) p) (hz : NextRight n H p z) :
    Choice n (erase H p) a (a-p) z := by
  obtain ⟨hpz,hzn,hzf,hmin⟩ := hz
  have hza := (canonical_other n H a p z hp hzn hzf (above_eligible a p z hpz) (by omega)).2
  refine ⟨hzn,by simp [erase,show z≠p by omega,hzf],by omega,?_⟩
  intro q hqn hqf hqe hb
  have hqne : q≠p := by intro h; subst q; simp [erase] at hqf
  have hqH : H q=true := by simpa [erase,hqne] using hqf
  obtain ⟨hpq,haq⟩ := canonical_other n H a p q hp hqn hqH hqe hqne
  have hqz : q<z := by unfold better at hb; omega
  simp [hmin q hpq hqz] at hqH

-- Decrementing one positive canonical budget removes exactly its chosen
-- spot from the eligible free spots, and sends that car to the next-right
-- free spot if it exists.
theorem decrement_choice (n : Nat) (H : Nat→Bool) (a p z : Nat)
    (hp : Choice n H a (a-p) p) (hpa : p<a) :
    Choice n H a (a-p-1) z ↔ NextRight n H p z := by
  constructor
  · intro hz
    have hzp : p<z := by have := hz.2.2.1; omega
    refine ⟨hzp,hz.1,hz.2.1,?_⟩
    have hza := (canonical_other n H a p z hp hz.1 hz.2.1 (by omega) (by omega)).2
    intro q hpq hqz
    cases hqf : H q
    · rfl
    · have hqa := (canonical_other n H a p q hp (by have := hz.1; omega) hqf (by omega) (by omega)).2
      exact False.elim (hz.2.2.2 q (by have := hz.1; omega) hqf (by omega) (by unfold better; omega))
  · intro hz
    obtain ⟨hpz,hzn,hzf,hmin⟩ := hz
    have hza := (canonical_other n H a p z hp hzn hzf (by omega) (by omega)).2
    refine ⟨hzn,hzf,by omega,?_⟩
    intro q hqn hqf hqe hb
    have hpq : p<q := by omega
    have hqa := (canonical_other n H a p q hp hqn hqf (by omega) (by omega)).2
    have hqz : q<z := by unfold better at hb; omega
    simp [hmin q hpq hqz] at hqf

-- One-hole discrepancy: original free set H, altered free set swap H x y.
-- x is an original occupied spot which is now free, and y is an original
-- free spot which is now occupied. For q different from y, either retain q
-- or take the additional free spot x, solely by comparing priorities.
theorem keep_choice (n : Nat) (H : Nat→Bool) (a r q x y : Nat)
    (hq : Choice n H a r q) (hx : H x=false) (hxy : x<y) (hqy : q≠y)
    (hn : ¬(x<n ∧ a-r≤x ∧ better a x q)) : Choice n (swap H x y) a r q := by
  have hqx : q≠x := by intro h; subst q; simp_all [Choice]
  refine ⟨hq.1,by simp [swap,hqx,hqy,hq.2.1],hq.2.2.1,?_⟩
  intro t htn htf hte hb
  by_cases htx : t=x
  · subst t; exact hn ⟨htn,hte,hb⟩
  · have hty : t≠y := by intro h; subst t; simp [swap,htx] at htf
    have htH : H t=true := by simpa [swap,htx,hty] using htf
    exact hq.2.2.2 t htn htH hte hb

theorem take_extra (n : Nat) (H : Nat→Bool) (a r q x y : Nat)
    (hq : Choice n H a r q) (hx : x<n ∧ a-r≤x ∧ better a x q) :
    Choice n (swap H x y) a r x := by
  refine ⟨hx.1,by simp [swap],hx.2.1,?_⟩
  intro t htn htf hte hb
  have htx : t≠x := by intro h; subst t; unfold better at hb; omega
  have hty : t≠y := by intro h; subst t; simp [swap,htx] at htf
  have htH : H t=true := by simpa [swap,htx,hty] using htf
  exact hq.2.2.2 t htn htH hte (better_trans a t x q hb hx.2.2)

theorem extra_update_order (n : Nat) (H : Nat→Bool) (a r q x y : Nat)
    (hq : Choice n H a r q) (hy : y<n ∧ H y=true) (hxy : x<y)
    (hqy : q≠y) (hx : a-r≤x ∧ better a x q) : q<y := by
  have hn := hq.2.2.2 y hy.1 hy.2 (by omega)
  have hb := hx.2
  unfold better at hn hb
  omega

-- If the original choice equals the removed spot y, canonicality gives the
-- simplification: the additional spot x is chosen iff it is eligible.
theorem lost_take_extra (n : Nat) (H : Nat→Bool) (a y x : Nat)
    (hy : Choice n H a (a-y) y) (hxy : x<y) (he : a-(a-y)≤x) :
    Choice n (swap H x y) a (a-y) x := by
  have hxn : x<n := by have := hy.1; omega
  refine ⟨hxn,by simp [swap],he,?_⟩
  intro q hqn hqf hqe hb
  have hqx : q≠x := by intro h; subst q; unfold better at hb; omega
  have hqy : q≠y := by intro h; subst q; simp [swap,hqx] at hqf
  have hqH : H q=true := by simpa [swap,hqx,hqy] using hqf
  obtain ⟨hyq,haq⟩ := canonical_other n H a y q hy hqn hqH hqe hqy
  unfold better at hb
  omega

theorem lost_take_next (n : Nat) (H : Nat→Bool) (a y x z : Nat)
    (hy : Choice n H a (a-y) y) (hxy : x<y) (he : x<a-(a-y))
    (hz : NextRight n H y z) : Choice n (swap H x y) a (a-y) z := by
  have h := next_right_choice n H a y z hy hz
  have hzx : z≠x := by have := hz.1; omega
  refine ⟨h.1,by simpa [swap,erase,hzx] using h.2.1,h.2.2.1,?_⟩
  intro q hqn hqf hqe hb
  have hqx : q≠x := by omega
  exact h.2.2.2 q hqn (by simpa [swap,erase,hqx] using hqf) hqe hb

theorem lost_failure (n : Nat) (H : Nat→Bool) (a y x : Nat)
    (hy : Choice n H a (a-y) y) (hxy : x<y) (he : x<a-(a-y))
    (hn : ∀ q, y<q → q<n → H q=false) :
    ¬∃ z, Choice n (swap H x y) a (a-y) z := by
  rintro ⟨z,hz⟩
  have hzx : z≠x := by have := hz.2.2.1; omega
  have hzy : z≠y := by intro h; subst z; have := hz.2.1; simp [swap,hzx] at this
  have hzH : H z=true := by simpa [swap,hzx,hzy] using hz.2.1
  have hyz := (canonical_other n H a y z hy hz.1 hzH hz.2.2.1 hzy).1
  simp [hn z hyz hz.1] at hzH

-- The elementary set equalities used by the suffix exchange automaton.
theorem keep_update (H : Nat→Bool) (q x y : Nat) (hqx : q≠x) (hqy : q≠y) :
    erase (swap H x y) q = swap (erase H q) x y := by
  funext t; unfold erase swap
  by_cases ht : t=q
  · subst t; simp [hqx,hqy]
  · simp [ht]

theorem take_update (H : Nat→Bool) (q x y : Nat) (hqx : q≠x) (hqy : q≠y)
    (hxy : x≠y) (hx : H x=false) (hq : H q=true) :
    erase (swap H x y) x = swap (erase H q) q y := by
  funext t
  by_cases ht : t=q
  · subst t; simp [erase,swap,hqx,hqy,hq]
  · by_cases ht' : t=x
    · subst t; simp [erase,swap,ht,hxy,hx]
    · simp [erase,swap,ht,ht']

theorem merge_update (H : Nat→Bool) (x y : Nat) (hxy : x≠y) (hx : H x=false) :
    erase (swap H x y) x = erase H y := by
  funext t
  by_cases ht : t=x
  · subst t; simp [erase,swap,hxy,hx]
  · simp [erase,swap,ht]

theorem lost_update (H : Nat→Bool) (x y z : Nat) (hxy : x≠y) (hxz : x≠z) (hyz : y≠z) :
    erase (swap H x y) z = swap (erase H y) x z := by
  funext t
  by_cases ht : t=x
  · subst t; simp [erase,swap,hxz]
  · by_cases ht' : t=y
    · subst t; simp [erase,swap,ht,hyz]
    · by_cases ht'' : t=z
      · subst t; simp [erase,swap,ht]
      · simp [erase,swap,ht,ht',ht'']

theorem init_update (H : Nat→Bool) (x y : Nat) (hxy : x≠y) (hx : H x=true) :
    erase H y = swap (erase H x) x y := by
  funext t
  by_cases ht : t=x
  · subst t; simp [erase,swap,hxy,hx]
  · simp [erase,swap,ht]

inductive Trace (n : Nat) : (Nat→Bool) → List (Nat×Nat) → List Nat → Prop where
  | nil (H : Nat→Bool) : Trace n H [] []
  | cons {H : Nat→Bool} {a r p : Nat} {ar : List (Nat×Nat)} {out : List Nat} :
      Choice n H a r p → Trace n (erase H p) ar out → Trace n H ((a,r)::ar) (p::out)

def prefs : List (Nat×Nat) → List Nat := List.map Prod.fst

def support : List (Nat×Nat) → List Nat → List Bool
  | (a,_)::ar,p::out => decide (p<a)::support ar out
  | _,_ => []

theorem trace_support_unique (n : Nat) (H : Nat→Bool)
    (ar bs : List (Nat×Nat)) (out out' : List Nat)
    (ht : Trace n H ar out) (ht' : Trace n H bs out')
    (ha : prefs ar=prefs bs) (hs : support ar out=support bs out') : out=out' := by
  induction ht generalizing bs out' with
  | nil => cases bs <;> simp [prefs] at ha
           cases ht'; rfl
  | @cons H a r p ar out hc ht ih =>
    cases ht' with
    | nil => simp [prefs] at ha
    | @cons _ b s q bs out' hc' ht' =>
      simp only [prefs,List.map,List.cons.injEq] at ha
      obtain ⟨hab,ha⟩ := ha
      subst b
      simp only [support,List.cons.injEq] at hs
      obtain ⟨hh,hs⟩ := hs
      have he := support_choice n H a r s p q hc hc' (by simpa using hh)
      subst q
      rw [ih bs out' ht' ha hs]

-- Generic exact cover criterion in a product of bounded natural-number chains.
theorem cover_minimal {I : Type} [DecidableEq I] (success : (I→Nat) → Prop) (c : I→Nat)
    (mono : ∀ a b, (∀ i, a i≤b i) → success a → success b)
    (hc : success c)
    (hcover : ∀ i, 0<c i → ¬success (fun j => if j=i then c j-1 else c j)) :
    ∀ d, (∀ i, d i≤c i) → success d → d=c := by
  intro d hdc hd
  funext i
  apply Classical.byContradiction
  intro hn
  have hlt : d i<c i := by have := hdc i; omega
  apply hcover i (by omega)
  apply mono d _ _ hd
  intro j
  by_cases hji : j=i
  · subst j; simp; omega
  · simp [hji,hdc j]

#print axioms support_choice
#print axioms trace_support_unique
#print axioms canonical_other
#print axioms decrement_choice
#print axioms next_right_choice
#print axioms keep_choice
#print axioms take_extra
#print axioms extra_update_order
#print axioms lost_take_extra
#print axioms lost_take_next
#print axioms lost_failure
#print axioms keep_update
#print axioms take_update
#print axioms merge_update
#print axioms lost_update
#print axioms init_update
#print axioms cover_minimal
end NaplesExchange80
