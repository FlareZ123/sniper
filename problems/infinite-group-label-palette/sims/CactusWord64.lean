import CactusClosure2

namespace CactusWord64
open CactusClosure2
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- A word of local transitions, with an identity for the empty word.
def idRel : Rel := fun x p y q => x = y ∧ p = q

def wordRel (T : Nat → Rel) : List Nat → Rel
  | [] => idRel
  | t::ts => compose (T t) (wordRel T ts)

theorem comp_assoc (A B C : Rel) : compose (compose A B) C = compose A (compose B C) := by
  funext x p y q
  apply propext
  constructor
  · rintro ⟨c,t,⟨d,u,hd,hc⟩,hy⟩
    exact ⟨d,u,hd,c,t,hc,hy⟩
  · rintro ⟨d,u,hd,c,t,hc,hy⟩
    exact ⟨c,t,⟨d,u,hd,hc⟩,hy⟩

theorem comp_id (A : Rel) : compose A idRel = A := by
  funext x p y q
  apply propext
  constructor
  · rintro ⟨c,t,h,rfl,rfl⟩; exact h
  · intro h; exact ⟨y,q,h,rfl,rfl⟩

theorem id_comp (A : Rel) : compose idRel A = A := by
  funext x p y q
  apply propext
  constructor
  · rintro ⟨c,t,⟨rfl,rfl⟩,h⟩; exact h
  · intro h; exact ⟨x,p,⟨rfl,rfl⟩,h⟩

@[simp] theorem word_single (T : Nat → Rel) (t : Nat) : wordRel T [t] = T t := by
  simp [wordRel,comp_id]

theorem word_append (T : Nat → Rel) (a b : List Nat) :
    wordRel T (a++b) = compose (wordRel T a) (wordRel T b) := by
  induction a with
  | nil => simp [wordRel,id_comp]
  | cons t ts ih => simp [wordRel,ih,comp_assoc]

-- All certificates may now use arbitrary binary root joins, and the cycle
-- condition is a universal-word property, not a simultaneous matrix closure.
structure WordCertificate where
  R : Nat → Nat → Table → Prop
  nt : Nat
  T : Nat → Rel
  leafCovered : ∃ F, R 0 0 F ∧ SubTable F leaf
  rootAccepts : ∀ h F, R h 2 F → accepting h F
  bridgeCovered : ∀ h s F, R h s F →
    ∃ G, R 1 (min 2 (s+1)) G ∧ SubTable G (bridgeTable h F)
  mergeCovered : ∀ h s e t F G, R h s F → R e t G →
    ∃ H, R (tagAdd h e) (min 2 (s+t)) H ∧ SubTable H (mergeTable F G)
  transitionCovered : ∀ h s F, R h s F →
    ∃ i, i < nt ∧ SubRel (T i) (transition h F)
  universalClose : ∃ F, R 2 2 F ∧ ∀ ts : List Nat,
    2 ≤ ts.length → (∀ t ∈ ts, t < nt) → SubTable F (closeTable (wordRel T ts))

def RootCover (C : WordCertificate) (d : Dec) :=
  ∃ F, C.R (rootTag d) (sizeTag d) F ∧ SoundRoot d F

def WordCover (C : WordCertificate) (w : Walk) :=
  ∃ ts : List Nat, 0 < ts.length ∧ (∀ t ∈ ts, t < C.nt) ∧ SoundWalk w (wordRel C.T ts)

