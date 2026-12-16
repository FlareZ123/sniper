import Std

/-! Independent reconstruction of the cyclic peeling construction for
Song--Cao's linear ordered-deficiency question.  Graphs are symmetric
relations on vertex labels below n. Every step explicitly requires a K4
and deletes precisely its two disjoint diagonals. -/
namespace ORS113
abbrev Graph := Nat → Nat → Prop

def shift (n x d : Nat) : Nat := if x + d < n then x + d else x + d - n

def EqEdge (u v x y : Nat) : Prop := (u = x ∧ v = y) ∨ (u = y ∧ v = x)

def Class (n d u v : Nat) : Prop := u < n ∧ v < n ∧ (v = shift n u d ∨ u = shift n v d)

def Valid (n d : Nat) : Prop := 0 < d ∧ 2*d < n

theorem shift_lt (hx : x < n) (hd : d < n) : shift n x d < n := by
  unfold shift; split <;> omega

theorem shift_ne (hx : x < n) (hd : 0 < d) (hdn : d < n) : shift n x d ≠ x := by
  unfold shift; split <;> omega

theorem shift_inj (hx : x < n) (hy : y < n) (hd : d < n)
    (h : shift n x d = shift n y d) : x = y := by
  unfold shift at h; split at h <;> split at h <;> omega

theorem shift_comp (hx : x < n) (hs : a+b < n) :
    shift n (shift n x a) b = shift n x (a+b) := by
  unfold shift; split <;> split <;> split <;> omega

theorem shift_back (hx : x < n) (hd : 0 < d) (hdn : d < n) :
    shift n (shift n x d) (n-d) = x := by
  unfold shift; split <;> split <;> omega

theorem shift_same (hx : x < n) (ha : a < n) (hb : b < n)
    (h : shift n x a = shift n x b) : a = b := by
  unfold shift at h; split at h <;> split at h <;> omega

theorem shift_opposite (hx : x < n) (ha : 0 < a) (han : a < n)
    (hb : 0 < b) (hbn : b < n) (h : shift n (shift n x a) b = x) : a+b = n := by
  unfold shift at h; split at h <;> split at h <;> omega

theorem class_ne (hv : Valid n d) (h : Class n d u v) : u ≠ v := by
  rcases hv with ⟨hd, hdn⟩
  rcases h with ⟨hu,hv,h⟩
  intro he; subst v
  rcases h with h|h <;> exact shift_ne hu hd (by omega) h.symm

theorem class_sym (h : Class n d u v) : Class n d v u := by
  rcases h with ⟨hu,hv,h⟩; exact ⟨hv,hu,h.symm⟩

theorem class_eq (ha : Valid n a) (hb : Valid n b)
    (h1 : Class n a u v) (h2 : Class n b u v) : a=b := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  rcases h1 with ⟨hu,hv,h1⟩; rcases h2 with ⟨_,_,h2⟩
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2
  · exact shift_same hu (by omega) (by omega) (h1.symm.trans h2)
  · have hh : shift n (shift n u a) b = u := by rw [← h1, ← h2]
    have := shift_opposite hu ha (by omega) hb (by omega) hh
    omega
  · have hh : shift n (shift n v a) b = v := by rw [← h1, ← h2]
    have := shift_opposite hv ha (by omega) hb (by omega) hh
    omega
  · exact shift_same hv (by omega) (by omega) (h1.symm.trans h2)

theorem class_shift (hx : x < n) (hd : d < n) : Class n d x (shift n x d) :=
  ⟨hx, shift_lt hx hd, Or.inl rfl⟩

theorem class_of_eqEdge (h : EqEdge u v x y) (hc : Class n d x y) : Class n d u v := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact hc
  · exact class_sym hc

theorem eqEdge_sym (h : EqEdge u v x y) : EqEdge x y u v := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨rfl,rfl⟩

theorem eqEdge_flip (h : EqEdge u v x y) : EqEdge u v y x := by
  rcases h with h|h
  · exact Or.inr h
  · exact Or.inl h

