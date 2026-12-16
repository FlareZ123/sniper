import ORS113

/-! Parity-orbit refinement of cyclic peeling. The formal witness count is
in the literal ordered matching model of ORS113. -/
namespace ORSPeriodic113
open ORS113
abbrev Key := Nat × Nat

def K (p a b : Nat) : Key := (max a b - min a b, (p+min a b)%2)
def Orb (n : Nat) (k : Key) (u v : Nat) : Prop :=
  ∃ x, x<n ∧ x%2=k.2 ∧ EqEdge u v x (shift n x k.1)
def LiveKeys (n : Nat) (G : Graph) (S : Key → Prop) : Prop :=
  ∀ k, S k → Valid n k.1 ∧ ∀ u v, Orb n k u v → G u v

def fromDist (S : Nat → Prop) : Key → Prop := fun k => S k.1 ∧ k.2<2

theorem orb_edge {k : Key} (h : EqEdge u v a b) (ho : Orb n k a b) : Orb n k u v := by
  obtain ⟨x,hx,hp,he⟩ := ho
  refine ⟨x,hx,hp,?_⟩
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact he
  · rcases he with h|h
    · exact Or.inr ⟨h.2,h.1⟩
    · exact Or.inl ⟨h.2,h.1⟩

theorem orb_class {k : Key} (hv : Valid n k.1) (h : Orb n k u v) : Class n k.1 u v := by
  obtain ⟨x,hx,_,he⟩ := h
  exact class_of_eqEdge he (class_shift hx (by unfold Valid at hv; omega))

theorem orb_unique {k l : Key} (hk : Valid n k.1) (hl : Valid n l.1)
    (h1 : Orb n k u v) (h2 : Orb n l u v) : k=l := by
  have hd := class_eq hk hl (orb_class hk h1) (orb_class hl h2)
  obtain ⟨x,hx,hpx,he1⟩ := h1
  obtain ⟨y,hy,hpy,he2⟩ := h2
  have he : EqEdge x (shift n x k.1) y (shift n y k.1) := by
    rw [hd]; rw [← hd] at he2
    rw [← hd]
    rcases he1 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact he2
    · exact eqEdge_sym (eqEdge_flip (eqEdge_sym he2))
  have hxy := edge_start_inj hk hx hy he
  apply Prod.ext hd
  omega

theorem liveKeys_of_live (h : Live n G S) : LiveKeys n G (fromDist S) := by
  intro k hk
  obtain ⟨hv,hl⟩ := h k.1 hk.1
  exact ⟨hv,fun u v he => hl u v (orb_class hv he)⟩

-- If the start and all offsets fit, no wrap is necessary; for even n,
-- the one-wrap cyclic shift also preserves parity.
def Fit (n x c : Nat) : Prop := x<n ∧ 2*c<n ∧ (n%2=0 ∨ x+c<n)

theorem shift_parity (h : Fit n x c) (ha : a≤c) : shift n x a %2 = (x+a)%2 := by
  obtain ⟨hx,hc,hn⟩ := h
  unfold shift; split
  · rfl
  · rcases hn with hn|hn <;> omega

theorem orb_key (h : Fit n x c) (hp : x%2=p) (ha : a≤c) (hb : b≤c) (hne : a≠b) :
    Orb n (K p a b) (shift n x a) (shift n x b) := by
  have hn := h.1
  have hc := h.2.1
  by_cases hab : a<b
  · have hm : min a b=a := Nat.min_eq_left (by omega)
    have hM : max a b=b := Nat.max_eq_right (by omega)
    refine ⟨shift n x a, shift_lt hn (by omega), ?_, ?_⟩
    · simp [K,hm,shift_parity h ha]; omega
    · simp [K,hm,hM,EqEdge]
      left
      rw [shift_comp hn (by omega : a+(b-a)<n)]
      congr 1; omega
  · have hm : min a b=b := Nat.min_eq_right (by omega)
    have hM : max a b=a := Nat.max_eq_left (by omega)
    refine ⟨shift n x b, shift_lt hn (by omega), ?_, ?_⟩
    · simp [K,hm,shift_parity h hb]; omega
    · simp [K,hm,hM,EqEdge]
      right
      rw [shift_comp hn (by omega : b+(a-b)<n)]
      congr 1; omega

theorem key_valid (h : 2*c<n) (ha : a≤c) (hb : b≤c) (hne : a≠b) : Valid n (K p a b).1 := by
  unfold Valid K
  by_cases hab : a<b
  · simp [Nat.min_eq_left (by omega : a≤b),Nat.max_eq_right (by omega : a≤b)]; omega
  · simp [Nat.min_eq_right (by omega : b≤a),Nat.max_eq_left (by omega : b≤a)]; omega

