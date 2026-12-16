import Std

/- Semantic core for the bipartite separator proof.
   Walk length is actual number of directed arcs.  A distance function
   is required to attain a walk and minimize over every walk. -/
namespace BipartiteSeparator70

inductive WalkLen {V : Type} (E : V → V → Prop) : V → V → Nat → Prop
  | nil (x : V) : WalkLen E x x 0
  | cons {x y z : V} {n : Nat} :
      E x y → WalkLen E y z n → WalkLen E x z (n+1)

def Shortest {V : Type} (E : V → V → Prop) (x y : V) (n : Nat) : Prop :=
  WalkLen E x y n ∧ ∀ k, WalkLen E x y k → n ≤ k

theorem walk_append {V : Type} {E : V → V → Prop} {x y z : V}
    {m n : Nat} (h : WalkLen E x y m) (g : WalkLen E y z n) :
    WalkLen E x z (m+n) := by
  induction h with
  | nil => simpa using g
  | @cons a b c k e w ih =>
    have H := WalkLen.cons e (ih g)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using H

theorem walk_edge {V : Type} {E : V → V → Prop} {x y : V} (e : E x y) :
    WalkLen E x y 1 := WalkLen.cons e (WalkLen.nil y)

theorem distance_arc {V : Type} {E : V → V → Prop} (d : V → Nat) (r : V)
    (hd : ∀ x, Shortest E r x (d x)) {x y : V} (e : E x y) :
    d y ≤ d x + 1 := (hd y).2 _ (walk_append (hd x).1 (walk_edge e))

