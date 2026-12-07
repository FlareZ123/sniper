import SmallShoreGame84

namespace AdaptiveShoreGame84
open ManyHub84 SmallShoreGame84

/-- The palette has no equal tags and no two tags differ by B. -/
def Separated (B : Nat) (tags : List Nat) : Prop :=
  tags.Nodup ∧ ∀ x ∈ tags, ∀ y ∈ tags, B+x ≠ y

/-- Greedy finite avoidance constructs a B-separated palette of count
entries. Reserving x, x+B and x-B costs at most three per entry. -/
theorem separated_palette (B lo len count : Nat) (F : List Nat)
    (hB : 0 < B) (hcount : F.length+3*count ≤ len) :
    ∃ tags : List Nat, tags.length=count ∧ Separated B tags ∧
      ∀ x ∈ tags, lo ≤ x ∧ x < lo+len ∧ x ∉ F := by
  induction count generalizing F with
  | zero => exact ⟨[],rfl,⟨by simp,by simp⟩,by simp⟩
  | succ k ih =>
    rcases choose_interval lo len F (by omega) with ⟨x,hxl,hxh,hxF⟩
    let F' := [x,x+B,x-B]++F
    have hb : F'.length+3*k ≤ len := by simp [F']; omega
    rcases ih F' hb with ⟨ys,hylen,⟨hynodup,hysep⟩,hy⟩
    have avoid : ∀ y ∈ ys, y ≠ x ∧ y ≠ x+B ∧ y ≠ x-B ∧ y ∉ F := by
      intro y hmem
      have hh := (hy y hmem).2.2
      simpa [F',List.mem_cons,not_or] using hh
    have hxn : x ∉ ys := by intro h; exact (avoid x h).1 rfl
    refine ⟨x::ys,by simp [hylen],⟨List.nodup_cons.mpr ⟨hxn,hynodup⟩,?_⟩,?_⟩
    · intro a ha b hb'
      simp only [List.mem_cons] at ha hb'
      rcases ha with rfl|ha <;> rcases hb' with rfl|hb'
      · omega
      · have h := (avoid b hb').2.1; omega
      · have h := (avoid a ha).2.2.1; omega
      · exact hysep a ha b hb'
    · intro a ha
      simp only [List.mem_cons] at ha
      rcases ha with rfl|ha
      · exact ⟨hxl,hxh,hxF⟩
      · exact ⟨(hy a ha).1,(hy a ha).2.1,(avoid a ha).2.2.2⟩

/-- A palette longer than the actual earlier-neighbor list contains
an outward-safe tag. -/
theorem palette_avoids (tags A : List Nat) (hn : tags.Nodup)
    (h : A.length < tags.length) : ∃ b ∈ tags, b ∉ A := by
  classical
  apply Classical.byContradiction
  intro hnot
  have sub : tags ⊆ A := by
    intro x hx
    by_cases hm : x ∈ A
    · exact hm
    · exact False.elim (hnot ⟨x,hx,hm⟩)
  exact (Nat.not_le_of_lt h) (hn.length_le_of_subset sub)

/-- Any tag in a separated palette remains inward-safe after any other
palette tag is sent outward to a zero column. -/
theorem palette_outward (B b c : Nat) (P tags : List Nat)
    (hs : Separated B tags) (hb : b ∈ tags) (hc : c ∈ tags)
    (h : B+c ∉ P) : B+c ∉ b::P := by
  simp only [List.mem_cons,not_or]
  exact ⟨hs.2 c hc b hb,h⟩

/-- All base high-tag exclusions and the separated palette fit. -/
theorem high_palette (n B r : Nat) (P Q : List Nat) (hB : 0<B)
    (hc : Cover B P Q) (hcount : Q.length+1+3*r ≤ n-n/3) :
    ∃ tags : List Nat, tags.length=r ∧ Separated B tags ∧
      ∀ b ∈ tags, n/3 < b ∧ Legal n B 0 b [] P := by
  let F := targetForbidden B 0 Q []
  have hF : F.length+3*r ≤ n-n/3 := by
    simp [F,targetForbidden]; omega
  rcases separated_palette B (n/3+1) (n-n/3) r F hB hF with ⟨tags,hl,hs,ht⟩
  refine ⟨tags,hl,hs,?_⟩
  intro b hb
  obtain ⟨hlo,hhi,hf⟩ := ht b hb
  exact ⟨by omega,(target_legal n B 0 b [] P Q [] hc (by omega) (by omega) (by simp) hf).1⟩

/-- Each pair uses the union of two actual previous-neighbor lists. -/
theorem local_pair_budget (r n a i q d w : Nat)
    (hr : 2 ≤ r) (hn : 48*r ≤ n) (ha : a < 3*r) (hi : i ≤ 2*r)
    (hq : q ≤ a+i) (hd : d ≤ 3*r) (hw : w ≤ n/14) :
    2*(r-1)+2+2*q+2*d < n/2+2-w := by omega

/-- The high interval supports a separated palette after at most three
previous episodes, each contributing at most r relevant zero values. -/
theorem local_zero_budget (n r danger p q0 extra : Nat)
    (hn : 48*r+2*danger ≤ n) (hr : 2 ≤ r) (hp : p < 21*r)
    (hq : q0 ≤ p+danger) (he : extra ≤ 3*r) :
    q0+extra+1+3*r ≤ n-n/3 := by omega

theorem local_large_zero_budget (n r danger q0 extra : Nat)
    (hn : 48*r+2*danger ≤ n) (hr : 2 ≤ r)
    (hq : q0 ≤ 5*r+danger) (he : extra ≤ 3*r) :
    q0+extra+1+3*r ≤ n-n/3 := by omega

theorem local_tail_budget (n r p done remaining q : Nat)
    (hn : 48*r ≤ n) (hp : p < 21*r) (hpart : done+remaining=p)
    (hq : q ≤ done+3*r) : q+remaining+r ≤ n := by omega

#print axioms separated_palette
#print axioms palette_avoids
#print axioms palette_outward
#print axioms high_palette
#print axioms local_pair_budget
#print axioms local_zero_budget
#print axioms local_large_zero_budget
#print axioms local_tail_budget

end AdaptiveShoreGame84