theorem allRootCover (C : WordCertificate) (d : Dec) : RootCover C d := by
  induction d using Dec.rec (motive_2 := fun w => WordCover C w) with
  | empty =>
    obtain ⟨F,hF,h⟩ := C.leafCovered
    exact ⟨F,hF,root_mono .empty F leaf h leaf_sound⟩
  | merge a b ha hb =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨G,hG,hsG⟩ := hb
    obtain ⟨H,hH,hs⟩ := C.mergeCovered _ _ _ _ F G hF hG
    exact ⟨H,by rwa [rootTag_merge,sizeTag_merge],root_mono (.merge a b) H _ hs (merge_sound a b F G hsF hsG)⟩
  | bridge a ha =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨G,hG,hs⟩ := C.bridgeCovered _ _ F hF
    exact ⟨G,by simpa [rootTag,rootDegree,degTag,sizeTag_bridge] using hG,root_mono (.bridge a) G _ hs (bridge_sound a F hsF)⟩
  | cycle w a hw ha =>
    obtain ⟨ts,hlen,hts,hsA⟩ := hw
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨i,hi,hsB⟩ := C.transitionCovered _ _ F hF
    obtain ⟨G,hG,hclose⟩ := C.universalClose
    have hl : 2 ≤ (ts++[i]).length := by simp; omega
    have hmem : ∀ t ∈ ts++[i], t<C.nt := by
      intro t ht; simp only [List.mem_append,List.mem_singleton] at ht
      rcases ht with ht|rfl
      · exact hts t ht
      · exact hi
    have hc := hclose (ts++[i]) hl hmem
    rw [word_append,word_single] at hc
    have H := close_mono _ _ (compose_mono_right (wordRel C.T ts) (C.T i) _ hsB)
    exact ⟨G,by simpa [rootTag,rootDegree,degTag,sizeTag_cycle] using hG,
      root_mono (.cycle w a) G _ (subtable_trans G _ _ hc H) (cycle_sound w a _ F hsA hsF)⟩
  | one a ha =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨i,hi,hsB⟩ := C.transitionCovered _ _ F hF
    refine ⟨[i],by simp,?_,?_⟩
    · intro t ht; simp at ht; simpa [ht] using hi
    · rw [word_single]; exact walk_mono (.one a) _ _ hsB (one_sound a F hsF)
  | snoc w a hw ha =>
    obtain ⟨ts,hlen,hts,hsA⟩ := hw
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨i,hi,hsB⟩ := C.transitionCovered _ _ F hF
    refine ⟨ts++[i],by simp,?_,?_⟩
    · intro t ht; simp only [List.mem_append,List.mem_singleton] at ht
      rcases ht with ht|rfl
      · exact hts t ht
      · exact hi
    · rw [word_append,word_single]
      exact walk_mono (.snoc w a) _ _ (compose_mono_right _ _ _ hsB) (snoc_sound w a _ F hsA hsF)

theorem robust_all (C : WordCertificate) (d : Dec) (hs : 2 ≤ decSize d) :
    ∃ L : DLabel d, valid L (rootCount L) := by
  obtain ⟨F,hF,hsF⟩ := allRootCover C d
  have he : sizeTag d=2 := by simp [sizeTag]; omega
  rw [he] at hF
  exact accepting_sound d F hsF (C.rootAccepts _ F hF)

-- A backward automaton may remember the initial port color.  The following
-- abstraction proves coverage for every word of length at least two using
-- only its two-letter bases and one-letter extensions.  In each step a
-- smaller subset of the full preimage is sufficient.
abbrev PortState := Color × Target
abbrev MemorySet := Color → PortState → Prop

def Pre (T : Rel) (S : MemorySet) (a : Color) (u : PortState) : Prop :=
  ∃ v : PortState, T u.1 u.2 v.1 v.2 ∧ S a v

def InPre (T : Rel) (A B : MemorySet) : Prop :=
  ∀ a u, A a u → Pre T B a u

def Ends (T : Nat → Rel) (ts : List Nat) (S A : MemorySet) : Prop :=
  ∀ a u, A a u → ∃ v, wordRel T ts u.1 u.2 v.1 v.2 ∧ S a v

theorem oneEnds (T : Nat → Rel) (t : Nat) (S A : MemorySet)
    (h : InPre (T t) A S) : Ends T [t] S A := by
  intro a u ha
  obtain ⟨v,hv,hs⟩ := h a u ha
  exact ⟨v,by simpa using hv,hs⟩