theorem edge_start_inj (hv : Valid n d) (hx : x<n) (hy : y<n)
    (h : EqEdge x (shift n x d) y (shift n y d)) : x=y := by
  rcases hv with ⟨hd,hdn⟩
  rcases h with ⟨h,_⟩|⟨h1,h2⟩
  · exact h
  · have he : shift n (shift n x d) d = x := by rw [h2,h1]
    have := shift_opposite hx hd (by omega) hd (by omega) he
    omega

def Complete (n : Nat) : Graph := fun u v => u<n ∧ v<n ∧ u≠v

def Delete (G : Graph) (x y z w : Nat) : Graph :=
  fun u v => G u v ∧ ¬EqEdge u v x w ∧ ¬EqEdge u v y z

def KFour (n : Nat) (G : Graph) (x y z w : Nat) : Prop :=
  x<n ∧ y<n ∧ z<n ∧ w<n ∧
  x≠y ∧ x≠z ∧ x≠w ∧ y≠z ∧ y≠w ∧ z≠w ∧
  G x y ∧ G x z ∧ G x w ∧ G y z ∧ G y w ∧ G z w

inductive Peel (n : Nat) : Graph → Graph → Prop where
  | step {G : Graph} {x y z w : Nat} : KFour n G x y z w → Peel n G (Delete G x y z w)

inductive Reach (n : Nat) : Graph → Nat → Graph → Prop where
  | zero (G : Graph) : Reach n G 0 G
  | succ {G H J : Graph} {k : Nat} : Reach n G k H → Peel n H J → Reach n G (k+1) J

theorem Reach.trans {G H J : Graph} (h1 : Reach n G k H) (h2 : Reach n H l J) :
    Reach n G (k+l) J := by
  induction h2 with
  | zero => simpa using h1
  | succ h2 hstep ih => simpa [Nat.add_assoc] using Reach.succ ih hstep

def Live (n : Nat) (G : Graph) (S : Nat → Prop) : Prop :=
  ∀ d, S d → Valid n d ∧ ∀ u v, Class n d u v → G u v

def Stage (n : Nat) (G : Graph) (S : Nat → Prop) (k : Nat) : Prop :=
  ∃ H, Reach n G (n*k) H ∧ Live n H S

theorem live_complete (h : ∀ d, S d → Valid n d) : Live n (Complete n) S := by
  intro d hd; refine ⟨h d hd, ?_⟩
  intro u v hc; exact ⟨hc.1,hc.2.1,class_ne (h d hd) hc⟩

theorem stage_zero (h : Live n G S) : Stage n G S 0 := by
  exact ⟨G, by simpa using Reach.zero (n:=n) G, h⟩

theorem stage_trans (h1 : Stage n G S k)
    (h2 : ∀ H, Live n H S → Stage n H T l) : Stage n G T (k+l) := by
  obtain ⟨H, hh, hl⟩ := h1
  obtain ⟨J, hj, hjl⟩ := h2 H hl
  refine ⟨J, ?_, hjl⟩
  simpa [Nat.mul_add] using hh.trans hj

theorem stage_mono (h : Stage n G S k) (hst : ∀ d, T d → S d) : Stage n G T k := by
  obtain ⟨H, hr, hl⟩ := h
  exact ⟨H,hr,fun d hd => hl d (hst d hd)⟩


-- Quadruple for a translated parallelogram: x, x+a, x+b, x+a+b.
def Phase (n : Nat) (G : Graph) (a b i : Nat) : Graph :=
  fun u v => G u v ∧ ∀ j, j<i →
    ¬ EqEdge u v j (shift n j (a+b)) ∧
    ¬ EqEdge u v (shift n j a) (shift n j b)

theorem phase_zero : Phase n G a b 0 = G := by
  funext u v; apply propext; simp [Phase]

