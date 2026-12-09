import Std

namespace GirthSevenCore71

abbrev B := Fin 6
abbrev L := Fin 3

def group (b : B) : Nat := b.val / 2

def eligible (e f h : B) : Prop :=
  h ≠ e ∧ h ≠ f ∧ (group h = group e ∨ group h = group f)

structure Local where
  edge : B → B → Prop
  label : B → B → L
  -- A leaf in a cubic graph has at most two cross-block neighbors.
  cap : ∀ h a b c : B, a ≠ b → a ≠ c → b ≠ c →
    edge h a → edge h b → edge h c →
    label h a = label h b → label h a = label h c → False

def blocks (M : Local) (e f h : B) : Prop :=
  eligible e f h ∧ M.edge h e ∧ M.edge h f ∧
  M.label h e ≠ 0 ∧ M.label h f ≠ 0 ∧ M.label h e ≠ M.label h f

private theorem force2 : ∀ h k : B, eligible 0 2 h → eligible 0 2 k → h ≠ k → h = 1 ∨ k = 1 := by
  intro h k hh hk hne
  have hh' : h.val ≠ 0 ∧ h.val ≠ 2 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 1) := by
    change h.val ≠ 0 ∧ h.val ≠ 2 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 1)
    exact ⟨fun z => hh.1 (Fin.ext z), fun z => hh.2.1 (Fin.ext z), hh.2.2⟩
  have hk' : k.val ≠ 0 ∧ k.val ≠ 2 ∧ (k.val / 2 = 0 ∨ k.val / 2 = 1) :=
    ⟨fun z => hk.1 (Fin.ext z), fun z => hk.2.1 (Fin.ext z), hk.2.2⟩
  have hn : h.val ≠ k.val := fun z => hne (Fin.ext z)
  have hcase : h.val = 1 ∨ k.val = 1 := by omega
  exact hcase.elim (fun z => Or.inl (Fin.ext z)) (fun z => Or.inr (Fin.ext z))
private theorem force3 : ∀ h k : B, eligible 0 3 h → eligible 0 3 k → h ≠ k → h = 1 ∨ k = 1 := by
  intro h k hh hk hne
  have hh' : h.val ≠ 0 ∧ h.val ≠ 3 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 1) := by
    change h.val ≠ 0 ∧ h.val ≠ 3 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 1)
    exact ⟨fun z => hh.1 (Fin.ext z), fun z => hh.2.1 (Fin.ext z), hh.2.2⟩
  have hk' : k.val ≠ 0 ∧ k.val ≠ 3 ∧ (k.val / 2 = 0 ∨ k.val / 2 = 1) :=
    ⟨fun z => hk.1 (Fin.ext z), fun z => hk.2.1 (Fin.ext z), hk.2.2⟩
  have hn : h.val ≠ k.val := fun z => hne (Fin.ext z)
  have hcase : h.val = 1 ∨ k.val = 1 := by omega
  exact hcase.elim (fun z => Or.inl (Fin.ext z)) (fun z => Or.inr (Fin.ext z))
private theorem force4 : ∀ h k : B, eligible 0 4 h → eligible 0 4 k → h ≠ k → h = 1 ∨ k = 1 := by
  intro h k hh hk hne
  have hh' : h.val ≠ 0 ∧ h.val ≠ 4 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 2) := by
    change h.val ≠ 0 ∧ h.val ≠ 4 ∧ (h.val / 2 = 0 ∨ h.val / 2 = 2)
    exact ⟨fun z => hh.1 (Fin.ext z), fun z => hh.2.1 (Fin.ext z), hh.2.2⟩
  have hk' : k.val ≠ 0 ∧ k.val ≠ 4 ∧ (k.val / 2 = 0 ∨ k.val / 2 = 2) :=
    ⟨fun z => hk.1 (Fin.ext z), fun z => hk.2.1 (Fin.ext z), hk.2.2⟩
  have hn : h.val ≠ k.val := fun z => hne (Fin.ext z)
  have hcase : h.val = 1 ∨ k.val = 1 := by omega
  exact hcase.elim (fun z => Or.inl (Fin.ext z)) (fun z => Or.inr (Fin.ext z))

private theorem thirdUnique : ∀ a b c : L, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ≠ b → a ≠ c → b = c := by
  intro a b c ha hb hc hab hac
  apply Fin.ext
  have ha' : a.val ≠ 0 := fun z => ha (Fin.ext z)
  have hb' : b.val ≠ 0 := fun z => hb (Fin.ext z)
  have hc' : c.val ≠ 0 := fun z => hc (Fin.ext z)
  have hab' : a.val ≠ b.val := fun z => hab (Fin.ext z)
  have hac' : a.val ≠ c.val := fun z => hac (Fin.ext z)
  omega

