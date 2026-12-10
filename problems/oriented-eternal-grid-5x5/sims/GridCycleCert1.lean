import Grid88

namespace EternalGridCycleCert1
open EternalGrid88 (Wins Move Indep independent_wins)
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A winning family with too many holes for S must contain a predecessor-closed
-- nonempty subset of S. Use configurations minimizing the number of holes in S.
def mass {U : Type} (w : U → Nat) (H : List U) : Nat := (H.map w).sum

theorem mass_erase {U : Type} [DecidableEq U] (w : U → Nat)
    (H : List U) (e : U) (he : e ∈ H) : mass w H = w e + mass w (H.erase e) := by
  induction H with
  | nil => simp at he
  | cons g H ih =>
    by_cases h : g = e
    · subst g
      simp [mass]
    · have h' : e ∈ H := (List.mem_cons.mp he).resolve_left (Ne.symm h)
      have hh := ih h'
      have heq : ¬ (g == e) = true := by simpa using h
      rw [List.erase_cons_tail heq]
      simp only [mass, List.map_cons, List.sum_cons] at *
      omega

theorem minimum_exists {U : Type} (P : U → Prop) (w : U → Nat) (h : ∃ x, P x) :
    ∃ x, P x ∧ ∀ y, P y → w x ≤ w y := by
  classical
  have aux : ∀ m : Nat, ∀ x, P x → w x = m → ∃ z, P z ∧ ∀ y, P y → w z ≤ w y := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x hx hmx
      by_cases hy : ∃ y, P y ∧ w y < m
      · obtain ⟨y,hy,hlt⟩ := hy
        exact ih _ hlt y hy rfl
      · refine ⟨x,hx,?_⟩
        intro y hpy
        by_cases hle : w x ≤ w y
        · exact hle
        · exact False.elim (hy ⟨y,hpy,by omega⟩)
  obtain ⟨x,hx⟩ := h
  exact aux _ x hx rfl

