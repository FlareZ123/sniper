import Std

namespace CarouselWord33

/-- The positive difference labels of arcs of the carousel tournament. -/
def Allowed (n d : Nat) : Prop := 1 ≤ d ∧ d ≤ (n-1)/2

theorem modCancel {n a b c : Nat} (hn : 0 < n)
    (h : (a+b)%n = (a+c)%n) : b%n = c%n := by
  have ha := Nat.mod_lt a hn
  have hb := Nat.mod_lt b hn
  have hc := Nat.mod_lt c hn
  rw [Nat.add_mod_eq_ite,Nat.add_mod_eq_ite] at h
  split at h <;> split at h <;> omega

theorem modSubDvd {n a b : Nat} (hab : a ≤ b) (h : a%n = b%n) : n ∣ b-a := by
  have ha := Nat.mod_add_div a n
  have hb := Nat.mod_add_div b n
  have hdiv := Nat.div_le_div_right (c := n) hab
  refine ⟨b/n-a/n,?_⟩
  rw [Nat.mul_sub_left_distrib]
  omega

theorem coprimeMulInjective {n s i j : Nat} (_hn : 0 < n) (hs : Nat.Coprime n s)
    (hi : i<n) (hj : j<n) (h : (s*i)%n = (s*j)%n) : i=j := by
  suffices H : ∀ a b, a ≤ b → b<n → (s*a)%n = (s*b)%n → a=b by
    rcases Nat.le_total i j with hij | hji
    · exact H i j hij hj h
    · exact (H j i hji hi h.symm).symm
  intro a b hab hb he
  have hd := modSubDvd (Nat.mul_le_mul_left s hab) he
  rw [← Nat.mul_sub_left_distrib] at hd
  have hd' := hs.dvd_of_dvd_mul_left hd
  have hz := Nat.dvd_iff_mod_eq_zero.mp hd'
  rw [Nat.mod_eq_of_lt (by omega : b-a<n)] at hz
  omega

/-- Finite pigeonhole: an injective self-map of the first n naturals is onto. -/
theorem boundedSurj (f : Nat → Nat) (n : Nat)
    (hb : ∀ i<n, f i<n) (hi : ∀ i j, i<n → j<n → f i=f j → i=j) :
    ∀ x<n, ∃ i, i<n ∧ f i=x := by
  intro x hx
  let ys := (List.range n).map f
  have hlen : ys.length=n := by simp [ys]
  have hnodup : ys.Nodup := by
    apply List.nodup_iff_eq_of_getElem_eq.mpr
    intro i j hi' hj' he
    have hin : i<n := by omega
    have hjn : j<n := by omega
    have hh : f i=f j := by simpa [ys] using he
    exact hi i j hin hjn hh
  by_cases hm : x ∈ ys
  · obtain ⟨i,him,he⟩ := List.mem_map.mp hm
    exact ⟨i,List.mem_range.mp him,he⟩
  · have hs : ys ⊆ (List.range n).erase x := by
      intro y hy
      have hne : y ≠ x := by intro he; exact hm (he ▸ hy)
      obtain ⟨i,hii,he⟩ := List.mem_map.mp hy
      apply (List.mem_erase_of_ne hne).mpr
      rw [← he]
      exact List.mem_range.mpr (hb i (List.mem_range.mp hii))
    have hle := hnodup.length_le_of_subset hs
    rw [hlen,List.length_erase_of_mem (List.mem_range.mpr hx)] at hle
    simp at hle
    omega

theorem coprimeMulSurj {n s : Nat} (hn : 0<n) (hs : Nat.Coprime n s) :
    ∀ x<n, ∃ i, i<n ∧ (s*i)%n=x :=
  boundedSurj (fun i => (s*i)%n) n (fun _ _ => Nat.mod_lt _ hn)
    (fun _ _ hi hj he => coprimeMulInjective hn hs hi hj he)

/-- Infinite periodic difference words are used so rotations need no boundary
    conventions. The first n entries specify the whole word. -/
def Period (w : Nat → Nat) (k : Nat) : Prop := ∀ i, w (i+k)=w i

def shift (w : Nat → Nat) (t : Nat) : Nat → Nat := fun i => w (t+i)

def psum (w : Nat → Nat) : Nat → Nat
  | 0 => 0
  | i+1 => psum w i + w i

@[simp] theorem psum_zero (w : Nat → Nat) : psum w 0 = 0 := rfl
@[simp] theorem psum_succ (w : Nat → Nat) (i : Nat) : psum w (i+1) = psum w i + w i := rfl

