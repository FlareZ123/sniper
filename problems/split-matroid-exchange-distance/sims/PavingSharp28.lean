import Std

namespace PavingSharp
abbrev Label := Nat
abbrev Row := List Label
abbrev Color := Label → Nat

def Mixed (c : Color) (B : Row) : Prop :=
  ∃ x ∈ B, ∃ y ∈ B, c x ≠ c y

def Valid (c : Color) (r : Nat) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ Mixed c B

def rep (B : Row) (a b : Label) : Row := b :: B.erase a

def Marked (c : Color) (B : Row) (a : Label) : Prop := Mixed c (B.erase a)

theorem mem_rep {B : Row} {a b x : Label} (h : B.Nodup) :
    x ∈ rep B a b ↔ x = b ∨ (x ≠ a ∧ x ∈ B) := by
  simp [rep, h.mem_erase_iff]

theorem rep_valid {c : Color} {B : Row} {r a b : Nat}
    (h : Valid c r B) (ha : a ∈ B) (hb : b ∉ B)
    (hm : Mixed c (rep B a b)) : Valid c r (rep B a b) := by
  refine ⟨?_, ?_, hm⟩
  · exact List.nodup_cons.mpr ⟨fun h' => hb (List.mem_of_mem_erase h'), h.1.erase a⟩
  · have hp : 0 < B.length := List.length_pos_iff.mpr (by intro h'; simp [h'] at ha)
    have hl := h.2.1
    simp only [rep, List.length_cons, List.length_erase_of_mem ha]
    omega

theorem mixed_mono {c : Color} {B D : Row} (h : Mixed c B)
    (hs : ∀ x ∈ B, x ∈ D) : Mixed c D := by
  obtain ⟨x,hx,y,hy,hxy⟩ := h
  exact ⟨x,hs x hx,y,hs y hy,hxy⟩

theorem marked_valid {c : Color} {r a b : Nat} {B : Row}
    (h : Valid c r B) (ha : a ∈ B) (hb : b ∉ B)
    (hm : Marked c B a) : Valid c r (rep B a b) := by
  apply rep_valid h ha hb
  exact mixed_mono hm (fun x hx => List.mem_cons.mpr (Or.inr hx))

theorem marked_after_rep {c : Color} {a b : Nat} {B : Row}
    (h : Marked c B a) : Marked c (rep B a b) b := by
  simpa [Marked, rep] using h

theorem same_color {c : Color} {a b : Nat} {B : Row}
    (h : B.Nodup) (hm : Mixed c B) (hc : c a = c b) : Mixed c (rep B a b) := by
  obtain ⟨x,hx,y,hy,hxy⟩ := hm
  let f := fun t => if t = a then b else t
  have hf (t : Nat) (ht : t ∈ B) : f t ∈ rep B a b := by
    apply (mem_rep h).mpr
    by_cases hta : t = a
    · simp [f, hta]
    · exact Or.inr ⟨by simpa [f,hta] using hta, by simpa [f,hta] using ht⟩
  have hfc (t : Nat) : c (f t) = c t := by
    by_cases ht : t = a <;> simp [f, ht, hc]
  exact ⟨f x,hf x hx,f y,hf y hy,by simpa only [hfc] using hxy⟩

theorem monochromatic_of_not_mixed {c : Color} {B : Row} {x y : Nat}
    (h : ¬Mixed c B) (hx : x ∈ B) (hy : y ∈ B) : c x = c y := by
  by_cases hn : c x = c y
  · exact hn
  · exact False.elim (h ⟨x,hx,y,hy,hn⟩)

theorem absent_two_color_chord {c : Color} {B : Row} {a z q : Nat}
    (h : B.Nodup) (hm : Mixed c B) (ha : a ∈ B)
    (hz : Mixed c (rep B a z)) (hc : c q = c a ∨ c q = c z) :
    Mixed c (rep B a q) := by
  rcases hc with hqa | hqz
  · exact same_color h hm hqa.symm
  · obtain ⟨x,hx,y,hy,hxy⟩ := hz
    have equiv (t : Nat) (ht : t ∈ rep B a z) : ∃ t' ∈ rep B a q, c t' = c t := by
      rcases (mem_rep h).mp ht with htz | htB
      · exact ⟨q,List.mem_cons.mpr (Or.inl rfl), by simpa [htz] using hqz⟩
      · exact ⟨t,(mem_rep h).mpr (Or.inr htB),rfl⟩
    obtain ⟨x',hx',hxc⟩ := equiv x hx
    obtain ⟨y',hy',hyc⟩ := equiv y hy
    exact ⟨x',hx',y',hy',by simpa [hxc,hyc] using hxy⟩