/-- Two distinct degree-three blockers for each two-group exchange imply
    that one leaf of a cubic center has three cross-block neighbors. -/
theorem cubic_local_impossible (M : Local)
    (two : ∀ e f : B, group e ≠ group f →
      ∃ h k : B, h ≠ k ∧ blocks M e f h ∧ blocks M e f k) : False := by
  have b2 : blocks M 0 2 1 := by
    obtain ⟨h,k,hk,bh,bk⟩ := two 0 2 (by decide)
    rcases force2 h k bh.1 bk.1 hk with e | e
    · simpa [e] using bh
    · simpa [e] using bk
  have b3 : blocks M 0 3 1 := by
    obtain ⟨h,k,hk,bh,bk⟩ := two 0 3 (by decide)
    rcases force3 h k bh.1 bk.1 hk with e | e
    · simpa [e] using bh
    · simpa [e] using bk
  have b4 : blocks M 0 4 1 := by
    obtain ⟨h,k,hk,bh,bk⟩ := two 0 4 (by decide)
    rcases force4 h k bh.1 bk.1 hk with e | e
    · simpa [e] using bh
    · simpa [e] using bk
  rcases b2 with ⟨_,_,e2,n0,n2,d2⟩
  rcases b3 with ⟨_,_,e3,_,n3,d3⟩
  rcases b4 with ⟨_,_,e4,_,n4,d4⟩
  have t23 := thirdUnique (M.label 1 0) (M.label 1 2) (M.label 1 3) n0 n2 n3 d2 d3
  have t24 := thirdUnique (M.label 1 0) (M.label 1 2) (M.label 1 4) n0 n2 n4 d2 d4
  exact M.cap 1 2 3 4 (by decide) (by decide) (by decide) e2 e3 e4 t23 t24

-- The optional cross-edge between the two neighbor blocks has endpoint
-- labels 0,1,2; label 0 is the leaf adjacent to the central block.
def valid (cross : Option (L × L)) (p q : L) : Bool :=
  p != 0 && q != 0 && match cross with
  | none => true
  | some (l,r) => if l == 0 then q != r else if r == 0 then p != l else (p == l) != (q == r)

def admissible (cross : Option (L × L)) : Bool := cross != some (0,0)

/-- For cubic blocks at least two different pairs of selected noncontact
    leaves give a valid three-block exchange. -/
theorem cubic_two_pairs : ∀ cross : Option (L × L), admissible cross = true →
  ∃ p q p' q' : L, (p,q) ≠ (p',q') ∧ valid cross p q = true ∧ valid cross p' q' = true := by
  intro cross h
  cases cross with
  | none => exact ⟨1,1,1,2,by decide,by decide,by decide⟩
  | some lr =>
    rcases lr with ⟨l,r⟩
    have hl : l = 0 ∨ l = 1 ∨ l = 2 := by
      simp only [Fin.ext_iff]
      omega
    have hr : r = 0 ∨ r = 1 ∨ r = 2 := by
      simp only [Fin.ext_iff]
      omega
    rcases hl with rfl | rfl | rfl <;> rcases hr with rfl | rfl | rfl
    · contradiction
    · exact ⟨1,2,2,2,by decide,by decide,by decide⟩
    · exact ⟨1,1,2,1,by decide,by decide,by decide⟩
    · exact ⟨2,1,2,2,by decide,by decide,by decide⟩
    · exact ⟨1,2,2,1,by decide,by decide,by decide⟩
    · exact ⟨1,1,2,2,by decide,by decide,by decide⟩
    · exact ⟨1,1,1,2,by decide,by decide,by decide⟩
    · exact ⟨2,2,1,1,by decide,by decide,by decide⟩
    · exact ⟨2,1,1,2,by decide,by decide,by decide⟩

/-- At least two choices for each independent neighbor block imply more
    compatible triples than half the number of pair entries. -/
theorem triple_count (p q r : Nat) (hp : 2 ≤ p) (hq : 2 ≤ q) (hr : 2 ≤ r) :
  p*q + p*r + q*r < 2*(p*q*r) := by
  have a : 2*(p*q) ≤ p*q*r := by
    simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using Nat.mul_le_mul_left (p*q) hr
  have b : 2*(p*r) ≤ p*q*r := by
    simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using Nat.mul_le_mul_left (p*r) hq
  have c : 2*(q*r) ≤ p*q*r := by
    simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using Nat.mul_le_mul_left (q*r) hp
  have t : 0 < p*q*r := Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)
  omega

#print axioms cubic_local_impossible
#print axioms cubic_two_pairs
#print axioms triple_count
end GirthSevenCore71