theorem phase_succ : Phase n G a b (i+1) =
    Delete (Phase n G a b i) i (shift n i a) (shift n i b) (shift n i (a+b)) := by
  funext u v; apply propext
  constructor
  · intro h; refine ⟨⟨h.1,fun j hj => h.2 j (by omega)⟩, ?_, ?_⟩
    · exact (h.2 i (by omega)).1
    · exact (h.2 i (by omega)).2
  · intro h; refine ⟨h.1.1, ?_⟩
    intro j hj
    by_cases hji : j=i
    · subst j; exact h.2
    · exact h.1.2 j (by omega)

theorem class_sum (hx : x<n) (ha : Valid n a) (hb : Valid n b)
    (hc : c = a+b ∨ c = n-(a+b)) : Class n c x (shift n x (a+b)) := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  rcases hc with rfl|rfl
  · exact class_shift hx (by omega)
  · exact ⟨hx, shift_lt hx (by omega), Or.inr (shift_back hx (by omega) (by omega)).symm⟩

theorem class_diff (hx : x<n) (ha : Valid n a) (hb : Valid n b)
    (hab : b<a) : Class n (a-b) (shift n x a) (shift n x b) := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  have he : b+(a-b)=a := by omega
  refine ⟨shift_lt hx (by omega),shift_lt hx (by omega),Or.inr ?_⟩
  rw [shift_comp hx (by omega),he]

theorem class_side1 (hx : x<n) (ha : Valid n a) (hb : Valid n b) :
    Class n a (shift n x b) (shift n x (a+b)) := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  have hh := class_shift (n:=n) (x:=shift n x b) (d:=a) (shift_lt hx (by omega)) (by omega)
  rw [shift_comp hx (by omega),Nat.add_comm b a] at hh
  exact hh

theorem class_side2 (hx : x<n) (ha : Valid n a) (hb : Valid n b) :
    Class n b (shift n x a) (shift n x (a+b)) := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  have hh := class_shift (n:=n) (x:=shift n x a) (d:=b) (shift_lt hx (by omega)) (by omega)
  rw [shift_comp hx (by omega)] at hh
  exact hh

theorem diag1_inj (ha : Valid n a) (hb : Valid n b) (hc : Valid n c)
    (hcs : c=a+b ∨ c=n-(a+b)) (hx : x<n) (hy : y<n)
    (h : EqEdge x (shift n x (a+b)) y (shift n y (a+b))) : x=y := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩; rcases hc with ⟨hc,hcn⟩
  rcases h with ⟨h,_⟩|⟨h1,h2⟩
  · exact h
  · have hh : shift n (shift n x (a+b)) (a+b) = x := by rw [h2,h1]
    have he := shift_opposite hx (by omega : 0<a+b) (by omega) (by omega : 0<a+b) (by omega) hh
    rcases hcs with hcs|hcs <;> omega

theorem diag2_inj (ha : Valid n a) (hb : Valid n b) (hab : b<a)
    (hx : x<n) (hy : y<n)
    (h : EqEdge (shift n x a) (shift n x b) (shift n y a) (shift n y b)) : x=y := by
  rcases ha with ⟨ha,han⟩; rcases hb with ⟨hb,hbn⟩
  have hd : Valid n (a-b) := by unfold Valid; omega
  have he : b+(a-b)=a := by omega
  have hx' : shift n (shift n x b) (a-b) = shift n x a := by rw [shift_comp hx (by omega),he]
  have hy' : shift n (shift n y b) (a-b) = shift n y a := by rw [shift_comp hy (by omega),he]
  have hh : EqEdge (shift n x b) (shift n (shift n x b) (a-b))
      (shift n y b) (shift n (shift n y b) (a-b)) := by
    rw [hx',hy']
    exact eqEdge_flip (eqEdge_sym (eqEdge_flip (eqEdge_sym h)))
  exact shift_inj hx hy (by omega) (edge_start_inj hd (shift_lt hx (by omega)) (shift_lt hy (by omega)) hh)

