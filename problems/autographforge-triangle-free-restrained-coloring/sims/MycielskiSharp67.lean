import OrderFourFinish67

namespace Mycielski67
open Pattern67 Extremal67 FinishFour67

set_option maxHeartbeats 0
set_option maxRecDepth 10000

inductive Vertex (V : Type) where
  | orig : V → Vertex V
  | shadow : V → Vertex V
  | apex : Vertex V

open Vertex

def mycAdj {V : Type} (adj : Graph V) : Graph (Vertex V)
  | orig u, orig v => adj u v
  | orig u, shadow v => adj u v
  | shadow u, orig v => adj u v
  | shadow _, apex => True
  | apex, shadow _ => True
  | _, _ => False

theorem myc_symm {V : Type} (adj : Graph V) (symm : ∀ a b, adj a b → adj b a) :
    ∀ a b, mycAdj adj a b → mycAdj adj b a := by
  intro a b h
  cases a <;> cases b <;> simp [mycAdj] at * <;> exact symm _ _ h

theorem myc_irrefl {V : Type} (adj : Graph V) (irrefl : ∀ a, ¬ adj a a) :
    ∀ a, ¬ mycAdj adj a a := by
  intro a
  cases a <;> simp [mycAdj] <;> exact irrefl _

theorem myc_tri {V : Type} (adj : Graph V) (tri : ∀ a b w, adj a b → adj a w → adj b w → False) :
    ∀ a b w, mycAdj adj a b → mycAdj adj a w → mycAdj adj b w → False := by
  intro a b w hab haw hbw
  cases a <;> cases b <;> cases w <;> simp [mycAdj] at * <;> exact tri _ _ _ hab haw hbw

def mycDom {V : Type} {k : Nat} (d : Fin k → V) : Fin (k+1) → Vertex V := Fin.cases apex (orig ∘ d)

