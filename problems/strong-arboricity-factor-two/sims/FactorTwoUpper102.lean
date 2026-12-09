import Std

namespace FactorTwoUpper102

/-- `red t n` is reduction modulo t on the interval [0,2t). -/
def red (t n : Nat) : Nat := if n < t then n else n - t

theorem red_lt {t n : Nat} (ht : 0 < t) (hn : n < 2*t) : red t n < t := by
  unfold red; split <;> omega

theorem red_eq {t a b : Nat} (ha : a < 2*t) (hb : b < 2*t)
    (h : red t a = red t b) : a = b ∨ a = b + t ∨ b = a + t := by
  unfold red at h
  split at h <;> split at h <;> omega

theorem red_double_inj {r t i j : Nat} (ht : t = 2*r+1)
    (hi : i < t) (hj : j < t) (s : Nat) (hs : s ≤ 1)
    (h : red t (2*i+s) = red t (2*j+s)) : i = j := by
  rcases red_eq (t:=t) (a:=2*i+s) (b:=2*j+s) (by omega) (by omega) h with h | h | h <;> omega

theorem red_spokes_ne {t i : Nat} (ht : 3 ≤ t) (hi : i < t) :
    red t (2*i) ≠ red t (2*i+1) := by
  intro h
  rcases red_eq (t:=t) (a:=2*i) (b:=2*i+1) (by omega) (by omega) h with h | h | h <;> omega

/-- Consecutive cycle edges, including the wrap edge. -/
def cyc (t i j : Nat) : Prop := i+1=j ∨ j+1=i ∨ (i=0 ∧ j+1=t) ∨ (j=0 ∧ i+1=t)
instance (t i j : Nat) : Decidable (cyc t i j) := by unfold cyc; infer_instance

def cyclePaint (t i j : Nat) : Nat := if i+1=j ∨ j+1=i then min i j % 2 else 2

def innerPaint (k t i j : Nat) : Nat := if cyc t i j then cyclePaint t i j else k + red t (i+j)

theorem cyc_symm {t i j : Nat} : cyc t i j ↔ cyc t j i := by
  unfold cyc; omega

theorem cyclePaint_symm (t i j : Nat) : cyclePaint t i j = cyclePaint t j i := by
  unfold cyclePaint
  rw [Nat.min_comm]
  split <;> split <;> omega

theorem innerPaint_symm (k t i j : Nat) : innerPaint k t i j = innerPaint k t j i := by
  unfold innerPaint
  by_cases h : cyc t i j
  · rw [if_pos h, if_pos (cyc_symm.mp h), cyclePaint_symm]
  · rw [if_neg h, if_neg (fun h' => h (cyc_symm.mpr h')), Nat.add_comm i j]

theorem cyclePaint_lt (t i j : Nat) : cyclePaint t i j < 3 := by
  unfold cyclePaint; split <;> omega

theorem cyclePaint_inj {t i j l : Nat} (ht : 3 ≤ t) (hi : i<t) (hj : j<t) (hl : l<t)
    (hij : i≠j) (hil : i≠l) (h1 : cyc t i j) (h2 : cyc t i l)
    (he : cyclePaint t i j = cyclePaint t i l) : j=l := by
  unfold cyclePaint at he
  unfold cyc at h1 h2
  split at he <;> split at he
  · rcases ‹i+1=j ∨ j+1=i› with ha | ha <;>
      rcases ‹i+1=l ∨ l+1=i› with hb | hb
    · omega
    · have hmin1 : min i j = i := Nat.min_eq_left (by omega)
      have hmin2 : min i l = l := Nat.min_eq_right (by omega)
      rw [hmin1,hmin2] at he; omega
    · have hmin1 : min i j = j := Nat.min_eq_right (by omega)
      have hmin2 : min i l = i := Nat.min_eq_left (by omega)
      rw [hmin1,hmin2] at he; omega
    · omega
  · omega
  · omega
  · omega

theorem innerPaint_bound {k t i j : Nat} (hk : 3 ≤ k) (ht : 3 ≤ t) (hi : i<t) (hj : j<t) :
    innerPaint k t i j < k+t := by
  unfold innerPaint; split
  · have := cyclePaint_lt t i j; omega
  · have := red_lt (t:=t) (n:=i+j) (by omega) (by omega); omega

