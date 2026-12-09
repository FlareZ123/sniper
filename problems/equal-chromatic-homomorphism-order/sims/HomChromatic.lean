import Std

namespace HomChromatic

universe u v w

def Injective {A : Type u} {B : Type v} (f : A → B) : Prop :=
  ∀ ⦃a b⦄, f a = f b → a = b

def Sym {A : Type u} (R : A → A → Prop) (a b : A) : Prop := R a b ∨ R b a

def Hom {A : Type u} {B : Type v} (R : A → A → Prop) (S : B → B → Prop) (f : A → B) : Prop :=
  ∀ ⦃a b⦄, R a b → S (f a) (f b)

def Colourable {A : Type u} (R : A → A → Prop) (C : Type v) : Prop :=
  ∃ f : A → C, Hom R (fun a b => a ≠ b) f

def Path {A : Type u} (R : A → A → Prop) (a b : A) (n : Nat) : Prop :=
  ∃ p : Nat → A, p 0 = a ∧ p n = b ∧ ∀ i, i < n → R (p i) (p (i+1))

theorem path_zero {A : Type u} {R : A → A → Prop} (a : A) : Path R a a 0 := by
  exact ⟨fun _ => a, rfl, rfl, by omega⟩

theorem path_snoc {A : Type u} {R : A → A → Prop} {a b c : A} {n : Nat}
    (p : Path R a b n) (h : R b c) : Path R a c (n+1) := by
  obtain ⟨p,h0,hn,hs⟩ := p
  let q := fun i => if i ≤ n then p i else c
  refine ⟨q, ?_, ?_, ?_⟩
  · simp [q,h0]
  · simp [q, Nat.not_succ_le_self]
  · intro i hi
    by_cases hlt : i < n
    · have hle : i ≤ n := by omega
      have hle' : i+1 ≤ n := by omega
      simpa [q,hle,hle'] using hs i hlt
    · have heq : i = n := by omega
      subst i
      simpa [q,hn,Nat.not_succ_le_self] using h

theorem path_map {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    {f : A → B} (h : Hom R S f) {a b n} (p : Path R a b n) : Path S (f a) (f b) n := by
  obtain ⟨p,h0,hn,hs⟩ := p
  exact ⟨fun i => f (p i), congrArg f h0, congrArg f hn, fun i hi => h (hs i hi)⟩

theorem path_reverse {A : Type u} {R : A → A → Prop} {a b n}
    (p : Path (fun x y => R y x) a b n) : Path R b a n := by
  obtain ⟨p,h0,hn,hs⟩ := p
  refine ⟨fun i => p (n-i), by simpa using hn, by simpa using h0, ?_⟩
  intro i hi
  have hidx : n-(i+1) < n := by omega
  have heq : n-(i+1)+1 = n-i := by omega
  simpa only [heq] using hs (n-(i+1)) hidx

def Acyclic {A : Type u} (R : A → A → Prop) : Prop :=
  ∀ a n, 0 < n → ¬ Path R a a n

def NoShortOdd {A : Type u} (R : A → A → Prop) (b : Nat) : Prop :=
  ∀ a n, n ≤ b → n % 2 = 1 → ¬ Path R a a n

def Arc {A : Type u} (R : A → A → Prop) := { p : A × A // R p.1 p.2 }

def src {A : Type u} {R : A → A → Prop} (e : Arc R) : A := e.val.1

def dst {A : Type u} {R : A → A → Prop} (e : Arc R) : A := e.val.2

def ArcRel {A : Type u} (R : A → A → Prop) (e f : Arc R) : Prop := dst e = src f

theorem arc_src_hom {A : Type u} (R : A → A → Prop) : Hom (ArcRel R) R src := by
  intro e f hef
  change dst e = src f at hef
  rw [← hef]
  exact e.property

theorem arc_acyclic {A : Type u} {R : A → A → Prop} (h : Acyclic R) : Acyclic (ArcRel R) := by
  intro a n hn p
  exact h (src a) n hn (path_map (arc_src_hom R) p)

-- A chain with a stutter exactly when consecutive signs disagree. The
-- number of deleted stutters has the parity of the endpoint sign change.
theorem compress_chain {A : Type u} {R : A → A → Prop} (p : Nat → A) (d : Nat → Bool)
    (m : Nat) (h : ∀ i, i < m → (if d i = d (i+1) then R (p i) (p (i+1)) else p i = p (i+1))) :
    ∃ k, Path R (p 0) (p m) k ∧ k ≤ m ∧
      (m-k) % 2 = (if d 0 = d m then 0 else 1) ∧
      (k = m → ∀ i, i ≤ m → d i = d 0) := by
  induction m with
  | zero =>
    refine ⟨0, path_zero (p 0), by omega, by simp, ?_⟩
    intro _ i hi
    have : i = 0 := by omega
    simp [this]
  | succ m ih =>
    obtain ⟨k,hp,hk,hpar,hm⟩ := ih (fun i hi => h i (by omega))
    by_cases he : d m = d (m+1)
    · have hedge : R (p m) (p (m+1)) := by simpa [he] using h m (by omega)
      refine ⟨k+1, path_snoc hp hedge, by omega, ?_, ?_⟩
      · rw [← he]
        have : m+1-(k+1) = m-k := by omega
        simpa [this] using hpar
      · intro hkm i hi
        have heq : k = m := by omega
        by_cases hil : i ≤ m
        · exact hm heq i hil
        · have : i = m+1 := by omega
          rw [this, ← he]
          exact hm heq m (by omega)
    · have hst : p m = p (m+1) := by simpa [he] using h m (by omega)
      refine ⟨k, hst ▸ hp, by omega, ?_, ?_⟩
      · have hb : m+1-k = m-k+1 := by omega
        rw [hb]
        cases h0 : d 0 <;> cases h1 : d m <;> cases h2 : d (m+1) <;>
          simp_all <;> omega
      · intro hkm
        omega

-- The endpoint shared by an adjacent arc pair.
def port {A : Type u} {R : A → A → Prop} (e : Arc R) (d : Bool) : A :=
  if d then dst e else src e

theorem port_other {A : Type u} {R : A → A → Prop} {e f : Arc R} {d : Bool}
    (h : if d then ArcRel R e f else ArcRel R f e) :
    port e d = port f (!d) := by
  cases d <;> simp [port,ArcRel] at *
  · exact h.symm
  · exact h

theorem port_transition {A : Type u} {R : A → A → Prop} (e : Arc R) (d d' : Bool) :
    if d = d' then Sym R (port e (!d)) (port e d') else port e (!d) = port e d' := by
  cases d <;> cases d' <;> simp [port,Sym]
  · exact Or.inr e.property
  · exact Or.inl e.property

-- Arc graphs of acyclic digraphs increase the odd-girth lower bound by two.
theorem arc_odd_girth {A : Type u} {R : A → A → Prop} {b : Nat}
    (ha : Acyclic R) (ho : NoShortOdd (Sym R) b) : NoShortOdd (Sym (ArcRel R)) (b+2) := by
  classical
  intro a n hnb hn hw
  obtain ⟨p,h0,hnp,hs⟩ := hw
  have hnpos : 0 < n := by omega
  have hclosed : p n = p 0 := hnp.trans h0.symm
  let d : Nat → Bool := fun i => if ArcRel R (p i) (p (i+1)) then true else false
  have hd : ∀ i, i < n → (if d i then ArcRel R (p i) (p (i+1)) else ArcRel R (p (i+1)) (p i)) := by
    intro i hi
    have he := hs i hi
    simp only [Sym] at he
    by_cases hf : ArcRel R (p i) (p (i+1))
    · simp [d,hf]
    · simp [d,hf,he.resolve_left hf]
  let s : Nat → Bool := fun i => if i < n then d i else d 0
  let q : Nat → A := fun i => port (p i) (s i)
  have hs0 : s 0 = d 0 := by simp [s]
  have hsn : s n = s 0 := by simp [s]
  have hqn : q n = q 0 := by simp [q,hclosed,hsn]
  have hstep : ∀ i, i < n → (if s i = s (i+1) then Sym R (q i) (q (i+1)) else q i = q (i+1)) := by
    intro i hi
    have hsi : s i = d i := by simp [s,hi]
    have he : port (p i) (s i) = port (p (i+1)) (!(s i)) := by
      rw [hsi]
      exact port_other (hd i hi)
    change if s i = s (i+1) then Sym R (port (p i) (s i)) (port (p (i+1)) (s (i+1))) else port (p i) (s i) = port (p (i+1)) (s (i+1))
    rw [he]
    exact port_transition (p (i+1)) (s i) (s (i+1))
  obtain ⟨k,hk,hkle,hpar,hm⟩ := compress_chain q s n hstep
  have hkclosed : Path (Sym R) (q 0) (q 0) k := hqn ▸ hk
  have hpar' : (n-k)%2=0 := by simpa [hsn] using hpar
  have hlt : k < n := by
    by_cases hlt : k < n
    · exact hlt
    exfalso
    have hkn : k = n := by omega
    have hall : ∀ i, i < n → d i = d 0 := by
      intro i hi
      have hh := hm hkn i (by omega)
      simpa [s,hi,hnpos] using hh
    cases he : d 0 with
    | false =>
      have hp : Path (fun x y => ArcRel R y x) a a n := by
        refine ⟨p,h0,hnp,?_⟩
        intro i hi
        have hh := hd i hi
        simpa [hall i hi,he] using hh
      exact arc_acyclic ha a n hnpos (path_reverse hp)
    | true =>
      have hp : Path (ArcRel R) a a n := by
        refine ⟨p,h0,hnp,?_⟩
        intro i hi
        have hh := hd i hi
        simpa [hall i hi,he] using hh
      exact arc_acyclic ha a n hnpos hp
  exact ho (q 0) k (by omega) (by omega) hkclosed

-- Colour sets of outgoing arcs give a colouring of the original graph.
theorem arc_colour_sets {A : Type u} {R : A → A → Prop} {C : Type v}
    (hc : Colourable (Sym (ArcRel R)) C) : Colourable (Sym R) (C → Prop) := by
  obtain ⟨f,hf⟩ := hc
  let g : A → C → Prop := fun a c => ∃ e : Arc R, src e = a ∧ f e = c
  refine ⟨g,?_⟩
  have dir : ∀ a b, R a b → g a ≠ g b := by
    intro a b hab heq
    let e : Arc R := ⟨(a,b),hab⟩
    have ha : g a (f e) := ⟨e,rfl,rfl⟩
    rw [heq] at ha
    obtain ⟨e',hsrc,hcol⟩ := ha
    have hadj : ArcRel R e e' := by
      change b = src e'
      exact hsrc.symm
    exact hf (Or.inl hadj) hcol.symm
  intro a b hab
  rcases hab with hab | hba
  · exact dir a b hab
  · exact Ne.symm (dir b a hba)

-- The strict transitive base (a linear order) has no directed cycles.
theorem trans_acyclic {A : Type u} {R : A → A → Prop}
    (ht : ∀ ⦃a b c⦄, R a b → R b c → R a c) (hi : ∀ a, ¬ R a a) : Acyclic R := by
  intro a n hn hw
  obtain ⟨p,h0,hnp,hs⟩ := hw
  have h : ∀ j, 0 < j → j ≤ n → R (p 0) (p j) := by
    intro j
    induction j with
    | zero => omega
    | succ j ih =>
      intro hj hjn
      by_cases hjz : j = 0
      · subst j
        exact hs 0 (by omega)
      · exact ht (ih (by omega) (by omega)) (hs j (by omega))
  have hh := h n hn (by omega)
  rw [h0,hnp] at hh
  exact hi a hh

theorem sym_irreflexive_no_one {A : Type u} {R : A → A → Prop}
    (hi : ∀ a, ¬ R a a) : NoShortOdd (Sym R) 1 := by
  intro a n hnb hn hw
  have : n=1 := by omega
  subst n
  obtain ⟨p,h0,h1,hs⟩ := hw
  have h := hs 0 (by omega)
  change Sym R (p 0) (p 1) at h
  rw [h0,h1] at h
  rcases h with h | h <;> exact hi a h

-- Iteration of the arc operation and its colouring bound.
structure Digraph where
  V : Type u
  rel : V → V → Prop

def arcGraph (G : Digraph.{u}) : Digraph.{u} := ⟨Arc G.rel, ArcRel G.rel⟩

def iterArc (G : Digraph.{u}) : Nat → Digraph.{u}
  | 0 => G
  | n+1 => arcGraph (iterArc G n)

def Power (C : Type v) : Nat → Type v
  | 0 => C
  | n+1 => Power (C → Prop) n

theorem iter_acyclic (G : Digraph.{u}) (h : Acyclic G.rel) (n : Nat) :
    Acyclic (iterArc G n).rel := by
  induction n with
  | zero => exact h
  | succ n ih => exact arc_acyclic ih

theorem iter_no_odd (G : Digraph.{u}) (ha : Acyclic G.rel)
    (ho : NoShortOdd (Sym G.rel) 1) (n : Nat) :
    NoShortOdd (Sym (iterArc G n).rel) (2*n+1) := by
  induction n with
  | zero => exact ho
  | succ n ih =>
    have h := arc_odd_girth (iter_acyclic G ha n) ih
    have heq : 2*(n+1)+1 = (2*n+1)+2 := by omega
    rw [heq]
    exact h

theorem iter_colour_sets (G : Digraph.{u}) (n : Nat) (C : Type v)
    (h : Colourable (Sym (iterArc G n).rel) C) : Colourable (Sym G.rel) (Power C n) := by
  induction n generalizing C with
  | zero => exact h
  | succ n ih => exact ih (C → Prop) (arc_colour_sets h)

theorem no_colour_from_complete {A : Type u} {C : Type v} {R : A → A → Prop}
    (ht : ∀ a b, a ≠ b → Sym R a b)
    (h : ¬ ∃ f : A → C, Injective f) : ¬ Colourable (Sym R) C := by
  intro hc
  obtain ⟨f,hf⟩ := hc
  apply h
  refine ⟨f,?_⟩
  intro a b he
  by_cases hab : a = b
  · exact hab
  · exact False.elim (hf (ht a b hab) he)

def ProductRel {A : Type u} {K : Type v} (R : A → A → Prop) (x y : A × K) : Prop :=
  R x.1 y.1 ∧ x.2 ≠ y.2

def StrictlySmaller (C K : Type v) : Prop :=
  (∃ j : C → K, Injective j) ∧ ¬ ∃ j : K → C, Injective j

def ExactColour {A : Type u} (R : A → A → Prop) (K : Type v) : Prop :=
  Colourable R K ∧ ∀ C : Type v, StrictlySmaller C K → ¬ Colourable R C

theorem product_exact {A : Type u} {K : Type v} {R : A → A → Prop}
    (h : ¬ Colourable R (K → K)) : ExactColour (ProductRel (K:=K) R) K := by
  classical
  refine ⟨⟨Prod.snd, by intro a b hr; exact hr.2⟩, ?_⟩
  intro C hsmall hc
  obtain ⟨⟨j,hj⟩,hn⟩ := hsmall
  obtain ⟨f,hf⟩ := hc
  apply h
  let g : A → K → K := fun a k => j (f (a,k))
  refine ⟨g,?_⟩
  intro a b hab hg
  have hnot : ¬ Injective (fun k : K => f (a,k)) := fun hi => hn ⟨_,hi⟩
  have he : ∃ k l : K, k ≠ l ∧ f (a,k) = f (a,l) := by
    by_cases hEx : ∃ k l : K, k ≠ l ∧ f (a,k) = f (a,l)
    · exact hEx
    · exfalso
      apply hnot
      intro k l he
      by_cases hkl : k = l
      · exact hkl
      · exact False.elim (hEx ⟨k,l,hkl,he⟩)
  obtain ⟨k,l,hkl,hcol⟩ := he
  have heq : f (a,l) = f (b,l) := hj (congrFun hg l)
  exact hf (show ProductRel R (a,k) (b,l) from ⟨hab,hkl⟩) (hcol.trans heq)

theorem product_no_odd {A : Type u} {K : Type v} {R : A → A → Prop} {b : Nat}
    (h : NoShortOdd R b) : NoShortOdd (ProductRel (K:=K) R) b := by
  intro a n hnb hn hw
  exact h a.1 n hnb hn (path_map (f:=Prod.fst) (by intro a b ha; exact ha.1) hw)

-- A large ordered base suffices. The cardinal-availability premise is made
-- explicit rather than supplied as an axiom in this standalone Std file.
theorem large_order_graph (K : Type v) (G : Digraph.{u}) (n : Nat)
    (ht : ∀ ⦃a b c⦄, G.rel a b → G.rel b c → G.rel a c)
    (hi : ∀ a, ¬ G.rel a a)
    (hc : ∀ a b, a ≠ b → Sym G.rel a b)
    (hsize : ¬ ∃ f : G.V → Power (K → K) n, Injective f) :
    ExactColour (ProductRel (K:=K) (Sym (iterArc G n).rel)) K ∧
      NoShortOdd (ProductRel (K:=K) (Sym (iterArc G n).rel)) (2*n+1) := by
  constructor
  · apply product_exact
    intro h
    exact no_colour_from_complete hc hsize (iter_colour_sets G n (K → K) h)
  · exact product_no_odd (iter_no_odd G (trans_acyclic ht hi) (sym_irreflexive_no_one hi) n)

-- Cantor's no-injection form, at every universe.
theorem cantor_no_inj (T : Type u) : ¬ ∃ f : (T → Prop) → T, Injective f := by
  classical
  intro h
  obtain ⟨f,hf⟩ := h
  let D : T → Prop := fun t => ¬ ∃ P : T → Prop, f P = t ∧ P t
  let t := f D
  have h1 : D t ↔ ¬ D t := by
    constructor
    · intro hd he
      exact hd ⟨D,rfl,he⟩
    · intro hnot he
      obtain ⟨P,hP,hPt⟩ := he
      have heq : P = D := hf hP
      exact hnot (heq ▸ hPt)
  by_cases hd : D t
  · exact (h1.mp hd) hd
  · exact hd (h1.mpr hd)

-- Literal finite obstruction graphs. H is the three-edge subdivision of K6,
-- with (i,i) a branch vertex and (i,j), i≠j, its private first subdivision
-- vertex on the oriented branch pair i→j.
def Five (a b : Fin 5) : Prop := b.val = (a.val+1)%5 ∨ a.val = (b.val+1)%5

def Subdiv {I : Type u} (a b : I × I) : Prop :=
  (a.1 = a.2 ∧ b.1 ≠ b.2 ∧ a.1 = b.1) ∨
  (b.1 = b.2 ∧ a.1 ≠ a.2 ∧ b.1 = a.1) ∨
  (a.1 ≠ a.2 ∧ a.1 = b.2 ∧ a.2 = b.1)

theorem five_sym {a b : Fin 5} (h : Five a b) : Five b a := by
  exact h.elim Or.inr Or.inl

theorem subdiv_sym {I : Type u} {a b : I × I} (h : Subdiv a b) : Subdiv b a := by
  rcases h with h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr ⟨fun hbb => h.1 (h.2.1.trans (hbb.symm.trans h.2.2.symm)), h.2.2.symm,h.2.1.symm⟩)

instance (a b : Fin 5) : Decidable (Five a b) := by
  unfold Five
  infer_instance

theorem five_no_three_literal : ∀ a b c : Fin 5, ¬ (Five a b ∧ Five b c ∧ Five c a) := by
  decide

theorem five_no_one_literal : ∀ a : Fin 5, ¬ Five a a := by decide

theorem subdiv_no_one_literal {I : Type u} (a : I × I) : ¬ Subdiv a a := by
  unfold Subdiv
  grind

theorem subdiv_no_three_literal {I : Type u} (a b c : I × I) :
    ¬ (Subdiv a b ∧ Subdiv b c ∧ Subdiv c a) := by
  unfold Subdiv
  grind

theorem subdiv_no_five_literal {I : Type u} (a b c d e : I × I) :
    ¬ (Subdiv a b ∧ Subdiv b c ∧ Subdiv c d ∧ Subdiv d e ∧ Subdiv e a) := by
  unfold Subdiv
  grind

theorem no_one_path {A : Type u} {R : A → A → Prop} (h : ∀ a, ¬ R a a) (a : A) : ¬ Path R a a 1 := by
  intro hw
  obtain ⟨p,h0,h1,hs⟩ := hw
  have hh := hs 0 (by omega)
  change R (p 0) (p 1) at hh
  rw [h0,h1] at hh
  exact h a hh

theorem no_three_path {A : Type u} {R : A → A → Prop}
    (h : ∀ a b c, ¬ (R a b ∧ R b c ∧ R c a)) (a : A) : ¬ Path R a a 3 := by
  intro hw
  obtain ⟨p,h0,h3,hs⟩ := hw
  have hcl : p 3 = p 0 := h3.trans h0.symm
  exact h (p 0) (p 1) (p 2) ⟨hs 0 (by omega),hs 1 (by omega),hcl ▸ hs 2 (by omega)⟩

theorem no_five_path {A : Type u} {R : A → A → Prop}
    (h : ∀ a b c d e, ¬ (R a b ∧ R b c ∧ R c d ∧ R d e ∧ R e a)) (a : A) : ¬ Path R a a 5 := by
  intro hw
  obtain ⟨p,h0,h5,hs⟩ := hw
  have hcl : p 5 = p 0 := h5.trans h0.symm
  exact h (p 0) (p 1) (p 2) (p 3) (p 4) ⟨hs 0 (by omega),hs 1 (by omega),hs 2 (by omega),hs 3 (by omega),hcl ▸ hs 4 (by omega)⟩

theorem five_no_three : NoShortOdd Five 3 := by
  intro a n hb hn
  have he : n=1 ∨ n=3 := by omega
  rcases he with he | he
  · subst n; exact no_one_path five_no_one_literal a
  · subst n; exact no_three_path five_no_three_literal a

theorem subdiv_no_five {I : Type u} : NoShortOdd (Subdiv (I:=I)) 5 := by
  intro a n hb hn
  have he : n=1 ∨ n=3 ∨ n=5 := by omega
  rcases he with he | he | he
  · subst n; exact no_one_path subdiv_no_one_literal a
  · subst n; exact no_three_path subdiv_no_three_literal a
  · subst n; exact no_five_path subdiv_no_five_literal a

-- A concrete 3-colouring of each obstruction, proved for every vertex.
def fiveColor (a : Fin 5) : Fin 3 :=
  ⟨if a.val = 4 then 2 else a.val % 2, by split <;> omega⟩

theorem five_colour : Hom Five (fun a b => a ≠ b) fiveColor := by
  intro a b hab he
  have h := congrArg Fin.val he
  change (if a.val=4 then 2 else a.val%2) = (if b.val=4 then 2 else b.val%2) at h
  unfold Five at hab
  have ha := a.isLt
  have hb := b.isLt
  split at h <;> split at h <;> omega

def subdivColor (a : Fin 6 × Fin 6) : Fin 3 :=
  ⟨if a.1=a.2 then 0 else if a.1.val < a.2.val then 1 else 2, by split <;> (try omega); split <;> omega⟩

theorem subdiv_colour : Hom (Subdiv (I:=Fin 6)) (fun a b => a ≠ b) subdivColor := by
  intro a b hab he
  have h := congrArg Fin.val he
  change (if a.1=a.2 then 0 else if a.1.val < a.2.val then 1 else 2) =
    (if b.1=b.2 then 0 else if b.1.val < b.2.val then 1 else 2) at h
  rcases hab with hab | hab | hab
  · simp [hab.1,hab.2.1] at h
    split at h <;> omega
  · simp [hab.1,hab.2.1] at h
    split at h <;> omega
  · have hb : b.1 ≠ b.2 := by
      intro heq
      exact hab.1 (hab.2.1.trans (heq.symm.trans hab.2.2.symm))
    rw [ite_eq_right hab.1, ite_eq_right hb, hab.2.1.symm, hab.2.2.symm] at h
    have hne : a.1.val ≠ a.2.val := fun h => hab.1 (Fin.ext h)
    split at h <;> split at h <;> omega

def fiveSeq (i : Nat) : Fin 5 := ⟨i%5, Nat.mod_lt _ (by decide)⟩

theorem five_seq_adj (i : Nat) : Five (fiveSeq i) (fiveSeq (i+1)) := by
  left
  change (i+1)%5 = (i%5+1)%5
  omega

theorem five_closed : Path Five 0 0 5 := by
  exact ⟨fiveSeq,rfl,rfl,fun i _ => five_seq_adj i⟩

theorem five_connected (a : Fin 5) : ∃ n, Path Five 0 a n := by
  refine ⟨a.val,fiveSeq,rfl,?_,fun i _ => five_seq_adj i⟩
  apply Fin.ext
  change a.val%5 = a.val
  exact Nat.mod_eq_of_lt a.isLt

def nineSeq (i : Nat) : Fin 6 × Fin 6 :=
  match i with
  | 0 => (0,0)
  | 1 => (0,1)
  | 2 => (1,0)
  | 3 => (1,1)
  | 4 => (1,2)
  | 5 => (2,1)
  | 6 => (2,2)
  | 7 => (2,0)
  | 8 => (0,2)
  | _ => (0,0)

theorem subdiv_closed : Path (Subdiv (I:=Fin 6)) (0,0) (0,0) 9 := by
  refine ⟨nineSeq,rfl,rfl,?_⟩
  intro i hi
  have he : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 := by omega
  rcases he with he | he | he | he | he | he | he | he | he <;> subst i <;> simp [nineSeq,Subdiv] <;> decide

theorem subdiv_connected (a : Fin 6 × Fin 6) : ∃ n, Path (Subdiv (I:=Fin 6)) (0,0) a n := by
  have hbranch : ∀ i : Fin 6, ∃ n, Path (Subdiv (I:=Fin 6)) (0,0) (i,i) n := by
    intro i
    by_cases hi : i=0
    · subst i; exact ⟨0,path_zero (0,0)⟩
    · have h1 : Subdiv ((0,0) : Fin 6 × Fin 6) (0,i) := Or.inl ⟨rfl,Ne.symm hi,rfl⟩
      have h2 : Subdiv ((0,i) : Fin 6 × Fin 6) (i,0) := Or.inr (Or.inr ⟨Ne.symm hi,rfl,rfl⟩)
      have h3 : Subdiv ((i,0) : Fin 6 × Fin 6) (i,i) := Or.inr (Or.inl ⟨rfl,hi,rfl⟩)
      exact ⟨3,path_snoc (path_snoc (path_snoc (path_zero (0,0)) h1) h2) h3⟩
  obtain ⟨i,j⟩ := a
  obtain ⟨n,hp⟩ := hbranch i
  by_cases hij : i=j
  · subst j; exact ⟨n,hp⟩
  · exact ⟨n+1,path_snoc hp (Or.inl ⟨rfl,hij,rfl⟩)⟩

theorem no_inj_fin {m n : Nat} (hmn : n < m) : ¬ ∃ f : Fin m → Fin n, Injective f := by
  intro h
  obtain ⟨f,hf⟩ := h
  have hnd : ((List.finRange m).map f).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) ((List.finRange m).map f)
    rw [List.pairwise_map]
    exact List.Pairwise.imp (fun hn he => hn (hf he)) (List.nodup_finRange m)
  have hsub : ((List.finRange m).map f) ⊆ List.finRange n := by intro x _; exact List.mem_finRange x
  have hle := hnd.length_le_of_subset hsub
  simp at hle
  omega

theorem no_hom_subdiv_five : ¬ ∃ f : Fin 6 × Fin 6 → Fin 5, Hom Subdiv Five f := by
  intro h
  obtain ⟨f,hf⟩ := h
  apply no_inj_fin (m:=6) (n:=5) (by decide)
  let g : Fin 6 → Fin 5 := fun i => f (i,i)
  refine ⟨g,?_⟩
  intro i j he
  by_cases hn : i=j
  · exact hn
  exfalso
  have h1 : Subdiv (i,i) (i,j) := Or.inl ⟨rfl,hn,rfl⟩
  have h2 : Subdiv (i,j) (j,i) := Or.inr (Or.inr ⟨hn,rfl,rfl⟩)
  have h3 : Subdiv (j,i) (j,j) := Or.inr (Or.inl ⟨rfl,Ne.symm hn,rfl⟩)
  have h3' := hf h3
  change f (i,i) = f (j,j) at he
  rw [← he] at h3'
  exact five_no_three_literal _ _ _ ⟨hf h1,hf h2,h3'⟩

theorem no_hom_five_subdiv : ¬ ∃ f : Fin 5 → Fin 6 × Fin 6, Hom Five Subdiv f := by
  intro h
  obtain ⟨f,hf⟩ := h
  exact subdiv_no_five (f 0) 5 (by decide) (by decide) (path_map hf five_closed)

-- Disjoint graph sum, and a connected graph's homomorphism factors into
-- exactly one of its two summands. Connectivity uses the same Path definition.
def SumRel {A : Type u} {B : Type v} (R : A → A → Prop) (S : B → B → Prop) : Sum A B → Sum A B → Prop
  | .inl a, .inl b => R a b
  | .inr a, .inr b => S a b
  | _, _ => False

def side {A : Type u} {B : Type v} : Sum A B → Bool
  | .inl _ => false
  | .inr _ => true

theorem side_eq {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    {a b : Sum A B} (h : SumRel R S a b) : side a = side b := by
  cases a <;> cases b <;> simp_all [SumRel,side]

theorem path_side {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    {a b : Sum A B} {n : Nat} (h : Path (SumRel R S) a b n) : side a = side b := by
  obtain ⟨p,h0,hn,hs⟩ := h
  have he : ∀ i, i ≤ n → side (p 0) = side (p i) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro hi
      exact (ih (by omega)).trans (side_eq (hs i (by omega)))
  rw [←h0,←hn]
  exact he n (by omega)

theorem connected_factors {A : Type u} {B : Type v} {C : Type w}
    {R : A → A → Prop} {S : B → B → Prop} {T : C → C → Prop}
    (root : A) (hc : ∀ a, ∃ n, Path R root a n)
    {f : A → Sum B C} (hf : Hom R (SumRel S T) f) :
    (∃ g : A → B, Hom R S g) ∨ (∃ g : A → C, Hom R T g) := by
  classical
  have hside : ∀ a, side (f root) = side (f a) := by
    intro a
    obtain ⟨n,hp⟩ := hc a
    exact path_side (path_map hf hp)
  cases hr : f root with
  | inl b =>
    left
    let g : A → B := fun a => match f a with | .inl z => z | .inr _ => b
    have he : ∀ a, f a = Sum.inl (g a) := by
      intro a
      have hs := hside a
      cases ha : f a <;> simp_all [g,side]
    refine ⟨g,?_⟩
    intro a a' hh
    have hp := hf hh
    rw [he a,he a'] at hp
    exact hp
  | inr c =>
    right
    let g : A → C := fun a => match f a with | .inl _ => c | .inr z => z
    have he : ∀ a, f a = Sum.inr (g a) := by
      intro a
      have hs := hside a
      cases ha : f a <;> simp_all [g,side]
    refine ⟨g,?_⟩
    intro a a' hh
    have hp := hf hh
    rw [he a,he a'] at hp
    exact hp

theorem sum_exact {A : Type u} {B : Type v} {K : Type w}
    {R : A → A → Prop} {S : B → B → Prop}
    (hR : ExactColour R K) (hS : Colourable S K) : ExactColour (SumRel R S) K := by
  obtain ⟨⟨f,hf⟩,hmin⟩ := hR
  obtain ⟨g,hg⟩ := hS
  refine ⟨⟨Sum.elim f g,?_⟩,?_⟩
  · intro a b hh
    cases a <;> cases b
    · exact hf hh
    · exact False.elim hh
    · exact False.elim hh
    · exact hg hh
  · intro C hs hc
    obtain ⟨f',hf'⟩ := hc
    exact hmin C hs ⟨fun a => f' (Sum.inl a), by intro a b hh; exact hf' (show SumRel R S (Sum.inl a) (Sum.inl b) from hh)⟩

theorem colour_inject {A : Type u} {C : Type v} {K : Type w} {R : A → A → Prop}
    (h : Colourable R C) {j : C → K} (hj : Injective j) : Colourable R K := by
  obtain ⟨f,hf⟩ := h
  exact ⟨fun a => j (f a), by intro a b hh he; exact hf hh (hj he)⟩

theorem no_hom_odd {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    {a : A} {n b : Nat} (hp : Path R a a n) (ho : NoShortOdd S b)
    (hn : n ≤ b) (hodd : n%2=1) : ¬ ∃ f : A → B, Hom R S f := by
  intro h
  obtain ⟨f,hf⟩ := h
  exact ho (f a) n hn hodd (path_map hf hp)

theorem incomparable_sums {A : Type u} {R : A → A → Prop} {K : Type v}
    (hR : ExactColour R K) (ho : NoShortOdd R 9)
    (hk : ∃ j : Fin 3 → K, Injective j) :
    ExactColour (SumRel R Five) K ∧
    ExactColour (SumRel R (Subdiv (I:=Fin 6))) K ∧
    (¬ ∃ f : Sum A (Fin 5) → Sum A (Fin 6 × Fin 6), Hom (SumRel R Five) (SumRel R Subdiv) f) ∧
    (¬ ∃ f : Sum A (Fin 6 × Fin 6) → Sum A (Fin 5), Hom (SumRel R Subdiv) (SumRel R Five) f) := by
  obtain ⟨j,hj⟩ := hk
  refine ⟨sum_exact hR (colour_inject ⟨fiveColor,five_colour⟩ hj),
    sum_exact hR (colour_inject ⟨subdivColor,subdiv_colour⟩ hj), ?_, ?_⟩
  · intro h
    obtain ⟨f,hf⟩ := h
    have hg : Hom Five (SumRel R Subdiv) (fun a => f (Sum.inr a)) := by
      intro a b hab
      exact hf (show SumRel R Five (Sum.inr a) (Sum.inr b) from hab)
    rcases connected_factors (0 : Fin 5) five_connected hg with h | h
    · exact no_hom_odd five_closed ho (by decide) (by decide) h
    · exact no_hom_five_subdiv h
  · intro h
    obtain ⟨f,hf⟩ := h
    have hg : Hom (Subdiv (I:=Fin 6)) (SumRel R Five) (fun a => f (Sum.inr a)) := by
      intro a b hab
      exact hf (show SumRel R Subdiv (Sum.inr a) (Sum.inr b) from hab)
    rcases connected_factors ((0,0) : Fin 6 × Fin 6) subdiv_connected hg with h | h
    · exact no_hom_odd subdiv_closed ho (by decide) (by decide) h
    · exact no_hom_subdiv_five h

-- The graph predicates explicitly rule out directed and looped witnesses.
def Simple {A : Type u} (R : A → A → Prop) : Prop :=
  (∀ a b, R a b → R b a) ∧ (∀ a, ¬ R a a)

theorem no_odd_irreflexive {A : Type u} {R : A → A → Prop} {b : Nat}
    (h : NoShortOdd R b) (hb : 1 ≤ b) (a : A) : ¬ R a a := by
  intro ha
  exact h a 1 hb (by decide) (path_snoc (path_zero a) ha)

theorem product_simple {A : Type u} {K : Type v} {R : A → A → Prop} (h : ∀ a b, R a b → R b a) :
    Simple (ProductRel (K:=K) R) := by
  refine ⟨?_,?_⟩
  · intro a b hab
    exact ⟨h _ _ hab.1,Ne.symm hab.2⟩
  · intro a ha
    exact ha.2 rfl

theorem sum_simple {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    (hR : Simple R) (hS : Simple S) : Simple (SumRel R S) := by
  refine ⟨?_,?_⟩
  · intro a b hab
    cases a <;> cases b
    · exact hR.1 _ _ hab
    · exact False.elim hab
    · exact False.elim hab
    · exact hS.1 _ _ hab
  · intro a ha
    cases a
    · exact hR.2 _ ha
    · exact hS.2 _ ha

-- End-to-end positive direction. The only explicit extra premise is the
-- existence of a strict total order on a sufficiently large type.
theorem classification_positive (K : Type v) (G : Digraph.{u})
    (ht : ∀ ⦃a b c⦄, G.rel a b → G.rel b c → G.rel a c)
    (hi : ∀ a, ¬ G.rel a a)
    (hc : ∀ a b, a ≠ b → Sym G.rel a b)
    (hsize : ¬ ∃ f : G.V → Power (K → K) 4, Injective f)
    (hk : ∃ j : Fin 3 → K, Injective j) :
    let A := (iterArc G 4).V × K
    let R := ProductRel (K:=K) (Sym (iterArc G 4).rel)
    Simple (SumRel R Five) ∧ Simple (SumRel R (Subdiv (I:=Fin 6))) ∧
    ExactColour (SumRel R Five) K ∧ ExactColour (SumRel R (Subdiv (I:=Fin 6))) K ∧
    (¬ ∃ f : Sum A (Fin 5) → Sum A (Fin 6 × Fin 6), Hom (SumRel R Five) (SumRel R Subdiv) f) ∧
    (¬ ∃ f : Sum A (Fin 6 × Fin 6) → Sum A (Fin 5), Hom (SumRel R Subdiv) (SumRel R Five) f) := by
  dsimp only
  obtain ⟨he,ho⟩ := large_order_graph K G 4 ht hi hc hsize
  have hs : Simple (ProductRel (K:=K) (Sym (iterArc G 4).rel)) :=
    product_simple (fun _ _ h => h.elim Or.inr Or.inl)
  exact ⟨sum_simple hs ⟨fun _ _ h => five_sym h,five_no_one_literal⟩,
    sum_simple hs ⟨fun _ _ h => subdiv_sym h,subdiv_no_one_literal⟩,
    incomparable_sums he ho hk⟩

theorem two_colour_edge {A : Type u} {R : A → A → Prop} (h : ExactColour R (Fin 2)) : ∃ a b, R a b := by
  classical
  by_cases he : ∃ a b, R a b
  · exact he
  exfalso
  have hs : StrictlySmaller (Fin 1) (Fin 2) := by
    refine ⟨⟨fun _ => 0,?_⟩,no_inj_fin (by decide)⟩
    intro a b _
    exact Fin.ext (by have ha:=a.isLt; have hb:=b.isLt; omega)
  apply h.2 (Fin 1) hs
  exact ⟨fun _ => 0,by intro a b hab; exact False.elim (he ⟨a,b,hab⟩)⟩

theorem hom_to_edge {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    (hc : Colourable R (Fin 2)) (hS : Simple S) (he : ∃ a b, S a b) : ∃ f : A → B, Hom R S f := by
  obtain ⟨c,hc⟩ := hc
  obtain ⟨u,v,huv⟩ := he
  let f : A → B := fun a => if (c a).val = 0 then u else v
  refine ⟨f,?_⟩
  intro a b hab
  have hn := hc hab
  have hnv : (c a).val ≠ (c b).val := fun he => hn (Fin.ext he)
  have ha := (c a).isLt
  have hb := (c b).isLt
  unfold f
  split <;> split
  · omega
  · exact huv
  · exact hS.1 _ _ huv
  · omega

theorem classification_two {A : Type u} {B : Type v} {R : A → A → Prop} {S : B → B → Prop}
    (hR : Simple R) (hS : Simple S) (hcR : ExactColour R (Fin 2)) (hcS : ExactColour S (Fin 2)) :
    (∃ f : A → B, Hom R S f) ∧ (∃ g : B → A, Hom S R g) :=
  ⟨hom_to_edge hcR.1 hS (two_colour_edge hcS),hom_to_edge hcS.1 hR (two_colour_edge hcR)⟩

#print axioms arc_odd_girth
#print axioms product_exact
#print axioms large_order_graph
#print axioms cantor_no_inj
#print axioms no_hom_subdiv_five
#print axioms incomparable_sums
#print axioms classification_positive
#print axioms classification_two

end HomChromatic