theorem present_two_color_chord {c : Color} {B : Row} {a z q : Nat}
    (h : B.Nodup) (hm : Mixed c B) (ha : a ∈ B) (hqa : q ≠ a)
    (hc : c q = c a ∨ c q = c z) (hchange : c a ≠ c z) :
    Mixed c (rep B q z) := by
  rcases hc with _ | hqz
  · exact ⟨a,(mem_rep h).mpr (Or.inr ⟨Ne.symm hqa,ha⟩),z,
        List.mem_cons.mpr (Or.inl rfl),hchange⟩
  · exact same_color h hm hqz

theorem absent_insertion_of_two_outsiders {c : Color} {B : Row} {a z x y : Nat}
    (h : B.Nodup) (hx : x ∈ B) (hy : y ∈ B) (hxy : x ≠ y)
    (hxc : c x ≠ c z) (hyc : c y ≠ c z) : Mixed c (rep B a z) := by
  by_cases hxa : x = a
  · exact ⟨y,(mem_rep h).mpr (Or.inr ⟨by intro h'; exact hxy (hxa.trans h'.symm),hy⟩),z,
       List.mem_cons.mpr (Or.inl rfl),hyc⟩
  · exact ⟨x,(mem_rep h).mpr (Or.inr ⟨hxa,hx⟩),z,
       List.mem_cons.mpr (Or.inl rfl),hxc⟩

theorem present_unmarked_chord {c : Color} {B : Row} {a q z p : Nat}
    (h : B.Nodup) (ha : a ∈ B) (hq : q ∈ B) (hp : p ∈ B)
    (haq : a ≠ q) (hap : a ≠ p) (hpq : p ≠ q)
    (hzc : c z ≠ c p) (hac : c a ≠ c p) (hz : z ∉ B) :
    Marked c B q ∧ Marked c (rep B q z) a := by
  have hp' : p ∈ rep B q z := (mem_rep h).mpr (Or.inr ⟨hpq,hp⟩)
  have hz' : z ∈ rep B q z := List.mem_cons.mpr (Or.inl rfl)
  refine ⟨?_,?_⟩
  · exact ⟨a,(h.mem_erase_iff).mpr ⟨haq,ha⟩,p,(h.mem_erase_iff).mpr ⟨hpq,hp⟩,hac⟩
  · have hza : z ≠ a := fun e => hz (e.symm ▸ ha)
    exact ⟨z,(List.mem_erase_of_ne hza).mpr hz',p,(List.mem_erase_of_ne (Ne.symm hap)).mpr hp',hzc⟩

theorem dynamic_marked {c : Color} {B : Row} {a x y : Nat}
    (h : B.Nodup) (hx : x ∈ B) (hy : y ∈ B)
    (hxa : x ≠ a) (hya : y ≠ a) (hxy : c x ≠ c y) : Marked c B a := by
  exact ⟨x,(h.mem_erase_iff).mpr ⟨hxa,hx⟩,y,(h.mem_erase_iff).mpr ⟨hya,hy⟩,hxy⟩

theorem exact_split_cost (s j : Nat) (hj : 1 ≤ j) (hs : j+2 ≤ s) :
    (j+1-1)+(s-j-1)=s-1 := by omega

theorem dynamic_savings (r k W T g ci di gi : Nat)
    (hW : W+T=r*k) (hci : ci≤T) (hdi : di+ci=r)
    (hgi : gi+1=di) (hg : gi≤g) (hk : 1≤k) :
    W-(g+1)≤r*(k-1) := by
  have h : r*k=r*(k-1)+r := by
    rw [← Nat.mul_succ]
    congr 1
    omega
  omega

theorem static_impossible (r T g ci cj gi gj : Nat)
    (hr : 3≤r) (hT : ci+cj≤T) (hi : gi+ci+1=r)
    (hj : gj+cj+1=r) (hg : gi+gj≤g) : r≤T+g := by omega

#print axioms rep_valid
#print axioms marked_valid
#print axioms marked_after_rep
#print axioms absent_two_color_chord
#print axioms present_two_color_chord
#print axioms absent_insertion_of_two_outsiders
#print axioms present_unmarked_chord
#print axioms dynamic_marked
#print axioms exact_split_cost
#print axioms dynamic_savings
#print axioms static_impossible
end PavingSharp