theorem innerPaint_inj {k t i j l : Nat} (hk : 3 ≤ k) (ht : 3 ≤ t)
    (hi : i<t) (hj : j<t) (hl : l<t) (hij : i≠j) (hil : i≠l)
    (he : innerPaint k t i j = innerPaint k t i l) : j=l := by
  unfold innerPaint at he
  split at he <;> split at he
  · exact cyclePaint_inj ht hi hj hl hij hil ‹cyc t i j› ‹cyc t i l› he
  · have := cyclePaint_lt t i j; omega
  · have := cyclePaint_lt t i l; omega
  · have he' : red t (i+j) = red t (i+l) := by omega
    rcases red_eq (t:=t) (a:=i+j) (b:=i+l) (by omega) (by omega) he' with h|h|h <;> omega

theorem inner_spoke0_ne {k t i j : Nat} (hk : 3 ≤ k) (ht : 3 ≤ t)
    (hi : i<t) (hj : j<t) (hne : i≠j) : innerPaint k t i j ≠ k+red t (2*i) := by
  intro he; unfold innerPaint at he; split at he
  · have := cyclePaint_lt t i j; omega
  · have he' : red t (i+j) = red t (2*i) := by omega
    rcases red_eq (t:=t) (a:=i+j) (b:=2*i) (by omega) (by omega) he' with h|h|h <;> omega

theorem inner_spoke1_ne {k t i j : Nat} (hk : 3 ≤ k) (ht : 3 ≤ t)
    (hi : i<t) (hj : j<t) (hne : i≠j) : innerPaint k t i j ≠ k+red t (2*i+1) := by
  intro he; unfold innerPaint at he; split at he
  · have := cyclePaint_lt t i j; omega
  · have hn := ‹¬cyc t i j›
    unfold cyc at hn
    have he' : red t (i+j) = red t (2*i+1) := by omega
    rcases red_eq (t:=t) (a:=i+j) (b:=2*i+1) (by omega) (by omega) he' with h|h|h <;> omega

#print axioms red_double_inj
#print axioms cyclePaint_inj
#print axioms innerPaint_inj
#print axioms inner_spoke0_ne
#print axioms inner_spoke1_ne

inductive Vertex (k N t : Nat)
  | a : Fin k → Vertex k N t
  | b : Fin N → Vertex k N t
  | x : Fin N → Fin N → Fin t → Vertex k N t
  deriving DecidableEq

def Adj {k N t : Nat} : Vertex k N t → Vertex k N t → Prop
  | .a _, .b _ | .b _, .a _ => True
  | .b b, .x u v _ | .x u v _, .b b => u < v ∧ (b = u ∨ b = v)
  | .x u v i, .x u' v' j => u < v ∧ u = u' ∧ v = v' ∧ i ≠ j
  | _, _ => False

def paint {k N t : Nat} : Vertex k N t → Vertex k N t → Nat
  | .a i, .b _ | .b _, .a i => i.val
  | .b b, .x u _ i | .x u _ i, .b b => k + red t (2*i.val + if b=u then 0 else 1)
  | .x _ _ i, .x _ _ j => innerPaint k t i.val j.val
  | _, _ => 0

theorem adj_symm {k N t : Nat} {u v : Vertex k N t} (h : Adj u v) : Adj v u := by
  cases u <;> cases v <;> simp [Adj] at *
  all_goals first | assumption | (rcases h with ⟨h1,h2,h3,h4⟩; subst_vars; exact ⟨h1,rfl,rfl,Ne.symm h4⟩)

theorem adj_irrefl {k N t : Nat} (u : Vertex k N t) : ¬ Adj u u := by
  cases u <;> simp [Adj]

theorem paint_symm {k N t : Nat} (u v : Vertex k N t) : paint u v = paint v u := by
  cases u <;> cases v <;> simp [paint,innerPaint_symm]

theorem paint_bound {k N t : Nat} (hk : 3≤k) (ht : 3≤t) {u v : Vertex k N t} (h : Adj u v) : paint u v < k+t := by
  cases u <;> cases v <;> simp [Adj,paint] at *
  all_goals first | omega | (apply innerPaint_bound hk ht <;> exact Fin.isLt _) | (split <;> apply red_lt <;> have := Fin.isLt (‹Fin t›) <;> omega)

