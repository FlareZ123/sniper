import SeparatorHalf107

/-! Explicit simultaneous parity-preserving projection for the component-cost
metric of a terminal separator problem. No Helly theorem or choice of an
extension order is needed. The projection is a maximum of truncated deficits
on a finite collection of rooted intervals. -/
namespace SepProjection107

universe u v
variable {V : Type u} {I : Type v}

inductive Reach (E : V → V → Prop) (A : V → Prop) : V → V → Prop
  | refl {x} : A x → Reach E A x x
  | cons {x y z} : A x → E x y → Reach E A y z → Reach E A x z

theorem Reach.mono {E : V → V → Prop} {A B : V → Prop} {x y : V}
    (h : Reach E A x y) (hAB : ∀ z, A z → B z) : Reach E B x y := by
  induction h with
  | refl hx => exact .refl (hAB _ hx)
  | cons hx he _ ih => exact .cons (hAB _ hx) he ih

theorem Reach.start {E : V → V → Prop} {A : V → Prop} {x y : V}
    (h : Reach E A x y) : A x := by
  cases h with
  | refl hx => exact hx
  | cons hx _ _ => exact hx

structure GraphMetric (V : Type u) where
  w : V → Nat
  w01 : ∀ x, w x ≤ 1
  D : V → V → Nat
  sym : ∀ x y, D x y = D y x
  zero : ∀ x y, D x y = 0 ↔ x = y
  tri : ∀ x y z, D x z ≤ D x y + D y z
  parity : ∀ x y, D x y % 2 = (w x + w y) % 2
  E : V → V → Prop
  edgeLen : ∀ x y, E x y → D x y ≤ w x + w y
  connected : ∀ x y, Reach E (fun _ => True) x y