theorem orb_start_inj (h1 : Fit n x c) (h2 : Fit n y c) (ha : a≤c) (hb : b≤c) (hne : a≠b)
    (he : EqEdge (shift n x a) (shift n x b) (shift n y a) (shift n y b)) : x=y := by
  have hx := h1.1; have hy := h2.1; have hn := h1.2.1
  by_cases hab : a<b
  · have he' : EqEdge (shift n x a) (shift n (shift n x a) (b-a))
        (shift n y a) (shift n (shift n y a) (b-a)) := by
      rw [shift_comp hx (by omega),shift_comp hy (by omega)]
      have hsum : a+(b-a)=b := by omega
      rw [hsum]; exact he
    apply shift_inj hx hy (by omega : a<n)
    exact edge_start_inj (by unfold Valid; omega : Valid n (b-a))
      (shift_lt hx (by omega)) (shift_lt hy (by omega)) he'
  · have he' : EqEdge (shift n x b) (shift n (shift n x b) (a-b))
        (shift n y b) (shift n (shift n y b) (a-b)) := by
      rw [shift_comp hx (by omega),shift_comp hy (by omega)]
      have hsum : b+(a-b)=a := by omega
      rw [hsum]
      exact eqEdge_flip (eqEdge_sym (eqEdge_flip (eqEdge_sym he)))
    apply shift_inj hx hy (by omega : b<n)
    exact edge_start_inj (by unfold Valid; omega : Valid n (a-b))
      (shift_lt hx (by omega)) (shift_lt hy (by omega)) he'

structure Spec where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def Spec.Bound (s : Spec) (w : Nat) : Prop :=
  s.a≤w ∧ s.b≤w ∧ s.c≤w ∧ s.d≤w ∧
  s.a≠s.b ∧ s.a≠s.c ∧ s.a≠s.d ∧ s.b≠s.c ∧ s.b≠s.d ∧ s.c≠s.d

def Spec.ka (s : Spec) (p : Nat) := K p s.a s.d
def Spec.kb (s : Spec) (p : Nat) := K p s.b s.c
def Spec.sides (s : Spec) (p : Nat) := [K p s.a s.b,K p s.a s.c,K p s.b s.d,K p s.c s.d]
def Spec.Usable (s : Spec) (p : Nat) (S : Key → Prop) : Prop :=
  S (s.ka p) ∧ S (s.kb p) ∧ s.ka p ≠ s.kb p ∧
  ∀ k, k ∈ s.sides p → S k ∧ k ≠ s.ka p ∧ k ≠ s.kb p

def dropKeys (S : Key → Prop) (s : Spec) (p : Nat) : Key → Prop :=
  fun k => S k ∧ k ≠ s.ka p ∧ k ≠ s.kb p

def start (p i : Nat) := p+2*i

def count (n p w : Nat) := if n%2=0 then n/2 else (n+1-w-p)/2

theorem fit_count (hp : p<2) (hw : 2*w<n) (hi : i<count n p w) : Fit n (start p i) w := by
  unfold count at hi; unfold Fit start
  split at hi <;> omega

theorem start_parity (hp : p<2) : start p i%2=p := by unfold start; omega

def Phase (n : Nat) (G : Graph) (s : Spec) (p i : Nat) : Graph :=
  fun u v => G u v ∧ ∀ j, j<i →
    ¬ EqEdge u v (shift n (start p j) s.a) (shift n (start p j) s.d) ∧
    ¬ EqEdge u v (shift n (start p j) s.b) (shift n (start p j) s.c)

theorem phase_zero : Phase n G s p 0 = G := by
  funext u v; apply propext; simp [Phase]

theorem phase_succ : Phase n G s p (i+1) =
    Delete (Phase n G s p i) (shift n (start p i) s.a) (shift n (start p i) s.b)
      (shift n (start p i) s.c) (shift n (start p i) s.d) := by
  funext u v; apply propext
  constructor
  · intro h; exact ⟨⟨h.1,fun j hj => h.2 j (by omega)⟩,(h.2 i (by omega)).1,(h.2 i (by omega)).2⟩
  · intro h; refine ⟨h.1.1,?_⟩
    intro j hj; by_cases he : j=i
    · subst j; exact h.2
    · exact h.1.2 j (by omega)

