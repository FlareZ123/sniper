import Std
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace ThetaMetric29

abbrev Point (I : Type) := I × Int

def valid {I : Type} (n : I → Int) (p : Point I) : Prop := 0 ≤ p.2 ∧ p.2 ≤ n p.1

def absI (x : Int) := max x (-x)

def alpha (a l s : Int) : Int := min s (l-s+a)
def beta (a l s : Int) : Int := min (l-s) (s+a)
def tent (u v l x : Int) : Int := min (u+x) (v+l-x)
def extD (a l s k x : Int) : Int := tent (alpha a l s) (beta a l s) k x

def dist {I : Type} [DecidableEq I] (a : Int) (n : I → Int) (p q : Point I) : Int :=
  if p.1=q.1 then min (absI (p.2-q.2)) (extD a (n p.1) p.2 (n q.1) q.2)
  else extD a (n p.1) p.2 (n q.1) q.2

-- A compressed walk consists of arm intervals (their cost is the number of
-- unit edges), together with zero-cost identifications of the two ends.
inductive Segment {I : Type} (n : I → Int) : Point I → Point I → Int → Prop where
  | arm (i : I) (s t : Int) (hs : 0≤s ∧ s≤n i) (ht : 0≤t ∧ t≤n i) :
      Segment n (i,s) (i,t) (absI (s-t))
  | u (i j : I) : Segment n (i,0) (j,0) 0
  | v (i j : I) : Segment n (i,n i) (j,n j) 0

inductive Walk {I : Type} (n : I → Int) : Point I → Point I → Int → Prop where
  | nil (p : Point I) : Walk n p p 0
  | step {p q r : Point I} {d e : Int} : Segment n p q d → Walk n q r e → Walk n p r (d+e)

theorem one_segment {I : Type} {n : I→Int} {p q : Point I} {d : Int}
    (h : Segment n p q d) : Walk n p q d := by
  have hw := Walk.step h (Walk.nil q)
  simpa using hw

theorem append {I : Type} {n : I→Int} {p q r : Point I} {d e : Int}
    (h1 : Walk n p q d) (h2 : Walk n q r e) : Walk n p r (d+e) := by
  induction h1 with
  | nil => simpa using h2
  | step hseg htail ih =>
    rw [Int.add_assoc]
    exact Walk.step hseg (ih h2)

theorem end_bounds (a l s : Int) (ha : 0≤a) (hs : 0≤s ∧ s≤l) :
    0≤alpha a l s ∧ 0≤beta a l s ∧ alpha a l s≤s ∧ beta a l s≤l-s ∧
    alpha a l s≤beta a l s+a ∧ beta a l s≤alpha a l s+a := by
  unfold alpha beta
  omega

theorem dist_u {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I) (i : I)
    (ha : 0≤a) (hp : valid n p) (hi : a≤n i) :
    dist a n p (i,0) = alpha a (n p.1) p.2 := by
  have h := end_bounds a (n p.1) p.2 ha hp
  unfold dist extD tent absI valid at *
  simp only [Prod.fst, Prod.snd]
  split <;> omega

theorem dist_v {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I) (i : I)
    (ha : 0≤a) (hp : valid n p) (hi : a≤n i) :
    dist a n p (i,n i) = beta a (n p.1) p.2 := by
  have h := end_bounds a (n p.1) p.2 ha hp
  unfold dist extD tent absI valid at *
  simp only [Prod.fst, Prod.snd]
  split
  · rename_i hpi
    have he : n p.1 = n i := congrArg n hpi
    omega
  · omega

theorem dist_self {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I)
    (ha : 0≤a) (hp : valid n p) : dist a n p p=0 := by
  have h := end_bounds a (n p.1) p.2 ha hp
  unfold valid at hp
  simp [dist, absI, extD, tent]
  omega

theorem interval_lipschitz (u v l s x y : Int) :
    min (absI (s-y)) (tent u v l y) ≤
      min (absI (s-x)) (tent u v l x) + absI (y-x) := by
  unfold absI tent
  omega

theorem tent_lipschitz (u v l x y : Int) :
    tent u v l y ≤ tent u v l x + absI (y-x) := by
  unfold tent absI
  omega

theorem segment_bound {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I)
    (ha : 0≤a) (hp : valid n p) (hn : ∀ i, a≤n i)
    {q r : Point I} {d : Int} (hs : Segment n q r d) :
    dist a n p r ≤ dist a n p q + d := by
  cases hs with
  | arm i x y hx hy =>
    simp only [dist, Prod.fst, Prod.snd, extD]
    have he : absI (x-y)=absI (y-x) := by unfold absI; omega
    rw [he]
    split
    · exact interval_lipschitz _ _ _ _ _ _
    · exact tent_lipschitz _ _ _ _ _
  | u i j => rw [dist_u a n p i ha hp (hn i), dist_u a n p j ha hp (hn j)]; omega
  | v i j => rw [dist_v a n p i ha hp (hn i), dist_v a n p j ha hp (hn j)]; omega