theorem phase_keep (ha : Valid n a) (hb : Valid n b) (hc : Valid n c)
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hi : i≤n)
    (hp : Valid n p) (hpc : p≠c) (hpd : p≠a-b) (hcl : Class n p u v)
    (hg : G u v) : Phase n G a b i u v := by
  refine ⟨hg, ?_⟩; intro j hj
  have hjn : j<n := by omega
  have hd : Valid n (a-b) := by unfold Valid at *; omega
  constructor
  · intro h; exact hpc (class_eq hp hc hcl (class_of_eqEdge h (class_sum hjn ha hb hcs)))
  · intro h; exact hpd (class_eq hp hd hcl (class_of_eqEdge h (class_diff hjn ha hb hab)))

theorem phase_first_diag (ha : Valid n a) (hb : Valid n b) (hc : Valid n c)
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hcd : c≠a-b) (hi : i<n)
    (hg : G i (shift n i (a+b))) : Phase n G a b i i (shift n i (a+b)) := by
  refine ⟨hg, ?_⟩; intro j hj
  have hjn : j<n := by omega
  have hd : Valid n (a-b) := by unfold Valid at *; omega
  constructor
  · intro h; have := diag1_inj ha hb hc hcs hi hjn h; omega
  · intro h
    exact hcd (class_eq hc hd (class_sum hi ha hb hcs) (class_of_eqEdge h (class_diff hjn ha hb hab)))

theorem phase_second_diag (ha : Valid n a) (hb : Valid n b) (hc : Valid n c)
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hcd : c≠a-b) (hi : i<n)
    (hg : G (shift n i a) (shift n i b)) :
    Phase n G a b i (shift n i a) (shift n i b) := by
  refine ⟨hg, ?_⟩; intro j hj
  have hjn : j<n := by omega
  have hd : Valid n (a-b) := by unfold Valid at *; omega
  constructor
  · intro h
    exact hcd (class_eq hc hd (class_of_eqEdge h (class_sum hjn ha hb hcs)) (class_diff hi ha hb hab))
  · intro h; have := diag2_inj ha hb hab hi hjn h; omega

theorem phase_step (hl : Live n G S) (hsA : S a) (hsB : S b) (hsC : S c) (hsD : S (a-b))
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hac : a≠c) (had : a≠a-b)
    (hbc : b≠c) (hbd : b≠a-b) (hcd : c≠a-b) (hi : i<n) :
    Peel n (Phase n G a b i) (Phase n G a b (i+1)) := by
  have ha := (hl a hsA).1; have hb := (hl b hsB).1
  have hc := (hl c hsC).1; have hd := (hl (a-b) hsD).1
  have cxy : Class n a i (shift n i a) := class_shift hi (by unfold Valid at ha; omega)
  have cxz : Class n b i (shift n i b) := class_shift hi (by unfold Valid at hb; omega)
  have cxw := class_sum hi ha hb hcs
  have cyz := class_diff hi ha hb hab
  have cyw := class_side2 hi ha hb
  have czw := class_side1 hi ha hb
  rw [phase_succ]
  apply Peel.step
  exact ⟨hi,cxy.2.1,cxz.2.1,cxw.2.1,
    class_ne ha cxy,class_ne hb cxz,class_ne hc cxw,class_ne hd cyz,class_ne hb cyw,class_ne ha czw,
    phase_keep ha hb hc hcs hab (by omega) ha hac had cxy ((hl a hsA).2 _ _ cxy),
    phase_keep ha hb hc hcs hab (by omega) hb hbc hbd cxz ((hl b hsB).2 _ _ cxz),
    phase_first_diag ha hb hc hcs hab hcd hi ((hl c hsC).2 _ _ cxw),
    phase_second_diag ha hb hc hcs hab hcd hi ((hl (a-b) hsD).2 _ _ cyz),
    phase_keep ha hb hc hcs hab (by omega) hb hbc hbd cyw ((hl b hsB).2 _ _ cyw),
    phase_keep ha hb hc hcs hab (by omega) ha hac had czw ((hl a hsA).2 _ _ czw)⟩