/-- Every gadget vertex is incident to at most one edge of each color. -/
theorem uniqueX {k N t : Nat} (hk : 3≤k) (ht : 3≤t) (a b : Fin N) (i : Fin t)
    {u v : Vertex k N t} (hu : Adj (.x a b i) u) (hv : Adj (.x a b i) v)
    (he : paint (.x a b i) u = paint (.x a b i) v) : u=v := by
  cases u <;> cases v <;> simp [Adj, paint] at *
  case b.b u v =>
    rcases hu with ⟨hab, hu|hu⟩ <;> rcases hv with ⟨_,hv|hv⟩ <;> subst u <;> subst v
    · rfl
    · have hne : a ≠ b := fun h => (Nat.ne_of_lt hab) (congrArg Fin.val h)
      simp [Ne.symm hne] at he
      exact False.elim (red_spokes_ne ht i.isLt he)
    · have hne : a ≠ b := fun h => (Nat.ne_of_lt hab) (congrArg Fin.val h)
      simp [Ne.symm hne] at he
      exact False.elim (red_spokes_ne ht i.isLt he.symm)
    · rfl
  case b.x u a' b' j =>
    rcases hu with ⟨hab, hu|hu⟩ <;> rcases hv with ⟨_,ha,hb,hij⟩ <;> subst u <;> subst a' <;> subst b'
    · simp at he
      exact False.elim (inner_spoke0_ne hk ht i.isLt j.isLt (fun h => hij (Fin.ext h)) he.symm)
    · have hne : a ≠ b := fun h => (Nat.ne_of_lt hab) (congrArg Fin.val h)
      simp [Ne.symm hne] at he
      exact False.elim (inner_spoke1_ne hk ht i.isLt j.isLt (fun h => hij (Fin.ext h)) he.symm)
  case x.b a' b' j u =>
    rcases hv with ⟨hab, hhub|hhub⟩ <;> rcases hu with ⟨_,ha,hb,hij⟩ <;> subst u <;> subst a' <;> subst b'
    · simp at he
      exact False.elim (inner_spoke0_ne hk ht i.isLt j.isLt (fun h => hij (Fin.ext h)) he)
    · have hne : a ≠ b := fun h => (Nat.ne_of_lt hab) (congrArg Fin.val h)
      simp [Ne.symm hne] at he
      exact False.elim (inner_spoke1_ne hk ht i.isLt j.isLt (fun h => hij (Fin.ext h)) he)
  case x.x a' b' j a'' b'' l =>
    rcases hu with ⟨hab,ha,hb,hij⟩; rcases hv with ⟨_,ha',hb',hil⟩
    subst a'; subst b'; subst a''; subst b''
    exact ⟨rfl,rfl,Fin.ext (innerPaint_inj hk ht i.isLt j.isLt l.isLt (fun h => hij (Fin.ext h)) (fun h => hil (Fin.ext h)) he)⟩

/-- A base color has exactly one neighbor at each B vertex. -/
theorem uniqueBBase {k N t : Nat} (b : Fin N) (i : Fin k)
    {v : Vertex k N t} (h : Adj (.b b) v) (he : paint (.b b) v = i.val) : v=.a i := by
  cases v <;> simp [Adj,paint] at *
  · exact Fin.ext he
  · have := i.isLt; omega

/-- Equal-color spokes from one hub cannot lead to distinct vertices of the same gadget. -/
theorem noMonoTriangle {k N t r : Nat} (hk : 3≤k) (ht : 3≤t) (hodd : t=2*r+1)
    {u v w : Vertex k N t} (hu : Adj v u) (hw : Adj v w) (huw : Adj u w)
    (he : paint v u = paint v w) : False := by
  cases v with
  | x a b i => have h := uniqueX hk ht a b i hu hw he; subst w; exact adj_irrefl u huw
  | a i => cases u <;> cases w <;> simp [Adj] at *
  | b b =>
    cases u <;> cases w <;> simp [Adj,paint] at *
    case x.x a c i a' c' j =>
      rcases huw with ⟨ha,hac,hcc,hij⟩; subst a'; subst c'
      have hs : (if b=a then 0 else 1) ≤ 1 := by split <;> omega
      have hi := red_double_inj hodd i.isLt j.isLt _ hs he
      exact hij (Fin.ext hi)

