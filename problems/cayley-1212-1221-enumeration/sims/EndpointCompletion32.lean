import Std

/-! Core interval facts for 1221 event words. Positions are actual ordered
    word indices. A word carries an arbitrary value outside its stated length;
    every occurrence predicate below is explicitly bounded. -/
namespace EndpointCompletion32

structure Word where
  n : Nat
  v : Nat → Nat

def Bounded (w : Word) (k : Nat) : Prop := ∀ i, i < w.n → w.v i ≤ k

def Avoid (w : Word) : Prop := ∀ i j h l : Nat,
  i < j → j < h → h < l → l < w.n →
  w.v i = w.v l → w.v j = w.v h → w.v i < w.v j → False

def Witness (w : Word) (p : Nat) : Prop :=
  ∃ i j, i < p ∧ p < j ∧ j < w.n ∧ w.v i = w.v j ∧ w.v i < w.v p

def Event (w : Word) : Prop := ∀ i p j : Nat,
  i < p → p < j → j < w.n → w.v i = w.v p → w.v p = w.v j → Witness w p

def Cover (w : Word) (t : Nat) : Prop :=
  ∃ i j, i < t ∧ t ≤ j ∧ j < w.n ∧ w.v i = w.v j

def Connected (w : Word) : Prop := ∀ t, 0 < t → t < w.n → Cover w t

def Twice (w : Word) (k : Nat) : Prop :=
  ∃ i j, i < j ∧ j < w.n ∧ w.v i = k ∧ w.v j = k

def NoSingleton (w : Word) : Prop :=
  ∀ i, i < w.n → ∃ j, j < w.n ∧ j ≠ i ∧ w.v j = w.v i

def prepend (w : Word) (k : Nat) : Word :=
  ⟨w.n + 1, fun i => if i = 0 then k else w.v (i-1)⟩

