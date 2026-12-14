import Std

namespace PQIntervalVirtual55

abbrev Color := Fin 3
abbrev Bad := Nat → Color → Nat → Color → Prop

def TwoWitness (F : Bad) : Prop :=
  ∀ {i j k : Nat} {a b : Color}, i < k → k < j → F i a j b →
    ∃ x y : Color, x ≠ y ∧ F i a k x ∧ F k y j b

def Edge (F : Bad) (i j : Nat) : Prop := ∃ a b, F i a j b

theorem intervalClique {F : Bad} (hw : TwoWitness F)
    {i j k l : Nat} (hik : i ≤ k) (hkl : k < l) (hlj : l ≤ j)
    (he : Edge F i j) : Edge F k l := by
  obtain ⟨a,b,hab⟩ := he
  have hil : i < l := by omega
  have e : Edge F i l := by
    by_cases h : l = j
    · subst l; exact ⟨a,b,hab⟩
    · obtain ⟨x,y,hne,hx,hy⟩ := hw hil (show l < j by omega) hab
      exact ⟨a,x,hx⟩
  by_cases h : i = k
  · subst k; exact e
  · obtain ⟨c,d,hcd⟩ := e
    obtain ⟨x,y,hne,hx,hy⟩ := hw (show i < k by omega) hkl hcd
    exact ⟨y,d,hy⟩

theorem prefixBan {F : Bad} (hw : TwoWitness F)
    {a i k : Nat} {ca ci : Color} (hak : a < k) (hki : k < i)
    (h : F a ca i ci) : ∃ c, F k c i ci := by
  obtain ⟨x,y,_,_,hy⟩ := hw hak hki h
  exact ⟨y,hy⟩

theorem suffixBan {F : Bad} (hw : TwoWitness F)
    {j k b : Nat} {cj cb : Color} (hjk : j < k) (hkb : k < b)
    (h : F j cj b cb) : ∃ c, F j cj k c := by
  obtain ⟨x,y,_,hx,_⟩ := hw hjk hkb h
  exact ⟨x,hx⟩

theorem differentColor : ∀ a : Color, ∃ b : Color, b ≠ a := by decide

theorem neutralUnique : ∀ x y c d : Color,
    x ≠ y → c ≠ x → c ≠ y → d ≠ x → d ≠ y → c = d := by decide

theorem singletonExcludes (L : Color → Prop) (a : Color)
    (h : ∀ c, L c → c = a) : ∃ c, ¬ L c := by
  obtain ⟨b,hb⟩ := differentColor a
  exact ⟨b, fun hl => hb (h b hl)⟩

