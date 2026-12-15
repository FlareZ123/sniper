import Ordered96

namespace Witness96
open Quotient96 Mask96 Checker96 Cover96 Linear96 Ordered96

-- A complete assignment of masks to disjoint actual sublists. It does not
-- assume the masks are exact or that every mask in a row is attainable.
inductive Selected : List Mask → List V → Prop where
  | nil : Selected [] []
  | cons {m ms xs ys} : Approx m xs → Selected ms ys → Selected (m::ms) (xs++ys)

theorem Selected.append {ms ns : List Mask} {l r : List V} (h : Selected ms l) (h' : Selected ns r) :
    Selected (ms++ns) (l++r) := by
  induction h with
  | nil => simpa using h'
  | cons ha hs ih => simpa [List.append_assoc] using Selected.cons ha ih

-- Zero coordinates in a witness may always be supplied by an empty sublist.
def witnessValid : List Mask → List V → Bool
  | [],[] => true
  | m::ms,v::vs => (decide (v=zero) || m.testBit (code v)) && witnessValid ms vs
  | _,_ => false

theorem witnessSublist {ms : List Mask} {l vs : List V} (h : Selected ms l) (hw : witnessValid ms vs=true) :
    ∃ r, r.Sublist l ∧ total r=total vs ∧ (vs.any (fun v => decide (v≠zero))=true → r≠[]) := by
  induction h generalizing vs with
  | nil =>
    cases vs with
    | nil => exact ⟨[],List.Sublist.refl _,rfl,by simp⟩
    | cons v vs => simp [witnessValid] at hw
  | @cons m ms xs ys ha ht ih =>
    cases vs with
    | nil => simp [witnessValid] at hw
    | cons v vs =>
      obtain ⟨hv,htail⟩ := Bool.and_eq_true_iff.mp hw
      obtain ⟨r,hr,htot,hn⟩ := ih htail
      by_cases hz : v=zero
      · subst v
        refine ⟨r,by simpa using (List.nil_sublist xs).append hr,by simpa [total,zero_add] using htot,?_⟩
        simpa using hn
      · have hb : memMask v m := by simpa [memMask,hz] using hv
        obtain ⟨t,ht',he⟩ := ha v hb
        refine ⟨t++r,ht'.append hr,by rw [total_append,he,htot,total],?_⟩
        intro _ ht0
        have ht1 : t=[] := (List.append_eq_nil_iff.mp ht0).1
        subst t
        exact hz he.symm

def hit (B : Mask) (ms : List Mask) (vs : List V) : Bool :=
  witnessValid ms vs && vs.any (fun v => decide (v≠zero)) && B.testBit (code (total vs))

theorem hit_sound {B : Mask} {bad : V → Prop} {ms : List Mask} {l vs : List V}
    (hB : ∀ v, memMask v B → bad v) (hs : Selected ms l) (hsafe : Safe bad l)
    (hh : hit B ms vs=true) : False := by
  obtain ⟨hh',hbad⟩ := Bool.and_eq_true_iff.mp hh
  obtain ⟨hvalid,hn⟩ := Bool.and_eq_true_iff.mp hh'
  obtain ⟨r,hr,ht,hn'⟩ := witnessSublist hs hvalid
  exact hsafe r hr (hn' hn) (ht ▸ hB _ hbad)

-- A depth-first witness stream. A leaf specifies one subset sum per selected
-- group; a split marker consumes exactly one child per candidate in a row.
abbrev Token := Option (List Nat)

def checkTree (B : Mask) (ms : List Mask) (rows : List (List Mask)) (cs : List Token) : Option (List Token) :=
  match cs with
  | [] => none
  | some vs::cs => if hit B ms (vs.map decode) then some cs else none
  | none::cs => match rows with
    | [] => none
    | row::rows => row.foldlM (fun cs p => checkTree B (ms++[p]) rows cs) cs
termination_by structural rows

-- A successful fold has successfully checked the branch for any row member.
theorem foldlM_some_mem {α β : Type} {f : β → α → Option β} {l : List α} {s t : β}
    (h : l.foldlM f s=some t) {x : α} (hx : x∈l) : ∃ a b, f a x=some b := by
  induction l generalizing s with
  | nil => simp at hx
  | cons a l ih =>
    simp only [List.foldlM_cons] at h
    cases hfa : f s a with
    | none => simp [hfa] at h
    | some b =>
      simp [hfa] at h
      rcases List.mem_cons.mp hx with rfl | hx'
      · exact ⟨s,b,hfa⟩
      · exact ih h hx'

theorem tree_sound {B : Mask} {bad : V → Prop} {ms : List Mask} {rows : List (List Mask)}
    {pre l : List V} {cs cs' : List Token} (hB : ∀ v, memMask v B → bad v)
    (hsel : Selected ms pre) (hf : RowFilled rows l) (hs : Safe bad (pre++l))
    (hc : checkTree B ms rows cs=some cs') : False := by
  induction hf generalizing ms pre cs cs' with
  | nil =>
    cases cs with
    | nil => simp [checkTree] at hc
    | cons tok cs =>
      cases tok with
      | none => simp [checkTree] at hc
      | some vs =>
        by_cases hh : hit B ms (vs.map decode)=true
        · exact hit_sound hB hsel (by simpa using hs) hh
        · simp [checkTree,hh] at hc
  | @cons row rows p xs ys hp ha hf ih =>
    cases cs with
    | nil => simp [checkTree] at hc
    | cons tok cs =>
      cases tok with
      | some vs =>
        by_cases hh : hit B ms (vs.map decode)=true
        · exact hit_sound hB hsel (safe_sublist (List.sublist_append_left _ _) hs) hh
        · simp [checkTree,hh] at hc
      | none =>
        rw [checkTree] at hc
        obtain ⟨a,b,hab⟩ := foldlM_some_mem hc hp
        have hsel' : Selected (ms++[p]) (pre++xs) := by
          simpa using hsel.append (Selected.cons ha Selected.nil)
        exact ih hsel' (by simpa [List.append_assoc] using hs) hab

def checkWitness (B : Mask) (Ts : List Table) (b : List Nat) (cs : List Token) : Bool :=
  decide (b.sum≤12) && match selectRows Ts b with
    | none => false
    | some rows => match checkTree B [] (orderedRows rows) cs with
      | some [] => true
      | _ => false

theorem witness_sound {B : Mask} {bad : V → Prop} {gs : List Fiber} {Ts : List Table} {b : List Nat} {cs : List Token}
    (hB : ∀ v, memMask v B → bad v) (hT : TablesValid B gs Ts) (hc : checkWitness B Ts b cs=true) :
    b.sum≤12 ∧ ∀ l, Filled gs b l → ¬ Safe bad l := by
  refine ⟨of_decide_eq_true (Bool.and_eq_true_iff.mp hc).1,?_⟩
  intro l hf hs
  have hcheck := (Bool.and_eq_true_iff.mp hc).2
  cases hsel : selectRows Ts b with
  | none => simp [hsel] at hcheck
  | some rows =>
    simp [hsel] at hcheck
    cases htree : checkTree B [] (orderedRows rows) cs with
    | none => simp [htree] at hcheck
    | some rest =>
      have hfr := selectRows_sound hB hT hf hs hsel
      obtain ⟨r,hp,hr⟩ := hfr.reorder (orderedRows_perm rows).symm
      exact tree_sound hB Selected.nil hr (by simpa using safe_perm hp hs) htree

#print axioms witness_sound
end Witness96