abbrev Mark (G : GraphMetric V) := {x : V // G.w x = 0}

def c (G : GraphMetric V) (x y : Mark G) : Nat := G.D x.val y.val / 2

theorem twice_c (G : GraphMetric V) (x y : Mark G) : 2*c G x y = G.D x.val y.val := by
  have h := G.parity x.val y.val
  rw [x.property,y.property] at h
  unfold c
  omega

theorem c_sym (G : GraphMetric V) (x y : Mark G) : c G x y = c G y x := by
  unfold c
  rw [G.sym]

theorem c_zero (G : GraphMetric V) (x y : Mark G) : c G x y = 0 ↔ x = y := by
  have h := twice_c G x y
  constructor
  · intro hz
    exact Subtype.ext ((G.zero _ _).mp (by omega))
  · intro he
    subst y
    have hz := (G.zero x.val x.val).mpr rfl
    omega

theorem c_tri (G : GraphMetric V) (x y z : Mark G) : c G x z ≤ c G x y+c G y z := by
  have h := G.tri x.val y.val z.val
  rw [← twice_c G x z,← twice_c G x y,← twice_c G y z] at h
  omega

def Separator (G : GraphMetric V) (F : V → Prop) : Prop :=
  (∀ x, F x → G.w x = 1) ∧ (∃ x, F x) ∧
  ∃ a b : Mark G, ¬ Reach G.E (fun x => ¬ F x) a.val b.val

def PackingBound (G : GraphMetric V) (s : Nat) : Prop :=
  ∀ Fs : List (V → Prop), (∀ F ∈ Fs, Separator G F) →
    Fs.Pairwise (fun F H => ∀ x, ¬ (F x ∧ H x)) → Fs.length ≤ s

/-! A finite branch family. The list is exhaustive, not necessarily duplicate
free. Overlaps encode equivalence at equal depths; the tip distances are
subdominant. -/
structure Family (G : GraphMetric V) (I : Type v) where
  root : Mark G
  tip : I → Mark G
  indices : List I
  exhaustive : ∀ i, i ∈ indices
  anchor : I
  positive : 0 < G.D root.val (tip anchor).val
  g : I → I → Nat
  sym : ∀ i j, g i j = g j i
  diag : ∀ i, g i i = G.D root.val (tip i).val
  bound : ∀ i j, g i j ≤ G.D root.val (tip i).val
  trans : ∀ i j k, min (g i j) (g j k) ≤ g i k
  subdom : ∀ i j, G.D root.val (tip i).val + G.D root.val (tip j).val ≤
    2*g i j + G.D (tip i).val (tip j).val

variable {G : GraphMetric V}

def best (f : I → Nat) (a : I) : List I → I
  | [] => a
  | i::is => best f (if f a ≤ f i then i else a) is

theorem best_ge (f : I → Nat) (a : I) (is : List I) : f a ≤ f (best f a is) := by
  induction is generalizing a with
  | nil => exact Nat.le_refl _
  | cons i is ih =>
    simp only [best]
    split
    · exact Nat.le_trans ‹f a ≤ f i› (ih i)
    · exact ih a

theorem best_mem_ge (f : I → Nat) (a : I) (is : List I) (i : I) (hi : i ∈ is) :
    f i ≤ f (best f a is) := by
  induction is generalizing a with
  | nil => simp at hi
  | cons j js ih =>
    rcases List.mem_cons.mp hi with rfl | hj
    · simp only [best]
      split
      · exact best_ge f i js
      · exact Nat.le_trans (by omega) (best_ge f a js)
    · exact ih _ hj

namespace Family

variable (R : Family G I)

def H (i : I) : Nat := G.D R.root.val (R.tip i).val

def score (x : V) (i : I) : Nat := R.H i - G.D x (R.tip i).val

def rawBranch (x : V) : I := best (R.score x) R.anchor R.indices

def rawDepth (x : V) : Nat := R.score x (R.rawBranch x)

theorem raw_max (x : V) (i : I) : R.score x i ≤ R.rawDepth x :=
  best_mem_ge (R.score x) R.anchor R.indices i (R.exhaustive i)

theorem raw_bound (x : V) : R.rawDepth x ≤ R.H (R.rawBranch x) := Nat.sub_le _ _

theorem raw_root : R.rawDepth R.root.val = 0 := by
  simp [rawDepth,score,H]

theorem score_lip (x y : V) (i : I) : R.score x i ≤ R.score y i + G.D x y := by
  have h := G.tri y x (R.tip i).val
  rw [G.sym y x] at h
  unfold score
  omega

theorem raw_lip (x y : V) : R.rawDepth x ≤ R.rawDepth y + G.D x y :=
  Nat.le_trans (R.score_lip x y (R.rawBranch x))
    (Nat.add_le_add_right (R.raw_max y (R.rawBranch x)) _)

theorem raw_pos_eq (x : V) (h : 0 < R.rawDepth x) :
    R.rawDepth x + G.D x (R.tip (R.rawBranch x)).val = R.H (R.rawBranch x) := by
  unfold rawDepth score at *
  omega

theorem raw_pos_parity (x : V) (hx : 0 < R.rawDepth x) : R.rawDepth x % 2 = G.w x := by
  have he := R.raw_pos_eq x hx
  have hd := G.parity x (R.tip (R.rawBranch x)).val
  have hh := G.parity R.root.val (R.tip (R.rawBranch x)).val
  rw [(R.tip (R.rawBranch x)).property] at hd
  rw [R.root.property,(R.tip (R.rawBranch x)).property] at hh
  change R.H (R.rawBranch x)%2=(0+0)%2 at hh
  have hw := G.w01 x
  omega

def bad (x : V) : Prop := R.rawDepth x = 0 ∧ G.w x = 1

instance (x : V) : Decidable (R.bad x) := inferInstanceAs (Decidable (_ ∧ _))

def depth (x : V) : Nat := if R.bad x then 1 else R.rawDepth x

def branch (x : V) : I := if R.bad x then R.anchor else R.rawBranch x

theorem depth_bound (x : V) : R.depth x ≤ R.H (R.branch x) := by
  unfold depth branch
  split
  · exact R.positive
  · exact R.raw_bound x

theorem depth_parity (x : V) : R.depth x % 2 = G.w x := by
  unfold depth
  split
  · exact (‹R.bad x›.2).symm
  · by_cases hh : 0 < R.rawDepth x
    · exact R.raw_pos_parity x hh
    · have hw := G.w01 x
      have hn := ‹¬ R.bad x›
      unfold bad at hn
      omega

theorem root_depth : R.depth R.root.val = 0 := by
  have hn : ¬ R.bad R.root.val := by
    intro h
    exact (by have hw := R.root.property; have hw1 := h.2; omega)
  simp [depth,hn,R.raw_root]

def dist (i j : I) (h k : Nat) : Nat := h+k-2*min (min h k) (R.g i j)

theorem dist_sym (i j : I) (h k : Nat) : R.dist i j h k = R.dist j i k h := by
  unfold dist
  rw [R.sym i j,Nat.min_comm h k,Nat.add_comm h k]

theorem raw_nonexpanding (x y : V) :
    R.dist (R.rawBranch x) (R.rawBranch y) (R.rawDepth x) (R.rawDepth y) ≤ G.D x y := by
  let i := R.rawBranch x
  let j := R.rawBranch y
  let h := R.rawDepth x
  let k := R.rawDepth y
  change R.dist i j h k ≤ G.D x y
  by_cases hg : min h k ≤ R.g i j
  · unfold dist
    rw [Nat.min_eq_left hg]
    have hx := R.raw_lip x y
    have hy := R.raw_lip y x
    rw [G.sym y x] at hy
    change h ≤ k + G.D x y at hx
    change k ≤ h + G.D x y at hy
    omega
  · have hx : 0 < h := by omega
    have hy : 0 < k := by omega
    have hxe := R.raw_pos_eq x hx
    have hye := R.raw_pos_eq y hy
    change h + G.D x (R.tip i).val = R.H i at hxe
    change k + G.D y (R.tip j).val = R.H j at hye
    have ht := R.subdom i j
    change R.H i + R.H j ≤ 2*R.g i j + G.D (R.tip i).val (R.tip j).val at ht
    have h1 := G.tri (R.tip i).val x (R.tip j).val
    have h2 := G.tri x y (R.tip j).val
    rw [G.sym (R.tip i).val x] at h1
    unfold dist
    rw [Nat.min_eq_right (by omega : R.g i j ≤ min h k)]
    omega

theorem nonexpanding (x y : V) :
    R.dist (R.branch x) (R.branch y) (R.depth x) (R.depth y) ≤ G.D x y := by
  by_cases hx : R.bad x <;> by_cases hy : R.bad y
  · simp only [branch,depth,if_pos hx,if_pos hy,dist,R.diag,Nat.min_self]
    have hp := R.positive
    omega
  · have hxy := R.raw_lip y x
    rw [G.sym y x,hx.1,Nat.zero_add] at hxy
    have hp := G.parity x y
    rw [hx.2] at hp
    have hd := R.depth_parity y
    simp only [depth,if_neg hy] at hd
    have h : 1+R.rawDepth y ≤ G.D x y := by omega
    simp only [branch,depth,if_pos hx,if_neg hy,dist]
    omega
  · have hxy := R.raw_lip x y
    rw [hy.1,Nat.zero_add] at hxy
    have hp := G.parity x y
    rw [hy.2] at hp
    have hd := R.depth_parity x
    simp only [depth,if_neg hx] at hd
    have h : R.rawDepth x+1 ≤ G.D x y := by omega
    simp only [branch,depth,if_neg hx,if_pos hy,dist]
    omega
  · simpa only [branch,depth,if_neg hx,if_neg hy] using R.raw_nonexpanding x y

theorem tip_depth (i : I) : R.depth (R.tip i).val = R.H i := by
  have hz : G.D (R.tip i).val (R.tip i).val = 0 := (G.zero _ _).mpr rfl
  have hm := R.raw_max (R.tip i).val i
  simp only [score,hz,Nat.sub_zero] at hm
  have hl := R.raw_lip (R.tip i).val R.root.val
  rw [R.raw_root,Nat.zero_add,G.sym] at hl
  change R.rawDepth (R.tip i).val ≤ R.H i at hl
  have hb : ¬ R.bad (R.tip i).val := by
    intro h
    have hw := (R.tip i).property
    have hw1 := h.2
    omega
  simp only [depth,if_neg hb]
  omega

theorem tip_overlap (i : I) : R.H i ≤ R.g i (R.branch (R.tip i).val) := by
  by_cases hi : R.H i = 0
  · omega
  · have hb : ¬ R.bad (R.tip i).val := by
      intro h
      have hw := (R.tip i).property
      have hw1 := h.2
      omega
    have hd := R.tip_depth i
    simp only [depth,if_neg hb] at hd
    have he := R.raw_pos_eq (R.tip i).val (by omega)
    have hs := R.subdom i (R.rawBranch (R.tip i).val)
    change R.H i+R.H (R.rawBranch (R.tip i).val) ≤
      2*R.g i (R.rawBranch (R.tip i).val)+G.D (R.tip i).val (R.tip (R.rawBranch (R.tip i).val)).val at hs
    simp only [branch,if_neg hb]
    omega


def fiber (i : I) (t : Nat) (x : V) : Prop := R.depth x = t ∧ t ≤ R.g i (R.branch x)

def above (i : I) (t : Nat) (x : V) : Prop := t < R.depth x ∧ t ≤ R.g i (R.branch x)

theorem no_jump (i : I) (t : Nat) (ht : t % 2 = 1) (x y : V)
    (he : G.E x y) (hx : R.above i t x) (hf : ¬ R.fiber i t y) : R.above i t y := by
  have hn := R.nonexpanding x y
  have hl := G.edgeLen x y he
  have px := R.depth_parity x
  have py := R.depth_parity y
  have wx := G.w01 x
  have wy := G.w01 y
  have hxd : t+1+G.w x ≤ R.depth x := by have h := hx.1; omega
  by_cases hy : R.depth y < t
  · have hyd : R.depth y+1+G.w y ≤ t := by omega
    unfold dist at hn
    have hm := Nat.min_le_right (R.depth x) (R.depth y)
    have hm2 := Nat.min_le_left (min (R.depth x) (R.depth y)) (R.g (R.branch x) (R.branch y))
    omega
  · by_cases hg : t ≤ R.g i (R.branch y)
    · have hne : R.depth y ≠ t := fun h => hf ⟨h,hg⟩
      exact ⟨by omega,hg⟩
    · have htr := R.trans i (R.branch x) (R.branch y)
      have hxb := hx.2
      have hgxy : R.g (R.branch x) (R.branch y) < t := by omega
      unfold dist at hn
      have hm := Nat.min_le_right (min (R.depth x) (R.depth y)) (R.g (R.branch x) (R.branch y))
      omega

theorem above_reach (i : I) (t : Nat) (ht : t%2=1) {x y : V}
    (p : Reach G.E (fun z => ¬ R.fiber i t z) x y) (hx : R.above i t x) : R.above i t y := by
  induction p with
  | refl _ => exact hx
  | cons _ he p ih => exact ih (R.no_jump i t ht _ _ he hx p.start)

theorem fiber_disconnects (i : I) (t : Nat) (ht : t%2=1) (hH : t < R.H i) :
    ¬ Reach G.E (fun x => ¬ R.fiber i t x) (R.tip i).val R.root.val := by
  intro p
  have hx : R.above i t (R.tip i).val := ⟨by rw [R.tip_depth]; exact hH,
    Nat.le_trans (Nat.le_of_lt hH) (R.tip_overlap i)⟩
  have he := R.above_reach i t ht p hx
  have hd := he.1
  rw [R.root_depth] at hd
  omega

theorem fiber_separator (i : I) (t : Nat) (ht : t%2=1) (hH : t < R.H i) :
    Separator G (R.fiber i t) := by
  have hd := R.fiber_disconnects i t ht hH
  refine ⟨?_,?_,⟨R.tip i,R.root,hd⟩⟩
  · intro x hx
    have hp := R.depth_parity x
    rw [hx.1,ht] at hp
    exact hp.symm
  · classical
    apply Classical.byContradiction
    intro hn
    exact hd ((G.connected _ _).mono (by intro x _ hf; exact hn ⟨x,hf⟩))

theorem fibers_disjoint (i j : I) (t u : Nat)
    (h : t ≠ u ∨ R.g i j < t) (x : V) : ¬ (R.fiber i t x ∧ R.fiber j u x) := by
  intro hx
  have ht := hx.1.1
  have hu := hx.2.1
  have hi := hx.1.2
  have hj := hx.2.2
  have htr := R.trans i (R.branch x) j
  rw [R.sym (R.branch x) j] at htr
  omega

def validNode (p : I × Nat) : Prop := p.2%2=1 ∧ p.2 < R.H p.1

def distinctNode (p q : I × Nat) : Prop := p.2 ≠ q.2 ∨ R.g p.1 q.1 < p.2

theorem nodes_bound {s : Nat} (hs : PackingBound G s) (ps : List (I × Nat))
    (hv : ∀ p ∈ ps, R.validNode p) (hp : ps.Pairwise R.distinctNode) : ps.length ≤ s := by
  let fs := ps.map (fun p => R.fiber p.1 p.2)
  have hfs : ∀ F ∈ fs, Separator G F := by
    intro F hF
    obtain ⟨p,hp,he⟩ := List.mem_map.mp hF
    rw [← he]
    exact R.fiber_separator p.1 p.2 (hv p hp).1 (hv p hp).2
  have hfp : fs.Pairwise (fun F H => ∀ x, ¬ (F x ∧ H x)) := by
    apply List.pairwise_map.mpr
    exact hp.imp (fun h => R.fibers_disjoint _ _ _ _ h)
  have h := hs fs hfs hfp
  simpa [fs] using h

end Family

inductive B3 where
  | b | c | e
  deriving DecidableEq

def tips3 (b c e : Mark G) : B3 → Mark G
  | .b => b
  | .c => c
  | .e => e

def heights3 (hb hc he : Nat) : B3 → Nat
  | .b => hb
  | .c => hc
  | .e => he

def overlap3 (hb hc he x y : Nat) : B3 → B3 → Nat
  | .b,.b => hb
  | .c,.c => hc
  | .e,.e => he
  | .b,.c | .c,.b => x
  | .b,.e | .e,.b => y
  | .c,.e | .e,.c => min x y

theorem overlap3_sym (hb hc he x y : Nat) (i j : B3) :
    overlap3 hb hc he x y i j = overlap3 hb hc he x y j i := by
  cases i <;> cases j <;> rfl

theorem overlap3_bound (hb hc he x y : Nat) (hx : x ≤ hb ∧ x ≤ hc)
    (hy : y ≤ hb ∧ y ≤ he) (i j : B3) :
    overlap3 hb hc he x y i j ≤ heights3 hb hc he i := by
  cases i <;> cases j <;> simp only [overlap3,heights3] <;> omega

theorem overlap3_trans (hb hc he x y : Nat) (hx : x ≤ hb ∧ x ≤ hc)
    (hy : y ≤ hb ∧ y ≤ he) (i j k : B3) :
    min (overlap3 hb hc he x y i j) (overlap3 hb hc he x y j k) ≤
      overlap3 hb hc he x y i k := by
  cases i <;> cases j <;> cases k <;> simp only [overlap3] <;> omega

-- All natural arithmetic below is exact because c is an integer metric.
def gromov (G : GraphMetric V) (a b c' : Mark G) : Nat := c G a b+c G a c'-c G b c'

theorem gromov_eq (a b e : Mark G) :
    gromov G a b e+c G b e=c G a b+c G a e := by
  have h := c_tri G b a e
  rw [c_sym G b a] at h
  unfold gromov
  omega

theorem gromov_bound (a b e : Mark G) :
    gromov G a b e ≤ 2*c G a b ∧ gromov G a b e ≤ 2*c G a e := by
  have h1 := c_tri G a b e
  have h2 := c_tri G a e b
  rw [c_sym G e b] at h2
  unfold gromov
  omega

theorem gromov_parity (a b e : Mark G) :
    gromov G a b e % 2 = SepHalf107.eps (c G) a b e := by
  have h := gromov_eq a b e
  unfold SepHalf107.eps SepHalf107.perim
  omega

def family3 (a b c' e : Mark G) (anchor : B3)
    (hp : 0 < G.D a.val (tips3 b c' e anchor).val)
    (hex : SepHalf107.exchange (c G) (a,b) (c',e)) : Family G B3 := by
  let hb := 2*c G a b
  let hc := 2*c G a c'
  let he := 2*c G a e
  let x := gromov G a b c'
  let y := gromov G a b e
  have hx : x≤hb ∧ x≤hc := gromov_bound a b c'
  have hy : y≤hb ∧ y≤he := gromov_bound a b e
  have hbc : hb+hc≤2*x+2*c G b c' := by
    have h := gromov_eq a b c'
    dsimp [hb,hc,x]
    omega
  have hbe : hb+he≤2*y+2*c G b e := by
    have h := gromov_eq a b e
    dsimp [hb,he,y]
    omega
  have hce : hc+he≤2*min x y+2*c G c' e := by
    have hx' := gromov_eq a b c'
    have hy' := gromov_eq a b e
    change c G a c'+c G b e≤c G a b+c G c' e ∧
      c G a e+c G b c'≤c G a b+c G c' e at hex
    dsimp [hc,he,x,y]
    omega
  have hheight : ∀ i, G.D a.val (tips3 b c' e i).val = heights3 hb hc he i := by
    intro i
    cases i <;> simp [tips3,heights3,hb,hc,he,twice_c]
  refine {
    root := a
    tip := tips3 b c' e
    indices := [.b,.c,.e]
    exhaustive := ?_
    anchor := anchor
    positive := hp
    g := overlap3 hb hc he x y
    sym := overlap3_sym _ _ _ _ _
    diag := ?_
    bound := ?_
    trans := overlap3_trans _ _ _ _ _ hx hy
    subdom := ?_ }
  · intro i; cases i <;> simp
  · intro i
    rw [hheight]
    cases i <;> rfl
  · intro i j
    rw [hheight]
    exact overlap3_bound _ _ _ _ _ hx hy i j
  · intro i j
    rw [hheight,hheight,← twice_c G]
    cases i <;> cases j <;> simp only [tips3,heights3,overlap3]
    all_goals first | omega | rw [c_sym G]; omega

-- The open interval after an overlap cut, retaining precisely odd levels.
def oddNodes (i : I) (start stop : Nat) : List (I × Nat) :=
  (List.range' start (stop-start)).map (fun n => (i,2*n+1))

theorem oddNodes_len (i : I) (start stop : Nat) :
    (oddNodes i start stop).length=stop-start := by simp [oddNodes]

theorem oddNodes_mem (i : I) (start stop : Nat) (p : I × Nat) (hp : p ∈ oddNodes i start stop) :
    p.1=i ∧ p.2%2=1 ∧ 2*start+1≤p.2 ∧ p.2<2*stop := by
  obtain ⟨n,hn,rfl⟩ := List.mem_map.mp hp
  rw [List.mem_range'] at hn
  simp at hn
  simp
  omega

theorem oddNodes_pairwise (R : Family G I) (i : I) (start stop : Nat) :
    (oddNodes i start stop).Pairwise R.distinctNode := by
  apply List.pairwise_map.mpr
  have hp := List.pairwise_lt_range' (s := start) (n := stop-start) (step := 1) (by decide)
  exact hp.imp (by intro a b hab; left; simp; omega)

theorem oddNodes_valid (R : Family G I) (i : I) (start stop : Nat)
    (hh : 2*stop=R.H i) : ∀ p ∈ oddNodes i start stop, R.validNode p := by
  intro p hp
  obtain ⟨hi,hp1,_,hp2⟩ := oddNodes_mem i start stop p hp
  exact ⟨hp1,by rw [hi,← hh]; exact hp2⟩

theorem oddNodes_cross (R : Family G I) (i j : I) (a b d e : Nat)
    (h : R.g i j≤2*d) : ∀ p ∈ oddNodes i a b, ∀ q ∈ oddNodes j d e, R.distinctNode p q := by
  intro p hp q hq
  obtain ⟨hi,_,_,_⟩ := oddNodes_mem i a b p hp
  obtain ⟨hj,_,hl,_⟩ := oddNodes_mem j d e q hq
  by_cases he : p.2=q.2
  · right
    rw [hi,hj,he]
    omega
  · exact Or.inl he


theorem four_root_count (a b c' e : Mark G) (s : Nat) (hs : PackingBound G s)
    (hex : SepHalf107.exchange (c G) (a,b) (c',e)) :
    SepHalf107.cross (c G) (a,b) (c',e) ≤
      2*s+SepHalf107.eps (c G) a b c'+SepHalf107.eps (c G) a b e := by
  classical
  by_cases ha : ∃ i : B3, 0 < G.D a.val (tips3 b c' e i).val
  · obtain ⟨anchor,hp⟩ := ha
    let R := family3 a b c' e anchor hp hex
    let x := gromov G a b c'
    let y := gromov G a b e
    let dx := (x+1)/2
    let dy := (y+1)/2
    let B := oddNodes B3.b 0 (c G a b)
    let C := oddNodes B3.c dx (c G a c')
    let E := oddNodes B3.e dy (c G a e)
    have hb : 2*c G a b=R.H .b := twice_c G a b
    have hc : 2*c G a c'=R.H .c := twice_c G a c'
    have he : 2*c G a e=R.H .e := twice_c G a e
    have hbc : R.g .b .c ≤ 2*dx := by
      change x ≤ 2*dx
      dsimp [dx]
      omega
    have hbe : R.g .b .e ≤ 2*dy := by
      change y ≤ 2*dy
      dsimp [dy]
      omega
    have hce : R.g .c .e ≤ 2*dy := by
      change min x y ≤ 2*dy
      dsimp [dy]
      omega
    have hvalid : ∀ p ∈ B++C++E, R.validNode p := by
      intro p hp'
      simp only [List.mem_append] at hp'
      rcases hp' with (hB|hC)|hE
      · exact oddNodes_valid R .b 0 _ hb p hB
      · exact oddNodes_valid R .c dx _ hc p hC
      · exact oddNodes_valid R .e dy _ he p hE
    have hpair : (B++C++E).Pairwise R.distinctNode := by
      rw [List.pairwise_append,List.pairwise_append]
      refine ⟨⟨oddNodes_pairwise R .b 0 _,oddNodes_pairwise R .c dx _,oddNodes_cross R .b .c 0 _ dx _ hbc⟩,
        oddNodes_pairwise R .e dy _,?_⟩
      intro p hp' q hq
      rcases List.mem_append.mp hp' with hB|hC
      · exact oddNodes_cross R .b .e 0 _ dy _ hbe p hB q hq
      · exact oddNodes_cross R .c .e dx _ dy _ hce p hC q hq
    have hN := R.nodes_bound hs (B++C++E) hvalid hpair
    simp only [B,C,E,List.length_append,oddNodes_len,Nat.sub_zero] at hN
    have hx := (gromov_bound a b c').2
    have hy := (gromov_bound a b e).2
    change x≤2*c G a c' at hx
    change y≤2*c G a e at hy
    have hx' := gromov_eq a b c'
    have hy' := gromov_eq a b e
    change x+c G b c'=c G a b+c G a c' at hx'
    change y+c G b e=c G a b+c G a e at hy'
    have hpx := gromov_parity a b c'
    have hpy := gromov_parity a b e
    change x%2=SepHalf107.eps (c G) a b c' at hpx
    change y%2=SepHalf107.eps (c G) a b e at hpy
    dsimp [dx,dy] at hN
    unfold SepHalf107.cross
    simp only [Prod.fst,Prod.snd]
    omega
  · have hb : G.D a.val b.val=0 := by
      by_cases hz : G.D a.val b.val=0
      · exact hz
      · exact False.elim (ha ⟨.b,by change 0<G.D a.val b.val; omega⟩)
    have hc : G.D a.val c'.val=0 := by
      by_cases hz : G.D a.val c'.val=0
      · exact hz
      · exact False.elim (ha ⟨.c,by change 0<G.D a.val c'.val; omega⟩)
    have he : G.D a.val e.val=0 := by
      by_cases hz : G.D a.val e.val=0
      · exact hz
      · exact False.elim (ha ⟨.e,by change 0<G.D a.val e.val; omega⟩)
    have h1 : a=b := Subtype.ext ((G.zero _ _).mp hb)
    have h2 : a=c' := Subtype.ext ((G.zero _ _).mp hc)
    have h3 : a=e := Subtype.ext ((G.zero _ _).mp he)
    subst b; subst c'; subst e
    simp [SepHalf107.cross,(c_zero G a a).mpr rfl]

theorem pair_bound (s : Nat) (hs : PackingBound G s) (a b : Mark G) : c G a b≤s := by
  have hz := (c_zero G a a).mpr rfl
  have hex : SepHalf107.exchange (c G) (a,b) (a,a) := by
    simp [SepHalf107.exchange,hz,c_sym G b a]
  have h := four_root_count a b a a s hs hex
  simp [SepHalf107.cross,SepHalf107.eps,SepHalf107.perim,hz,c_sym G b a] at h
  omega

theorem triple_bound (s : Nat) (hs : PackingBound G s) (a b c' : Mark G) :
    SepHalf107.perim (c G) a b c'≤2*s+SepHalf107.eps (c G) a b c' := by
  have hz := (c_zero G a a).mpr rfl
  have ht := c_tri G b a c'
  rw [c_sym G b a] at ht
  have hex : SepHalf107.exchange (c G) (a,b) (c',a) := by
    simp [SepHalf107.exchange,hz,c_sym G b a,c_sym G c' a]
    exact ⟨by omega,ht⟩
  have h := four_root_count a b c' a s hs hex
  simp only [SepHalf107.cross,Prod.fst,Prod.snd,hz,c_sym G b a] at h
  have he : SepHalf107.eps (c G) a b a=0 := by
    unfold SepHalf107.eps SepHalf107.perim
    rw [hz,c_sym G b a]
    omega
  rw [he,Nat.add_zero] at h
  unfold SepHalf107.perim
  omega

theorem four_bound (s : Nat) (hs : PackingBound G s) (a b c' e : Mark G)
    (hex : SepHalf107.exchange (c G) (a,b) (c',e)) :
    SepHalf107.cross (c G) (a,b) (c',e) ≤
      2*s+min (SepHalf107.eps (c G) a b c'+SepHalf107.eps (c G) a b e)
        (SepHalf107.eps (c G) a c' e+SepHalf107.eps (c G) b c' e) := by
  have h1 := four_root_count a b c' e s hs hex
  have hex' : SepHalf107.exchange (c G) (c',e) (a,b) := by
    unfold SepHalf107.exchange at *
    simp only [Prod.fst,Prod.snd] at *
    rw [c_sym G c' a,c_sym G e b,c_sym G c' b,c_sym G e a]
    omega
  have h2 := four_root_count c' e a b s hs hex'
  simp only [SepHalf107.cross,SepHalf107.eps,SepHalf107.perim,Prod.fst,Prod.snd] at *
  rw [c_sym G c' a,c_sym G e b,c_sym G c' b,c_sym G e a] at h2
  omega

theorem graph_certificate (s : Nat) (hs : PackingBound G s) : SepHalf107.Certificate (c G) s where
  sym := c_sym G
  zero := c_zero G
  tri := c_tri G
  pair := pair_bound s hs
  triple := triple_bound s hs
  four := four_bound s hs

theorem graph_metric_half_odd_bound (s : Nat) (hs : PackingBound G s) (xs : List (Mark G)) :
    2*SepHalf107.total (c G) xs≤2*s*(xs.length*xs.length/4)+
      SepHalf107.oddTotal (c G) xs+xs.length%2 :=
  SepHalf107.exact_half_odd_bound (graph_certificate s hs) xs

theorem graph_metric_terminal_deficit (s : Nat) (hs : PackingBound G s) (xs : List (Mark G))
    (S A : Nat) (hlift : S+SepHalf107.strictTotal (c G) xs≤A+SepHalf107.total (c G) xs) :
    S+(SepHalf107.strictTotal (c G) xs-SepHalf107.oddTotal (c G) xs)+
      SepHalf107.oddTotal (c G) xs/2≤A+s*(xs.length*xs.length/4) :=
  SepHalf107.terminal_deficit (graph_certificate s hs) xs S A hlift

#print axioms Family.nonexpanding
#print axioms Family.fiber_separator
#print axioms Family.nodes_bound
#print axioms graph_certificate
#print axioms graph_metric_half_odd_bound
#print axioms graph_metric_terminal_deficit
end SepProjection107