theorem phase_reach (hl : Live n G S) (hsA : S a) (hsB : S b) (hsC : S c) (hsD : S (a-b))
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hac : a≠c) (had : a≠a-b)
    (hbc : b≠c) (hbd : b≠a-b) (hcd : c≠a-b) (hi : i≤n) :
    Reach n G i (Phase n G a b i) := by
  induction i with
  | zero => rw [phase_zero]; exact Reach.zero G
  | succ i ih => exact Reach.succ (ih (by omega)) (phase_step hl hsA hsB hsC hsD hcs hab hac had hbc hbd hcd (by omega))

theorem stage_rule (hl : Live n G S) (hsA : S a) (hsB : S b) (hsC : S c) (hsD : S (a-b))
    (hcs : c=a+b ∨ c=n-(a+b)) (hab : b<a) (hac : a≠c) (had : a≠a-b)
    (hbc : b≠c) (hbd : b≠a-b) (hcd : c≠a-b) :
    Stage n G (fun d => S d ∧ d≠c ∧ d≠a-b) 1 := by
  refine ⟨Phase n G a b n, ?_, ?_⟩
  · simpa using phase_reach hl hsA hsB hsC hsD hcs hab hac had hbc hbd hcd (Nat.le_refl n)
  · intro p hp; have hv := (hl p hp.1).1
    exact ⟨hv,fun u v hcl => phase_keep (hl a hsA).1 (hl b hsB).1 (hl c hsC).1 hcs hab (Nat.le_refl n) hv hp.2.1 hp.2.2 hcl ((hl p hp.1).2 u v hcl)⟩


-- A symbolic schedule needs no finite search or extrapolation.
def Drop (S : Nat → Prop) (c d : Nat) : Nat → Prop := fun p => S p ∧ p≠c ∧ p≠d

def Full (m : Nat) : Nat → Prop := fun p => 1≤p ∧ p≤m

def Hole (L : Nat) : Nat → Prop := fun p => 1≤p ∧ p≤L ∧ p≠L-3

def Rule (n : Nat) (S T : Nat → Prop) : Prop :=
  ∃ a b c, S a ∧ S b ∧ S c ∧ S (a-b) ∧
    (c=a+b ∨ c=n-(a+b)) ∧ b<a ∧ a≠c ∧ a≠a-b ∧ b≠c ∧ b≠a-b ∧ c≠a-b ∧
    (∀ p, T p → Drop S c (a-b) p)

inductive Plan (n : Nat) : (Nat → Prop) → Nat → Prop where
  | zero (S) : Plan n S 0
  | next {S T k} : Rule n S T → Plan n T k → Plan n S (k+1)

theorem nw_rule (a b : Nat) (hsA : S a) (hsB : S b) (hsC : S (a+b)) (hsD : S (a-b))
    (hab : b<a) (hb : 0<b) (hneq : a≠2*b)
    (hT : ∀ p, T p → Drop S (a+b) (a-b) p) : Rule n S T := by
  exact ⟨a,b,a+b,hsA,hsB,hsC,hsD,Or.inl rfl,hab,by omega,by omega,by omega,by omega,by omega,hT⟩

theorem run_rule (h : Rule n S T) (hl : Live n G S) : Stage n G T 1 := by
  rcases h with ⟨a,b,c,ha,hb,hc,hd,hcs,hab,hac,had,hbc,hbd,hcd,ht⟩
  exact stage_mono (stage_rule hl ha hb hc hd hcs hab hac had hbc hbd hcd) ht

theorem run_plan (h : Plan n S k) (hl : Live n G S) : ∃ H, Reach n G (n*k) H := by
  induction h generalizing G with
  | zero S => exact ⟨G, by simpa using Reach.zero (n:=n) G⟩
  | @next S T k hR hP ih =>
    obtain ⟨H, hr, hLive⟩ := run_rule hR hl
    obtain ⟨J, hj⟩ := ih hLive
    refine ⟨J, ?_⟩
    have ht := hr.trans hj
    simpa [Nat.mul_add, Nat.add_comm] using ht