def CommonOut {V : Type} (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ s t, S s → S t → ∀ v, E s v ↔ E t v

def CommonIn {V : Type} (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ s t, S s → S t → ∀ v, E v s ↔ E v t

theorem common_out_walk {V : Type} {E : V → V → Prop} {S : V → Prop}
    (h : CommonOut E S) {s t v : V} (hs : S s) (ht : S t)
    {k : Nat} (w : WalkLen E s v (k+1)) :
    WalkLen E t v (k+1) := by
  cases w with
  | cons e tail => exact WalkLen.cons ((h s t hs ht _).mp e) tail

theorem common_out_distance {V : Type} {E : V → V → Prop} {S : V → Prop}
    (h : CommonOut E S) {s t v : V} (hs : S s) (ht : S t)
    (hv : ¬ S v) {m n : Nat}
    (hm : Shortest E s v m) (hn : Shortest E t v n) :
    m = n := by
  cases m with
  | zero =>
    have w := hm.1
    cases w
    exact False.elim (hv hs)
  | succ m =>
    cases n with
    | zero =>
      have w := hn.1
      cases w
      exact False.elim (hv ht)
    | succ n =>
      have hmn := hn.2 _ (common_out_walk h hs ht hm.1)
      have hnm := hm.2 _ (common_out_walk h ht hs hn.1)
      omega

theorem walk_reverse {V : Type} {E : V → V → Prop} {s t : V} {n : Nat}
    (h : WalkLen E s t n) : WalkLen (fun a b => E b a) t s n := by
  induction h with
  | nil => exact WalkLen.nil _
  | @cons x y z k e w ih =>
    exact walk_append ih (walk_edge e)

theorem shortest_reverse {V : Type} {E : V → V → Prop} {s t : V} {n : Nat}
    (h : Shortest E s t n) : Shortest (fun a b => E b a) t s n := by
  constructor
  · exact walk_reverse h.1
  · intro k w
    exact h.2 k (walk_reverse w)

theorem common_in_distance {V : Type} {E : V → V → Prop} {S : V → Prop}
    (h : CommonIn E S) {s t v : V} (hs : S s) (ht : S t)
    (hv : ¬ S v) {m n : Nat}
    (hm : Shortest E v s m) (hn : Shortest E v t n) :
    m = n :=
  common_out_distance (E := fun a b => E b a) h hs ht hv
    (shortest_reverse hm) (shortest_reverse hn)

/- Collapse S's labels to the shortest distance to S, without changing
   the actual shortest distances to vertices outside S.  This proves
   the key arc inequality for the compressed labels. -/
theorem compressed_arc {V : Type} {E : V → V → Prop} {S : V → Prop}
    [DecidablePred S] (h : CommonOut E S) (d : V → Nat) (r : V)
    (hd : ∀ x, Shortest E r x (d x)) (s0 : V) (hs0 : S s0)
    (hmin : ∀ s, S s → d s0 ≤ d s) {x y : V} (e : E x y) :
    (if S y then d s0 else d y) ≤ (if S x then d s0 else d x) + 1 := by
  by_cases hx : S x
  · by_cases hy : S y
    · simp [hx,hy]
    · have e0 := (h x s0 hx hs0 y).mp e
      have hh := distance_arc d r hd e0
      simpa [hx,hy] using hh
  · by_cases hy : S y
    · have hh := distance_arc d r hd e
      have h0 := hmin y hy
      simp [hx,hy]
      omega
    · simpa [hx,hy] using distance_arc d r hd e

/- A shortest walk to an outside target cannot exit S at an index later
   than the minimum distance to S.  The shared first outgoing arc
   gives the genuine shorter replacement walk if it did. -/
theorem no_late_separator_exit {V : Type} {E : V → V → Prop} {S : V → Prop}
    (h : CommonOut E S) {r s0 s v t : V}
    (hs0 : S s0) (hs : S s) {a b k : Nat}
    (short : WalkLen E r s0 a)
    (e : E s v) (tail : WalkLen E v t k)
    (opt : Shortest E r t (b+1+k)) :
    b ≤ a := by
  have e0 := (h s s0 hs hs0 v).mp e
  have w := walk_append short (WalkLen.cons e0 tail)
  have bound := opt.2 _ w
  omega

/- A tight layer cannot split a shared neighbor set over two levels.
   Each neighbor is forced into the separator if S meets both sides.
   The following abstract version uses the actual vertex predicates
   of a separation, not a cardinality surrogate. -/
theorem split_forces_common_out {V : Type} {E : V → V → Prop} {S L T R : V → Prop}
    (hout : CommonOut E S)
    (part : ∀ v, L v ∨ T v ∨ R v)
    (nocross : ∀ u v, L u → R v → ¬ E u v ∧ ¬ E v u)
    {sL sR : V} (hSL : S sL) (hSR : S sR) (hl : L sL) (hr : R sR)
    {v : V} (e : E sL v) :
    T v := by
  have er := (hout sL sR hSL hSR v).mp e
  rcases part v with h | h | h
  · exact False.elim ((nocross v sR h hr).2 er)
  · exact h
  · exact False.elim ((nocross sL v hl h).1 e)

theorem split_forces_common_in {V : Type} {E : V → V → Prop} {S L T R : V → Prop}
    (hin : CommonIn E S)
    (part : ∀ v, L v ∨ T v ∨ R v)
    (nocross : ∀ u v, L u → R v → ¬ E u v ∧ ¬ E v u)
    {sL sR : V} (hSL : S sL) (hSR : S sR) (hl : L sL) (hr : R sR)
    {v : V} (e : E v sL) :
    T v := by
  apply split_forces_common_out (E := fun a b => E b a) hin part
    (fun u v hu hv => ⟨(nocross u v hu hv).2, (nocross u v hu hv).1⟩)
    hSL hSR hl hr e


/- Free jumps within S have cost zero. Exact lifting eliminates them,
   not just an inequality between auxiliary and ordinary distances. -/
inductive JumpWalk {V : Type} (E : V → V → Prop) (S : V → Prop) :
    V → V → Nat → Prop
  | nil (x : V) : JumpWalk E S x x 0
  | arc {x y z : V} {n : Nat} :
      E x y → JumpWalk E S y z n → JumpWalk E S x z (n+1)
  | jump {x y z : V} {n : Nat} :
      S x → S y → JumpWalk E S y z n → JumpWalk E S x z n

theorem jump_append {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y z : V} {m n : Nat} (h : JumpWalk E S x y m)
    (g : JumpWalk E S y z n) : JumpWalk E S x z (m+n) := by
  induction h with
  | nil => simpa using g
  | @arc a b c k e w ih =>
    have H := JumpWalk.arc e (ih g)
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using H
  | @jump a b c k ha hb w ih =>
    exact JumpWalk.jump ha hb (ih g)

theorem jump_reverse {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y : V} {n : Nat} (w : JumpWalk E S x y n) :
    JumpWalk (fun a b => E b a) S y x n := by
  induction w with
  | nil => exact JumpWalk.nil _
  | @arc a b c k e w ih =>
    exact jump_append ih (JumpWalk.arc e (JumpWalk.nil a))
  | @jump a b c k ha hb w ih =>
    simpa using jump_append ih (JumpWalk.jump hb ha (JumpWalk.nil a))

theorem ordinary_to_jump {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y : V} {n : Nat} (w : WalkLen E x y n) : JumpWalk E S x y n := by
  induction w with
  | nil => exact JumpWalk.nil _
  | cons e w ih => exact JumpWalk.arc e ih

theorem jump_lift_out {V : Type} {E : V → V → Prop} {S : V → Prop}
    (hout : CommonOut E S) {x y : V} {n : Nat}
    (w : JumpWalk E S x y n) (hy : ¬ S y) :
    WalkLen E x y n := by
  induction w with
  | nil => exact WalkLen.nil _
  | arc e tail ih => exact WalkLen.cons e (ih hy)
  | @jump a b c k ha hb tail ih =>
    have h := ih hy
    cases k with
    | zero =>
      cases h
      exact False.elim (hy hb)
    | succ k => exact common_out_walk hout hb ha h

theorem jump_lift_in {V : Type} {E : V → V → Prop} {S : V → Prop}
    (hin : CommonIn E S) {x y : V} {n : Nat}
    (w : JumpWalk E S x y n) (hx : ¬ S x) :
    WalkLen E x y n :=
  walk_reverse (jump_lift_out (E := fun a b => E b a) hin (jump_reverse w) hx)

theorem jump_exact_outside {V : Type} {E : V → V → Prop} {S : V → Prop}
    (htype : CommonIn E S ∨ CommonOut E S)
    {x y : V} {n : Nat} (hx : ¬ S x) (hy : ¬ S y) :
    JumpWalk E S x y n ↔ WalkLen E x y n := by
  constructor
  · intro w
    rcases htype with h | h
    · exact jump_lift_in h w hx
    · exact jump_lift_out h w hy
  · exact ordinary_to_jump

theorem jump_prefix_to_boundary {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y : V} {n : Nat} (w : JumpWalk E S x y n) (hy : S y) :
    ∃ s, S s ∧ ∃ k, k ≤ n ∧ WalkLen E x s k := by
  induction w with
  | nil => exact ⟨_,hy,0,Nat.le_refl _,WalkLen.nil _⟩
  | @arc a b c j e tail ih =>
    obtain ⟨s,hs,k,hk,hw⟩ := ih hy
    exact ⟨s,hs,k+1,Nat.succ_le_succ hk,WalkLen.cons e hw⟩
  | @jump a b c j ha hb tail ih =>
    exact ⟨a,ha,0,Nat.zero_le _,WalkLen.nil _⟩

theorem jump_suffix_from_boundary {V : Type} {E : V → V → Prop} {S : V → Prop}
    {x y : V} {n : Nat} (w : JumpWalk E S x y n) (hx : S x) :
    ∃ s, S s ∧ ∃ k, k ≤ n ∧ WalkLen E s y k := by
  obtain ⟨s,hs,k,hk,hw⟩ := jump_prefix_to_boundary (jump_reverse w) hx
  exact ⟨s,hs,k,hk,walk_reverse hw⟩

def JumpShortest {V : Type} (E : V → V → Prop) (S : V → Prop)
    (x y : V) (n : Nat) : Prop :=
  JumpWalk E S x y n ∧ ∀ k, JumpWalk E S x y k → n ≤ k

theorem jump_shortest_exact {V : Type} {E : V → V → Prop} {S : V → Prop}
    (htype : CommonIn E S ∨ CommonOut E S)
    {x y : V} {n : Nat} (hx : ¬ S x) (hy : ¬ S y) :
    JumpShortest E S x y n ↔ Shortest E x y n := by
  constructor
  · intro h
    exact ⟨(jump_exact_outside htype hx hy).mp h.1,
      fun k w => h.2 k (ordinary_to_jump w)⟩
  · intro h
    exact ⟨ordinary_to_jump h.1,
      fun k w => h.2 k ((jump_exact_outside htype hx hy).mp w)⟩

/- Count equalities in a bipartite distance layer.
   a,b,c are the adjacent sizes; f is arcs from earlier to center,
   g center to earlier, e later to earlier, h center to next.
   Forward skip and cut balance give f=g+e. -/
theorem tight_arc_counts (a b c delta f g e h : Nat)
    (tight : a+c=delta) (lower : delta*b≤g+h)
    (balance : f=g+e) (fcap : f≤a*b) (hcap : h≤b*c) :
    f=a*b ∧ g=a*b ∧ e=0 ∧ h=b*c := by
  have hd : delta*b=a*b+b*c := by
    rw [← tight, Nat.add_mul, Nat.mul_comm c b]
  omega

/- Algebraic certificates of the scalar averaging argument, for all
   rational x,h in their stated intervals, not a finite grid. -/
def scalarSmall (x h : Rat) : Rat :=
  (1-h)*(1+x)^2 - ((1-h)*x+(h+1/2)*x^2 +
    (1-h+2*h*x) + ((1-h)*x)^2/2)

def scalarLarge (x h : Rat) : Rat :=
  (1-h)*(1+x)^2 - ((1-h)*x+(h+1/2)*x^2 +
    1+((1+h)*x-h)^2/2)

theorem small_slack_identity (x h : Rat) :
    scalarSmall x h =
      x*(8-9*x)/32 +
      x*(1/4-h)*(3+(1+(1/4+h)/2)*x) := by
  unfold scalarSmall
  grind

theorem large_slack_identity (x h : Rat) :
    scalarLarge x h =
      (1-x)*(25*x-9)/32 +
      (1/4-h)*(1+3*x^2+(1/4+h)/2*(1-x)^2) := by
  unfold scalarLarge
  grind

theorem small_slack_nonnegative (x h : Rat)
    (hx : 0 ≤ x) (hx1 : x ≤ 1/2) (hh : 0 ≤ h) (hh1 : h ≤ 1/4) :
    0 ≤ scalarSmall x h := by
  rw [small_slack_identity]
  have h1 : 0 ≤ 8-9*x := by grind
  have h2 : 0 ≤ 1/4-h := by grind
  have h3 : 0 ≤ 1+(1/4+h)/2 := by grind
  have h4 : 0 ≤ (1+(1/4+h)/2)*x := Rat.mul_nonneg h3 hx
  have h5 : 0 ≤ 3+(1+(1/4+h)/2)*x := by grind
  have h6 : 0 ≤ x*(8-9*x)/32 := by
    show 0 ≤ x*(8-9*x)*(32:Rat)⁻¹
    exact Rat.mul_nonneg (Rat.mul_nonneg hx h1) (by grind)
  exact Rat.add_nonneg h6 (Rat.mul_nonneg (Rat.mul_nonneg hx h2) h5)

theorem large_slack_nonnegative (x h : Rat)
    (hx : 1/2 ≤ x) (hx1 : x ≤ 1) (hh : 0 ≤ h) (hh1 : h ≤ 1/4) :
    0 ≤ scalarLarge x h := by
  rw [large_slack_identity]
  have h1 : 0 ≤ 1-x := by grind
  have h2 : 0 ≤ 25*x-9 := by grind
  have h3 : 0 ≤ 1/4-h := by grind
  have h4 : 0 ≤ (1/4+h)/2 := by grind
  have hx0 : 0 ≤ x := by grind
  have h5 : 0 ≤ x^2 := Rat.pow_nonneg hx0
  have h6 : 0 ≤ (1-x)^2 := Rat.pow_nonneg h1
  have h7 : 0 ≤ (1/4+h)/2*(1-x)^2 := Rat.mul_nonneg h4 h6
  have h8 : 0 ≤ 1+3*x^2+(1/4+h)/2*(1-x)^2 := by grind
  have h9 : 0 ≤ (1-x)*(25*x-9)/32 := by
    show 0 ≤ (1-x)*(25*x-9)*(32:Rat)⁻¹
    exact Rat.mul_nonneg (Rat.mul_nonneg h1 h2) (by grind)
  exact Rat.add_nonneg h9 (Rat.mul_nonneg h3 h8)


/- Exact error of the discrete final hinge sum. The integer number of
   positive terms m can be any rational in this algebraic inequality;
   the actual graph application uses m=ceil(u), u<=a. -/
theorem square_nonnegative (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have hn : 0 ≤ -x := by grind
    have hs : 0 ≤ (-x)^2 := Rat.pow_nonneg hn
    have he : (-x)^2 = x^2 := by grind
    simpa [he] using hs

theorem hinge_discrete_error (u m : Rat) :
    m*u-m*(m-1)/2-u^2/2 ≤ u/2+1/8 := by
  have he : u/2+1/8-(m*u-m*(m-1)/2-u^2/2) =
      (m-u-1/2)^2/2 := by grind
  have hn := Rat.mul_nonneg (square_nonnegative (m-u-1/2))
    (show 0 ≤ (2:Rat)⁻¹ by grind)
  grind

theorem error_small_I (a b p : Rat)
    (ha : 1 ≤ a) (_hp : 0 ≤ p) (hp1 : p ≤ 2/3) :
    (6+p)*a+8*b+p/8 ≤ 8*(a+b) := by
  have hc : 0 ≤ 2-p := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left ha hc
  grind

theorem error_small_O (a b p h : Rat)
    (ha : 1 ≤ a) (hab : a ≤ b) (_hp : 0 ≤ p) (hp1 : p ≤ 2/3)
    (_hh : 0 ≤ h) (hh1 : h ≤ 1/4) :
    (8+3*h)*a+6*b+p/8 ≤ 8*(a+b) := by
  have ha0 : 0 ≤ a := by grind
  have h1 : 3*h ≤ 3/4 := by grind
  have hm := Rat.mul_le_mul_of_nonneg_right h1 ha0
  grind

#print axioms hinge_discrete_error
#print axioms error_small_I
#print axioms error_small_O
#print axioms walk_append
#print axioms common_out_distance
#print axioms common_in_distance
#print axioms compressed_arc
#print axioms no_late_separator_exit
#print axioms split_forces_common_out
#print axioms split_forces_common_in
#print axioms jump_exact_outside
#print axioms jump_prefix_to_boundary
#print axioms jump_suffix_from_boundary
#print axioms jump_shortest_exact
#print axioms tight_arc_counts
#print axioms small_slack_identity
#print axioms large_slack_identity
#print axioms small_slack_nonnegative
#print axioms large_slack_nonnegative

end BipartiteSeparator70
