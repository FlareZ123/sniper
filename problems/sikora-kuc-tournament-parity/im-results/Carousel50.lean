import Std
set_option warningAsError true
namespace Carousel50

def masks : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (masks n).map (List.cons true) ++ (masks n).map (List.cons false)

-- Monomer is a selected vertex; domino is two unselected consecutive vertices.
def pathOK : List Bool → Bool
  | [] => true
  | true :: xs => pathOK xs
  | false :: false :: xs => pathOK xs
  | _ => false

def pathCount (n : Nat) := (masks n).countP pathOK

theorem pathStep (n : Nat) : pathCount (n+2) = pathCount (n+1) + pathCount n := by
  unfold pathCount
  change ((masks (n+1)).map (List.cons true) ++ (masks (n+1)).map (List.cons false)).countP pathOK = _
  simp only [List.countP_append, List.countP_map, Function.comp_def, pathOK]
  congr 1
  change (((masks n).map (List.cons true) ++ (masks n).map (List.cons false))).countP (fun x => pathOK (false :: x)) = _
  simp [List.countP_append, List.countP_map, Function.comp_def, pathOK]

def fib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem pathCountFib (n : Nat) : pathCount n = fib (n+1) := by
  have h : ∀ k, pathCount k = fib (k+1) ∧ pathCount (k+1) = fib (k+2) := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      rw [pathStep, ih.1, ih.2]
      rfl
  exact (h n).1

-- Cycle matching represented by a bit indicating the edge across the cut,
-- with the remaining linear mask. On an odd cycle no matching is perfect.
def cycleCodes (n : Nat) := pathCount (n+2) + pathCount n

theorem cycleCount (n : Nat) : cycleCodes n = fib (n+3) + fib (n+1) := by
  simp [cycleCodes, pathCountFib]

-- Matchings on a cycle of n+2 vertices covering a fixed vertex: its two
-- incident edges give disjoint cases, each with a path of n remaining vertices.
theorem coveredCount (n : Nat) : pathCount n + pathCount n = 2 * fib (n+1) := by
  rw [pathCountFib]
  omega

-- Adjacent colours determine exact, not merely mod-2, indegree equality
-- for odd alternating selected lists. For consecutive vertices of opposite
-- colours the prefix and suffix contributions cancel the intervening edge.
def degree (pre : List Bool) (c : Bool) (post : List Bool) :=
  pre.count c + post.count (!c)

def alt : List Bool → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => a ≠ b ∧ alt (b :: xs)

def altWord (b : Bool) : Nat → List Bool
  | 0 => []
  | n+1 => b :: altWord (!b) n

theorem altWordCount (b : Bool) (n : Nat) :
    (altWord b n).count b = (n+1)/2 ∧
    (altWord b n).count (!b) = n/2 := by
  induction n generalizing b with
  | zero => simp [altWord]
  | succ n ih =>
    have h := ih (!b)
    cases b <;> simp [altWord] at h ⊢ <;> omega

theorem altWordLen (b : Bool) (n : Nat) : (altWord b n).length = n := by
  induction n generalizing b with
  | zero => rfl
  | succ n ih => simp [altWord, ih]

theorem alternatingIsWord (b : Bool) (xs : List Bool) (h : alt (b :: xs)) :
    b :: xs = altWord b (xs.length+1) := by
  induction xs generalizing b with
  | nil => rfl
  | cons c cs ih =>
    have hc : c = !b := by
      have hbc := h.1
      cases b <;> cases c <;> simp_all
    have hh := ih c h.2
    change b :: c :: cs = b :: altWord (!b) (cs.length+1)
    rw [← hc, ← hh]


theorem opposite_pair_count (b c : Bool) (pre : List Bool) :
    (b :: (!b) :: pre).count c = pre.count c + 1 := by
  cases b <;> cases c <;> simp <;> omega

theorem regularAltWord (n : Nat) (hodd : n % 2 = 1) (b : Bool)
    (pre post : List Bool) (c : Bool)
    (hs : altWord b n = pre ++ c :: post) :
    degree pre c post = n / 2 := by
  induction n using Nat.strongRecOn generalizing b pre post c with
  | ind n ih =>
    cases n with
    | zero => omega
    | succ k =>
      cases k with
      | zero =>
        cases pre with
        | nil =>
          simp [altWord] at hs
          obtain ⟨rfl,rfl⟩ := hs
          simp [degree]
        | cons d ds => simp [altWord] at hs
      | succ k =>
        have ho : k % 2 = 1 := by omega
        have hlt : k < k+2 := by omega
        have hword : altWord b (k+2) = b :: (!b) :: altWord b k := by simp [altWord]
        rw [hword] at hs
        cases pre with
        | nil =>
          simp only [List.nil_append,List.cons.injEq] at hs
          obtain ⟨hbc,hpost⟩ := hs
          subst c
          rw [← hpost]
          have hc := (altWordCount b k).2
          cases b <;> simp [degree] at hc ⊢ <;> omega
        | cons d ds =>
          simp only [List.cons_append,List.cons.injEq] at hs
          obtain ⟨hbd,hs⟩ := hs
          subst d
          cases ds with
          | nil =>
            simp only [List.nil_append,List.cons.injEq] at hs
            obtain ⟨hbc,hpost⟩ := hs
            subst c
            rw [← hpost]
            have hc := (altWordCount b k).1
            cases b <;> simp [degree] at hc ⊢ <;> omega
          | cons d ds =>
            simp only [List.cons_append,List.cons.injEq] at hs
            obtain ⟨hbd,hs⟩ := hs
            subst d
            have hh := ih k hlt ho b ds post c hs
            unfold degree at hh ⊢
            rw [opposite_pair_count]
            omega