theorem consEnds (T : Nat → Rel) (t : Nat) (ts : List Nat) (S A B : MemorySet)
    (h : InPre (T t) A B) (g : Ends T ts S B) : Ends T (t::ts) S A := by
  intro a u hu
  obtain ⟨v,hv,hB⟩ := h a u hu
  obtain ⟨w,hw,hS⟩ := g a v hB
  exact ⟨w,⟨v.1,v.2,hv,hw⟩,hS⟩

structure BackwardCertificate (T : Nat → Rel) (nt : Nat) (p : Target) (v : Vec) where
  terminal : MemorySet
  family : MemorySet → Prop
  finalOK : ∀ a b q, terminal a (b,q) → a ≠ b ∧ Good q p ∧ v = project p.marker (add (unit a) (unit b))
  acceptOK : ∀ S, family S → ∃ a : Color, S a (a,p)
  pairOK : ∀ t u, t < nt → u < nt → ∃ A B, family A ∧ InPre (T t) A B ∧ InPre (T u) B terminal
  extendOK : ∀ t S, t < nt → family S → ∃ A, family A ∧ InPre (T t) A S

theorem allWords (T : Nat → Rel) (nt : Nat) (p : Target) (v : Vec)
    (C : BackwardCertificate T nt p v) (ts : List Nat) (h : 2 ≤ ts.length)
    (ht : ∀ t ∈ ts, t < nt) : ∃ A, C.family A ∧ Ends T ts C.terminal A := by
  induction ts with
  | nil => simp at h
  | cons t ts ih =>
    have ht0 : t<nt := ht t (by simp)
    have hts : ∀ u ∈ ts, u<nt := fun u hu => ht u (by simp [hu])
    cases ts with
    | nil => simp at h
    | cons u us =>
      by_cases he : us=[]
      · subst us
        have hu : u<nt := hts u (by simp)
        obtain ⟨A,B,hA,hAB,hB⟩ := C.pairOK t u ht0 hu
        exact ⟨A,hA,consEnds T t [u] _ _ B hAB (oneEnds T u _ _ hB)⟩
      · have hp : 0 < us.length := by simpa [List.length_pos_iff] using he
        have hlen : 2 ≤ (u::us).length := by simp; omega
        obtain ⟨B,hB,hend⟩ := ih hlen hts
        obtain ⟨A,hA,hpre⟩ := C.extendOK t B ht0 hB
        exact ⟨A,hA,consEnds T t (u::us) _ _ B hpre hend⟩

theorem mixedClose_of_backward (T : Nat → Rel) (nt : Nat) (p : Target) (v : Vec)
    (C : BackwardCertificate T nt p v) (ts : List Nat) (h : 2 ≤ ts.length)
    (ht : ∀ t ∈ ts, t < nt) :
    ∃ a b q, a ≠ b ∧ wordRel T ts a p b q ∧ Good q p ∧
      v = project p.marker (add (unit a) (unit b)) := by
  obtain ⟨S,hS,hend⟩ := allWords T nt p v C ts h ht
  obtain ⟨a,ha⟩ := C.acceptOK S hS
  obtain ⟨⟨b,q⟩,hword,hterm⟩ := hend a (a,p) ha
  obtain ⟨hne,hgood,hproj⟩ := C.finalOK a b q hterm
  exact ⟨a,b,q,hne,hword,hgood,hproj⟩

theorem close_of_backward (T : Nat → Rel) (nt : Nat) (p : Target) (v : Vec)
    (C : BackwardCertificate T nt p v) (ts : List Nat) (h : 2 ≤ ts.length)
    (ht : ∀ t ∈ ts, t < nt) : closeTable (wordRel T ts) p v := by
  obtain ⟨a,b,q,_,hword,hgood,hproj⟩ := mixedClose_of_backward T nt p v C ts h ht
  exact ⟨a,b,q,hword,hgood,hproj⟩

#print axioms robust_all
#print axioms mixedClose_of_backward
end CactusWord64