theorem myc_dom {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (dinj : Function.Injective d) (dom : Dom adj d) :
    Function.Injective (mycDom d) ∧ Dom (mycAdj adj) (mycDom d) := by
  constructor
  · intro a b h
    cases a using Fin.cases <;> cases b using Fin.cases <;> simp [mycDom,Function.comp_def] at h ⊢
    exact dinj h
  · intro v hv
    cases v with
    | orig u =>
      have ho : Outside d u := by
        intro i he
        exact hv i.succ (by simp [mycDom,he])
      obtain ⟨i,hi⟩ := dom u ho
      exact ⟨i.succ,hi⟩
    | shadow u => exact ⟨0,True.intro⟩
    | apex => exact False.elim (hv 0 rfl)

def mycColor {V : Type} {k : Nat} (f : V → Fin k) : Vertex V → Fin (k+1)
  | orig v => (f v).castSucc
  | shadow v => (f v).castSucc
  | apex => Fin.last k

theorem myc_color {V : Type} {k : Nat} (adj : Graph V) (h : Colorable adj k) :
    Colorable (mycAdj adj) (k+1) := by
  obtain ⟨f,hf⟩ := h
  refine ⟨mycColor f,?_⟩
  intro u v huv he
  cases u <;> cases v <;> simp [mycColor,mycAdj] at huv he <;> try exact hf _ _ huv he
  all_goals
    have hv := congrArg (fun z : Fin (k+1) => z.val) he
    simp only [Fin.val_castSucc,Fin.val_last] at hv
    first | exact hf _ _ huv (Fin.ext hv) | omega

-- Remove a specified forbidden color, not necessarily the last one.
def omitColor {k : Nat} (a x : Fin (k+1)) (h : x ≠ a) : Fin k :=
  ⟨if x.val < a.val then x.val else x.val-1, by
    have hx := x.isLt
    have ha := a.isLt
    have hne : x.val ≠ a.val := fun he => h (Fin.ext he)
    split <;> omega⟩

theorem omitColor_inj {k : Nat} (a x y : Fin (k+1)) (hx : x ≠ a) (hy : y ≠ a)
    (h : omitColor a x hx = omitColor a y hy) : x=y := by
  have he := congrArg Fin.val h
  have hnx : x.val ≠ a.val := fun h => hx (Fin.ext h)
  have hny : y.val ≠ a.val := fun h => hy (Fin.ext h)
  simp only [omitColor] at he
  apply Fin.ext
  split at he <;> split at he <;> omega

theorem myc_noColor {V : Type} {k : Nat} (adj : Graph V) (h : ¬ Colorable adj k) :
    ¬ Colorable (mycAdj adj) (k+1) := by
  intro hc
  obtain ⟨f,hf⟩ := hc
  let a := f apex
  let g : V → Fin (k+1) := fun v => if f (orig v)=a then f (shadow v) else f (orig v)
  have neq : ∀ v, g v ≠ a := by
    intro v
    dsimp [g]
    split
    · exact hf (shadow v) apex True.intro
    · assumption
  have proper : ∀ u v, adj u v → g u ≠ g v := by
    intro u v huv he
    dsimp [g] at he
    split at he <;> split at he
    · rename_i h1 h2
      exact hf (orig u) (orig v) huv (h1.trans h2.symm)
    · exact hf (shadow u) (orig v) huv he
    · exact hf (orig u) (shadow v) huv he
    · exact hf (orig u) (orig v) huv he
  apply h
  exact ⟨fun v => omitColor a (g v) (neq v),fun u v huv he =>
    proper u v huv (omitColor_inj a (g u) (g v) (neq u) (neq v) he)⟩

def encode {n : Nat} : Vertex (Fin n) → Fin (2*n+1)
  | orig v => ⟨v.val,by have := v.isLt; omega⟩
  | shadow v => ⟨n+v.val,by have := v.isLt; omega⟩
  | apex => ⟨2*n,by omega⟩

def decode {n : Nat} (v : Fin (2*n+1)) : Vertex (Fin n) :=
  if h : v.val < n then orig ⟨v.val,h⟩ else
    if h' : v.val < 2*n then shadow ⟨v.val-n,by omega⟩ else apex

theorem decode_encode {n : Nat} (v : Vertex (Fin n)) : decode (encode v)=v := by
  cases v with
  | orig v =>
    have h := v.isLt
    simp [encode,decode,h]
  | shadow v =>
    have h := v.isLt
    have hn : ¬ n+v.val<n := by omega
    have hm : n+v.val<2*n := by omega
    simp [encode,decode,hn,hm]
  | apex =>
    have hn : ¬ 2*n<n := by omega
    simp [encode,decode,hn]

theorem encode_decode {n : Nat} (v : Fin (2*n+1)) : encode (decode v)=v := by
  unfold decode
  split <;> rename_i h
  · rfl
  · split <;> rename_i h'
    · apply Fin.ext
      simp [encode]
      omega
    · apply Fin.ext
      simp [encode]
      have := v.isLt
      omega

def finMyc {n : Nat} (adj : Graph (Fin n)) : Graph (Fin (2*n+1)) :=
  fun a b => mycAdj adj (decode a) (decode b)

theorem finMyc_symm {n : Nat} (adj : Graph (Fin n)) (symm : ∀ a b, adj a b → adj b a) :
    ∀ a b, finMyc adj a b → finMyc adj b a := by
  intro a b h
  exact myc_symm adj symm _ _ h

theorem finMyc_irrefl {n : Nat} (adj : Graph (Fin n)) (irrefl : ∀ a, ¬ adj a a) :
    ∀ a, ¬ finMyc adj a a := fun _ => myc_irrefl adj irrefl _

theorem finMyc_tri {n : Nat} (adj : Graph (Fin n)) (tri : ∀ a b w, adj a b → adj a w → adj b w → False) :
    ∀ a b w, finMyc adj a b → finMyc adj a w → finMyc adj b w → False :=
    fun _ _ _ => myc_tri adj tri _ _ _

theorem finMyc_dom {n k : Nat} (adj : Graph (Fin n)) (d : Fin k → Fin n)
    (dinj : Function.Injective d) (dom : Dom adj d) :
    Function.Injective (encode ∘ mycDom d) ∧ Dom (finMyc adj) (encode ∘ mycDom d) := by
  obtain ⟨hi,hd⟩ := myc_dom adj d dinj dom
  constructor
  · intro a b he
    apply hi
    have h := congrArg decode he
    simpa [Function.comp_def,decode_encode] using h
  · intro v hv
    have ho : Outside (mycDom d) (decode v) := by
      intro i he
      exact hv i (by simp [he,encode_decode])
    obtain ⟨i,ha⟩ := hd (decode v) ho
    exact ⟨i,by simpa [finMyc,Function.comp_def,decode_encode] using ha⟩

theorem finMyc_color {n k : Nat} (adj : Graph (Fin n)) (h : Colorable adj k) : Colorable (finMyc adj) (k+1) := by
  obtain ⟨f,hf⟩ := myc_color adj h
  exact ⟨f ∘ decode,fun _ _ h => hf _ _ h⟩

theorem finMyc_noColor {n k : Nat} (adj : Graph (Fin n)) (h : ¬ Colorable adj k) : ¬ Colorable (finMyc adj) (k+1) := by
  intro hc
  obtain ⟨f,hf⟩ := hc
  apply myc_noColor adj h
  refine ⟨f ∘ encode,fun u v huv => hf _ _ ?_⟩
  simpa [finMyc,decode_encode] using huv

-- Standard monotonicity of colorability with respect to the palette size.
theorem color_mono {V : Type} (adj : Graph V) {j k : Nat} (hjk : j ≤ k) (h : Colorable adj j) : Colorable adj k := by
  obtain ⟨f,hf⟩ := h
  exact ⟨fun v => Fin.castLE hjk (f v),fun u v he hc => hf u v he
    (Fin.ext (congrArg (fun z : Fin k => z.val) hc))⟩

def DomSize {V : Type} (adj : Graph V) (k : Nat) : Prop := ∃ d : Fin k → V, Function.Injective d ∧ Dom adj d

-- Ordinary domination bound. If a dominating set is not independent the
-- stronger global coloring lemma already gives k colors.
theorem ordinary_bound {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u) (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : Function.Injective d) (dom : Dom adj d) : Colorable adj (k+1) := by
  classical
  by_cases h : Colorable adj k
  · exact color_mono adj (by omega) h
  · have indep := independent_required adj d symm irrefl tri dinj dom h
    let valid := fun v (c : Fin (k+1)) => (∃ i, d i=v ∧ c=Fin.last k) ∨ ∃ i, adj v (d i) ∧ c=i.castSucc
    have ex : ∀ v, ∃ c, valid v c := by
      intro v
      by_cases he : ∃ i, d i=v
      · obtain ⟨i,hi⟩ := he
        exact ⟨Fin.last k,Or.inl ⟨i,hi,rfl⟩⟩
      · obtain ⟨i,hi⟩ := dom v (fun j hj => he ⟨j,hj⟩)
        exact ⟨i.castSucc,Or.inr ⟨i,hi,rfl⟩⟩
    let f := fun v => Classical.choose (ex v)
    have hf : ∀ v, valid v (f v) := fun v => Classical.choose_spec (ex v)
    refine ⟨f,?_⟩
    intro u v huv he
    rcases hf u with ⟨i,hi,hu⟩|⟨i,hi,hu⟩ <;> rcases hf v with ⟨j,hj,hv⟩|⟨j,hj,hv⟩
    · exact indep i j (hi.symm ▸ hj.symm ▸ huv)
    · have hh := congrArg Fin.val (hu.symm.trans (he.trans hv))
      have := j.isLt
      simp at hh
      omega
    · have hh := congrArg Fin.val (hu.symm.trans (he.trans hv))
      have := i.isLt
      simp at hh
      omega
    · have hh := congrArg Fin.val (hu.symm.trans (he.trans hv))
      have hij : i=j := Fin.ext hh
      exact tri u v (d i) huv hi (hij.symm ▸ hj)

-- Iterate from K2.  Sizes are 2,5,11,23,...; chromatic number increases
-- exactly by one and the displayed dominating set by at most one.
def baseAdj : Graph (Fin 2) := fun a b => a≠b

theorem base_symm : ∀ a b, baseAdj a b → baseAdj b a  := by unfold baseAdj; decide

theorem base_irrefl : ∀ a, ¬ baseAdj a a  := by unfold baseAdj; decide

theorem base_tri : ∀ a b w, baseAdj a b → baseAdj a w → baseAdj b w → False  := by unfold baseAdj; decide

theorem base_color : Colorable baseAdj 2 := ⟨id,fun _ _ h => h⟩

theorem base_noColor : ¬ Colorable baseAdj 1 := by
  intro hc
  obtain ⟨f,hf⟩ := hc
  exact hf 0 1 (by unfold baseAdj; decide) (Subsingleton.elim _ _)

def baseDom : Fin 1 → Fin 2 := fun _ => 0

theorem base_dom : Function.Injective baseDom ∧ Dom baseAdj baseDom := by
  constructor
  · intro a b _; exact Subsingleton.elim _ _
  · intro v hv; exact ⟨0,Ne.symm (hv 0)⟩

def order (t : Nat) : Nat := Nat.rec 2 (fun _ n => 2*n+1) t

noncomputable def graph (t : Nat) : Graph (Fin (order t)) := Nat.recOn t baseAdj (fun _ g => finMyc g)

noncomputable def domSet (t : Nat) : Fin (t+1) → Fin (order t) := Nat.recOn t baseDom (fun _ d => encode ∘ mycDom d)

theorem graph_properties (t : Nat) :
    (∀ a b, graph t a b → graph t b a) ∧ (∀ a, ¬ graph t a a) ∧
    (∀ a b w, graph t a b → graph t a w → graph t b w → False) ∧
    Colorable (graph t) (t+2) ∧ ¬ Colorable (graph t) (t+1) ∧
    Function.Injective (domSet t) ∧ Dom (graph t) (domSet t) := by
  induction t with
  | zero => exact ⟨base_symm,base_irrefl,base_tri,base_color,base_noColor,base_dom.1,base_dom.2⟩
  | succ t ih =>
    obtain ⟨hs,hi,ht,hc,hn,hd,hm⟩ := ih
    exact ⟨finMyc_symm (graph t) hs,finMyc_irrefl (graph t) hi,finMyc_tri (graph t) ht,
      finMyc_color (graph t) hc,finMyc_noColor (graph t) hn,
      (finMyc_dom (graph t) (domSet t) hd hm).1,(finMyc_dom (graph t) (domSet t) hd hm).2⟩

theorem graph_order (t : Nat) : order t + 1 = 3*2^t := by
  induction t with
  | zero => decide
  | succ t ih =>
    change 2*order t+1+1 = 3*2^(t+1)
    rw [Nat.pow_succ]
    omega

theorem graph_exact (t : Nat) : IsMin (Colorable (graph t)) (t+2) ∧ IsMin (DomSize (graph t)) (t+1) := by
  obtain ⟨hs,hi,ht,hc,hn,hd,hm⟩ := graph_properties t
  constructor
  · refine ⟨hc,?_⟩
    intro j hj
    apply Classical.byContradiction
    intro he
    exact hn (color_mono (graph t) (by omega) hj)
  · refine ⟨⟨domSet t,hd,hm⟩,?_⟩
    intro j hj
    apply Classical.byContradiction
    intro he
    obtain ⟨d,hdi,hdo⟩ := hj
    exact hn (color_mono (graph t) (by omega) (ordinary_bound (graph t) d hs hi ht hdi hdo))

-- Minimum order of the class with chromatic number five and domination four.
def HasFiveFour (n : Nat) : Prop := ∃ adj : Graph (Fin n),
    (∀ u v, adj u v → adj v u) ∧ (∀ v, ¬ adj v v) ∧
    (∀ u v w, adj u v → adj u w → adj v w → False) ∧
    IsMin (Colorable adj) 5 ∧ IsMin (DomSize adj) 4

theorem order_four_exact : IsMin HasFiveFour 23 := by
  constructor
  · have h := graph_properties 3
    exact ⟨graph 3,h.1,h.2.1,h.2.2.1,(graph_exact 3).1,(graph_exact 3).2⟩
  · intro n hn
    obtain ⟨adj,hs,hi,ht,hc,hd⟩ := hn
    obtain ⟨d,hdi,hdo⟩ := hd.1
    exact order_four_lower adj d hs hi ht hdi hdo (fun h => by have := hc.2 4 h; omega)

#print axioms myc_noColor
#print axioms finMyc_dom
#print axioms ordinary_bound
#print axioms graph_properties
#print axioms graph_order
#print axioms graph_exact
#print axioms order_four_exact
end Mycielski67