theorem exact_degree_for_alternating (w pre post : List Bool) (c : Bool)
    (h : alt w) (ho : w.length % 2 = 1) (hs : w = pre ++ c :: post) :
    degree pre c post = w.length / 2 := by
  cases w with
  | nil => simp at ho
  | cons b xs =>
    have hw := alternatingIsWord b xs h
    rw [hw] at hs
    exact regularAltWord (xs.length+1) (by simpa using ho) b pre post c hs

#print axioms regularAltWord
#print axioms exact_degree_for_alternating


-- The cyclic cut can be crossed by at most one domino. Its endpoints are
-- unselected; all the interior vertices then form a path mask.
def wrapOK : List Bool → Bool
  | false :: xs =>
    match xs.reverse with
    | false :: ys => pathOK ys.reverse
    | _ => false
  | _ => false

def cycleOK (xs : List Bool) : Bool := pathOK xs || wrapOK xs

theorem masksLen (n : Nat) (xs : List Bool) (hx : xs ∈ masks n) : xs.length = n := by
  induction n generalizing xs with
  | zero => simpa [masks] using hx
  | succ n ih =>
    simp only [masks, List.mem_append, List.mem_map] at hx
    rcases hx with ⟨ys,hy,rfl⟩ | ⟨ys,hy,rfl⟩
    all_goals simp [ih ys hy]

theorem masksSnoc (n : Nat) (p : List Bool → Bool) :
    (masks (n+1)).countP p =
      (masks n).countP (fun xs => p (xs ++ [true])) +
      (masks n).countP (fun xs => p (xs ++ [false])) := by
  induction n generalizing p with
  | zero => cases h : p [true] <;> cases h2 : p [false] <;> simp [masks,h,h2]
  | succ n ih =>
    change ((masks (n+1)).map (List.cons true) ++ (masks (n+1)).map (List.cons false)).countP p =
      ((masks n).map (List.cons true) ++ (masks n).map (List.cons false)).countP (fun xs => p (xs ++ [true])) +
      ((masks n).map (List.cons true) ++ (masks n).map (List.cons false)).countP (fun xs => p (xs ++ [false]))
    simp only [List.countP_append,List.countP_map,Function.comp_def,List.cons_append]
    rw [ih (fun xs => p (true :: xs)), ih (fun xs => p (false :: xs))]
    omega

theorem wrapCount (n : Nat) : (masks (n+2)).countP wrapOK = pathCount n := by
  change ((masks (n+1)).map (List.cons true) ++ (masks (n+1)).map (List.cons false)).countP wrapOK = _
  simp only [List.countP_append,List.countP_map,Function.comp_def]
  rw [masksSnoc n (fun xs => wrapOK (false :: xs))]
  simp [wrapOK, List.reverse_append, pathCount]

theorem wrapDisjointAux (xs : List Bool) (ho : xs.length % 2 = 1)
    (hp : pathOK xs = true) : pathOK (false :: (xs ++ [false])) = false := by
  induction xs using pathOK.induct with
  | case1 => simp at ho
  | case2 xs ih => rfl
  | case3 xs ih =>
    have hlen : xs.length % 2 = 1 := by simp at ho; omega
    exact ih hlen hp
  | case4 => simp [pathOK] at hp

theorem wrapDisjoint (xs : List Bool) (ho : xs.length % 2 = 1)
    (hw : wrapOK xs = true) : pathOK xs = false := by
  cases xs with
  | nil => simp [wrapOK] at hw
  | cons b ys =>
    cases b
    · cases hrev : ys.reverse with
      | nil => simp [wrapOK,hrev] at hw
      | cons c zs =>
        cases c
        · have hs : ys = zs.reverse ++ [false] := by
            have hh := congrArg List.reverse hrev
            simpa using hh
          subst ys
          have hp : pathOK zs.reverse = true := by simpa [wrapOK,List.reverse_append] using hw
          have hlen : zs.reverse.length % 2 = 1 := by simp at ho ⊢; omega
          exact wrapDisjointAux _ hlen hp
        · simp [wrapOK,hrev] at hw
    · simp [wrapOK] at hw

theorem countOr (p q : List Bool → Bool) (xs : List (List Bool))
    (h : ∀ x ∈ xs, q x = true → p x = false) :
    xs.countP (fun x => p x || q x) = xs.countP p + xs.countP q := by
  induction xs with
  | nil => rfl
  | cons x ys ih =>
    have hx := h x (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq,ht] at hx ⊢ <;> omega

theorem oddCycleMaskCount (n : Nat) (hn : (n+2)%2=1) :
    (masks (n+2)).countP cycleOK = fib (n+3) + fib (n+1) := by
  unfold cycleOK
  rw [countOr pathOK wrapOK (masks (n+2)) (fun x hx hw => wrapDisjoint x (by rw [masksLen _ _ hx]; exact hn) hw)]
  change pathCount (n+2) + (masks (n+2)).countP wrapOK = _
  rw [wrapCount,pathCountFib,pathCountFib]

#print axioms masksLen
#print axioms masksSnoc
#print axioms wrapCount
#print axioms wrapDisjoint
#print axioms oddCycleMaskCount

#print axioms pathStep
#print axioms pathCountFib
#print axioms cycleCount
#print axioms coveredCount
#print axioms altWordCount
end Carousel50