theorem phase_keep {k : Key} (hL : LiveKeys n G S) (hS : S k)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) (hi : i≤count n p w)
    (hkA : k≠s.ka p) (hkB : k≠s.kb p) (ho : Orb n k u v) : Phase n G s p i u v := by
  obtain ⟨hv,hG⟩ := hL k hS
  obtain ⟨ha,hb,hc,hd,hab,hac,had,hbc,hbd,hcd⟩ := hB
  refine ⟨hG u v ho,?_⟩
  intro j hj
  have hf := fit_count hP hW (by omega : j<count n p w)
  have hpa : Orb n (s.ka p) (shift n (start p j) s.a) (shift n (start p j) s.d) :=
    orb_key hf (start_parity hP) ha hd had
  have hpb : Orb n (s.kb p) (shift n (start p j) s.b) (shift n (start p j) s.c) :=
    orb_key hf (start_parity hP) hb hc hbc
  constructor
  · intro he
    exact hkA (orb_unique hv (key_valid hW ha hd had) ho (orb_edge he hpa))
  · intro he
    exact hkB (orb_unique hv (key_valid hW hb hc hbc) ho (orb_edge he hpb))

theorem phase_diagA (hL : LiveKeys n G S) (hU : s.Usable p S)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) (hi : i<count n p w) :
    Phase n G s p i (shift n (start p i) s.a) (shift n (start p i) s.d) := by
  obtain ⟨ha,hb,hc,hd,hab,hac,had,hbc,hbd,hcd⟩ := hB
  have hf := fit_count hP hW hi
  have ho : Orb n (s.ka p) (shift n (start p i) s.a) (shift n (start p i) s.d) :=
    orb_key hf (start_parity hP) ha hd had
  obtain ⟨hv,hG⟩ := hL _ hU.1
  refine ⟨hG _ _ ho,?_⟩
  intro j hj
  have hf' := fit_count hP hW (by omega : j<count n p w)
  constructor
  · intro he
    have hh := orb_start_inj hf hf' ha hd had he
    unfold start at hh; omega
  · intro he
    have ho' : Orb n (s.kb p) (shift n (start p j) s.b) (shift n (start p j) s.c) :=
      orb_key hf' (start_parity hP) hb hc hbc
    exact hU.2.2.1 (orb_unique hv (key_valid hW hb hc hbc) ho (orb_edge he ho'))

theorem phase_diagB (hL : LiveKeys n G S) (hU : s.Usable p S)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) (hi : i<count n p w) :
    Phase n G s p i (shift n (start p i) s.b) (shift n (start p i) s.c) := by
  obtain ⟨ha,hb,hc,hd,hab,hac,had,hbc,hbd,hcd⟩ := hB
  have hf := fit_count hP hW hi
  have ho : Orb n (s.kb p) (shift n (start p i) s.b) (shift n (start p i) s.c) :=
    orb_key hf (start_parity hP) hb hc hbc
  obtain ⟨hv,hG⟩ := hL _ hU.2.1
  refine ⟨hG _ _ ho,?_⟩
  intro j hj
  have hf' := fit_count hP hW (by omega : j<count n p w)
  constructor
  · intro he
    have ho' : Orb n (s.ka p) (shift n (start p j) s.a) (shift n (start p j) s.d) :=
      orb_key hf' (start_parity hP) ha hd had
    exact hU.2.2.1 (orb_unique hv (key_valid hW ha hd had) ho (orb_edge he ho')).symm
  · intro he
    have hh := orb_start_inj hf hf' hb hc hbc he
    unfold start at hh; omega

theorem phase_step (hL : LiveKeys n G S) (hU : s.Usable p S)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) (hi : i<count n p w) :
    Peel n (Phase n G s p i) (Phase n G s p (i+1)) := by
  rw [phase_succ]
  apply Peel.step
  have hB0 := hB
  obtain ⟨ha,hb,hc,hd,hab,hac,had,hbc,hbd,hcd⟩ := hB0
  have hf := fit_count hP hW hi
  have hx := hf.1
  have hn := hf.2.1
  have keep : ∀ a b, a≤w → b≤w → a≠b → K p a b ∈ s.sides p →
      Phase n G s p i (shift n (start p i) a) (shift n (start p i) b) := by
    intro a b ha hb hne hm
    obtain ⟨hs,hka,hkb⟩ := hU.2.2.2 _ hm
    exact phase_keep hL hs hB hP hW (by omega) hka hkb (orb_key hf (start_parity hP) ha hb hne)
  refine ⟨shift_lt hx (by omega),shift_lt hx (by omega),shift_lt hx (by omega),shift_lt hx (by omega),
    ?_,?_,?_,?_,?_,?_,?_,?_,phase_diagA hL hU hB hP hW hi,phase_diagB hL hU hB hP hW hi,?_,?_⟩
  · intro he; exact hab (shift_same hx (by omega) (by omega) he)
  · intro he; exact hac (shift_same hx (by omega) (by omega) he)
  · intro he; exact had (shift_same hx (by omega) (by omega) he)
  · intro he; exact hbc (shift_same hx (by omega) (by omega) he)
  · intro he; exact hbd (shift_same hx (by omega) (by omega) he)
  · intro he; exact hcd (shift_same hx (by omega) (by omega) he)
  · exact keep _ _ ha hb hab (by simp [Spec.sides])
  · exact keep _ _ ha hc hac (by simp [Spec.sides])
  · exact keep _ _ hb hd hbd (by simp [Spec.sides])
  · exact keep _ _ hc hd hcd (by simp [Spec.sides])

theorem phase_reach (hL : LiveKeys n G S) (hU : s.Usable p S)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) (hi : i≤count n p w) :
    Reach n G i (Phase n G s p i) := by
  induction i with
  | zero => rw [phase_zero]; exact Reach.zero _
  | succ i ih => exact Reach.succ (ih (by omega)) (phase_step hL hU hB hP hW (by omega))

theorem sweep (hL : LiveKeys n G S) (hU : s.Usable p S)
    (hB : s.Bound w) (hP : p<2) (hW : 2*w<n) :
    ∃ H, Reach n G (count n p w) H ∧ LiveKeys n H (dropKeys S s p) := by
  refine ⟨Phase n G s p (count n p w),phase_reach hL hU hB hP hW (by omega),?_⟩
  intro k hk
  exact ⟨(hL k hk.1).1,fun u v he => phase_keep hL hk.1 hB hP hW (by omega) hk.2.1 hk.2.2 he⟩

structure Rule2 where
  p : Nat
  w : Nat
  s : Spec
  deriving Repr

def GoodPlan (S : Key → Prop) : List Rule2 → Prop
  | [] => True
  | r::rs => r.p<2 ∧ r.s.Bound r.w ∧ r.s.Usable r.p S ∧ GoodPlan (dropKeys S r.s r.p) rs

def widths (n : Nat) : List Rule2 → Prop
  | [] => True
  | r::rs => 2*r.w<n ∧ widths n rs

def cost (n : Nat) : List Rule2 → Nat
  | [] => 0
  | r::rs => count n r.p r.w + cost n rs

theorem run_good (hL : LiveKeys n G S) (hG : GoodPlan S rs) (hW : widths n rs) :
    ∃ H, Reach n G (cost n rs) H := by
  induction rs generalizing G S with
  | nil => exact ⟨G,Reach.zero _⟩
  | cons r rs ih =>
    obtain ⟨hp,hb,hu,hg⟩ := hG
    obtain ⟨hw,hws⟩ := hW
    obtain ⟨J,hr,hl⟩ := sweep hL hu hb hp hw
    obtain ⟨H,hh⟩ := ih hl hg hws
    exact ⟨H,hr.trans hh⟩

def P8 : List Rule2 := [
  ⟨0,3,⟨0,1,3,2⟩⟩,
  ⟨0,8,⟨0,1,7,8⟩⟩,
  ⟨1,8,⟨0,1,7,8⟩⟩,
  ⟨0,7,⟨0,3,4,7⟩⟩,
  ⟨1,7,⟨0,3,7,4⟩⟩]

def P10 : List Rule2 := [
  ⟨0,10,⟨0,1,10,9⟩⟩,
  ⟨0,10,⟨0,2,8,10⟩⟩,
  ⟨1,10,⟨0,2,8,10⟩⟩,
  ⟨0,8,⟨0,3,5,8⟩⟩,
  ⟨0,5,⟨0,1,4,5⟩⟩,
  ⟨0,4,⟨0,2,3,4⟩⟩,
  ⟨1,8,⟨0,4,5,8⟩⟩]

set_option maxHeartbeats 3000000 in
theorem good8 : GoodPlan (fromDist (Hole 8)) P8 := by
  simp [P8,GoodPlan,Spec.Bound,Spec.Usable,Spec.ka,Spec.kb,Spec.sides,dropKeys,fromDist,Hole,K]
  all_goals decide

set_option maxHeartbeats 3000000 in
theorem good10 : GoodPlan (fromDist (Hole 10)) P10 := by
  simp [P10,GoodPlan,Spec.Bound,Spec.Usable,Spec.ka,Spec.kb,Spec.sides,dropKeys,fromDist,Hole,K]
  all_goals decide

theorem widths8 (h : 16<n) : widths n P8 := by simp [P8,widths]; omega

theorem widths10 (h : 20<n) : widths n P10 := by simp [P10,widths]; omega

theorem cost8_even (h : n%2=0) : cost n P8=5*(n/2) := by simp [P8,cost,count,h]; omega

theorem cost10_even (h : n%2=0) : cost n P10=7*(n/2) := by simp [P10,cost,count,h]; omega

theorem cost8_odd (h : n%2=1) (hn : 16<n) : 2*cost n P8+33=5*n := by
  simp [P8,cost,count,show n%2≠0 by omega]; omega

theorem cost10_odd (h : n%2=1) (hn : 20<n) : 2*cost n P10+53=7*n := by
  simp [P10,cost,count,show n%2≠0 by omega]; omega

-- The nonwrapped prefix, retaining its terminal hole rather than using
-- the original final distance-class schedule.
theorem hole_to_base (hL : 8≤L) (hl : Live n G (Hole L)) :
    ∃ B j H, 8≤B ∧ B≤11 ∧ L=B+4*j ∧ Reach n G (n*(2*j)) H ∧ Live n H (Hole B) := by
  by_cases h : 12≤L
  · have hR1 : Rule n (Hole L) (Drop (Hole L) L (L-2)) := by
      apply nw_rule (a:=L-1) (b:=1) <;> (try simp [Hole,Drop]) <;> omega
    obtain ⟨J,hr1,hl1⟩ := run_rule hR1 hl
    have hR2 : Rule n (Drop (Hole L) L (L-2)) (Hole (L-4)) := by
      apply nw_rule (a:=L-4) (b:=3) <;> (try simp [Hole,Drop]) <;> omega
    obtain ⟨J',hr2,hl2⟩ := run_rule hR2 hl1
    obtain ⟨B,j,H,hB1,hB2,heq,hr,hl3⟩ := hole_to_base (L:=L-4) (by omega) hl2
    refine ⟨B,j+1,H,hB1,hB2,by omega,?_,hl3⟩
    have ht := (hr1.trans hr2).trans hr
    simp only [Nat.mul_one] at ht
    have hnum : n*(2*(j+1))=n+n+n*(2*j) := by simp [Nat.mul_add,Nat.mul_assoc]; omega
    rw [hnum]; exact ht
  · exact ⟨L,0,G,hL,by omega,by omega,by simpa using Reach.zero (n:=n) G,hl⟩
termination_by L

theorem full_to_base (hm : 9≤m) (hl : Live n G (Full m)) :
    ∃ B j H, 8≤B ∧ B≤11 ∧ m=B+1+4*j ∧ Reach n G (n*(1+2*j)) H ∧ Live n H (Hole B) := by
  have hR : Rule n (Full m) (Hole (m-1)) := by
    apply nw_rule (a:=m-2) (b:=2) <;> (try simp [Full,Hole,Drop]) <;> omega
  obtain ⟨J,hr,hl1⟩ := run_rule hR hl
  obtain ⟨B,j,H,hB1,hB2,heq,hh,hl2⟩ := hole_to_base (L:=m-1) (by omega) hl1
  refine ⟨B,j,H,hB1,hB2,by omega,?_,hl2⟩
  simpa [Nat.mul_add] using hr.trans hh

-- Antipodal edges form a matching. Two such edges are a legal peel
-- while every other edge remains in the complete graph.
def AntiPhase (r i : Nat) : Graph := fun u v => Complete (2*r) u v ∧ ∀ j, j<i →
  ¬ EqEdge u v (2*j) (2*j+r) ∧ ¬ EqEdge u v (2*j+1) (2*j+1+r)

theorem anti_zero : AntiPhase r 0 = Complete (2*r) := by
  funext u v; apply propext; simp [AntiPhase]

theorem anti_succ : AntiPhase r (i+1) = Delete (AntiPhase r i) (2*i) (2*i+1) (2*i+1+r) (2*i+r) := by
  funext u v; apply propext
  constructor
  · intro h; exact ⟨⟨h.1,fun j hj => h.2 j (by omega)⟩,(h.2 i (by omega)).1,(h.2 i (by omega)).2⟩
  · intro h; refine ⟨h.1.1,?_⟩
    intro j hj; by_cases he : j=i
    · subst j; exact h.2
    · exact h.1.2 j (by omega)

theorem anti_step (hi : i<r/2) : Peel (2*r) (AntiPhase r i) (AntiPhase r (i+1)) := by
  rw [anti_succ]
  apply Peel.step
  unfold KFour AntiPhase Complete EqEdge
  repeat' apply And.intro
  all_goals (try omega)
  all_goals (try (intro j hj; constructor <;> omega))

theorem anti_reach (hi : i≤r/2) : Reach (2*r) (Complete (2*r)) i (AntiPhase r i) := by
  induction i with
  | zero => rw [anti_zero]; exact Reach.zero _
  | succ i ih => exact Reach.succ (ih (by omega)) (anti_step (by omega))

theorem anti_no_class (hx : x<r) (hv : Valid (2*r) d) : ¬Class (2*r) d x (x+r) := by
  unfold Class Valid at *
  intro h; rcases h with ⟨_,_,h|h⟩ <;> unfold shift at h <;> split at h <;> omega

theorem anti_live : Live (2*r) (AntiPhase r (r/2)) (Full ((2*r-1)/2)) := by
  intro d hd
  have hv : Valid (2*r) d := by unfold Full at hd; unfold Valid; omega
  refine ⟨hv,?_⟩
  intro u v hc
  refine ⟨⟨hc.1,hc.2.1,class_ne hv hc⟩,?_⟩
  intro j hj
  constructor
  · intro he
    exact anti_no_class (by omega : 2*j<r) hv (class_of_eqEdge (eqEdge_sym he) hc)
  · intro he
    exact anti_no_class (by omega : 2*j+1<r) hv (class_of_eqEdge (eqEdge_sym he) hc)

theorem start_reach (n : Nat) : ∃ G, Reach n (Complete n) (if n%2=0 then n/4 else 0) G ∧ Live n G (Full ((n-1)/2)) := by
  by_cases hn : n%2=0
  · have he : n=2*(n/2) := by omega
    obtain ⟨r,hr⟩ : ∃ r, n=2*r := ⟨n/2,he⟩
    subst n
    simp only [Nat.mul_mod, show (2:Nat)%2=0 by decide, Nat.zero_mul, Nat.zero_mod, ite_true]
    have he : 2*r/4=r/2 := by omega
    rw [he]
    exact ⟨AntiPhase r (r/2),anti_reach (by omega),anti_live⟩
  · rw [if_neg hn]
    exact ⟨Complete n,Reach.zero _,live_complete (by intro d hd; unfold Full at hd; unfold Valid; omega)⟩

def P3 : List Rule2 := [⟨0,3,⟨0,1,3,2⟩⟩]
def P5 : List Rule2 := P3 ++ [⟨0,5,⟨0,1,4,5⟩⟩,⟨1,5,⟨0,1,5,4⟩⟩]
def P7 : List Rule2 := [⟨0,6,⟨0,1,6,2⟩⟩,⟨1,7,⟨0,1,6,7⟩⟩,
  ⟨0,7,⟨0,1,7,4⟩⟩,⟨0,7,⟨0,3,6,7⟩⟩,⟨1,4,⟨0,1,2,4⟩⟩]

set_option maxHeartbeats 3000000 in
theorem good3 : GoodPlan (fromDist (Full 3)) P3 := by
  simp [P3,GoodPlan,Spec.Bound,Spec.Usable,Spec.ka,Spec.kb,Spec.sides,dropKeys,fromDist,Full,K]
  all_goals decide
set_option maxHeartbeats 3000000 in
theorem good5 : GoodPlan (fromDist (Full 5)) P5 := by
  simp [P5,P3,GoodPlan,Spec.Bound,Spec.Usable,Spec.ka,Spec.kb,Spec.sides,dropKeys,fromDist,Full,K]
  all_goals decide
set_option maxHeartbeats 3000000 in
theorem good7 : GoodPlan (fromDist (Full 7)) P7 := by
  simp [P7,GoodPlan,Spec.Bound,Spec.Usable,Spec.ka,Spec.kb,Spec.sides,dropKeys,fromDist,Full,K]
  all_goals decide

-- Pure arithmetic conversion from number of short-distance classes and
-- number of literal peels. E = twice the allowed constant additive error.
theorem short_even (n : Nat) (he : n%2=0) (hl : Live n G (Full ((n-1)/2))) :
    ∃ H t, Reach n G t H ∧ 2*n*((n-1)/2)≤4*t+4*n := by
  let m := (n-1)/2
  by_cases hm : m%2=0
  · obtain ⟨k,hp,hk⟩ := full_plan n m rfl
    obtain ⟨H,hr⟩ := run_plan hp hl
    have hb : m≤2*k+2 := by omega
    have hmul := Nat.mul_le_mul_left (2*n) hb
    refine ⟨H,n*k,hr,?_⟩
    simpa [m,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hmul
  · by_cases hlarge : 9≤m
    · obtain ⟨B,j,J,hB1,hB2,heq,hr,hlJ⟩ := full_to_base hlarge hl
      have hb : B=8 ∨ B=10 := by omega
      rcases hb with rfl|rfl
      · have hw : 16<n := by omega
        obtain ⟨H,hs⟩ := run_good (liveKeys_of_live hlJ) good8 (widths8 hw)
        refine ⟨H,n*(1+2*j)+cost n P8,hr.trans hs,?_⟩
        have hc := cost8_even he
        have heq' : n*((n-1)/2)=n*(9+4*j) := by change n*m=_; rw [heq]
        rw [Nat.mul_assoc 2 n ((n-1)/2),heq',hc]
        simp only [Nat.mul_add,← Nat.mul_assoc] 
        have hj : 2*n*4*j=4*n*2*j := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
        omega
      · have hw : 20<n := by omega
        obtain ⟨H,hs⟩ := run_good (liveKeys_of_live hlJ) good10 (widths10 hw)
        refine ⟨H,n*(1+2*j)+cost n P10,hr.trans hs,?_⟩
        have hc := cost10_even he
        have heq' : n*((n-1)/2)=n*(11+4*j) := by change n*m=_; rw [heq]
        rw [Nat.mul_assoc 2 n ((n-1)/2),heq',hc]
        simp only [Nat.mul_add,← Nat.mul_assoc]
        have hj : 2*n*4*j=4*n*2*j := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
        omega
    · have hsmall : m=1 ∨ m=3 ∨ m=5 ∨ m=7 := by omega
      rcases hsmall with h1|h3|h5|h7
      · refine ⟨G,0,Reach.zero _,?_⟩
        change 2*n*m≤_; rw [h1]; omega
      · have hw : widths n P3 := by simp [P3,widths]; omega
        have hl' : Live n G (Full 3) := by change Live n G (Full m) at hl; rwa [h3] at hl
        obtain ⟨H,hr⟩ := run_good (liveKeys_of_live hl') good3 hw
        refine ⟨H,cost n P3,hr,?_⟩
        change 2*n*m≤_; rw [h3]; simp [P3,cost,count,he]; omega
      · have hw : widths n P5 := by simp [P5,P3,widths]; omega
        have hl' : Live n G (Full 5) := by change Live n G (Full m) at hl; rwa [h5] at hl
        obtain ⟨H,hr⟩ := run_good (liveKeys_of_live hl') good5 hw
        refine ⟨H,cost n P5,hr,?_⟩
        change 2*n*m≤_; rw [h5]; simp [P5,P3,cost,count,he]; omega
      · have hw : widths n P7 := by simp [P7,widths]; omega
        have hl' : Live n G (Full 7) := by change Live n G (Full m) at hl; rwa [h7] at hl
        obtain ⟨H,hr⟩ := run_good (liveKeys_of_live hl') good7 hw
        refine ⟨H,cost n P7,hr,?_⟩
        change 2*n*m≤_; rw [h7]; simp [P7,cost,count,he]; omega

theorem short_odd (n : Nat) (he : n%2=1) (hl : Live n G (Full ((n-1)/2))) :
    ∃ H t, Reach n G t H ∧ 2*n*((n-1)/2)≤4*t+4*n+106 := by
  let m := (n-1)/2
  by_cases hm : m%2=0 ∨ m<9
  · obtain ⟨k,hp,hk⟩ := full_plan n m rfl
    obtain ⟨H,hr⟩ := run_plan hp hl
    refine ⟨H,n*k,hr,?_⟩
    rcases hm with hm|hm
    · have hb : m≤2*k+2 := by omega
      have hmul := Nat.mul_le_mul_left (2*n) hb
      have h' : 2*n*((n-1)/2)≤4*(n*k)+4*n := by
        simpa [m,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hmul
      omega
    · have hmul := Nat.mul_le_mul_left (2*n) hk
      have h' : 2*n*((n-1)/2)≤4*(n*k)+6*n := by
        simpa [m,Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hmul
      have hn : n≤18 := by omega
      omega
  · have hlarge : 9≤m := by omega
    obtain ⟨B,j,J,hB1,hB2,heq,hr,hlJ⟩ := full_to_base hlarge hl
    have hb : B=8 ∨ B=10 := by omega
    rcases hb with rfl|rfl
    · have hw : 16<n := by omega
      obtain ⟨H,hs⟩ := run_good (liveKeys_of_live hlJ) good8 (widths8 hw)
      refine ⟨H,n*(1+2*j)+cost n P8,hr.trans hs,?_⟩
      have hc := cost8_odd he hw
      have heq' : n*((n-1)/2)=n*(9+4*j) := by change n*m=_; rw [heq]
      rw [Nat.mul_assoc 2 n ((n-1)/2),heq']
      simp only [Nat.mul_add,← Nat.mul_assoc]
      have hj : 2*n*4*j=4*n*2*j := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
      omega
    · have hw : 20<n := by omega
      obtain ⟨H,hs⟩ := run_good (liveKeys_of_live hlJ) good10 (widths10 hw)
      refine ⟨H,n*(1+2*j)+cost n P10,hr.trans hs,?_⟩
      have hc := cost10_odd he hw
      have heq' : n*((n-1)/2)=n*(11+4*j) := by change n*m=_; rw [heq]
      rw [Nat.mul_assoc 2 n ((n-1)/2),heq']
      simp only [Nat.mul_add,← Nat.mul_assoc]
      have hj : 2*n*4*j=4*n*2*j := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
      omega

theorem even_bound (n : Nat) (he : n%2=0) :
    ∃ ms : List Quad, Ordered n ms ∧ n*(n-1)≤4*ms.length+4*n+n%4 := by
  by_cases h0 : n=0
  · subst n; exact ⟨[],Ordered.nil,by decide⟩
  · obtain ⟨G,hr,hl⟩ := start_reach n
    rw [if_pos he] at hr
    obtain ⟨H,t,hs,hb⟩ := short_even n he hl
    obtain ⟨ms,hm,ho,_⟩ := reach_ordered (hr.trans hs)
    refine ⟨ms,ho,?_⟩
    rw [hm]
    have heq : n-1=2*((n-1)/2)+1 := by omega
    have hmul : n*(n-1)=2*n*((n-1)/2)+n := by
      calc
        n*(n-1)=n*(2*((n-1)/2)+1) := congrArg (n*·) heq
        _ = _ := by simp [Nat.mul_add,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
    rw [hmul]; omega

theorem odd_bound (n : Nat) (he : n%2=1) :
    ∃ ms : List Quad, Ordered n ms ∧ n*(n-1)≤4*ms.length+4*n+106 := by
  obtain ⟨G,hr,hl⟩ := start_reach n
  rw [if_neg (by omega : n%2≠0)] at hr
  obtain ⟨H,t,hs,hb⟩ := short_odd n he hl
  obtain ⟨ms,hm,ho,_⟩ := reach_ordered (hr.trans hs)
  refine ⟨ms,ho,?_⟩
  rw [hm,Nat.zero_add]
  have heq : n-1=2*((n-1)/2) := by omega
  have hmul : n*(n-1)=2*n*((n-1)/2) := by
    calc
      n*(n-1)=n*(2*((n-1)/2)) := congrArg (n*·) heq
      _ = _ := by simp [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  rw [hmul]; exact hb

theorem ordered_periodic_even (n : Nat) (he : n%2=0) :
    ∃ ms : List Quad, Ordered n ms ∧ 2*(n*(n-1)/2-2*ms.length)≤4*n+n%4 := by
  obtain ⟨ms,ho,hb⟩ := even_bound n he
  exact ⟨ms,ho,by omega⟩

theorem ordered_periodic_uniform (n : Nat) :
    ∃ ms : List Quad, Ordered n ms ∧ 2*(n*(n-1)/2-2*ms.length)≤4*n+106 := by
  by_cases he : n%2=0
  · obtain ⟨ms,ho,hb⟩ := ordered_periodic_even n he
    exact ⟨ms,ho,by omega⟩
  · obtain ⟨ms,ho,hb⟩ := odd_bound n (by omega)
    exact ⟨ms,ho,by omega⟩

#print axioms sweep
#print axioms good8
#print axioms good10
#print axioms good3
#print axioms good5
#print axioms good7
#print axioms full_to_base
#print axioms anti_reach
#print axioms short_even
#print axioms short_odd
#print axioms even_bound
#print axioms odd_bound
#print axioms ordered_periodic_even
#print axioms ordered_periodic_uniform

end ORSPeriodic113