theorem walk_bound {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I)
    (ha : 0≤a) (hp : valid n p) (hn : ∀ i, a≤n i)
    {q r : Point I} {d : Int} (hw : Walk n q r d) : dist a n p r ≤ dist a n p q + d := by
  induction hw with
  | nil => omega
  | step hs hw ih =>
    have h := segment_bound a n p ha hp hn hs
    omega

theorem shortest_lower {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p q : Point I)
    (ha : 0≤a) (hp : valid n p) (hn : ∀ i, a≤n i) {d : Int}
    (hw : Walk n p q d) : dist a n p q ≤ d := by
  have h := walk_bound a n p ha hp hn hw
  rw [dist_self a n p ha hp] at h
  omega

-- Exact attainable paths to either endpoint, using an arm of length a.
theorem walk_u {I : Type} (a : Int) (n : I→Int) (i0 : I) (p : Point I)
    (ha : 0≤a) (hi : n i0=a) (hp : valid n p) :
    Walk n p (i0,0) (alpha a (n p.1) p.2) := by
  rcases p with ⟨i,s⟩
  change 0≤s ∧ s≤n i at hp
  change Walk n (i,s) (i0,0) (min s (n i-s+a))
  have w1 := one_segment (Segment.arm i s 0 hp (by omega : 0≤(0:Int) ∧ 0≤n i))
  have w2 := one_segment (Segment.u (n:=n) i i0)
  have w3 := one_segment (Segment.arm i s (n i) hp (by omega : 0≤n i ∧ n i≤n i))
  have w4 := one_segment (Segment.v (n:=n) i i0)
  have w5 := one_segment (Segment.arm i0 (n i0) 0 (by omega : 0≤n i0 ∧ n i0≤n i0)
    (by omega : 0≤(0:Int) ∧ 0≤n i0))
  by_cases h : s≤n i-s+a
  · rw [Int.min_eq_left h]
    have w := append w1 w2
    have he : absI (s-0)+0=s := by unfold absI; omega
    rw [he] at w
    exact w
  · rw [Int.min_eq_right (by omega : n i-s+a≤s)]
    have w := append (append w3 w4) w5
    have he : absI (s-n i)+0+absI (n i0-0)=n i-s+a := by unfold absI; omega
    rw [he] at w
    exact w

theorem walk_v {I : Type} (a : Int) (n : I→Int) (i0 : I) (p : Point I)
    (ha : 0≤a) (hi : n i0=a) (hp : valid n p) :
    Walk n p (i0,n i0) (beta a (n p.1) p.2) := by
  rcases p with ⟨i,s⟩
  change 0≤s ∧ s≤n i at hp
  change Walk n (i,s) (i0,n i0) (min (n i-s) (s+a))
  have w1 := one_segment (Segment.arm i s 0 hp (by omega : 0≤(0:Int) ∧ 0≤n i))
  have w2 := one_segment (Segment.u (n:=n) i i0)
  have w3 := one_segment (Segment.arm i s (n i) hp (by omega : 0≤n i ∧ n i≤n i))
  have w4 := one_segment (Segment.v (n:=n) i i0)
  have w5 := one_segment (Segment.arm i0 0 (n i0) (by omega : 0≤(0:Int) ∧ 0≤n i0)
    (by omega : 0≤n i0 ∧ n i0≤n i0))
  by_cases h : n i-s≤s+a
  · rw [Int.min_eq_left h]
    have w := append w3 w4
    have he : absI (s-n i)+0=n i-s := by unfold absI; omega
    rw [he] at w
    exact w
  · rw [Int.min_eq_right (by omega : s+a≤n i-s)]
    have w := append (append w1 w2) w5
    have he : absI (s-0)+0+absI (0-n i0)=s+a := by unfold absI; omega
    rw [he] at w
    exact w

theorem ext_walk {I : Type} (a : Int) (n : I→Int) (i0 : I) (p q : Point I)
    (ha : 0≤a) (hi : n i0=a) (hp : valid n p) (hq : valid n q) :
    Walk n p q (extD a (n p.1) p.2 (n q.1) q.2) := by
  rcases q with ⟨j,x⟩
  change 0≤x ∧ x≤n j at hq
  change Walk n p (j,x) (min (alpha a (n p.1) p.2+x) (beta a (n p.1) p.2+n j-x))
  have wu := append (walk_u a n i0 p ha hi hp) (one_segment (Segment.u (n:=n) i0 j))
  have wv := append (walk_v a n i0 p ha hi hp) (one_segment (Segment.v (n:=n) i0 j))
  have w1 := one_segment (Segment.arm j 0 x (by omega : 0≤(0:Int) ∧ 0≤n j) hq)
  have w2 := one_segment (Segment.arm j (n j) x (by omega : 0≤n j ∧ n j≤n j) hq)
  by_cases h : alpha a (n p.1) p.2+x≤beta a (n p.1) p.2+n j-x
  · rw [Int.min_eq_left h]
    have w := append wu w1
    have he : absI (0-x)=x := by unfold absI; omega
    rw [he, Int.add_zero] at w
    exact w
  · rw [Int.min_eq_right (by omega : beta a (n p.1) p.2+n j-x≤alpha a (n p.1) p.2+x)]
    have w := append wv w2
    have he : absI (n j-x)=n j-x := by unfold absI; omega
    rw [he, Int.add_zero, ←Int.add_sub_assoc] at w
    exact w