theorem shift_zero (w : Nat → Nat) : shift w 0 = w := by funext i; simp [shift]

theorem shift_shift (w : Nat → Nat) (s t : Nat) : shift (shift w s) t = shift w (s+t) := by
  funext i; simp [shift,Nat.add_assoc]

theorem psumShift (w : Nat → Nat) (t i : Nat) :
    psum w (t+i) = psum w t + psum (shift w t) i := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [show t + i.succ = (t+i)+1 by omega,psum_succ,psum_succ,ih]
    simp [shift,Nat.add_assoc]

theorem periodShift {w : Nat → Nat} {k : Nat} (h : Period w k) : shift w k=w := by
  funext i
  simpa [shift,Nat.add_comm] using h i

theorem periodMul {w : Nat → Nat} {k : Nat} (h : Period w k) (q : Nat) : Period w (q*k) := by
  intro i
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.succ_mul,← Nat.add_assoc,h,ih]

theorem periodMod {w : Nat → Nat} {k : Nat} (h : Period w k) (i : Nat) : w i = w (i%k) := by
  have hh := periodMul h (i/k) (i%k)
  rw [Nat.mul_comm,Nat.mod_add_div] at hh
  exact hh

theorem psumBlock {w : Nat → Nat} {k : Nat} (h : Period w k) (q i : Nat) :
    psum w (q*k+i) = q*psum w k+psum w i := by
  have hsum : ∀ q, psum w (q*k)=q*psum w k := by
    intro q
    induction q with
    | zero => simp
    | succ q ih =>
      rw [Nat.succ_mul,psumShift,ih,periodShift (periodMul h q),Nat.succ_mul]
  rw [psumShift,hsum,periodShift (periodMul h q)]

/-- A word specifies a directed Hamilton cycle, normalized at vertex 0:
    vertices are its prefix sums modulo n, arc labels are its differences. -/
def HamiltonWord (n : Nat) (w : Nat → Nat) : Prop :=
  0<n ∧ Period w n ∧ (∀ i, Allowed n (w i)) ∧ psum w n % n = 0 ∧
  ∀ i j, i<n → j<n → psum w i % n = psum w j % n → i=j

def vertex (n : Nat) (w : Nat → Nat) (i : Nat) : Nat := psum w i % n

theorem vertexPeriodic {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) : Period (vertex n w) n := by
  intro i
  have he := psumBlock h.2.1 1 i
  simp at he
  unfold vertex
  rw [Nat.add_comm i n,he,Nat.add_mod,h.2.2.2.1,Nat.zero_add,Nat.mod_mod]

theorem vertexMod {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) (i : Nat) :
    vertex n w i=vertex n w (i%n) := periodMod (vertexPeriodic h) i

theorem vertexEqMod {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) {i j : Nat} :
    vertex n w i = vertex n w j ↔ i%n=j%n := by
  rw [vertexMod h i,vertexMod h j]
  constructor
  · exact h.2.2.2.2 _ _ (Nat.mod_lt _ h.1) (Nat.mod_lt _ h.1)
  · intro he; rw [he]

theorem vertexOnto {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) :
    ∀ x<n, ∃ i, i<n ∧ vertex n w i=x :=
  boundedSurj (vertex n w) n (fun _ _ => Nat.mod_lt _ h.1) h.2.2.2.2

/-- Rotation preserves Hamiltonicity; its vertex at index i is the original
    vertex at t+i translated by minus the vertex at index t. -/
theorem shiftVertex {n : Nat} (w : Nat → Nat) (t i : Nat) :
    (vertex n w t + vertex n (shift w t) i)%n = vertex n w (t+i) := by
  unfold vertex
  rw [Nat.mod_add_mod,Nat.add_mod_mod,psumShift]