/-- There is no simple monochromatic three-edge path. -/
theorem noMonoThree {k N t : Nat} (hk : 3≤k) (ht : 3≤t)
    {u v w z : Vertex k N t} (huw : u≠w) (hvz : v≠z)
    (huv : Adj u v) (hvw : Adj v w) (hwz : Adj w z)
    (he1 : paint u v = paint v w) (he2 : paint v w = paint w z) : False := by
  cases v with
  | x a b i =>
    rw [paint_symm u] at he1
    exact huw (uniqueX hk ht a b i (adj_symm huv) hvw he1)
  | a i =>
    cases w <;> simp [Adj] at hvw
    rename_i b
    have h := uniqueBBase b i hwz (by simpa [paint] using he2.symm)
    exact hvz h.symm
  | b b =>
    cases w with
    | a i =>
      rw [paint_symm u] at he1
      have h := uniqueBBase b i (adj_symm huv) (by simpa [paint] using he1)
      exact huw h
    | b b' => simp [Adj] at hvw
    | x a b' i =>
      rw [paint_symm (.b b)] at he2
      exact hvz (uniqueX hk ht a b' i (adj_symm hvw) hwz he2)


/-- A monochromatic walk on a list of subsequent vertices. The nodup
    hypothesis below makes it a simple path. -/
def MonoWalk {V : Type} (adj : V → V → Prop) (col : V → V → Nat) (c : Nat) : V → List V → Prop
  | _, [] => True
  | u, v::vs => adj u v ∧ col u v=c ∧ MonoWalk adj col c v vs

/-- Literal exclusion of every simple monochromatic broken cycle: the path
    contains at least two edges and its endpoints are adjacent. -/
def NoBroken {V : Type} (adj : V → V → Prop) (col : V → V → Nat) : Prop :=
  ∀ c v vs, 2 ≤ vs.length → (v::vs).Nodup →
    MonoWalk adj col c v vs → ¬ adj v (vs.getLastD v)

theorem noBrokenPaint {k N t r : Nat} (hk : 3≤k) (ht : 3≤t) (hodd : t=2*r+1) :
    NoBroken (@Adj k N t) paint := by
  intro c u vs hlen hn hw hend
  cases vs with
  | nil => simp at hlen
  | cons v vs =>
    cases vs with
    | nil => simp at hlen
    | cons w vs =>
      cases vs with
      | nil =>
        simp [MonoWalk] at hw
        apply noMonoTriangle hk ht hodd (adj_symm hw.1) hw.2.2.1 hend
        rw [paint_symm v u, hw.2.1, hw.2.2.2]
      | cons z zs =>
        simp [MonoWalk] at hw
        have huw : u≠w := by
          intro h; subst w
          simpa using hn
        have hvz : v≠z := by
          intro h; subst z
          simpa using hn
        exact noMonoThree hk ht huw hvz hw.1 hw.2.2.1 hw.2.2.2.2.1 (hw.2.1.trans hw.2.2.2.1.symm) (hw.2.2.2.1.trans hw.2.2.2.2.2.1.symm)

/-- All edge colors lie in [0,k+t), the assignment is symmetric, and
    every possible broken cycle is nonmonochromatic. -/
theorem exactGraphUpper {k N : Nat} (hk : 3≤k) :
    ∃ c : Vertex k N (2*k-3) → Vertex k N (2*k-3) → Nat,
      (∀ u v, c u v=c v u) ∧
      (∀ u v, Adj u v → c u v < 3*k-3) ∧ NoBroken Adj c := by
  refine ⟨paint,paint_symm,?_,?_⟩
  · intro u v h
    have hb := paint_bound hk (t:=2*k-3) (by omega) h
    omega
  · exact noBrokenPaint (r:=k-2) hk (by omega) (by omega)

#print axioms paint_bound
#print axioms uniqueX
#print axioms noMonoTriangle
#print axioms noMonoThree
#print axioms noBrokenPaint
#print axioms exactGraphUpper

end FactorTwoUpper102