-- Use distinct state predicates with exact arithmetic, not finite graph searches.
theorem hole_plan (n L : Nat) (hL : 8≤L) : ∃ k, Plan n (Hole L) k ∧ L≤2*k+4 := by
  by_cases h : 12≤L
  · obtain ⟨k,hp,hk⟩ := hole_plan n (L-4) (by omega)
    refine ⟨k+2, ?_, by omega⟩
    apply Plan.next (T:=Drop (Hole L) L (L-2))
    · apply nw_rule (a:=L-1) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
    · apply Plan.next (T:=Hole (L-4))
      · apply nw_rule (a:=L-4) (b:=3) <;> (try simp [Hole,Drop]) <;> omega
      · exact hp
  · have hh : L=8 ∨ L=9 ∨ L=10 ∨ L=11 := by omega
    rcases hh with rfl|rfl|rfl|rfl
    · refine ⟨2, ?_, by omega⟩
      apply Plan.next (T:=Drop (Hole 8) 4 2)
      · apply nw_rule (a:=3) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
      · apply Plan.next (T:=fun _ => False)
        · apply nw_rule (a:=7) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
        · exact Plan.zero _
    · refine ⟨3, ?_, by omega⟩
      apply Plan.next (T:=Drop (Hole 9) 9 7)
      · apply nw_rule (a:=8) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
      · apply Plan.next (T:=Drop (Drop (Hole 9) 9 7) 8 2)
        · apply nw_rule (a:=5) (b:=3) <;> (try simp [Hole,Drop]) <;> omega
        · apply Plan.next (T:=fun _ => False)
          · apply nw_rule (a:=4) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
          · exact Plan.zero _
    · refine ⟨3, ?_, by omega⟩
      apply Plan.next (T:=Drop (Hole 10) 6 4)
      · apply nw_rule (a:=5) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
      · apply Plan.next (T:=Drop (Drop (Hole 10) 6 4) 10 8)
        · apply nw_rule (a:=9) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
        · apply Plan.next (T:=fun _ => False)
          · apply nw_rule (a:=3) (b:=2) <;> (try simp [Hole,Drop]) <;> omega
          · exact Plan.zero _
    · refine ⟨4, ?_, by omega⟩
      apply Plan.next (T:=Drop (Hole 11) 11 9)
      · apply nw_rule (a:=10) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
      · apply Plan.next (T:=Drop (Drop (Hole 11) 11 9) 7 3)
        · apply nw_rule (a:=5) (b:=2) <;> (try simp [Hole,Drop]) <;> omega
        · apply Plan.next (T:=Drop (Drop (Drop (Hole 11) 11 9) 7 3) 10 2)
          · apply nw_rule (a:=6) (b:=4) <;> (try simp [Hole,Drop]) <;> omega
          · apply Plan.next (T:=fun _ => False)
            · apply nw_rule (a:=5) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
            · exact Plan.zero _
termination_by L

-- The two small wrapped schedules, stated with the actual cyclic modulus.
theorem plan17 : Plan 17 (Full 8) 3 := by
  apply Plan.next (T:=Drop (Full 8) 5 3)
  · apply nw_rule (a:=4) (b:=1) <;> simp [Full,Drop] <;> omega
  · apply Plan.next (T:=Drop (Drop (Full 8) 5 3) 4 1)
    · refine ⟨7,6,4,?_⟩; simp [Full,Drop] <;> omega
    · apply Plan.next (T:=fun _ => False)
      · refine ⟨8,2,7,?_⟩; simp [Full,Drop] <;> omega
      · exact Plan.zero _

theorem plan18 : Plan 18 (Full 8) 3 := by
  apply Plan.next (T:=Drop (Full 8) 5 3)
  · apply nw_rule (a:=4) (b:=1) <;> simp [Full,Drop] <;> omega
  · apply Plan.next (T:=Drop (Drop (Full 8) 5 3) 4 2)
    · refine ⟨8,6,4,?_⟩; simp [Full,Drop] <;> omega
    · apply Plan.next (T:=fun _ => False)
      · apply nw_rule (a:=7) (b:=1) <;> simp [Full,Drop] <;> omega
      · exact Plan.zero _