-- A branch pins the last x occurrence and the first y occurrence,
-- bans later x / earlier y, and bans conflicts with the pins.
-- The endpoints are pinned separately. Every interior list loses a color.
theorem intervalDemoted {F : Bad} (hw : TwoWitness F)
    {a b i j : Nat} {ca cb : Color} {x y : Nat → Color}
    {L : Nat → Color → Prop}
    (hai : a ≤ i) (hib : i < b) (haj : a < j) (hjb : j ≤ b)
    (hx : ∀ k, a < k → k < b → F a ca k (x k))
    (hy : ∀ k, a < k → k < b → F k (y k) b cb)
    (pinI : i ≠ a → ∀ c, L i c → c = x i)
    (pinJ : j ≠ b → ∀ c, L j c → c = y j)
    (banI : i ≠ a → ∀ k c, a < k → k < i → F k c i (x i) → ¬ L k c)
    (banJ : j ≠ b → ∀ k c, j < k → k < b → F j (y j) k c → ¬ L k c)
    (laterX : ∀ k, a < k → k < b → i < k → ¬ L k (x k))
    (_earlierY : ∀ k, a < k → k < b → k < j → ¬ L k (y k))
    {k : Nat} (hak : a < k) (hkb : k < b) : ∃ c, ¬ L k c := by
  by_cases hki : k ≤ i
  · have hia : i ≠ a := by omega
    by_cases he : k = i
    · subst k; exact singletonExcludes (L i) (x i) (pinI hia)
    · obtain ⟨c,hc⟩ := prefixBan hw hak (show k < i by omega)
        (hx i (show a < i by omega) hib)
      exact ⟨c,banI hia k c hak (by omega) hc⟩
  · by_cases hjk : j ≤ k
    · have hjb' : j ≠ b := by omega
      by_cases he : k = j
      · subst k; exact singletonExcludes (L j) (y j) (pinJ hjb')
      · obtain ⟨c,hc⟩ := suffixBan hw (show j < k by omega) hkb
          (hy j haj (show j < b by omega))
        exact ⟨c,banJ hjb' k c (by omega) hkb hc⟩
    · exact ⟨x k,laterX k hak hkb (by omega)⟩

theorem neutralMiddle {x y : Nat → Color} {L : Nat → Color → Prop}
    {k : Nat} (hxy : x k ≠ y k) (hx : ¬ L k (x k)) (hy : ¬ L k (y k))
    {c d : Color} (hc : L k c) (hd : L k d) : c = d := by
  apply neutralUnique (x k) (y k) c d hxy
  · intro h; exact hx (h ▸ hc)
  · intro h; exact hy (h ▸ hc)
  · intro h; exact hx (h ▸ hd)
  · intro h; exact hy (h ▸ hd)

def LastX (a b : Nat) (f x : Nat → Color) (i : Nat) : Prop :=
  a ≤ i ∧ i < b ∧ (i ≠ a → f i = x i) ∧
  ∀ k, a < k → k < b → i < k → f k ≠ x k

def FirstY (a b : Nat) (f y : Nat → Color) (j : Nat) : Prop :=
  a < j ∧ j ≤ b ∧ (j ≠ b → f j = y j) ∧
  ∀ k, a < k → k < b → k < j → f k ≠ y k

theorem lastUnique {a b i i' : Nat} {f x : Nat → Color}
    (h : LastX a b f x i) (h' : LastX a b f x i') : i = i' := by
  obtain ⟨hai,hib,hi,hl⟩ := h
  obtain ⟨hai',hib',hi',hl'⟩ := h'
  by_cases hn : i = i'
  · exact hn
  · exfalso
    by_cases hh : i < i'
    · exact (hl i' (by omega) hib' hh) (hi' (by omega))
    · exact (hl' i (by omega) hib (by omega)) (hi (by omega))

theorem firstUnique {a b j j' : Nat} {f y : Nat → Color}
    (h : FirstY a b f y j) (h' : FirstY a b f y j') : j = j' := by
  obtain ⟨haj,hjb,hj,hl⟩ := h
  obtain ⟨haj',hjb',hj',hl'⟩ := h'
  by_cases hn : j = j'
  · exact hn
  · exfalso
    by_cases hh : j < j'
    · exact (hl' j haj (by omega) hh) (hj (by omega))
    · exact (hl j' haj' (by omega) (by omega)) (hj' (by omega))

-- Original grounded-L geometry: every straddling edge must have a lower
-- non-P earlier endpoint, if P is an upper ideal with no long P-P edges.
def GLedge (h e : Nat → Nat) (u v : Nat) : Prop :=
  u < v ∧ v ≤ e u ∧ h u < h v

def UpperIdeal (P : Nat → Prop) (h e : Nat → Nat) : Prop :=
  ∀ u v, u < v → v ≤ e u →
    ((P u → ¬ P v → h v < h u) ∧ (¬ P u → P v → h u < h v))

theorem straddlingContact {P : Nat → Prop} {h e : Nat → Nat}
    (hu : UpperIdeal P h e)
    (short : ∀ x p y, P x → P p → P y → x < p → p < y → ¬ GLedge h e x y)
    {x p y : Nat} (hp : P p) (hxp : x < p) (hpy : p < y)
    (he : GLedge h e x y) : ¬ P x ∧ GLedge h e x p := by
  obtain ⟨hxy,hy,hheight⟩ := he
  have hnx : ¬ P x := by
    intro hx
    by_cases hY : P y
    · exact short x p y hx hp hY hxp hpy ⟨hxy,hy,hheight⟩
    · have ht := (hu x y hxy hy).1 hx hY
      omega
  have hr : p ≤ e x := by omega
  exact ⟨hnx,hxp,hr,(hu x p hxp hr).2 hnx hp⟩

inductive Walk (E : Nat → Nat → Prop) : Nat → Nat → Type where
  | nil (x : Nat) : Walk E x x
  | cons {x y z : Nat} : E x y → Walk E y z → Walk E x z

def Walk.Avoids {E : Nat → Nat → Prop} {x z : Nat}
    (p : Nat) : Walk E x z → Prop
  | .nil x => x ≠ p
  | .cons (x := x) _ tail => x ≠ p ∧ tail.Avoids p

theorem walkStraddles {E : Nat → Nat → Prop} {p x z : Nat}
    (w : Walk E x z) (ha : w.Avoids p) (hx : x < p) (hz : p < z) :
    ∃ u v, u < p ∧ p < v ∧ E u v := by
  induction w with
  | nil x => omega
  | @cons x y z edge tail ih =>
    have hy : y ≠ p := by
      cases tail with
      | nil y => exact ha.2
      | cons edge' tail' => exact ha.2.1
    by_cases h : y < p
    · exact ih ha.2 h hz
    · exact ⟨x,y,hx,by omega,edge⟩

#print axioms intervalClique
#print axioms prefixBan
#print axioms suffixBan
#print axioms neutralUnique
#print axioms intervalDemoted
#print axioms neutralMiddle
#print axioms lastUnique
#print axioms firstUnique
#print axioms straddlingContact
#print axioms walkStraddles

end PQIntervalVirtual55