@[simp] theorem prepend_zero (w : Word) (k : Nat) : (prepend w k).v 0 = k := rfl
@[simp] theorem prepend_succ (w : Word) (k i : Nat) : (prepend w k).v (i+1) = w.v i := by
  simp [prepend]

 theorem prepend_bound {w : Word} {k : Nat} (hb : Bounded w k) : Bounded (prepend w k) k := by
  intro i hi
  cases i with
  | zero => simp
  | succ i =>
    rw [prepend_succ]
    exact hb i (by simp [prepend] at hi; omega)

 theorem prepend_avoid {w : Word} {k : Nat} (hb : Bounded w k) (ha : Avoid w) :
    Avoid (prepend w k) := by
  intro i j h l hij hjh hhl hln heq heq' hlt
  have jl : j-1 < w.n := by simp [prepend] at hln; omega
  by_cases hi : i=0
  · subst i
    have hj : j ≠ 0 := by omega
    have hh := hb (j-1) jl
    simp [prepend, hj] at hlt
    omega
  · have hj : j ≠ 0 := by omega
    have hh : h ≠ 0 := by omega
    have hl : l ≠ 0 := by omega
    simp [prepend, hi, hj, hh, hl] at heq heq' hlt
    exact ha (i-1) (j-1) (h-1) (l-1) (by omega) (by omega) (by omega)
      (by simp [prepend] at hln; omega) heq heq' hlt

 theorem prepend_lift_witness {w : Word} {k p : Nat} (hw : Witness w p) :
    Witness (prepend w k) (p+1) := by
  obtain ⟨i,j,hi,hj,hn,heq,hlt⟩ := hw
  exact ⟨i+1,j+1,by omega,by omega,by simp [prepend]; omega,
    by simpa using heq,by simpa using hlt⟩

 theorem first_max_witness {w : Word} {k p : Nat}
    (hb : Bounded w k) (hc : Connected w) (h0 : w.v 0 ≠ k)
    (hp : p < w.n) (hk : w.v p = k)
    (hf : ∀ i, i < p → w.v i ≠ k) : Witness w p := by
  have hp0 : 0 < p := by
    by_cases h : p=0
    · subst p; exact False.elim (h0 hk)
    · omega
  obtain ⟨i,j,hi,hj,hn,he⟩ := hc p hp0 hp
  have hne := hf i hi
  have hj' : p < j := by
    by_cases hh : p=j
    · subst j; exact False.elim (hne (he.trans hk))
    · omega
  exact ⟨i,j,hi,hj',hn,he,by have := hb i (by omega); omega⟩

 theorem prepend_event {w : Word} {k : Nat} (hb : Bounded w k)
    (hc : Connected w) (he : Event w) (h0 : w.v 0 ≠ k) : Event (prepend w k) := by
  intro i p j hip hpj hjn hi hp
  have pp : p ≠ 0 := by omega
  have jj : j ≠ 0 := by omega
  have jn : j-1 < w.n := by simp [prepend] at hjn; omega
  have pback : (p-1)+1=p := by omega
  rw [← pback]
  apply prepend_lift_witness
  by_cases ii : i=0
  · subst i
    have kp : w.v (p-1)=k := by simpa [prepend, pp] using hi.symm
    by_cases h : ∃ t, t < p-1 ∧ w.v t=k
    · obtain ⟨t,ht,htk⟩ := h
      exact he t (p-1) (j-1) ht (by omega) jn (htk.trans kp.symm)
        (by simpa [prepend, pp, jj] using hp)
    · exact first_max_witness hb hc h0 (by omega) kp (by
        intro t ht htk; exact h ⟨t,ht,htk⟩)
  · exact he (i-1) (p-1) (j-1) (by omega) (by omega) jn
      (by simpa [prepend, ii, pp] using hi) (by simpa [prepend, pp, jj] using hp)

 theorem prepend_connected {w : Word} {k : Nat} (hc : Connected w)
    (hocc : ∃ j, j<w.n ∧ w.v j=k) : Connected (prepend w k) := by
  intro t ht hn
  by_cases h : t=1
  · obtain ⟨j,hj,hk⟩ := hocc
    exact ⟨0,j+1,by omega,by omega,by simp [prepend]; omega,by simpa using hk.symm⟩
  · have htn : t-1<w.n := by simp [prepend] at hn; omega
    obtain ⟨i,j,hi,hj,hjn,he⟩ := hc (t-1) (by omega) htn
    exact ⟨i+1,j+1,by omega,by omega,by simp [prepend]; omega,by simpa using he⟩

 theorem prepend_twice {w : Word} {k : Nat} (ht : Twice w k) : Twice (prepend w k) k := by
  obtain ⟨i,j,hij,hjn,hi,hj⟩ := ht
  exact ⟨i+1,j+1,by omega,by simp [prepend]; omega,by simpa using hi,by simpa using hj⟩

 theorem prepend_noSingleton {w : Word} {k : Nat} (hs : NoSingleton w)
    (ht : Twice w k) : NoSingleton (prepend w k) := by
  intro i hi
  cases i with
  | zero =>
    obtain ⟨a,b,hab,hbn,ha,hb⟩ := ht
    exact ⟨a+1,by simp [prepend]; omega,by omega,by simpa using ha⟩
  | succ i =>
    have hin : i<w.n := by simp [prepend] at hi; omega
    obtain ⟨j,hj,hne,he⟩ := hs i hin
    exact ⟨j+1,by simp [prepend]; omega,by omega,by simpa using he⟩

 def reverse (w : Word) : Word := ⟨w.n, fun i => w.v (w.n-1-i)⟩

 theorem reverse_bound {w : Word} {k : Nat} (hb : Bounded w k) : Bounded (reverse w) k := by
  intro i hi
  exact hb _ (by simp [reverse] at hi; omega)

 theorem reverse_avoid {w : Word} (ha : Avoid w) : Avoid (reverse w) := by
  intro i j h l hij hjh hhl hln heq heq' hlt
  simp [reverse] at heq heq' hlt hln
  exact ha (w.n-1-l) (w.n-1-h) (w.n-1-j) (w.n-1-i)
    (by omega) (by omega) (by omega) (by omega) heq.symm heq'.symm
    (by rw [← heq,← heq']; exact hlt)

 theorem reverse_event {w : Word} (he : Event w) : Event (reverse w) := by
  intro i p j hip hpj hjn hi hp
  simp [reverse] at hjn hi hp
  obtain ⟨a,b,ha,hb,hbn,hab,hlt⟩ := he (w.n-1-j) (w.n-1-p) (w.n-1-i)
    (by omega) (by omega) (by omega) hp.symm hi.symm
  refine ⟨w.n-1-b,w.n-1-a,by omega,by omega,by simp [reverse]; omega,?_,?_⟩
  · simp [reverse]; have h1 : w.n-1-(w.n-1-b)=b := by omega
    have h2 : w.n-1-(w.n-1-a)=a := by omega
    rw [h1,h2]; exact hab.symm
  · simp [reverse]; have h1 : w.n-1-(w.n-1-b)=b := by omega
    rw [h1,← hab]; exact hlt

 theorem reverse_connected {w : Word} (hc : Connected w) : Connected (reverse w) := by
  intro t ht hn
  simp [reverse] at hn
  obtain ⟨a,b,ha,hb,hbn,he⟩ := hc (w.n-t) (by omega) (by omega)
  refine ⟨w.n-1-b,w.n-1-a,by omega,by omega,by simp [reverse]; omega,?_⟩
  simp [reverse]
  have h1 : w.n-1-(w.n-1-b)=b := by omega
  have h2 : w.n-1-(w.n-1-a)=a := by omega
  rw [h1,h2]; exact he.symm

 theorem reverse_twice {w : Word} {k : Nat} (ht : Twice w k) : Twice (reverse w) k := by
  obtain ⟨i,j,hij,hjn,hi,hj⟩ := ht
  refine ⟨w.n-1-j,w.n-1-i,by omega,by simp [reverse]; omega,?_,?_⟩
  · simp [reverse]
    have h : w.n-1-(w.n-1-j)=j := by omega
    rw [h]
    exact hj
  · simp [reverse]
    have h : w.n-1-(w.n-1-i)=i := by omega
    rw [h]
    exact hi

 theorem reverse_noSingleton {w : Word} (hs : NoSingleton w) : NoSingleton (reverse w) := by
  intro i hi
  simp [reverse] at hi
  obtain ⟨j,hj,hne,he⟩ := hs (w.n-1-i) (by omega)
  refine ⟨w.n-1-j,by simp [reverse]; omega,by omega,?_⟩
  simp [reverse]
  have h : w.n-1-(w.n-1-j)=j := by omega
  rw [h]
  exact he

 def addLeft (w : Word) (k : Nat) : Word :=
  if w.v 0=k then w else prepend w k

 theorem addLeft_properties {w : Word} {k : Nat} (hb : Bounded w k)
    (ha : Avoid w) (he : Event w) (hc : Connected w) (ht : Twice w k)
    (hs : NoSingleton w) :
    Bounded (addLeft w k) k ∧ Avoid (addLeft w k) ∧ Event (addLeft w k) ∧
    Connected (addLeft w k) ∧ Twice (addLeft w k) k ∧ NoSingleton (addLeft w k) ∧
    (addLeft w k).v 0=k := by
  by_cases h : w.v 0=k
  · simpa [addLeft,h] using And.intro hb (And.intro ha (And.intro he (And.intro hc (And.intro ht (And.intro hs h)))))
  · have hocc : ∃ j,j<w.n ∧ w.v j=k := by obtain ⟨i,j,_,hj,_,he⟩ := ht; exact ⟨j,hj,he⟩
    simp [addLeft,h]
    exact ⟨prepend_bound hb,prepend_avoid hb ha,prepend_event hb hc he h,
      prepend_connected hc hocc,prepend_twice ht,prepend_noSingleton hs ht⟩

 def complete (w : Word) (k : Nat) : Word :=
  reverse (addLeft (reverse (addLeft w k)) k)

 theorem addLeft_last {w : Word} {k : Nat} (ht : Twice w k) :
    (addLeft w k).v ((addLeft w k).n-1) = w.v (w.n-1) := by
  obtain ⟨i,j,hi,hj,_,_⟩ := ht
  by_cases h : w.v 0=k
  · simp [addLeft,h]
  · simp [addLeft,h,prepend]
    have hne : w.n ≠ 0 := by omega
    simp [hne]

 theorem complete_properties {w : Word} {k : Nat} (hb : Bounded w k)
    (ha : Avoid w) (he : Event w) (hc : Connected w) (ht : Twice w k)
    (hs : NoSingleton w) :
    Bounded (complete w k) k ∧ Avoid (complete w k) ∧ Event (complete w k) ∧
    Connected (complete w k) ∧ Twice (complete w k) k ∧ NoSingleton (complete w k) ∧
    (complete w k).v 0=k ∧ (complete w k).v ((complete w k).n-1)=k := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7⟩ := addLeft_properties hb ha he hc ht hs
  have ht' := reverse_twice h5
  obtain ⟨g1,g2,g3,g4,g5,g6,g7⟩ := addLeft_properties (reverse_bound h1) (reverse_avoid h2)
    (reverse_event h3) (reverse_connected h4) ht' (reverse_noSingleton h6)
  refine ⟨reverse_bound g1,reverse_avoid g2,reverse_event g3,reverse_connected g4,
    reverse_twice g5,reverse_noSingleton g6,?_,?_⟩
  · change (addLeft (reverse (addLeft w k)) k).v ((addLeft (reverse (addLeft w k)) k).n-1-0)=k
    rw [Nat.sub_zero,addLeft_last ht']
    change (addLeft w k).v ((addLeft w k).n-1-((addLeft w k).n-1))=k
    simpa using h7
  · change (addLeft (reverse (addLeft w k)) k).v ((addLeft (reverse (addLeft w k)) k).n-1-((addLeft (reverse (addLeft w k)) k).n-1))=k
    simpa using g7

-- A rooted word's extreme maximum occurrences witness every gap. This is
-- what makes the endpoint-completion image a unique-root event word.
 theorem endpoints_cover {w : Word} {k : Nat} (hn : 2 ≤ w.n)
    (h0 : w.v 0=k) (h1 : w.v (w.n-1)=k) : Connected w := by
  intro t ht htn
  exact ⟨0,w.n-1,ht,by omega,by omega,h0.trans h1.symm⟩

-- Connected component deficits are additive with a two-unit boundary cost.
 theorem component_defect (k₁ k₂ g₁ g₂ : Nat) (h₁ : g₁+2 ≤ 3*k₁) (h₂ : g₂+2 ≤ 3*k₂) :
    3*(k₁+k₂)-2-(g₁+g₂) = (3*k₁-2-g₁)+(3*k₂-2-g₂)+2 := by omega

-- Root completion changes the deficit by the number of inserted endpoints.
 theorem completion_defect (k L e : Nat) (h : L+e ≤ 3*k-1) (hn : 1 ≤ L) :
    3*k-2-(L-1) = (3*k-2-(L+e-1))+e := by omega

/- A slice dropping only occurrences of the largest symbol preserves eventhood.
   The strictly smaller witnesses cannot have been among the deleted positions. -/
def slice (w : Word) (a b : Nat) : Word := ⟨b-a, fun i => w.v (a+i)⟩

theorem slice_bound {w : Word} {k a b : Nat} (h : b ≤ w.n) (hb : Bounded w k) :
    Bounded (slice w a b) k := by
  intro i hi
  exact hb _ (by simp [slice] at hi; omega)

theorem slice_avoid {w : Word} {a b : Nat} (h : b ≤ w.n) (ha : Avoid w) :
    Avoid (slice w a b) := by
  intro i j p l hij hjp hpl hln hi hj hlt
  exact ha (a+i) (a+j) (a+p) (a+l) (by omega) (by omega) (by omega)
    (by simp [slice] at hln; omega) hi hj hlt

theorem slice_event {w : Word} {k a b : Nat} (h : b ≤ w.n) (hb : Bounded w k)
    (he : Event w) (hout : ∀ i, i < w.n → (i < a ∨ b ≤ i) → w.v i=k) :
    Event (slice w a b) := by
  intro i p j hip hpj hjn hi hp
  have jn : a+j < w.n := by simp [slice] at hjn; omega
  obtain ⟨u,v,hu,hv,hvn,huv,hlt⟩ := he (a+i) (a+p) (a+j)
    (by omega) (by omega) jn hi hp
  have hk := hb (a+p) (by omega)
  have hna : a ≤ u := by
    by_cases hn : a ≤ u
    · exact hn
    · have hku := hout u (by omega) (Or.inl (by omega))
      omega
  have hnb : v < b := by
    by_cases hn : v < b
    · exact hn
    · have hkv := hout v hvn (Or.inr (by omega))
      omega
  refine ⟨u-a,v-a,by omega,by omega,by simp [slice]; omega,?_,?_⟩
  · change w.v (a+(u-a)) = w.v (a+(v-a))
    rw [show a+(u-a)=u by omega, show a+(v-a)=v by omega]
    exact huv
  · change w.v (a+(u-a)) < w.v (a+p)
    rwa [show a+(u-a)=u by omega]

theorem slice_twice {w : Word} {k a b : Nat}
    (ht : ∃ i j, a ≤ i ∧ i < j ∧ j < b ∧ w.v i=k ∧ w.v j=k) :
    Twice (slice w a b) k := by
  obtain ⟨i,j,hi,hij,hjb,hki,hkj⟩ := ht
  refine ⟨i-a,j-a,by omega,by simp [slice]; omega,?_,?_⟩
  · change w.v (a+(i-a))=k
    rwa [show a+(i-a)=i by omega]
  · change w.v (a+(j-a))=k
    rwa [show a+(j-a)=j by omega]

theorem slice_noSingleton {w : Word} {k a b : Nat} (h : b ≤ w.n)
    (hs : NoSingleton w) (ht : Twice (slice w a b) k)
    (hout : ∀ i, i < w.n → (i < a ∨ b ≤ i) → w.v i=k) :
    NoSingleton (slice w a b) := by
  intro i hi
  have hin : a+i < w.n := by simp [slice] at hi; omega
  by_cases hk : w.v (a+i)=k
  · obtain ⟨u,v,huv,hvn,hu,hv⟩ := ht
    by_cases h : i=u
    · exact ⟨v,hvn,by omega,by exact hv.trans hk.symm⟩
    · exact ⟨u,by omega,by omega,by exact hu.trans hk.symm⟩
  · obtain ⟨j,hj,hne,he⟩ := hs (a+i) hin
    have hja : a ≤ j := by
      by_cases hn : a ≤ j
      · exact hn
      · exact False.elim (hk (he.symm.trans (hout j hj (Or.inl (by omega)))))
    have hjb : j < b := by
      by_cases hn : j < b
      · exact hn
      · exact False.elim (hk (he.symm.trans (hout j hj (Or.inr (by omega)))))
    refine ⟨j-a,by simp [slice]; omega,by omega,?_⟩
    change w.v (a+(j-a))=w.v (a+i)
    rwa [show a+(j-a)=j by omega]

def LowerCover (w : Word) (k t : Nat) : Prop :=
  ∃ i j, i < t ∧ t ≤ j ∧ j < w.n ∧ w.v i=w.v j ∧ w.v i<k

theorem slice_lower_cover {w : Word} {k a b t : Nat} (h : b ≤ w.n)
    (hout : ∀ i, i < w.n → (i < a ∨ b ≤ i) → w.v i=k)
    (hcov : LowerCover w k (a+t)) : Cover (slice w a b) t := by
  obtain ⟨i,j,hi,hj,hjn,he,hlt⟩ := hcov
  have hia : a ≤ i := by
    by_cases hn : a ≤ i
    · exact hn
    · have hh := hout i (by omega) (Or.inl (by omega))
      omega
  have hjb : j < b := by
    by_cases hn : j < b
    · exact hn
    · have hh := hout j hjn (Or.inr (by omega))
      omega
  refine ⟨i-a,j-a,by omega,by omega,by simp [slice]; omega,?_⟩
  change w.v (a+(i-a))=w.v (a+(j-a))
  rwa [show a+(i-a)=i by omega, show a+(j-a)=j by omega]

/- Given the first and last retained maximum positions, a trimmed word is
   connected exactly if the gaps outside their span have lower witnesses. -/
theorem slice_connected_iff {w : Word} {k a b p q : Nat}
    (h : b ≤ w.n) (hb : Bounded w k)
    (hout : ∀ i, i < w.n → (i < a ∨ b ≤ i) → w.v i=k)
    (hp : a ≤ p) (hpq : p < q) (hq : q < b)
    (hpk : w.v p=k) (hqk : w.v q=k)
    (hfirst : ∀ i, a ≤ i → i < p → w.v i≠k)
    (hlast : ∀ j, q < j → j < b → w.v j≠k) :
    Connected (slice w a b) ↔
      ∀ t, a < t → t < b → (t ≤ p ∨ q < t) → LowerCover w k t := by
  constructor
  · intro hc t hat htb ho
    obtain ⟨i,j,hi,hj,hjn,he⟩ := hc (t-a) (by omega) (by simp [slice]; omega)
    have eq : w.v (a+i)=w.v (a+j) := he
    have hk : w.v (a+i)≤k := hb _ (by simp [slice] at hjn; omega)
    have hlt : w.v (a+i)<k := by
      rcases ho with hleft|hright
      · have hh := hfirst (a+i) (by omega) (by omega)
        omega
      · have hh := hlast (a+j) (by omega) (by simp [slice] at hjn; omega)
        omega
    exact ⟨a+i,a+j,by omega,by omega,by simp [slice] at hjn; omega,eq,hlt⟩
  · intro hc t ht htn
    by_cases hmid : p < a+t ∧ a+t ≤ q
    · refine ⟨p-a,q-a,by omega,by omega,by simp [slice]; omega,?_⟩
      change w.v (a+(p-a))=w.v (a+(q-a))
      rw [show a+(p-a)=p by omega, show a+(q-a)=q by omega,hpk,hqk]
    · apply slice_lower_cover h hout
      exact hc (a+t) (by omega) (by simp [slice] at htn; omega) (by omega)

-- A root cannot have adjacent equal maximum endpoints and an interior maximum.
theorem root_first_marker_not_adjacent {w : Word} {k j : Nat}
    (he : Event w) (hj : 1 < j) (hjn : j < w.n)
    (h0 : w.v 0=k) (h1 : w.v 1=k) (hjv : w.v j=k) : False := by
  obtain ⟨i,l,hi,hl,hln,hil,hlt⟩ := he 0 1 j (by omega) hj hjn
    (h0.trans h1.symm) (h1.trans hjv.symm)
  have hi0 : i=0 := by omega
  subst i
  omega

#print axioms first_max_witness
#print axioms prepend_avoid
#print axioms prepend_event
#print axioms prepend_connected
#print axioms prepend_noSingleton
#print axioms reverse_avoid
#print axioms reverse_event
#print axioms reverse_connected
#print axioms addLeft_properties
#print axioms complete_properties
#print axioms endpoints_cover
#print axioms component_defect
#print axioms completion_defect
#print axioms slice_bound
#print axioms slice_avoid
#print axioms slice_event
#print axioms slice_noSingleton
#print axioms slice_connected_iff
#print axioms root_first_marker_not_adjacent
end EndpointCompletion32