theorem full_plan (n m : Nat) (hm : m=(n-1)/2) : ∃ k, Plan n (Full m) k ∧ m≤2*k+3 := by
  by_cases h : 9≤m
  · obtain ⟨k,hp,hk⟩ := hole_plan n (m-1) (by omega)
    refine ⟨k+1, ?_, by omega⟩
    apply Plan.next (T:=Hole (m-1))
    · apply nw_rule (a:=m-2) (b:=2) <;> (try simp [Full,Hole,Drop]) <;> omega
    · exact hp
  · by_cases h3 : m≤3
    · exact ⟨0,Plan.zero _,by omega⟩
    · have hsmall : m=4 ∨ m=5 ∨ m=6 ∨ m=7 ∨ m=8 := by omega
      rcases hsmall with rfl|rfl|rfl|rfl|rfl
      · refine ⟨1, ?_, by omega⟩
        apply Plan.next (T:=fun _ => False)
        · apply nw_rule (a:=3) (b:=1) <;> simp [Full,Drop] <;> omega
        · exact Plan.zero _
      · refine ⟨1, ?_, by omega⟩
        apply Plan.next (T:=fun _ => False)
        · apply nw_rule (a:=3) (b:=1) <;> simp [Full,Drop] <;> omega
        · exact Plan.zero _
      · refine ⟨2, ?_, by omega⟩
        apply Plan.next (T:=Drop (Full 6) 6 4)
        · apply nw_rule (a:=5) (b:=1) <;> simp [Full,Drop] <;> omega
        · apply Plan.next (T:=fun _ => False)
          · apply nw_rule (a:=3) (b:=2) <;> simp [Full,Drop] <;> omega
          · exact Plan.zero _
      · refine ⟨2, ?_, by omega⟩
        apply Plan.next (T:=Drop (Full 7) 4 2)
        · apply nw_rule (a:=3) (b:=1) <;> simp [Full,Drop] <;> omega
        · apply Plan.next (T:=fun _ => False)
          · apply nw_rule (a:=6) (b:=1) <;> simp [Full,Drop] <;> omega
          · exact Plan.zero _
      · have hn : n=17 ∨ n=18 := by omega
        rcases hn with rfl|rfl
        · exact ⟨3,plan17,by omega⟩
        · exact ⟨3,plan18,by omega⟩

theorem complete_reaches (n : Nat) : ∃ k H, Reach n (Complete n) (n*k) H ∧ (n-1)/2≤2*k+3 := by
  obtain ⟨k,hp,hk⟩ := full_plan n ((n-1)/2) rfl
  have hl : Live n (Complete n) (Full ((n-1)/2)) := by
    apply live_complete
    intro d hd; unfold Full at hd; unfold Valid; omega
  obtain ⟨H,hr⟩ := run_plan hp hl
  exact ⟨k,H,hr,hk⟩


-- Translate legal K4 peeling into the literal ordered-matching definition.
structure Quad where
  x : Nat
  y : Nat
  z : Nat
  w : Nat

def Quad.OK (n : Nat) (q : Quad) : Prop :=
  q.x<n ∧ q.y<n ∧ q.z<n ∧ q.w<n ∧
  q.x≠q.y ∧ q.x≠q.z ∧ q.x≠q.w ∧ q.y≠q.z ∧ q.y≠q.w ∧ q.z≠q.w

def Quad.InMatch (q : Quad) (u v : Nat) : Prop := EqEdge u v q.x q.w ∨ EqEdge u v q.y q.z

-- All six unordered pairs on q's endpoints are absent in the later matching r.
-- This expresses both no repeated edges and no cross edges in the suffix.
def Quad.Avoid (q r : Quad) : Prop :=
  ¬r.InMatch q.x q.y ∧ ¬r.InMatch q.x q.z ∧ ¬r.InMatch q.x q.w ∧
  ¬r.InMatch q.y q.z ∧ ¬r.InMatch q.y q.w ∧ ¬r.InMatch q.z q.w

inductive Ordered (n : Nat) : List Quad → Prop where
  | nil : Ordered n []
  | cons {q : Quad} {rest : List Quad} : q.OK n →
      (∀ r ∈ rest, q.Avoid r) → Ordered n rest → Ordered n (q::rest)