theorem rotateHamilton {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) (t : Nat) :
    HamiltonWord n (shift w t) := by
  refine ⟨h.1,?_,?_,?_,?_⟩
  · intro i; unfold shift; rw [← Nat.add_assoc,h.2.1]
  · intro i; exact h.2.2.1 _
  · have he := shiftVertex (n := n) w t n
    rw [vertexPeriodic h t] at he
    have he' : (vertex n w t + vertex n (shift w t) n)%n = (vertex n w t + 0)%n := by
      rw [he,Nat.add_zero,vertex,Nat.mod_mod]
    have hc := modCancel h.1 he'
    simpa [vertex] using hc
  · intro i j hi hj he
    have hshift : vertex n w (t+i)=vertex n w (t+j) := by
      rw [← shiftVertex,← shiftVertex]
      change (vertex n w t + psum (shift w t) i % n) % n = (vertex n w t + psum (shift w t) j % n) % n
      rw [he]
    have hmod := (vertexEqMod h).mp hshift
    have hc := modCancel h.1 hmod
    rwa [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at hc

theorem addResidueSurj {n : Nat} (hn : 0<n) (t : Nat) :
    ∀ x<n, ∃ i, i<n ∧ (t+i)%n=x :=
  boundedSurj (fun i => (t+i)%n) n (fun _ _ => Nat.mod_lt _ hn)
    (fun _ _ hi hj he => by
      have hc := modCancel hn he
      rwa [Nat.mod_eq_of_lt hi,Nat.mod_eq_of_lt hj] at hc)

def inverse (n a : Nat) : Nat := (n-a%n)%n

theorem inverseBound {n a : Nat} (hn : 0<n) : inverse n a<n := Nat.mod_lt _ hn

theorem addInverse {n a : Nat} (hn : 0<n) : (a+inverse n a)%n=0 := by
  have ha := Nat.mod_lt a hn
  unfold inverse
  rw [Nat.add_mod_mod,Nat.add_mod_eq_ite]
  have he : a%n+(n-a%n)%n = 0 ∨ a%n+(n-a%n)%n=n := by
    by_cases hz : a%n=0
    · simp [hz]
    · rw [Nat.mod_eq_of_lt (by omega : n-a%n<n)]
      omega
  split <;> omega

theorem modShiftInverse {n x a : Nat} (ha : (x+a)%n=0) (y : Nat) :
    (x+(y+a)%n)%n=y%n := by
  rw [Nat.add_mod_mod,show x+(y+a)=(x+a)+y by omega,← Nat.mod_add_mod,ha,Nat.zero_add]

/-- The actual graph arc is x -> (x+d) mod n, represented by (x,d). -/
def AtEdge (n : Nat) (w : Nat → Nat) (x d : Nat) : Prop :=
  ∃ i, i<n ∧ vertex n w i=x ∧ w i=d

theorem indexEdge {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) (i : Nat) :
    AtEdge n w (vertex n w i) (w i) :=
  ⟨i%n,Nat.mod_lt _ h.1,(vertexMod h i).symm,(periodMod h.2.1 i).symm⟩

theorem edgeUnique {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w)
    {x d e : Nat} (hd : AtEdge n w x d) (he : AtEdge n w x e) : d=e := by
  obtain ⟨i,hi,hix,hid⟩ := hd
  obtain ⟨j,hj,hjx,hje⟩ := he
  have hidx := h.2.2.2.2 i j hi hj (hix.trans hjx.symm)
  exact hid.symm.trans (hidx ▸ hje)

theorem vertexSucc (n : Nat) (w : Nat → Nat) (i : Nat) :
    vertex n w (i+1) = (vertex n w i + w i)%n := by
  unfold vertex
  rw [psum_succ,Nat.mod_add_mod]

theorem wordEdgeExt {n : Nat} {w u : Nat → Nat} (hw : HamiltonWord n w) (hu : HamiltonWord n u)
    (he : ∀ x<n, ∀ d, AtEdge n w x d ↔ AtEdge n u x d) : w=u := by
  have hv : ∀ i, vertex n w i=vertex n u i := by
    intro i
    induction i with
    | zero => rfl
    | succ i ih =>
      have e1 := (he _ (Nat.mod_lt _ hw.1) _).mp (indexEdge hw i)
      change AtEdge n u (vertex n w i) (w i) at e1
      rw [ih] at e1
      have heq := edgeUnique hu e1 (indexEdge hu i)
      rw [vertexSucc,vertexSucc,ih,heq]
  funext i
  have e1 := (he _ (Nat.mod_lt _ hw.1) _).mp (indexEdge hw i)
  change AtEdge n u (vertex n w i) (w i) at e1
  rw [hv i] at e1
  exact edgeUnique hu e1 (indexEdge hu i)

/-- Exact edge translation under normalization of a rotated Hamilton word. -/
theorem rotationEdge {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w)
    (t a : Nat) (ha : (vertex n w t+a)%n=0) {x d : Nat} (hx : x<n) :
    AtEdge n w x d ↔ AtEdge n (shift w t) ((x+a)%n) d := by
  constructor
  · rintro ⟨i,hi,hix,hid⟩
    obtain ⟨j,hj,he⟩ := addResidueSurj h.1 t i hi
    refine ⟨j,hj,?_,?_⟩
    · have hshift := shiftVertex (n := n) w t j
      rw [vertexMod h (t+j),he,hix] at hshift
      have hzero := modShiftInverse ha x
      rw [Nat.mod_eq_of_lt hx] at hzero
      have hc := modCancel h.1 (hshift.trans hzero.symm)
      rw [vertex,Nat.mod_mod,Nat.mod_mod] at hc
      exact hc
    · unfold shift
      rw [periodMod h.2.1 (t+j),he,hid]
  · rintro ⟨j,hj,hjx,hjd⟩
    refine ⟨(t+j)%n,Nat.mod_lt _ h.1,?_,?_⟩
    · rw [← vertexMod h (t+j),← shiftVertex,hjx,modShiftInverse ha x,Nat.mod_eq_of_lt hx]
    · rw [← periodMod h.2.1 (t+j)]
      exact hjd

/-- Literal graph translation closure. All cycles are normalized at zero;
    equality of edge sets is equivalent to equality of their words. -/
def TranslationClosed (n : Nat) (C : (Nat → Nat) → Prop) : Prop :=
  ∀ w, C w → ∀ a<n, ∃ u, C u ∧
    ∀ x<n, ∀ d, AtEdge n w x d ↔ AtEdge n u ((x+a)%n) d

def RotationClosed (C : (Nat → Nat) → Prop) : Prop := ∀ w, C w → ∀ t, C (shift w t)

theorem translationIffRotation {n : Nat} {C : (Nat → Nat) → Prop}
    (h : ∀ w, C w → HamiltonWord n w) : TranslationClosed n C ↔ RotationClosed C := by
  constructor
  · intro ht w hw t
    have H := h w hw
    let a := inverse n (vertex n w t)
    obtain ⟨u,hu,he⟩ := ht w hw a (inverseBound H.1)
    have heq : u=shift w t := by
      apply wordEdgeExt (h u hu) (rotateHamilton H t)
      intro y hy d
      obtain ⟨x,hx,hxy⟩ := addResidueSurj H.1 a y hy
      rw [Nat.add_comm] at hxy
      rw [← hxy,← he x hx d,← rotationEdge H t a (addInverse H.1) hx]
    exact heq ▸ hu
  · intro hr w hw a ha
    have H := h w hw
    obtain ⟨t,ht,hte⟩ := vertexOnto H (inverse n a) (inverseBound H.1)
    refine ⟨shift w t,hr w hw t,?_⟩
    intro x hx d
    apply rotationEdge H t a _ hx
    rw [hte,Nat.add_comm]
    exact addInverse H.1

/-- Closure under the single translation x -> x+1 is the original cyclicity
    condition. Iterating this generator gives all translations. -/
def GeneratorClosed (n : Nat) (C : (Nat → Nat) → Prop) : Prop :=
  ∀ w, C w → ∃ u, C u ∧
    ∀ x<n, ∀ d, AtEdge n w x d ↔ AtEdge n u ((x+1)%n) d

theorem generatorIffTranslation {n : Nat} {C : (Nat → Nat) → Prop}
    (hn : 1<n) : GeneratorClosed n C ↔ TranslationClosed n C := by
  constructor
  · intro hg w hw a _
    induction a with
    | zero =>
      exact ⟨w,hw,fun x hx d => by simp [Nat.mod_eq_of_lt hx]⟩
    | succ a ih =>
      obtain ⟨v,hv,he⟩ := ih (by omega)
      obtain ⟨u,hu,hue⟩ := hg v hv
      refine ⟨u,hu,?_⟩
      intro x hx d
      rw [he x hx d,hue ((x+a)%n) (Nat.mod_lt _ (by omega)) d,Nat.mod_add_mod,Nat.add_assoc]
  · intro ht w hw
    exact ht w hw 1 hn

/-- A cyclic Hamilton decomposition of the carousel: every permitted directed
    arc lies in exactly one Hamilton cycle and the cycle set is invariant under
    all translations of the vertices. -/
def CyclicDecomp (n : Nat) (C : (Nat → Nat) → Prop) : Prop :=
  (∀ w, C w → HamiltonWord n w) ∧
  (∀ x<n, ∀ d, Allowed n d → ∃ w, C w ∧ AtEdge n w x d ∧
    ∀ u, C u → AtEdge n u x d → u=w) ∧ TranslationClosed n C

/-- Because each cycle has exactly one outgoing edge at zero, cycles can be
    indexed by its difference there. The rotation law captures the whole
    decomposition, not an extra assumption. -/
def CyclicFamily (n : Nat) (W : Nat → Nat → Nat) : Prop :=
  ∀ d, Allowed n d → HamiltonWord n (W d) ∧ W d 0=d ∧
    ∀ t, W (W d t)=shift (W d) t

theorem zeroEdge {n : Nat} {w : Nat → Nat} (h : HamiltonWord n w) {d : Nat} :
    AtEdge n w 0 d ↔ w 0=d := by
  constructor
  · rintro ⟨i,hi,hv,hd⟩
    have hz : vertex n w 0=0 := by rfl
    have he := h.2.2.2.2 i 0 hi h.1 (hv.trans hz.symm)
    simpa [he] using hd
  · intro he; exact ⟨0,h.1,rfl,he⟩

theorem decompFamily {n : Nat} {C : (Nat → Nat) → Prop} (h : CyclicDecomp n C) :
    ∃ W, CyclicFamily n W := by
  classical
  by_cases hn : 0<n
  · let W : Nat → Nat → Nat := fun d => if hd : Allowed n d then Classical.choose (h.2.1 0 hn d hd) else fun _ => 0
    have hW : ∀ d, Allowed n d → C (W d) ∧ AtEdge n (W d) 0 d ∧
      ∀ u, C u → AtEdge n u 0 d → u=W d := by
      intro d hd
      simpa [W,hd] using Classical.choose_spec (h.2.1 0 hn d hd)
    refine ⟨W,?_⟩
    intro d hd
    have hwd := hW d hd
    have H := h.1 (W d) hwd.1
    refine ⟨H,(zeroEdge H).mp hwd.2.1,?_⟩
    intro t
    have hc := (translationIffRotation h.1).mp h.2.2 (W d) hwd.1 t
    have he := hW (W d t) (H.2.2.1 t)
    exact (he.2.2 _ hc ((zeroEdge (rotateHamilton H t)).mpr (by simp [shift]))).symm
  · refine ⟨fun _ _ => 0,?_⟩
    intro d hd
    unfold Allowed at hd
    omega

theorem familyDecomp {n : Nat} {W : Nat → Nat → Nat} (h : CyclicFamily n W) :
    ∃ C, CyclicDecomp n C := by
  let C : (Nat → Nat) → Prop := fun w => ∃ d, Allowed n d ∧ w=W d
  have hc : ∀ w, C w → HamiltonWord n w := by
    rintro w ⟨d,hd,rfl⟩
    exact (h d hd).1
  have hr : RotationClosed C := by
    rintro w ⟨d,hd,rfl⟩ t
    exact ⟨W d t,(h d hd).1.2.2.1 t,((h d hd).2.2 t).symm⟩
  refine ⟨C,hc,?_,(translationIffRotation hc).mpr hr⟩
  intro x hx d hd
  have H := (h d hd).1
  obtain ⟨t,ht,hv⟩ := vertexOnto H (inverse n x) (inverseBound H.1)
  let w := shift (W d) t
  have hw : C w := hr (W d) ⟨d,hd,rfl⟩ t
  have hzero : (vertex n (W d) t+x)%n=0 := by rw [hv,Nat.add_comm]; exact addInverse H.1
  have hxd : AtEdge n w x d := by
    have he := (rotationEdge H t x hzero (x := 0) H.1).mp ((zeroEdge H).mpr (h d hd).2.1)
    simpa [w,Nat.mod_eq_of_lt hx] using he
  refine ⟨w,hw,hxd,?_⟩
  intro u hu hed
  have translateBack : ∀ v, C v → AtEdge n v x d →
      ∀ y<n, ∀ e, AtEdge n v y e ↔ AtEdge n (W d) ((y+inverse n x)%n) e := by
    intro v hcv hev
    obtain ⟨a,ha,hev'⟩ := hcv
    subst v
    obtain ⟨i,hi,hvi,hdi⟩ := hev
    have H' := (h a ha).1
    have hs := (h a ha).2.2 i
    rw [hdi] at hs
    intro y hy e
    rw [hs]
    apply rotationEdge H' i (inverse n x) _ hy
    rw [hvi]
    exact addInverse H'.1
  apply wordEdgeExt (hc u hu) (hc w hw)
  intro y hy e
  exact (translateBack u hu hed y hy e).trans (translateBack w hw hxd y hy e).symm

#print axioms generatorIffTranslation
#print axioms rotationEdge
#print axioms wordEdgeExt
#print axioms translationIffRotation
#print axioms decompFamily
#print axioms familyDecomp

#print axioms boundedSurj
#print axioms coprimeMulSurj
#print axioms rotateHamilton

end CarouselWord33