theorem shortest_attained {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I) (p q : Point I)
    (ha : 0≤a) (hi : n i0=a) (hp : valid n p) (hq : valid n q) :
    Walk n p q (dist a n p q) := by
  have w := ext_walk a n i0 p q ha hi hp hq
  rcases p with ⟨i,s⟩
  rcases q with ⟨j,x⟩
  unfold dist
  simp only [Prod.fst, Prod.snd] at *
  split
  · rename_i he
    subst j
    by_cases h : absI (s-x)≤extD a (n i) s (n i) x
    · rw [Int.min_eq_left h]
      exact one_segment (Segment.arm i s x hp hq)
    · rw [Int.min_eq_right (by omega : extD a (n i) s (n i) x≤absI (s-x))]
      exact w
  · exact w

-- The formal distance is a minimum of the actual arm-walk costs, not just
-- a numerical surrogate tested on small cases.
theorem shortest_iff {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I) (p q : Point I)
    (ha : 0≤a) (hi : n i0=a) (hn : ∀ i, a≤n i) (hp : valid n p) (hq : valid n q) :
    Walk n p q (dist a n p q) ∧ ∀ d, Walk n p q d → dist a n p q≤d :=
  ⟨shortest_attained a n i0 p q ha hi hp hq, fun _ hw => shortest_lower a n p q ha hp hn hw⟩

-- Coordinate formulae for the isometric cycles containing a shortest arm.
def cycleD (l s x : Int) : Int := min (absI (s-x)) (l-absI (s-x))

theorem same_cycle (a l s x : Int) (ha : 0≤a) (hl : a≤l)
    (hs : 0≤s ∧ s≤l) (hx : 0≤x ∧ x≤l) :
    min (absI (s-x)) (extD a l s l x) = cycleD (a+l) s x := by
  unfold cycleD extD tent alpha beta absI
  omega

theorem to_short_arm (a l s x : Int) (ha : 0≤a) (hl : a≤l)
    (hs : 0≤s ∧ s≤l) (hx : 0≤x ∧ x≤a) :
    extD a l s a x = min (s+x) (l-s+a-x) := by
  unfold extD tent alpha beta
  omega

theorem from_short_arm (a l s x : Int) (ha : 0≤a) (hl : a≤l)
    (hs : 0≤s ∧ s≤a) (hx : 0≤x ∧ x≤l) :
    extD a a s l x = min (s+x) (a-s+l-x) := by
  unfold extD tent alpha beta
  omega

theorem shortest_direct (a s x : Int) (hs : 0≤s ∧ s≤a) (hx : 0≤x ∧ x≤a) :
    min (absI (s-x)) (extD a a s a x) = absI (s-x) := by
  unfold absI extD tent alpha beta
  omega

theorem cycle_reversal (l s x : Int) :
    cycleD l (l-s) (l-x) = cycleD l s x := by
  unfold cycleD absI
  omega

theorem cycle_endpoint (l s : Int) (hs : 0≤s ∧ s≤l) :
    cycleD l s 0 = cycleD l s l := by
  unfold cycleD absI
  omega

def pairEq (a b c d : Int) : Prop := (a=c ∧ b=d) ∨ (a=d ∧ b=c)

theorem odd_cycle_collision (l s t : Int) (hl : 1≤l) (ho : l%2=1)
    (hs : 0≤s ∧ s≤t) (ht : t<l) :
    ∃ x : Int, 0≤x ∧ x<l ∧ pairEq
      (cycleD l s x) (cycleD l t x) (cycleD l s (x+1)) (cycleD l t (x+1)) := by
  by_cases h : (t-s)%2=1
  · let x := (s+t-1)/2
    have he : 2*x+1=s+t := by dsimp [x]; omega
    refine ⟨x, by omega, by omega, ?_⟩
    unfold pairEq cycleD absI
    omega
  · let y := (s+t+l-1)/2
    have he : 2*y+1=s+t+l := by dsimp [y]; omega
    by_cases h2 : y<l
    · refine ⟨y, by omega, by omega, ?_⟩
      unfold pairEq cycleD absI
      omega
    · let x := y-l
      have hx : x=y-l := rfl
      refine ⟨x, by omega, by omega, ?_⟩
      unfold pairEq cycleD absI
      omega

#print axioms same_cycle
#print axioms odd_cycle_collision
#print axioms shortest_iff
end ThetaMetric29