theorem reach_ordered (hr : Reach n (Complete n) t H) :
    ∃ ms : List Quad, ms.length=t ∧ Ordered n ms ∧
      ∀ u v, H u v ↔ Complete n u v ∧ ∀ q ∈ ms, ¬q.InMatch u v := by
  induction hr with
  | zero => exact ⟨[],rfl,Ordered.nil,by simp⟩
  | succ hreach hstep ih =>
    obtain ⟨ms,hm,ho,hrem⟩ := ih
    cases hstep with
    | @step x y z w hk =>
      let q : Quad := ⟨x,y,z,w⟩
      rcases hk with ⟨hx,hy,hz,hw,hxy,hxz,hxw,hyz,hyw,hzw,gxy,gxz,gxw,gyz,gyw,gzw⟩
      have hOK : q.OK n := ⟨hx,hy,hz,hw,hxy,hxz,hxw,hyz,hyw,hzw⟩
      have hav : ∀ r ∈ ms, q.Avoid r := by
        intro r hr
        exact ⟨((hrem _ _).mp gxy).2 r hr, ((hrem _ _).mp gxz).2 r hr,
          ((hrem _ _).mp gxw).2 r hr, ((hrem _ _).mp gyz).2 r hr,
          ((hrem _ _).mp gyw).2 r hr, ((hrem _ _).mp gzw).2 r hr⟩
      refine ⟨q::ms,by simp [hm],Ordered.cons hOK hav ho, ?_⟩
      intro u v
      change (_ ∧ ¬EqEdge u v x w ∧ ¬EqEdge u v y z) ↔ _
      rw [hrem]
      simp only [List.mem_cons, forall_eq_or_imp, Quad.InMatch, q, not_or]
      constructor
      · intro h; exact ⟨h.1.1, ⟨h.2.1,h.2.2⟩, h.1.2⟩
      · intro h; exact ⟨⟨h.1,h.2.2⟩,h.2.1.1,h.2.1.2⟩

def Coeff (n : Nat) : Nat := if n%4=1 then 4 else if n%4=2 then 5 else if n%4=3 then 6 else 7

theorem coefficient_bound (n k : Nat) (hk : (n-1)/2≤2*k+3) : n-1≤4*k+Coeff n := by
  unfold Coeff
  split <;> try omega
  split <;> try omega
  split <;> omega

-- Coefficient is twice the announced deficiency constant. The list is an
-- actual ordered family of two-edge induced matchings, not a class-only plan.
theorem ordered_linear_sharp_classes (n : Nat) :
    ∃ ms : List Quad, Ordered n ms ∧ n*(n-1) ≤ 4*ms.length + Coeff n*n := by
  obtain ⟨k,H,hr,hk⟩ := complete_reaches n
  obtain ⟨ms,hm,ho,_⟩ := reach_ordered hr
  refine ⟨ms,ho,?_⟩
  rw [hm]
  calc
    n*(n-1) ≤ n*(4*k+Coeff n) := Nat.mul_le_mul_left n (coefficient_bound n k hk)
    _ = 4*(n*k)+Coeff n*n := by simp [Nat.mul_add,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]

theorem coeff_le (n : Nat) : Coeff n ≤ 7 := by
  unfold Coeff
  split
  · decide
  · split
    · decide
    · split <;> decide

theorem ordered_linear (n : Nat) :
    ∃ ms : List Quad, Ordered n ms ∧ 2*(n*(n-1)/2-2*ms.length) ≤ 7*n := by
  obtain ⟨ms,ho,hb⟩ := ordered_linear_sharp_classes n
  have hc := Nat.mul_le_mul_right n (coeff_le n)
  exact ⟨ms,ho,by omega⟩

#print axioms stage_rule
#print axioms hole_plan
#print axioms complete_reaches
#print axioms reach_ordered
#print axioms ordered_linear_sharp_classes
#print axioms ordered_linear

end ORS113