theorem wins_core {n : Nat} (a : Fin n → Fin n → Bool) (S : List (Fin n))
    (hs : S.Nodup) (k : Nat) (hw : Wins a k) (hbig : n < k + S.length) :
    ∃ T : Fin n → Prop, (∃ x, T x) ∧ (∀ x, T x → x ∈ S) ∧
      ∀ x, T x → ∃ y, T y ∧ a y x = true := by
  classical
  obtain ⟨W,hne,hW⟩ := hw
  let w : Fin n → Nat := fun v => if v ∈ S then 1 else 0
  obtain ⟨H,hH,hmin⟩ := minimum_exists W (mass w) hne
  have hmeet : ∃ x, x ∈ H ∧ x ∈ S := by
    by_cases hyes : ∃ x, x ∈ H ∧ x ∈ S
    · exact hyes
    exfalso
    have hd : ∀ x ∈ H, ∀ y ∈ S, x ≠ y := by
      intro x hx y hy he
      subst y
      exact hyes ⟨x,hx,hy⟩
    have hnd := List.nodup_append.mpr ⟨(hW H hH).1,hs,hd⟩
    have hle := hnd.length_le_of_subset (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
    simp only [List.length_append,List.length_finRange,(hW H hH).2.1] at hle
    omega
  let T : Fin n → Prop := fun x => x ∈ S ∧ ∃ X, W X ∧ mass w X = mass w H ∧ x ∈ X
  refine ⟨T,?_,fun x hx => hx.1,?_⟩
  · obtain ⟨x,hx,hy⟩ := hmeet
    exact ⟨x,hy,H,hH,rfl,hx⟩
  · intro x ⟨hx,X,hX,hm,hxX⟩
    obtain ⟨y,Y,⟨_,_,hay,rfl⟩,hY⟩ := (hW X hX).2.2 x hxX
    have he := mass_erase w X x hxX
    have hmin' := hmin _ hY
    change mass w H ≤ w y + mass w (X.erase x) at hmin'
    have hwy : y ∈ S := by
      by_cases hny : y ∈ S
      · exact hny
      · exfalso
        have hx' : w x = 1 := by simp [w,hx]
        have hy' : w y = 0 := by simp [w,hny]
        omega
    have hmy : mass w (y :: X.erase x) = mass w H := by
      change w y + mass w (X.erase x) = mass w H
      have hx' : w x = 1 := by simp [w,hx]
      have hy' : w y = 1 := by simp [w,hwy]
      omega
    exact ⟨y,⟨hwy,y :: X.erase x,hY,hmy,by simp⟩,hay⟩

-- A backward directed walk starting at x. Its last vertex is the next
-- potential attack predecessor. Appending a predecessor extends the walk.
def walk {U : Type} (a : U → U → Bool) (x : U) : List U → Prop
  | [] => True
  | y :: ys => a y x = true ∧ walk a y ys

def endpoint {U : Type} (x : U) : List U → U
  | [] => x
  | y :: ys => endpoint y ys

theorem endpoint_mem {U : Type} (x : U) (p : List U) : endpoint x p ∈ x :: p := by
  induction p generalizing x with
  | nil => simp [endpoint]
  | cons y ys ih => exact List.mem_cons_of_mem _ (ih y)

theorem walk_snoc {U : Type} (a : U → U → Bool) (x : U) (p : List U) (y : U)
    (h : walk a x p) (he : a y (endpoint x p) = true) : walk a x (p ++ [y]) := by
  induction p generalizing x with
  | nil => simpa [walk,endpoint] using he
  | cons z zs ih => exact ⟨h.1,ih z h.2 he⟩

theorem suffix {U : Type} [DecidableEq U] (a : U → U → Bool) (x : U) (p : List U)
    (hn : (x :: p).Nodup) (hw : walk a x p) (y : U) (hy : y ∈ x :: p) :
    ∃ q, (y :: q).Nodup ∧ walk a y q ∧ endpoint y q = endpoint x p ∧
      ∀ v ∈ y :: q, v ∈ x :: p := by
  induction p generalizing x with
  | nil =>
    have h : y = x := by simpa using hy
    subst y
    exact ⟨[],hn,hw,rfl,fun _ hv => hv⟩
  | cons z zs ih =>
    rcases List.mem_cons.mp hy with h | h
    · subst y
      exact ⟨z :: zs,hn,hw,rfl,fun _ hv => hv⟩
    · obtain ⟨q,hq,hwq,he,hsub⟩ := ih z (List.nodup_cons.mp hn).2 hw.2 h
      exact ⟨q,hq,hwq,he,fun v hv => List.mem_cons_of_mem _ (hsub v hv)⟩

def Cycle {U : Type} (a : U → U → Bool) (S : List U) : Prop :=
  ∃ x p, (x :: p).Nodup ∧ (∀ v ∈ x :: p, v ∈ S) ∧ walk a x p ∧ a x (endpoint x p) = true

theorem core_cycle {n : Nat} (a : Fin n → Fin n → Bool) (S : List (Fin n))
    (T : Fin n → Prop) (hne : ∃ x, T x) (hsub : ∀ x, T x → x ∈ S)
    (hpred : ∀ x, T x → ∃ y, T y ∧ a y x = true) : Cycle a S := by
  classical
  have extend : ∀ m : Nat, ∀ x p, (x :: p).Nodup → walk a x p →
      (∀ v ∈ x :: p, T v) → n - (x :: p).length = m → Cycle a S := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro x p hn hw ht hm
      obtain ⟨y,hy,hay⟩ := hpred _ (ht _ (endpoint_mem x p))
      by_cases hmemb : y ∈ x :: p
      · obtain ⟨q,hq,hwq,he,hqsub⟩ := suffix a x p hn hw y hmemb
        refine ⟨y,q,hq,fun v hv => hsub v (ht v (hqsub v hv)),hwq,?_⟩
        rw [he]; exact hay
      · have hn' : (x :: (p ++ [y])).Nodup := by
          change ((x :: p) ++ [y]).Nodup
          apply List.nodup_append.mpr
          refine ⟨hn,by simp,?_⟩
          intro z hz t htm
          have he : t = y := by simpa using htm
          subst t
          intro heq
          exact hmemb (heq ▸ hz)
        have hle := hn'.length_le_of_subset (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
        have hlt : n - (x :: (p ++ [y])).length < m := by
          simp only [List.length_finRange,List.length_cons,List.length_append] at hle hm ⊢
          omega
        refine ih _ hlt x (p ++ [y]) hn' (walk_snoc a x p y hw hay) ?_ rfl
        intro v hv
        change v ∈ (x :: p) ++ [y] at hv
        rcases List.mem_append.mp hv with h | h
        · exact ht v h
        · have hvy : v = y := by simpa using h
          simpa [hvy] using hy
  obtain ⟨x,hx⟩ := hne
  apply extend _ x [] (by simp) trivial _ rfl
  intro v hv
  have he : v = x := by simpa using hv
  simpa [he] using hx

theorem wins_cycle {n : Nat} (a : Fin n → Fin n → Bool) (S : List (Fin n))
    (hs : S.Nodup) (k : Nat) (hw : Wins a k) (hbig : n < k + S.length) : Cycle a S := by
  obtain ⟨T,hne,hsub,hpred⟩ := wins_core a S hs k hw hbig
  exact core_cycle a S T hne hsub hpred

-- A pattern is a (possibly partial) list of directed arcs. The finite checker
-- covers every simple cycle, not only chordless cycles; no graph-library oracle.
abbrev Pattern (U : Type) := List (U × U)
def Holds {U : Type} (a : U → U → Bool) (p : Pattern U) : Prop :=
  ∀ e ∈ p, a e.1 e.2 = true

def covered {U : Type} [DecidableEq U] (patterns : List (Pattern U)) (arcs : Pattern U) : Bool :=
  patterns.any (fun p => p.all (fun e => arcs.contains e))

theorem covered_sound {U : Type} [DecidableEq U] (a : U → U → Bool)
    (patterns : List (Pattern U)) (arcs : Pattern U) (h : covered patterns arcs = true)
    (ha : Holds a arcs) : ∃ p ∈ patterns, Holds a p := by
  obtain ⟨p,hp,hall⟩ := List.any_eq_true.mp h
  exact ⟨p,hp,fun e he => ha e (List.contains_iff_mem.mp (List.all_eq_true.mp hall e he))⟩

def closeCheck {U : Type} [DecidableEq U] (near : U → List U) (patterns : List (Pattern U))
    (r v : U) (seen : List U) (arcs : Pattern U) : Bool :=
  if 3 ≤ seen.length ∧ r ∈ near v then covered patterns ((r,v) :: arcs) else true

def dfs {U : Type} [DecidableEq U] (near : U → List U) (S : List U)
    (patterns : List (Pattern U)) (r : U) : Nat → U → List U → Pattern U → Bool
  | 0,v,seen,arcs => closeCheck near patterns r v seen arcs
  | f+1,v,seen,arcs => closeCheck near patterns r v seen arcs &&
      (near v).all (fun u => if u ∈ S ∧ u ∉ seen then
        dfs near S patterns r f u (u :: seen) ((u,v) :: arcs) else true)

theorem holds_cons {U : Type} (a : U → U → Bool) (u v : U) (arcs : Pattern U)
    (h : a u v = true) (ha : Holds a arcs) : Holds a ((u,v) :: arcs) := by
  intro e he
  rcases List.mem_cons.mp he with rfl | he
  · exact h
  · exact ha e he

theorem dfs_sound {U : Type} [DecidableEq U] (a : U → U → Bool) (near : U → List U)
    (hnear : ∀ u v, a u v = true → u ∈ near v) (S : List U) (patterns : List (Pattern U))
    (r v : U) (fuel : Nat) (seen p : List U) (arcs : Pattern U)
    (hdfs : dfs near S patterns r fuel v seen arcs = true)
    (hp : walk a v p) (hclose : a r (endpoint v p) = true)
    (hpn : p.Nodup) (hdis : ∀ u ∈ p, u ∉ seen) (hS : ∀ u ∈ p, u ∈ S)
    (hsize : 3 ≤ seen.length + p.length) (hlen : p.length ≤ fuel) (ha : Holds a arcs) :
    ∃ pat ∈ patterns, Holds a pat := by
  induction p generalizing v fuel seen arcs with
  | nil =>
    have hc : closeCheck near patterns r v seen arcs = true := by
      cases fuel with
      | zero => exact hdfs
      | succ f => simp only [dfs, Bool.and_eq_true] at hdfs; exact hdfs.1
    have hr : r ∈ near v := hnear r v hclose
    have hlen' : 3 ≤ seen.length := by simpa using hsize
    have hcov : covered patterns ((r,v) :: arcs) = true := by simpa [closeCheck,hlen',hr] using hc
    exact covered_sound a patterns _ hcov (holds_cons a r v arcs hclose ha)
  | cons u us ih =>
    cases fuel with
    | zero => simp at hlen
    | succ f =>
      have hn : u ∈ near v := hnear u v hp.1
      have hs : u ∈ S := hS u (by simp)
      have hns : u ∉ seen := hdis u (by simp)
      have hall : (near v).all (fun z => if z ∈ S ∧ z ∉ seen then
        dfs near S patterns r f z (z :: seen) ((z,v) :: arcs) else true) = true :=
        by simp only [dfs, Bool.and_eq_true] at hdfs; exact hdfs.2
      have hnext : dfs near S patterns r f u (u :: seen) ((u,v) :: arcs) = true := by
        simpa [hs,hns] using (List.all_eq_true.mp hall u hn)
      refine ih u f (u :: seen) ((u,v) :: arcs) hnext hp.2 hclose (List.nodup_cons.mp hpn).2 ?_ ?_ ?_ ?_ (holds_cons a u v arcs hp.1 ha)
      · intro z hz hmem
        rcases List.mem_cons.mp hmem with he | he
        · subst z
          exact (List.nodup_cons.mp hpn).1 hz
        · exact hdis z (List.mem_cons_of_mem _ hz) he
      · exact fun z hz => hS z (List.mem_cons_of_mem _ hz)
      · simp only [List.length_cons] at hsize ⊢
        omega
      · simp only [List.length_cons] at hlen
        omega

def groupCheck {n : Nat} (near : Fin n → List (Fin n)) (S : List (Fin n))
    (patterns : List (Pattern (Fin n))) : Bool :=
  S.all (fun r => dfs near S patterns r n r [r] [])

theorem cycle_size {U : Type} (a : U → U → Bool) (hanti : ∀ u v, a u v = true → a v u = false)
    (x : U) (p : List U) (hw : walk a x p) (hc : a x (endpoint x p) = true) : 3 ≤ 1 + p.length := by
  cases p with
  | nil => have hh := hanti x x hc; simp [endpoint] at hc; simp_all
  | cons y ys =>
    cases ys with
    | nil => have hh := hanti y x hw.1; simp [endpoint] at hc; simp_all
    | cons z zs => simp; omega

theorem group_sound {n : Nat} (a : Fin n → Fin n → Bool) (near : Fin n → List (Fin n))
    (hnear : ∀ u v, a u v = true → u ∈ near v)
    (hanti : ∀ u v, a u v = true → a v u = false)
    (S : List (Fin n)) (patterns : List (Pattern (Fin n)))
    (hcheck : groupCheck near S patterns = true) (hc : Cycle a S) : ∃ p ∈ patterns, Holds a p := by
  obtain ⟨x,p,hn,hs,hw,hcl⟩ := hc
  have hx : x ∈ S := hs x (by simp)
  have hd := List.all_eq_true.mp hcheck x hx
  have hlen := hn.length_le_of_subset (l₂ := List.finRange n) (fun _ _ => List.mem_finRange _)
  simp only [List.length_cons,List.length_finRange] at hlen
  refine dfs_sound a near hnear S patterns x x n [x] p [] hd hw hcl (List.nodup_cons.mp hn).2 ?_ ?_ ?_ (by omega) ?_
  · intro u hu hm
    have he : u = x := by simpa using hm
    subst u
    exact (List.nodup_cons.mp hn).1 hu
  · exact fun u hu => hs u (List.mem_cons_of_mem _ hu)
  · simpa using cycle_size a hanti x p hw hcl
  · simp [Holds]

-- A backtracking UNSAT certificate chooses one pattern per group and rejects
-- a branch as soon as opposite arcs are required. No external solver trusted.
def compatible {U : Type} [DecidableEq U] (acc p : Pattern U) : Bool :=
  p.all (fun e => !(acc.contains (e.2,e.1)) && !(p.contains (e.2,e.1)))

def refute {U : Type} [DecidableEq U] : List (List (Pattern U)) → Pattern U → Bool
  | [],_ => false
  | g::gs,acc => g.all (fun p => !(compatible acc p) || refute gs (p ++ acc))

theorem compatible_true {U : Type} [DecidableEq U] (a : U → U → Bool)
    (hanti : ∀ u v, a u v = true → a v u = false)
    (acc p : Pattern U) (ha : Holds a acc) (hp : Holds a p) : compatible acc p = true := by
  apply List.all_eq_true.mpr
  intro e he
  have hrev := hanti e.1 e.2 (hp e he)
  have h1 : (e.2,e.1) ∉ acc := by
    intro hm
    have h := ha (e.2,e.1) hm
    simp_all
  have h2 : (e.2,e.1) ∉ p := by
    intro hm
    have h := hp (e.2,e.1) hm
    simp_all
  simp [h1,h2]

theorem refute_sound {U : Type} [DecidableEq U] (a : U → U → Bool)
    (hanti : ∀ u v, a u v = true → a v u = false) (groups : List (List (Pattern U)))
    (acc : Pattern U) (ha : Holds a acc) (h : refute groups acc = true)
    (hg : ∀ g ∈ groups, ∃ p ∈ g, Holds a p) : False := by
  induction groups generalizing acc with
  | nil => simp [refute] at h
  | cons g gs ih =>
    obtain ⟨p,hp,hp'⟩ := hg g (by simp)
    have hc := compatible_true a hanti acc p ha hp'
    have hr : refute gs (p ++ acc) = true := by
      simpa [hc] using (List.all_eq_true.mp h p hp)
    apply ih (p ++ acc) ?_ hr (fun g hg' => hg g (List.mem_cons_of_mem _ hg'))
    intro e he
    exact (List.mem_append.mp he).elim (hp' e) (ha e)

abbrev Group (U : Type) := List U × List (Pattern U)

theorem certificate_acyclic {n : Nat} (a : Fin n → Fin n → Bool) (near : Fin n → List (Fin n))
    (hnear : ∀ u v, a u v = true → u ∈ near v)
    (hanti : ∀ u v, a u v = true → a v u = false)
    (groups : List (Group (Fin n))) (m : Nat)
    (hcard : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = m)
    (hcover : ∀ g ∈ groups, groupCheck near g.1 g.2 = true)
    (hunsat : refute (groups.map Prod.snd) [] = true) :
    ∃ S : List (Fin n), S.Nodup ∧ S.length = m ∧ ¬ Cycle a S := by
  classical
  by_cases h : ∃ g ∈ groups, ¬ Cycle a g.1
  · obtain ⟨g,hg,hc⟩ := h
    exact ⟨g.1,(hcard g hg).1,(hcard g hg).2,hc⟩
  · exfalso
    apply refute_sound a hanti _ [] (by simp [Holds]) hunsat
    intro pats hp
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
    have hc : Cycle a g.1 := by
      by_cases hc : Cycle a g.1
      · exact hc
      · exact False.elim (h ⟨g,hg,hc⟩)
    exact group_sound a near hnear hanti g.1 g.2 (hcover g hg) hc

theorem certificate_bound {n : Nat} (a : Fin n → Fin n → Bool) (near : Fin n → List (Fin n))
    (hnear : ∀ u v, a u v = true → u ∈ near v)
    (hanti : ∀ u v, a u v = true → a v u = false)
    (groups : List (Group (Fin n))) (m : Nat)
    (hcard : ∀ g ∈ groups, g.1.Nodup ∧ g.1.length = m)
    (hcover : ∀ g ∈ groups, groupCheck near g.1 g.2 = true)
    (hunsat : refute (groups.map Prod.snd) [] = true)
    (k : Nat) (hw : Wins a k) : k + m ≤ n := by
  obtain ⟨S,hs,hl,hc⟩ := certificate_acyclic a near hnear hanti groups m hcard hcover hunsat
  by_cases h : k + m ≤ n
  · exact h
  · exact False.elim (hc (wins_cycle a S hs k hw (by omega)))

#print axioms wins_core
#print axioms core_cycle
#print axioms wins_cycle
#print axioms dfs_sound
#print axioms group_sound
#print axioms refute_sound
#print axioms certificate_acyclic
#print axioms certificate_bound
end EternalGridCycleCert1
