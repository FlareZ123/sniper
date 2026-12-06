import Std

/-! Literal finite weak cs-reconstruction via equality paths and alphabet relabeling.
The theorem applies to arbitrary codomains, all words and all coordinate permutations. -/
namespace WeakPaths45

abbrev Key := List Nat × List Nat
abbrev Vertex := Bool × Key

def words (k : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range k).flatMap (fun x => (words k m).map (fun w => x :: w))

theorem mem_words {k m : Nat} {w : List Nat} :
    w ∈ words k m ↔ w.length = m ∧ ∀ x ∈ w, x < k := by
  induction m generalizing w with
  | zero =>
    cases w <;> simp [words]
  | succ m ih =>
    cases w with
    | nil => simp [words]
    | cons x w =>
      simp only [words, List.mem_flatMap, List.mem_range, List.mem_map, List.cons.injEq,
        List.length_cons, Nat.add_right_cancel_iff, List.mem_cons]
      constructor
      · rintro ⟨a, ha, b, hb, rfl, rfl⟩
        obtain ⟨h1,h2⟩ := ih.mp hb
        exact ⟨h1, fun y hy => hy.elim (fun h => h ▸ ha) (h2 y)⟩
      · rintro ⟨h1,h2⟩
        exact ⟨x, h2 x (Or.inl rfl), w, ih.mpr ⟨h1, fun y hy => h2 y (Or.inr hy)⟩, rfl,rfl⟩

def permutations (m : Nat) : List (List Nat) := (words m m).filter (fun p => decide p.Nodup)

theorem mem_permutations {m : Nat} {p : List Nat} (hlen : p.length = m)
    (hb : ∀ i ∈ p, i < m) (hn : p.Nodup) : p ∈ permutations m := by
  simp [permutations, mem_words.mpr ⟨hlen,hb⟩, hn]

def csKey (k : Nat) (w : List Nat) : Key :=
  ((List.range k).map (fun a => w.count a), w.filter (fun a => w.count a == 1))

def double (w : List Nat) : List Nat := w ++ [w.getLastD 0]

def permute (w p : List Nat) : List Nat := p.map (fun i => w.getD i 0)

abbrev Bounded (k : Nat) (w : List Nat) := ∀ x ∈ w, x < k
abbrev BoundedMap (k : Nat) (f : Nat → Nat) := ∀ x, x < k → f x < k
abbrev InjOn (k : Nat) (f : Nat → Nat) := ∀ x y, x < k → y < k → f x = f y → x = y

theorem perm_spec {m : Nat} {p : List Nat} (h : p ∈ permutations m) :
    p.length = m ∧ Bounded m p ∧ p.Nodup := by
  obtain ⟨h1,h2⟩ := List.mem_filter.mp h
  exact ⟨(mem_words.mp h1).1, (mem_words.mp h1).2, of_decide_eq_true h2⟩

theorem count_map_inj {k a : Nat} {f : Nat → Nat} {w : List Nat}
    (hi : InjOn k f) (hw : Bounded k w) (ha : a < k) :
    (w.map f).count (f a) = w.count a := by
  rw [List.count_eq_countP, List.countP_map, List.count_eq_countP]
  apply List.countP_congr
  intro x hx
  simp only [Function.comp_apply, beq_iff_eq]
  exact ⟨fun h => hi x a (hw x hx) ha h, congrArg f⟩

theorem csKey_reverse (k : Nat) (w : List Nat) :
    csKey k w.reverse = ((csKey k w).1, (csKey k w).2.reverse) := by
  simp [csKey, List.count_reverse, List.filter_reverse]

theorem cs_eq_reverse {k : Nat} {u v : List Nat} (h : csKey k u = csKey k v) :
    csKey k u.reverse = csKey k v.reverse := by
  rw [csKey_reverse, csKey_reverse, h]

theorem cs_eq_map {k : Nat} {f : Nat → Nat} {u v : List Nat}
    (hi : InjOn k f) (hu : Bounded k u) (hv : Bounded k v)
    (h : csKey k u = csKey k v) : csKey k (u.map f) = csKey k (v.map f) := by
  have hc : ∀ a, a < k → u.count a = v.count a := by
    intro a ha
    exact List.map_inj_left.mp (congrArg Prod.fst h) a (List.mem_range.mpr ha)
  have hs : ∀ w : List Nat, Bounded k w →
      (w.map f).filter (fun a => (w.map f).count a == 1) =
        (w.filter (fun a => w.count a == 1)).map f := by
    intro w hw
    rw [List.filter_map]
    congr 1
    apply List.filter_congr
    intro a ha
    simp only [Function.comp_apply, count_map_inj hi hw (hw a ha)]
  apply Prod.ext
  · change (List.range k).map (fun a => (u.map f).count a) =
      (List.range k).map (fun a => (v.map f).count a)
    apply List.map_congr_left
    intro b hb
    by_cases hpre : ∃ a, a < k ∧ f a = b
    · obtain ⟨a,ha,rfl⟩ := hpre
      rw [count_map_inj hi hu ha, count_map_inj hi hv ha, hc a ha]
    · have hzero (w : List Nat) (hw : Bounded k w) : (w.map f).count b = 0 := by
        apply Nat.eq_zero_of_not_pos
        intro hpos
        obtain ⟨a,ha,hab⟩ := List.mem_map.mp (List.count_pos_iff.mp hpos)
        exact hpre ⟨a,hw a ha,hab⟩
      rw [hzero u hu, hzero v hv]
  · change (u.map f).filter (fun a => (u.map f).count a == 1) =
      (v.map f).filter (fun a => (v.map f).count a == 1)
    rw [hs u hu, hs v hv]
    exact congrArg (List.map f) (congrArg Prod.snd h)

theorem bounded_map {k : Nat} {f : Nat → Nat} {w : List Nat}
    (hf : BoundedMap k f) (hw : Bounded k w) : Bounded k (w.map f) := by
  intro b hb
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hb
  exact hf a (hw a ha)

theorem bounded_reverse {k : Nat} {w : List Nat} (h : Bounded k w) : Bounded k w.reverse := by
  intro a ha
  exact h a (by simpa using ha)

theorem getD_eq_of_lt {w : List Nat} {i : Nat} (h : i < w.length) : w.getD i 0 = w[i] := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h]

theorem bounded_permute {k m : Nat} {w p : List Nat} (hw : Bounded k w)
    (hl : w.length = m) (hp : Bounded m p) : Bounded k (permute w p) := by
  intro a ha
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
  have h : i < w.length := hl.symm ▸ hp i hi
  rw [getD_eq_of_lt h]
  exact hw _ (List.mem_of_getElem rfl)

theorem permute_map {m : Nat} (w p : List Nat) (f : Nat → Nat)
    (hl : w.length = m) (hp : Bounded m p) :
    permute (w.map f) p = (permute w p).map f := by
  simp only [permute, List.map_map]
  apply List.map_congr_left
  intro i hi
  have h : i < w.length := hl.symm ▸ hp i hi
  have h' : i < (w.map f).length := by simpa using h
  change (w.map f).getD i 0 = f (w.getD i 0)
  rw [getD_eq_of_lt h, getD_eq_of_lt h', List.getElem_map]

theorem double_map (w : List Nat) (f : Nat → Nat) (hne : w ≠ []) :
    double (w.map f) = (double w).map f := by
  unfold double
  rw [List.map_append]
  cases h : w.getLast? with
  | none => exact (hne (List.getLast?_eq_none_iff.mp h)).elim
  | some a => simp [List.getLastD_eq_getLast?, List.getLast?_map, h]

theorem bounded_double {k : Nat} {w : List Nat} (hk : k > 0) (hw : Bounded k w) : Bounded k (double w) := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact hw a h
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at h
    subst a
    cases h : w.getLast? with
    | none => simpa [List.getLastD_eq_getLast?, h] using hk
    | some a =>
      obtain ⟨t,ht⟩ := List.getLast?_eq_some_iff.mp h
      have ha := hw a (by simp [ht])
      simpa [List.getLastD_eq_getLast?, h] using ha

def validWord (k n : Nat) (w : List Nat) : Bool :=
  (w.length == n) && w.all (fun a => a < k)

theorem validWord_sound {k n : Nat} {w : List Nat} (h : validWord k n w = true) :
    w.length = n ∧ Bounded k w := by
  simp [validWord, List.all_eq_true] at h
  exact h

abbrev FullVertex := Bool × List Nat

def vertexEq (k : Nat) (a b : FullVertex) : Bool :=
  (a.1 == b.1) && (csKey k a.2 == csKey k b.2)

def valueV {B : Type u} (k : Nat) (F G : Key → B) (rho : Nat → Nat) (v : FullVertex) : B :=
  if v.1 then G (csKey k (v.2.map rho)) else F (csKey k (v.2.map rho))

theorem vertexEq_sound {B : Type u} {k : Nat} (F G : Key → B) {rho : Nat → Nat}
    (hi : InjOn k rho) {a b : FullVertex} (ha : Bounded k a.2) (hb : Bounded k b.2)
    (h : vertexEq k a b = true) : valueV k F G rho a = valueV k F G rho b := by
  simp [vertexEq] at h
  simp [valueV,h.1,cs_eq_map hi ha hb h.2]

def thisEnd (p : List Nat) (side : Bool) (w : List Nat) : FullVertex :=
  if side then (true,double (permute w p)) else (false,double w)

def nextEnd (p : List Nat) (side : Bool) (w : List Nat) : FullVertex := thisEnd p (!side) w

def checkPath (k n : Nat) (p : List Nat) (v t : FullVertex) : List (List Nat) → Bool
  | [] => vertexEq k v t
  | w::ws => (validWord k (n-1) w && vertexEq k v (thisEnd p v.1 w)) &&
      checkPath k n p (nextEnd p v.1 w) t ws

def EqualMinors {B : Type u} (k n : Nat) (F G : Key → B) (p : List Nat) : Prop :=
  ∀ w : List Nat, w.length = n-1 → Bounded k w →
    F (csKey k (double w)) = G (csKey k (double (permute w p)))

def WeakEqual {B : Type u} (k n : Nat) (F G : Key → B) : Prop :=
  (∀ w : List Nat, w.length = n → Bounded k w → F (csKey k w) = G (csKey k w)) ∨
  (∀ w : List Nat, w.length = n → Bounded k w → F (csKey k w.reverse) = G (csKey k w))

theorem checkPath_sound {B : Type u} {k n : Nat} (F G : Key → B) (p : List Nat)
    (hk : k > 0) (hn : n > 1) (hp : p.length = n-1) (hpb : Bounded (n-1) p)
    (hm : EqualMinors k n F G p) (rho : Nat → Nat) (hr : BoundedMap k rho) (hi : InjOn k rho)
    (v t : FullVertex) (hv : Bounded k v.2) (ht : Bounded k t.2)
    (ws : List (List Nat)) (hc : checkPath k n p v t ws = true) :
    valueV k F G rho v = valueV k F G rho t := by
  induction ws generalizing v with
  | nil => exact vertexEq_sound F G hi hv ht hc
  | cons w ws ih =>
    simp only [checkPath, Bool.and_eq_true] at hc
    obtain ⟨hl,hw⟩ := validWord_sound hc.1.1
    have hb1 := bounded_double hk hw
    have hb2 := bounded_double hk (bounded_permute hw hl hpb)
    have hb (side : Bool) : Bounded k (thisEnd p side w).2 := by
      cases side
      · simpa [thisEnd] using hb1
      · simpa [thisEnd] using hb2
    have he := hm (w.map rho) (by simpa using hl) (bounded_map hr hw)
    have hne : w ≠ [] := by intro h; simp [h] at hl; omega
    have hne' : permute w p ≠ [] := by
      intro h
      have hlen : (permute w p).length = p.length := by simp [permute]
      simp [h,hp] at hlen
      omega
    rw [permute_map w p rho hl hpb, double_map w rho hne, double_map (permute w p) rho hne'] at he
    have hed : valueV k F G rho (thisEnd p v.1 w) = valueV k F G rho (nextEnd p v.1 w) := by
      cases hs : v.1
      · simpa only [thisEnd,nextEnd,valueV,hs,Bool.not_false,Bool.false_eq_true,ite_false,ite_true] using he
      · simpa only [thisEnd,nextEnd,valueV,hs,Bool.not_true,Bool.false_eq_true,ite_false,ite_true] using he.symm
    exact (vertexEq_sound F G hi hv (hb v.1) hc.1.2).trans
      (hed.trans (ih (nextEnd p v.1 w) (hb (!v.1)) hc.2))

structure Cert where
  p : List Nat
  rev : Bool
  paths : List (List (List Nat))

def checkReps (k n : Nat) (p : List Nat) (rev : Bool) : List (List Nat) → List (List (List Nat)) → Bool
  | [], [] => true
  | r::rs, path::paths => (validWord k n r && checkPath k n p (false,if rev then r.reverse else r) (true,r) path) &&
      checkReps k n p rev rs paths
  | _, _ => false

def checkCert (k n : Nat) (rs : List (List Nat)) (c : Cert) : Bool := checkReps k n c.p c.rev rs c.paths

theorem checkReps_sound {B : Type u} {k n : Nat} (F G : Key → B) (p : List Nat)
    (hk : k > 0) (hn : n > 1) (hp : p.length = n-1) (hpb : Bounded (n-1) p)
    (hm : EqualMinors k n F G p) (rho : Nat → Nat) (hr : BoundedMap k rho) (hi : InjOn k rho)
    (rev : Bool) (rs : List (List Nat)) (paths : List (List (List Nat)))
    (hc : checkReps k n p rev rs paths = true) (r : List Nat) (hmem : r ∈ rs) :
    F (csKey k ((if rev then r.reverse else r).map rho)) = G (csKey k (r.map rho)) := by
  induction rs generalizing paths with
  | nil => simp at hmem
  | cons a rs ih =>
    cases paths with
    | nil => simp [checkReps] at hc
    | cons path paths =>
      simp only [checkReps, Bool.and_eq_true] at hc
      rcases List.mem_cons.mp hmem with h | h
      · subst r
        obtain ⟨_,hb⟩ := validWord_sound hc.1.1
        have hb' : Bounded k (if rev then a.reverse else a) := by
          cases rev
          · exact hb
          · exact bounded_reverse hb
        exact checkPath_sound F G p hk hn hp hpb hm rho hr hi
          (false,if rev then a.reverse else a) (true,a) hb' hb path hc.1.2
      · exact ih paths hc.2 h

def rename (p : List Nat) (a : Nat) : Nat := p.getD a 0

theorem rename_spec {k : Nat} {p : List Nat} (hp : p ∈ permutations k) :
    BoundedMap k (rename p) ∧ InjOn k (rename p) := by
  obtain ⟨hl,hb,hn⟩ := perm_spec hp
  constructor
  · intro a ha
    have h : a < p.length := hl.symm ▸ ha
    rw [rename,getD_eq_of_lt h]
    exact hb _ (List.mem_of_getElem rfl)
  · intro a b ha hb he
    have ha' : a < p.length := hl.symm ▸ ha
    have hb' : b < p.length := hl.symm ▸ hb
    rw [rename,rename,getD_eq_of_lt ha',getD_eq_of_lt hb'] at he
    exact hn.eq_of_getElem_eq ha' hb' he

def renamedKeys (k : Nat) (rs : List (List Nat)) : List Key :=
  rs.flatMap (fun r => (permutations k).map (fun p => csKey k (r.map (rename p))))

def coverCheck (k n : Nat) (rs : List (List Nat)) : Bool :=
  let ks := (renamedKeys k rs).eraseDups
  (words k n).all (fun w => ks.contains (csKey k w))

theorem cover_sound {k n : Nat} {rs : List (List Nat)}
    (hc : coverCheck k n rs = true) (w : List Nat) (hl : w.length = n) (hb : Bounded k w) :
    ∃ r ∈ rs, ∃ p ∈ permutations k, csKey k (r.map (rename p)) = csKey k w := by
  have h := List.all_eq_true.mp hc w (mem_words.mpr ⟨hl,hb⟩)
  obtain ⟨r,hr,h⟩ := List.mem_flatMap.mp (List.mem_eraseDups.mp (List.contains_iff_mem.mp h))
  obtain ⟨p,hp,he⟩ := List.mem_map.mp h
  exact ⟨r,hr,p,hp,he⟩

theorem certificates_sound {B : Type u} {k n : Nat} (F G : Key → B) (p : List Nat)
    (hk : k > 0) (hn : n > 1) (hp : p.length = n-1) (hpb : Bounded (n-1) p) (hpn : p.Nodup)
    (hm : EqualMinors k n F G p) (rs : List (List Nat)) (certs : List Cert)
    (hcover : coverCheck k n rs = true) (hcerts : certs.all (checkCert k n rs) = true)
    (hperms : certs.map Cert.p = permutations (n-1)) : WeakEqual k n F G := by
  have hmem : p ∈ certs.map Cert.p := by rw [hperms]; exact mem_permutations hp hpb hpn
  obtain ⟨c,hc,hcp⟩ := List.mem_map.mp hmem
  have hc' := List.all_eq_true.mp hcerts c hc
  have hclaim : ∀ w : List Nat, w.length = n → Bounded k w →
      F (csKey k (if c.rev then w.reverse else w)) = G (csKey k w) := by
    intro w hl hb
    obtain ⟨r,hr,q,hq,he⟩ := cover_sound hcover w hl hb
    obtain ⟨hqb,hqi⟩ := rename_spec hq
    have h := checkReps_sound F G c.p hk hn (hcp.symm ▸ hp) (hcp.symm ▸ hpb) (hcp.symm ▸ hm)
      (rename q) hqb hqi c.rev rs c.paths hc' r hr
    cases hrev : c.rev with
    | false => simpa [hrev, he] using h
    | true => simpa [hrev, List.map_reverse, cs_eq_reverse he, he] using h
  cases hrev : c.rev with
  | false => exact Or.inl (by simpa [hrev] using hclaim)
  | true => exact Or.inr (by simpa [hrev] using hclaim)

set_option maxHeartbeats 0
set_option maxRecDepth 100000
def reps2 : List (List Nat) := [[0,1,1,1],[0,0,1,1],[0,0,0,0]]
def cert2_0 : Cert := ⟨[0,1,2], false, [[[0,1,1]],[[0,0,1]],[[0,0,0]]]⟩
theorem cert2_0_ok : checkCert 2 4 reps2 cert2_0 = true := by decide +kernel
def cert2_1 : Cert := ⟨[0,2,1], false, [[[0,1,1]],[[0,0,1],[1,0,0],[0,1,0]],[[0,0,0]]]⟩
theorem cert2_1_ok : checkCert 2 4 reps2 cert2_1 = true := by decide +kernel
def cert2_2 : Cert := ⟨[1,0,2], false, [[[0,1,1]],[[0,0,1]],[[0,0,0]]]⟩
theorem cert2_2_ok : checkCert 2 4 reps2 cert2_2 = true := by decide +kernel
def cert2_3 : Cert := ⟨[1,2,0], false, [[[1,0,1]],[[0,0,1],[0,1,0],[1,0,0]],[[0,0,0]]]⟩
theorem cert2_3_ok : checkCert 2 4 reps2 cert2_3 = true := by decide +kernel
def cert2_4 : Cert := ⟨[2,0,1], false, [[[0,1,1]],[[0,0,1],[1,0,0],[0,1,0]],[[0,0,0]]]⟩
theorem cert2_4_ok : checkCert 2 4 reps2 cert2_4 = true := by decide +kernel
def cert2_5 : Cert := ⟨[2,1,0], false, [[[1,0,1]],[[0,0,1],[0,1,0],[1,0,0]],[[0,0,0]]]⟩
theorem cert2_5_ok : checkCert 2 4 reps2 cert2_5 = true := by decide +kernel
def certs2 : List Cert := [cert2_0,cert2_1,cert2_2,cert2_3,cert2_4,cert2_5]
theorem certs2_ok : (certs2.all (checkCert 2 4 reps2)) = true := by
  simp only [certs2, List.all_cons, List.all_nil, Bool.and_true, cert2_0_ok, cert2_1_ok, cert2_2_ok, cert2_3_ok, cert2_4_ok, cert2_5_ok]
theorem certs2_cover : (certs2.map Cert.p) = permutations 3 := by decide +kernel
def reps3 : List (List Nat) := [[0,1,2,2,2],[0,1,1,2,2],[0,1,1,1,1],[0,0,1,1,1],[0,0,0,0,0]]
def cert3_0 : Cert := ⟨[0,1,2,3], false, [[[0,1,2,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_0_ok : checkCert 3 5 reps3 cert3_0 = true := by decide +kernel
def cert3_1 : Cert := ⟨[0,1,3,2], false, [[[0,1,2,2]],[[0,1,1,2],[0,2,1,1],[0,1,2,1]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_1_ok : checkCert 3 5 reps3 cert3_1 = true := by decide +kernel
def cert3_2 : Cert := ⟨[0,2,1,3], false, [[[0,1,2,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_2_ok : checkCert 3 5 reps3 cert3_2 = true := by decide +kernel
def cert3_3 : Cert := ⟨[0,2,3,1], false, [[[0,2,1,2]],[[0,1,1,2],[0,1,2,1],[0,2,1,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_3_ok : checkCert 3 5 reps3 cert3_3 = true := by decide +kernel
def cert3_4 : Cert := ⟨[0,3,1,2], false, [[[0,1,2,2]],[[0,1,1,2],[0,2,1,1],[0,1,2,1]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_4_ok : checkCert 3 5 reps3 cert3_4 = true := by decide +kernel
def cert3_5 : Cert := ⟨[0,3,2,1], false, [[[0,2,1,2]],[[0,1,1,2],[0,1,2,1],[0,2,1,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_5_ok : checkCert 3 5 reps3 cert3_5 = true := by decide +kernel
def cert3_6 : Cert := ⟨[1,0,2,3], false, [[[0,2,1,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_6_ok : checkCert 3 5 reps3 cert3_6 = true := by decide +kernel
def cert3_7 : Cert := ⟨[1,0,3,2], false, [[[0,1,2,2],[1,2,2,0],[0,0,1,2],[1,1,0,2],[0,2,2,1]],[[1,1,0,2],[0,0,1,2],[2,2,1,0]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_7_ok : checkCert 3 5 reps3 cert3_7 = true := by decide +kernel
def cert3_8 : Cert := ⟨[1,2,0,3], false, [[[2,0,1,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_8_ok : checkCert 3 5 reps3 cert3_8 = true := by decide +kernel
def cert3_9 : Cert := ⟨[1,2,3,0], false, [[[2,0,1,2]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_9_ok : checkCert 3 5 reps3 cert3_9 = true := by decide +kernel
def cert3_10 : Cert := ⟨[1,3,0,2], false, [[[0,1,2,2],[0,2,2,1],[2,0,2,1]],[[0,1,1,2],[0,2,1,1],[0,1,2,1]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_10_ok : checkCert 3 5 reps3 cert3_10 = true := by decide +kernel
def cert3_11 : Cert := ⟨[1,3,2,0], false, [[[2,0,1,2]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_11_ok : checkCert 3 5 reps3 cert3_11 = true := by decide +kernel
def cert3_12 : Cert := ⟨[2,0,1,3], false, [[[0,1,2,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_12_ok : checkCert 3 5 reps3 cert3_12 = true := by decide +kernel
def cert3_13 : Cert := ⟨[2,0,3,1], false, [[[0,1,2,2],[2,1,0,2],[1,2,0,2]],[[0,1,1,2],[2,1,0,1],[1,2,0,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_13_ok : checkCert 3 5 reps3 cert3_13 = true := by decide +kernel
def cert3_14 : Cert := ⟨[2,1,0,3], true, [[[1,0,2,2]],[[0,1,1,2]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_14_ok : checkCert 3 5 reps3 cert3_14 = true := by decide +kernel
def cert3_15 : Cert := ⟨[2,1,3,0], false, [[[0,1,2,2],[0,2,2,1],[2,0,2,1]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_15_ok : checkCert 3 5 reps3 cert3_15 = true := by decide +kernel
def cert3_16 : Cert := ⟨[2,3,0,1], false, [[[0,1,2,2],[2,1,0,2],[1,2,0,2]],[[0,1,1,2],[0,1,2,1],[0,2,1,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_16_ok : checkCert 3 5 reps3 cert3_16 = true := by decide +kernel
def cert3_17 : Cert := ⟨[2,3,1,0], false, [[[0,1,2,2],[0,2,2,1],[2,2,0,1]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_17_ok : checkCert 3 5 reps3 cert3_17 = true := by decide +kernel
def cert3_18 : Cert := ⟨[3,0,1,2], false, [[[0,1,2,2]],[[1,1,0,2],[0,0,1,2],[2,2,1,0]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_18_ok : checkCert 3 5 reps3 cert3_18 = true := by decide +kernel
def cert3_19 : Cert := ⟨[3,0,2,1], false, [[[0,2,1,2]],[[0,1,1,2],[2,1,0,1],[1,2,0,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_19_ok : checkCert 3 5 reps3 cert3_19 = true := by decide +kernel
def cert3_20 : Cert := ⟨[3,1,0,2], false, [[[0,2,1,2],[2,2,1,0],[1,2,2,0]],[[0,1,1,2],[0,2,1,1],[0,1,2,1]],[[0,1,1,1]],[[0,0,1,1]],[[0,0,0,0]]]⟩
theorem cert3_20_ok : checkCert 3 5 reps3 cert3_20 = true := by decide +kernel
def cert3_21 : Cert := ⟨[3,1,2,0], false, [[[2,0,1,2]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_21_ok : checkCert 3 5 reps3 cert3_21 = true := by decide +kernel
def cert3_22 : Cert := ⟨[3,2,0,1], false, [[[0,1,2,2],[2,1,0,2],[1,2,0,2]],[[0,1,1,2],[0,1,2,1],[0,2,1,1]],[[0,1,1,1]],[[0,1,0,1]],[[0,0,0,0]]]⟩
theorem cert3_22_ok : checkCert 3 5 reps3 cert3_22 = true := by decide +kernel
def cert3_23 : Cert := ⟨[3,2,1,0], false, [[[0,1,2,2],[0,2,2,1],[0,1,1,2],[1,0,0,2],[2,1,2,0]],[[0,1,1,2],[1,0,0,2],[1,2,2,0]],[[1,0,1,1]],[[1,0,0,1]],[[0,0,0,0]]]⟩
theorem cert3_23_ok : checkCert 3 5 reps3 cert3_23 = true := by decide +kernel
def certs3 : List Cert := [cert3_0,cert3_1,cert3_2,cert3_3,cert3_4,cert3_5,cert3_6,cert3_7,cert3_8,cert3_9,cert3_10,cert3_11,cert3_12,cert3_13,cert3_14,cert3_15,cert3_16,cert3_17,cert3_18,cert3_19,cert3_20,cert3_21,cert3_22,cert3_23]
theorem certs3_ok : (certs3.all (checkCert 3 5 reps3)) = true := by
  simp only [certs3, List.all_cons, List.all_nil, Bool.and_true, cert3_0_ok, cert3_1_ok, cert3_2_ok, cert3_3_ok, cert3_4_ok, cert3_5_ok, cert3_6_ok, cert3_7_ok, cert3_8_ok, cert3_9_ok, cert3_10_ok, cert3_11_ok, cert3_12_ok, cert3_13_ok, cert3_14_ok, cert3_15_ok, cert3_16_ok, cert3_17_ok, cert3_18_ok, cert3_19_ok, cert3_20_ok, cert3_21_ok, cert3_22_ok, cert3_23_ok]
theorem certs3_cover : (certs3.map Cert.p) = permutations 4 := by decide +kernel
def reps4 : List (List Nat) := [[0,1,2,3,3,3],[0,1,2,2,3,3],[0,1,2,2,2,2],[0,1,1,2,2,2],[0,1,1,1,1,1],[0,0,1,1,2,2],[0,0,1,1,1,1],[0,0,0,1,1,1],[0,0,0,0,0,0]]
def cert4_0 : Cert := ⟨[0,1,2,3,4], false, [[[0,1,2,3,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_0_ok : checkCert 4 6 reps4 cert4_0 = true := by decide +kernel
def cert4_1 : Cert := ⟨[0,1,2,4,3], false, [[[0,1,2,3,3]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_1_ok : checkCert 4 6 reps4 cert4_1 = true := by decide +kernel
def cert4_2 : Cert := ⟨[0,1,3,2,4], false, [[[0,1,2,3,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_2_ok : checkCert 4 6 reps4 cert4_2 = true := by decide +kernel
def cert4_3 : Cert := ⟨[0,1,3,4,2], false, [[[0,1,3,2,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_3_ok : checkCert 4 6 reps4 cert4_3 = true := by decide +kernel
def cert4_4 : Cert := ⟨[0,1,4,2,3], false, [[[0,1,2,3,3]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_4_ok : checkCert 4 6 reps4 cert4_4 = true := by decide +kernel
def cert4_5 : Cert := ⟨[0,1,4,3,2], false, [[[0,1,3,2,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_5_ok : checkCert 4 6 reps4 cert4_5 = true := by decide +kernel
def cert4_6 : Cert := ⟨[0,2,1,3,4], false, [[[0,1,3,2,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_6_ok : checkCert 4 6 reps4 cert4_6 = true := by decide +kernel
def cert4_7 : Cert := ⟨[0,2,1,4,3], false, [[[0,1,2,3,3],[0,2,3,3,1],[0,1,1,2,3],[0,2,2,1,3],[0,1,3,3,2]],[[0,2,2,1,3],[0,1,1,2,3],[0,3,3,2,1]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_7_ok : checkCert 4 6 reps4 cert4_7 = true := by decide +kernel
def cert4_8 : Cert := ⟨[0,2,3,1,4], false, [[[0,3,1,2,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_8_ok : checkCert 4 6 reps4 cert4_8 = true := by decide +kernel
def cert4_9 : Cert := ⟨[0,2,3,4,1], false, [[[0,3,1,2,3]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_9_ok : checkCert 4 6 reps4 cert4_9 = true := by decide +kernel
def cert4_10 : Cert := ⟨[0,2,4,1,3], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,1,3,2]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_10_ok : checkCert 4 6 reps4 cert4_10 = true := by decide +kernel
def cert4_11 : Cert := ⟨[0,2,4,3,1], false, [[[0,3,1,2,3]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_11_ok : checkCert 4 6 reps4 cert4_11 = true := by decide +kernel
def cert4_12 : Cert := ⟨[0,3,1,2,4], false, [[[0,1,2,3,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_12_ok : checkCert 4 6 reps4 cert4_12 = true := by decide +kernel
def cert4_13 : Cert := ⟨[0,3,1,4,2], false, [[[0,1,2,3,3],[0,3,2,1,3],[0,2,3,1,3]],[[0,1,2,2,3],[0,3,2,1,2],[0,2,3,1,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_13_ok : checkCert 4 6 reps4 cert4_13 = true := by decide +kernel
def cert4_14 : Cert := ⟨[0,3,2,1,4], true, [[[3,2,1,0,3]],[[2,1,0,2,3]],[[2,1,0,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_14_ok : checkCert 4 6 reps4 cert4_14 = true := by decide +kernel
def cert4_15 : Cert := ⟨[0,3,2,4,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,1,3,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_15_ok : checkCert 4 6 reps4 cert4_15 = true := by decide +kernel
def cert4_16 : Cert := ⟨[0,3,4,1,2], false, [[[0,1,2,3,3],[0,3,2,1,3],[0,2,3,1,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_16_ok : checkCert 4 6 reps4 cert4_16 = true := by decide +kernel
def cert4_17 : Cert := ⟨[0,3,4,2,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,3,1,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_17_ok : checkCert 4 6 reps4 cert4_17 = true := by decide +kernel
def cert4_18 : Cert := ⟨[0,4,1,2,3], false, [[[0,1,2,3,3]],[[0,2,2,1,3],[0,1,1,2,3],[0,3,3,2,1]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_18_ok : checkCert 4 6 reps4 cert4_18 = true := by decide +kernel
def cert4_19 : Cert := ⟨[0,4,1,3,2], false, [[[0,1,3,2,3]],[[0,1,2,2,3],[0,3,2,1,2],[0,2,3,1,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_19_ok : checkCert 4 6 reps4 cert4_19 = true := by decide +kernel
def cert4_20 : Cert := ⟨[0,4,2,1,3], false, [[[0,1,3,2,3],[0,3,3,2,1],[0,2,3,3,1]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_20_ok : checkCert 4 6 reps4 cert4_20 = true := by decide +kernel
def cert4_21 : Cert := ⟨[0,4,2,3,1], false, [[[0,3,1,2,3]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_21_ok : checkCert 4 6 reps4 cert4_21 = true := by decide +kernel
def cert4_22 : Cert := ⟨[0,4,3,1,2], false, [[[0,1,2,3,3],[0,3,2,1,3],[0,2,3,1,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_22_ok : checkCert 4 6 reps4 cert4_22 = true := by decide +kernel
def cert4_23 : Cert := ⟨[0,4,3,2,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[0,2,1,1,3],[0,3,2,3,1]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_23_ok : checkCert 4 6 reps4 cert4_23 = true := by decide +kernel
def cert4_24 : Cert := ⟨[1,0,2,3,4], false, [[[0,3,1,2,3]],[[0,2,1,2,3]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_24_ok : checkCert 4 6 reps4 cert4_24 = true := by decide +kernel
def cert4_25 : Cert := ⟨[1,0,2,4,3], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,1,3,2]],[[0,1,2,2,3],[0,1,3,2,2],[0,2,1,3,2]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_25_ok : checkCert 4 6 reps4 cert4_25 = true := by decide +kernel
def cert4_26 : Cert := ⟨[1,0,3,2,4], true, [[[2,1,0,3,3],[1,3,0,2,3],[1,0,2,3,3]],[[1,0,2,2,3]],[[1,0,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_26_ok : checkCert 4 6 reps4 cert4_26 = true := by decide +kernel
def cert4_27 : Cert := ⟨[1,0,3,4,2], false, [[[0,1,3,2,3],[0,1,3,3,2],[0,3,3,1,2]],[[0,2,1,2,3],[0,1,2,1,3],[0,3,2,3,1]],[[0,2,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_27_ok : checkCert 4 6 reps4 cert4_27 = true := by decide +kernel
def cert4_28 : Cert := ⟨[1,0,4,2,3], false, [[[0,1,3,2,3],[1,3,0,2,3],[1,0,2,3,3]],[[0,1,2,2,3],[0,1,3,2,2],[0,2,1,3,2]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_28_ok : checkCert 4 6 reps4 cert4_28 = true := by decide +kernel
def cert4_29 : Cert := ⟨[1,0,4,3,2], false, [[[0,1,2,3,3],[0,1,3,2,2],[0,2,1,3,2],[0,1,2,1,3],[0,3,3,2,1]],[[0,2,1,2,3],[0,1,2,1,3],[0,3,2,3,1]],[[0,2,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_29_ok : checkCert 4 6 reps4 cert4_29 = true := by decide +kernel
def cert4_30 : Cert := ⟨[1,2,0,3,4], false, [[[3,0,1,2,3]],[[0,2,2,1,3]],[[0,2,2,1,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_30_ok : checkCert 4 6 reps4 cert4_30 = true := by decide +kernel
def cert4_31 : Cert := ⟨[1,2,0,4,3], false, [[[0,1,2,3,3],[2,1,3,3,0],[2,3,3,1,0],[3,2,0,1,3],[2,0,1,3,3]],[[0,2,2,1,3],[0,1,1,2,3],[0,3,3,2,1]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_31_ok : checkCert 4 6 reps4 cert4_31 = true := by decide +kernel
def cert4_32 : Cert := ⟨[1,2,3,0,4], false, [[[3,0,1,2,3]],[[2,0,1,2,3]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_32_ok : checkCert 4 6 reps4 cert4_32 = true := by decide +kernel
def cert4_33 : Cert := ⟨[1,2,3,4,0], true, [[[2,1,0,3,3],[2,1,3,3,0],[2,0,0,1,3],[0,1,2,2,3],[3,0,1,3,2]],[[1,0,2,2,3],[2,0,1,1,3],[2,0,3,3,1]],[[1,0,2,2,2],[2,0,1,1,2],[2,0,2,2,1]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_33_ok : checkCert 4 6 reps4 cert4_33 = true := by decide +kernel
def cert4_34 : Cert := ⟨[1,2,4,0,3], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,0,1,3,2]],[[0,1,2,2,3],[0,1,3,2,2],[2,0,1,3,2]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_34_ok : checkCert 4 6 reps4 cert4_34 = true := by decide +kernel
def cert4_35 : Cert := ⟨[1,2,4,3,0], false, [[[3,0,1,2,3]],[[0,1,2,2,3],[2,0,1,0,3],[2,3,3,1,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_35_ok : checkCert 4 6 reps4 cert4_35 = true := by decide +kernel
def cert4_36 : Cert := ⟨[1,3,0,2,4], false, [[[0,1,2,3,3],[0,3,2,1,3],[3,0,2,1,3]],[[0,2,1,2,3]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_36_ok : checkCert 4 6 reps4 cert4_36 = true := by decide +kernel
def cert4_37 : Cert := ⟨[1,3,0,4,2], false, [[[3,0,1,2,3],[0,3,1,3,2],[3,0,3,1,2]],[[0,2,1,2,3],[0,1,2,1,3],[0,3,2,3,1]],[[2,0,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_37_ok : checkCert 4 6 reps4 cert4_37 = true := by decide +kernel
def cert4_38 : Cert := ⟨[1,3,2,0,4], false, [[[0,1,2,3,3],[0,3,2,1,3],[3,0,2,1,3]],[[2,0,1,2,3]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_38_ok : checkCert 4 6 reps4 cert4_38 = true := by decide +kernel
def cert4_39 : Cert := ⟨[1,3,2,4,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,0,1,3,2]],[[0,1,2,2,3],[0,1,2,3,2],[2,0,1,3,2],[2,2,3,0,1],[3,0,2,2,1]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_39_ok : checkCert 4 6 reps4 cert4_39 = true := by decide +kernel
def cert4_40 : Cert := ⟨[1,3,4,0,2], false, [[[0,1,3,2,3],[0,1,3,3,2],[3,0,3,1,2]],[[0,1,2,2,3],[2,1,2,3,0],[1,2,3,2,0]],[[2,0,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_40_ok : checkCert 4 6 reps4 cert4_40 = true := by decide +kernel
def cert4_41 : Cert := ⟨[1,3,4,2,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,0,3,1,2]],[[0,1,2,2,3],[2,0,0,1,3],[2,3,1,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_41_ok : checkCert 4 6 reps4 cert4_41 = true := by decide +kernel
def cert4_42 : Cert := ⟨[1,4,0,2,3], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,0,2,3,1]],[[0,2,1,2,3],[1,3,2,2,0],[1,2,2,3,0]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_42_ok : checkCert 4 6 reps4 cert4_42 = true := by decide +kernel
def cert4_43 : Cert := ⟨[1,4,0,3,2], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,0,3,2,1]],[[0,2,1,2,3],[0,1,2,1,3],[3,0,2,3,1]],[[0,2,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_43_ok : checkCert 4 6 reps4 cert4_43 = true := by decide +kernel
def cert4_44 : Cert := ⟨[1,4,2,0,3], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,0,2,3,1]],[[0,1,2,2,3],[0,1,3,2,2],[2,0,1,3,2]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_44_ok : checkCert 4 6 reps4 cert4_44 = true := by decide +kernel
def cert4_45 : Cert := ⟨[1,4,2,3,0], false, [[[3,0,1,2,3]],[[0,1,2,2,3],[2,1,0,0,3],[2,3,1,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_45_ok : checkCert 4 6 reps4 cert4_45 = true := by decide +kernel
def cert4_46 : Cert := ⟨[1,4,3,0,2], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,0,3,2,1]],[[0,1,2,2,3],[0,2,2,3,1],[2,0,3,2,1]],[[2,0,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_46_ok : checkCert 4 6 reps4 cert4_46 = true := by decide +kernel
def cert4_47 : Cert := ⟨[1,4,3,2,0], false, [[[0,1,2,3,3],[0,3,2,1,3],[3,0,2,1,3]],[[0,1,2,2,3],[2,1,0,0,3],[2,3,1,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_47_ok : checkCert 4 6 reps4 cert4_47 = true := by decide +kernel
def cert4_48 : Cert := ⟨[2,0,1,3,4], false, [[[0,1,3,2,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_48_ok : checkCert 4 6 reps4 cert4_48 = true := by decide +kernel
def cert4_49 : Cert := ⟨[2,0,1,4,3], false, [[[0,1,2,3,3],[0,3,2,3,1],[0,1,1,2,3],[0,2,2,1,3],[0,1,3,3,2]],[[0,2,2,1,3],[0,1,1,2,3],[0,3,3,2,1]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_49_ok : checkCert 4 6 reps4 cert4_49 = true := by decide +kernel
def cert4_50 : Cert := ⟨[2,0,3,1,4], false, [[[0,1,2,3,3],[0,3,2,1,3],[0,2,3,1,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_50_ok : checkCert 4 6 reps4 cert4_50 = true := by decide +kernel
def cert4_51 : Cert := ⟨[2,0,3,4,1], false, [[[0,1,3,2,3],[0,1,3,3,2],[0,3,3,1,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,2,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_51_ok : checkCert 4 6 reps4 cert4_51 = true := by decide +kernel
def cert4_52 : Cert := ⟨[2,0,4,1,3], false, [[[0,1,2,3,3],[0,3,2,3,1],[0,2,3,3,1]],[[0,2,1,2,3],[1,3,2,2,0],[2,1,2,3,0]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_52_ok : checkCert 4 6 reps4 cert4_52 = true := by decide +kernel
def cert4_53 : Cert := ⟨[2,0,4,3,1], false, [[[0,1,2,3,3],[3,1,3,0,2],[1,3,0,3,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,2,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_53_ok : checkCert 4 6 reps4 cert4_53 = true := by decide +kernel
def cert4_54 : Cert := ⟨[2,1,0,3,4], true, [[[2,1,0,3,3]],[[1,0,2,2,3]],[[1,0,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_54_ok : checkCert 4 6 reps4 cert4_54 = true := by decide +kernel
def cert4_55 : Cert := ⟨[2,1,0,4,3], false, [[[0,1,2,3,3],[1,2,3,3,0],[0,0,1,2,3],[1,2,2,0,3],[1,0,3,3,2]],[[0,2,2,1,3],[0,1,1,2,3],[0,3,3,2,1]],[[0,2,2,1,2],[0,1,1,2,2],[0,2,2,2,1]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_55_ok : checkCert 4 6 reps4 cert4_55 = true := by decide +kernel
def cert4_56 : Cert := ⟨[2,1,3,0,4], false, [[[0,1,3,2,3],[3,2,1,0,3],[2,1,0,3,3]],[[2,0,2,1,3]],[[2,0,2,1,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_56_ok : checkCert 4 6 reps4 cert4_56 = true := by decide +kernel
def cert4_57 : Cert := ⟨[2,1,3,4,0], false, [[[0,1,3,2,3],[0,1,3,3,2],[3,0,3,1,2]],[[0,1,2,2,3],[0,3,1,2,2],[2,0,3,1,2],[2,2,3,0,1],[3,0,2,2,1]],[[2,0,2,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_57_ok : checkCert 4 6 reps4 cert4_57 = true := by decide +kernel
def cert4_58 : Cert := ⟨[2,1,4,0,3], false, [[[0,1,2,3,3],[3,1,2,3,0],[0,0,1,2,3],[2,1,2,0,3],[3,1,0,3,2]],[[0,2,2,1,3],[0,1,1,2,3],[3,0,3,2,1]],[[0,1,2,2,2],[0,2,2,2,1],[2,0,2,2,1]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_58_ok : checkCert 4 6 reps4 cert4_58 = true := by decide +kernel
def cert4_59 : Cert := ⟨[2,1,4,3,0], false, [[[0,1,2,3,3],[0,2,3,3,1],[3,0,3,2,1]],[[0,1,2,2,3],[2,0,1,0,3],[2,3,3,1,0]],[[2,0,2,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_59_ok : checkCert 4 6 reps4 cert4_59 = true := by decide +kernel
def cert4_60 : Cert := ⟨[2,3,0,1,4], false, [[[0,1,2,3,3],[1,3,2,0,3],[1,2,0,3,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_60_ok : checkCert 4 6 reps4 cert4_60 = true := by decide +kernel
def cert4_61 : Cert := ⟨[2,3,0,4,1], false, [[[3,0,1,2,3],[1,0,3,3,2],[1,3,0,3,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[2,2,0,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_61_ok : checkCert 4 6 reps4 cert4_61 = true := by decide +kernel
def cert4_62 : Cert := ⟨[2,3,1,0,4], true, [[[2,1,0,3,3]],[[1,0,2,2,3]],[[1,0,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_62_ok : checkCert 4 6 reps4 cert4_62 = true := by decide +kernel
def cert4_63 : Cert := ⟨[2,3,1,4,0], false, [[[0,3,1,2,3],[0,1,3,3,2],[3,3,0,1,2]],[[2,0,1,2,3],[2,3,1,0,2],[3,1,0,2,2]],[[2,2,0,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_63_ok : checkCert 4 6 reps4 cert4_63 = true := by decide +kernel
def cert4_64 : Cert := ⟨[2,3,4,0,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,3,0,1,2]],[[0,1,2,2,3],[2,1,2,3,0],[1,3,2,2,0]],[[2,2,0,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_64_ok : checkCert 4 6 reps4 cert4_64 = true := by decide +kernel
def cert4_65 : Cert := ⟨[2,3,4,1,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,3,0,1,2]],[[0,1,2,2,3],[2,1,0,0,3],[2,1,3,3,0]],[[2,2,0,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_65_ok : checkCert 4 6 reps4 cert4_65 = true := by decide +kernel
def cert4_66 : Cert := ⟨[2,4,0,1,3], false, [[[0,1,2,3,3],[1,3,2,3,0],[1,2,3,3,0]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_66_ok : checkCert 4 6 reps4 cert4_66 = true := by decide +kernel
def cert4_67 : Cert := ⟨[2,4,0,3,1], false, [[[0,1,2,3,3],[3,1,2,3,0],[1,3,3,2,0]],[[0,1,2,2,3],[1,2,1,0,3],[3,2,0,3,1]],[[0,2,2,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_67_ok : checkCert 4 6 reps4 cert4_67 = true := by decide +kernel
def cert4_68 : Cert := ⟨[2,4,1,0,3], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,3,1,2],[3,3,2,1,0],[2,1,3,3,0]],[[0,1,2,2,3],[0,2,3,2,1],[2,2,0,3,1]],[[0,1,2,2,2],[0,2,2,2,1],[2,2,0,2,1]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_68_ok : checkCert 4 6 reps4 cert4_68 = true := by decide +kernel
def cert4_69 : Cert := ⟨[2,4,1,3,0], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,3,0,2,1]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,0,2,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_69_ok : checkCert 4 6 reps4 cert4_69 = true := by decide +kernel
def cert4_70 : Cert := ⟨[2,4,3,0,1], false, [[[0,3,1,2,3],[0,3,3,2,1],[3,3,0,2,1]],[[0,1,2,2,3],[1,2,1,0,3],[3,2,0,3,1]],[[2,2,0,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_70_ok : checkCert 4 6 reps4 cert4_70 = true := by decide +kernel
def cert4_71 : Cert := ⟨[2,4,3,1,0], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,3,0,2,1]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,2,0,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_71_ok : checkCert 4 6 reps4 cert4_71 = true := by decide +kernel
def cert4_72 : Cert := ⟨[3,0,1,2,4], false, [[[0,1,2,3,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_72_ok : checkCert 4 6 reps4 cert4_72 = true := by decide +kernel
def cert4_73 : Cert := ⟨[3,0,1,4,2], false, [[[0,1,2,3,3],[1,3,2,0,3],[1,2,3,0,3]],[[0,1,2,2,3],[1,3,2,0,2],[1,2,3,0,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_73_ok : checkCert 4 6 reps4 cert4_73 = true := by decide +kernel
def cert4_74 : Cert := ⟨[3,0,2,1,4], false, [[[0,1,2,3,3],[2,1,3,0,3],[3,2,1,0,3]],[[0,1,2,2,3]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_74_ok : checkCert 4 6 reps4 cert4_74 = true := by decide +kernel
def cert4_75 : Cert := ⟨[3,0,2,4,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,3,1,3,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_75_ok : checkCert 4 6 reps4 cert4_75 = true := by decide +kernel
def cert4_76 : Cert := ⟨[3,0,4,1,2], false, [[[0,1,2,3,3],[0,3,2,3,1],[0,2,3,3,1]],[[0,1,2,2,3],[3,2,2,0,1],[2,2,3,0,1]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_76_ok : checkCert 4 6 reps4 cert4_76 = true := by decide +kernel
def cert4_77 : Cert := ⟨[3,0,4,2,1], false, [[[0,1,2,3,3],[3,1,2,0,3],[1,3,2,0,3]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_77_ok : checkCert 4 6 reps4 cert4_77 = true := by decide +kernel
def cert4_78 : Cert := ⟨[3,1,0,2,4], false, [[[0,1,3,2,3],[1,2,0,3,3],[1,3,2,0,3]],[[0,2,1,2,3]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_78_ok : checkCert 4 6 reps4 cert4_78 = true := by decide +kernel
def cert4_79 : Cert := ⟨[3,1,0,4,2], false, [[[0,1,2,3,3],[1,2,3,2,0],[0,1,3,0,2],[1,3,0,3,2],[1,0,3,3,2]],[[0,2,1,2,3],[0,1,2,1,3],[0,3,2,3,1]],[[0,2,1,2,2],[0,1,2,1,2],[0,2,2,2,1]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_79_ok : checkCert 4 6 reps4 cert4_79 = true := by decide +kernel
def cert4_80 : Cert := ⟨[3,1,2,0,4], false, [[[0,1,2,3,3],[3,2,0,1,3],[2,0,1,3,3]],[[2,0,1,2,3]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_80_ok : checkCert 4 6 reps4 cert4_80 = true := by decide +kernel
def cert4_81 : Cert := ⟨[3,1,2,4,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[3,0,1,3,2]],[[0,1,2,2,3],[0,1,3,2,2],[2,0,1,3,2],[2,3,0,2,1],[3,0,2,2,1]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_81_ok : checkCert 4 6 reps4 cert4_81 = true := by decide +kernel
def cert4_82 : Cert := ⟨[3,1,4,0,2], false, [[[0,1,2,3,3],[0,2,3,2,1],[1,0,3,1,2],[2,3,1,0,3],[2,1,3,0,3]],[[0,2,1,2,3],[0,1,2,1,3],[3,0,2,3,1]],[[0,1,2,2,2],[0,2,2,2,1],[2,0,2,2,1]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_82_ok : checkCert 4 6 reps4 cert4_82 = true := by decide +kernel
def cert4_83 : Cert := ⟨[3,1,4,2,0], false, [[[0,1,2,3,3],[0,3,2,3,1],[3,0,2,3,1]],[[0,1,2,2,3],[2,0,0,1,3],[2,3,1,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_83_ok : checkCert 4 6 reps4 cert4_83 = true := by decide +kernel
def cert4_84 : Cert := ⟨[3,2,0,1,4], true, [[[2,3,1,0,3]],[[1,2,0,2,3]],[[1,2,0,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_84_ok : checkCert 4 6 reps4 cert4_84 = true := by decide +kernel
def cert4_85 : Cert := ⟨[3,2,0,4,1], false, [[[0,1,2,3,3],[2,1,3,3,0],[0,2,0,1,3],[1,0,2,2,3],[1,3,0,3,2]],[[0,1,2,2,3],[0,2,1,1,3],[0,2,3,3,1]],[[0,1,2,2,2],[0,2,1,1,2],[0,2,2,2,1]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_85_ok : checkCert 4 6 reps4 cert4_85 = true := by decide +kernel
def cert4_86 : Cert := ⟨[3,2,1,0,4], true, [[[2,1,0,3,3]],[[1,0,2,2,3]],[[1,0,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_86_ok : checkCert 4 6 reps4 cert4_86 = true := by decide +kernel
def cert4_87 : Cert := ⟨[3,2,1,4,0], true, [[[3,2,1,0,3]],[[1,0,2,2,3],[2,0,1,1,3],[2,0,3,3,1]],[[2,1,0,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_87_ok : checkCert 4 6 reps4 cert4_87 = true := by decide +kernel
def cert4_88 : Cert := ⟨[3,2,4,0,1], false, [[[3,0,1,2,3],[1,0,3,3,2],[3,3,1,0,2]],[[0,1,2,2,3],[2,1,2,3,0],[1,3,2,2,0]],[[0,1,2,2,2],[0,2,1,1,2],[2,2,0,2,1]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_88_ok : checkCert 4 6 reps4 cert4_88 = true := by decide +kernel
def cert4_89 : Cert := ⟨[3,2,4,1,0], false, [[[0,1,2,3,3],[3,0,0,2,1],[3,1,1,2,0],[1,0,3,3,2],[3,3,1,0,2]],[[0,1,2,2,3],[2,1,0,0,3],[2,1,3,3,0]],[[0,1,2,2,2],[0,2,2,2,1],[2,2,0,2,1]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_89_ok : checkCert 4 6 reps4 cert4_89 = true := by decide +kernel
def cert4_90 : Cert := ⟨[3,4,0,1,2], false, [[[0,1,2,3,3],[1,3,2,0,3],[1,2,3,0,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_90_ok : checkCert 4 6 reps4 cert4_90 = true := by decide +kernel
def cert4_91 : Cert := ⟨[3,4,0,2,1], false, [[[0,1,2,3,3],[3,1,2,0,3],[1,3,2,0,3]],[[0,1,2,2,3],[1,2,0,1,3],[3,2,3,0,1]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_91_ok : checkCert 4 6 reps4 cert4_91 = true := by decide +kernel
def cert4_92 : Cert := ⟨[3,4,1,0,2], false, [[[0,1,2,3,3],[3,3,2,1,0],[2,1,3,3,0]],[[0,2,1,2,3],[2,2,1,3,0],[1,2,3,2,0]],[[0,1,2,2,2],[0,2,2,2,1],[2,2,2,0,1]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_92_ok : checkCert 4 6 reps4 cert4_92 = true := by decide +kernel
def cert4_93 : Cert := ⟨[3,4,1,2,0], false, [[[3,0,1,2,3],[3,1,3,2,0],[3,1,2,3,0]],[[0,1,2,2,3],[2,0,1,0,3],[2,1,3,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_93_ok : checkCert 4 6 reps4 cert4_93 = true := by decide +kernel
def cert4_94 : Cert := ⟨[3,4,2,0,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[1,2,0,1,3],[2,3,3,0,1]],[[0,1,2,2,3],[1,2,0,1,3],[3,2,3,0,1]],[[0,1,2,2,2],[0,2,1,1,2],[2,2,2,0,1]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_94_ok : checkCert 4 6 reps4 cert4_94 = true := by decide +kernel
def cert4_95 : Cert := ⟨[3,4,2,1,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[2,0,1,0,3],[3,2,1,3,0]],[[0,1,2,2,3],[2,0,1,0,3],[2,1,3,3,0]],[[0,1,2,2,2],[0,2,2,2,1],[2,2,2,0,1]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_95_ok : checkCert 4 6 reps4 cert4_95 = true := by decide +kernel
def cert4_96 : Cert := ⟨[4,0,1,2,3], true, [[[2,1,0,3,3],[1,0,3,3,2],[1,2,2,0,3],[0,0,1,2,3],[1,2,3,3,0]],[[1,2,2,0,3],[0,0,1,2,3],[1,3,3,2,0]],[[1,2,2,0,2],[0,0,1,2,2],[1,2,2,2,0]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_96_ok : checkCert 4 6 reps4 cert4_96 = true := by decide +kernel
def cert4_97 : Cert := ⟨[4,0,1,3,2], false, [[[0,1,3,2,3]],[[2,2,0,1,3],[0,0,2,1,3],[3,3,2,1,0]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_97_ok : checkCert 4 6 reps4 cert4_97 = true := by decide +kernel
def cert4_98 : Cert := ⟨[4,0,2,1,3], false, [[[0,1,2,3,3],[2,1,3,3,0],[3,2,1,3,0]],[[0,1,2,2,3],[2,1,0,2,3],[1,2,2,0,3],[0,0,1,2,3],[1,3,3,2,0]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_98_ok : checkCert 4 6 reps4 cert4_98 = true := by decide +kernel
def cert4_99 : Cert := ⟨[4,0,2,3,1], false, [[[0,3,1,2,3]],[[0,2,1,2,3],[3,2,0,1,2],[2,3,0,1,2]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_99_ok : checkCert 4 6 reps4 cert4_99 = true := by decide +kernel
def cert4_100 : Cert := ⟨[4,0,3,1,2], false, [[[0,1,2,3,3],[0,3,2,1,3],[0,2,3,1,3]],[[0,2,1,2,3],[2,0,1,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_100_ok : checkCert 4 6 reps4 cert4_100 = true := by decide +kernel
def cert4_101 : Cert := ⟨[4,0,3,2,1], false, [[[0,1,2,3,3],[2,1,3,3,0],[3,3,2,1,0]],[[0,1,2,2,3],[3,1,0,2,2],[2,3,1,0,2]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_101_ok : checkCert 4 6 reps4 cert4_101 = true := by decide +kernel
def cert4_102 : Cert := ⟨[4,1,0,2,3], false, [[[0,1,3,2,3],[1,3,0,2,3],[1,0,2,3,3]],[[0,1,2,2,3],[1,2,0,2,3],[1,2,2,0,3],[0,0,1,2,3],[1,3,3,2,0]],[[0,2,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_102_ok : checkCert 4 6 reps4 cert4_102 = true := by decide +kernel
def cert4_103 : Cert := ⟨[4,1,0,3,2], false, [[[0,3,1,2,3],[2,3,1,3,0],[2,1,3,3,0]],[[0,2,1,2,3],[0,3,1,2,2],[0,2,3,1,2]],[[0,2,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_103_ok : checkCert 4 6 reps4 cert4_103 = true := by decide +kernel
def cert4_104 : Cert := ⟨[4,1,2,0,3], false, [[[3,0,1,2,3],[1,3,3,2,0],[3,1,2,3,0]],[[0,1,2,2,3],[2,1,0,2,3],[1,2,2,0,3],[0,0,1,2,3],[1,3,3,2,0]],[[2,0,1,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_104_ok : checkCert 4 6 reps4 cert4_104 = true := by decide +kernel
def cert4_105 : Cert := ⟨[4,1,2,3,0], false, [[[3,0,1,2,3]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_105_ok : checkCert 4 6 reps4 cert4_105 = true := by decide +kernel
def cert4_106 : Cert := ⟨[4,1,3,0,2], false, [[[3,0,1,2,3],[2,0,1,3,3],[2,0,3,1,3]],[[0,1,2,2,3],[0,3,2,1,2],[2,0,3,1,2]],[[2,0,2,1,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_106_ok : checkCert 4 6 reps4 cert4_106 = true := by decide +kernel
def cert4_107 : Cert := ⟨[4,1,3,2,0], false, [[[0,1,2,3,3],[0,3,2,1,3],[3,0,2,1,3]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_107_ok : checkCert 4 6 reps4 cert4_107 = true := by decide +kernel
def cert4_108 : Cert := ⟨[4,2,0,1,3], false, [[[0,1,3,2,3],[1,3,3,2,0],[1,2,3,3,0]],[[0,1,2,2,3],[0,1,3,2,2],[0,1,2,3,2]],[[0,1,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_108_ok : checkCert 4 6 reps4 cert4_108 = true := by decide +kernel
def cert4_109 : Cert := ⟨[4,2,0,3,1], false, [[[0,1,3,2,3],[2,1,3,3,0],[2,3,1,3,0]],[[0,1,2,2,3],[2,1,3,0,2],[1,3,0,2,2]],[[0,2,2,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_109_ok : checkCert 4 6 reps4 cert4_109 = true := by decide +kernel
def cert4_110 : Cert := ⟨[4,2,1,0,3], true, [[[2,1,0,3,3]],[[1,0,2,2,3],[1,0,3,2,2],[1,0,2,3,2]],[[1,0,2,2,2]],[[0,1,1,2,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,2,1,1],[0,0,1,2,1]],[[0,0,1,1,1]],[[0,0,0,1,1]],[[0,0,0,0,0]]]⟩
theorem cert4_110_ok : checkCert 4 6 reps4 cert4_110 = true := by decide +kernel
def cert4_111 : Cert := ⟨[4,2,1,3,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[2,0,0,1,3],[3,2,1,3,0]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,0,2,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_111_ok : checkCert 4 6 reps4 cert4_111 = true := by decide +kernel
def cert4_112 : Cert := ⟨[4,2,3,0,1], false, [[[3,0,1,2,3],[2,0,1,3,3],[2,3,0,1,3]],[[0,1,2,2,3],[2,1,3,0,2],[1,3,0,2,2]],[[2,2,0,1,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_112_ok : checkCert 4 6 reps4 cert4_112 = true := by decide +kernel
def cert4_113 : Cert := ⟨[4,2,3,1,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[2,0,0,1,3],[3,2,1,3,0]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,2,0,1,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_113_ok : checkCert 4 6 reps4 cert4_113 = true := by decide +kernel
def cert4_114 : Cert := ⟨[4,3,0,1,2], false, [[[0,1,2,3,3],[1,3,2,0,3],[1,2,3,0,3]],[[0,1,2,2,3],[0,1,2,3,2],[0,1,3,2,2]],[[0,1,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_114_ok : checkCert 4 6 reps4 cert4_114 = true := by decide +kernel
def cert4_115 : Cert := ⟨[4,3,0,2,1], false, [[[0,1,2,3,3],[2,1,3,3,0],[2,3,3,1,0]],[[0,1,2,2,3],[3,1,0,2,2],[2,3,1,0,2]],[[0,2,1,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_115_ok : checkCert 4 6 reps4 cert4_115 = true := by decide +kernel
def cert4_116 : Cert := ⟨[4,3,1,0,2], false, [[[0,1,2,3,3],[0,3,2,3,1],[1,1,0,2,3],[0,2,1,0,3],[2,1,3,3,0]],[[2,2,0,1,3],[0,0,2,1,3],[3,3,2,1,0]],[[0,2,1,2,2],[2,2,1,0,2],[1,0,2,2,2]],[[0,1,2,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,0,2,1,1]],[[0,0,1,1,1]],[[0,0,1,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_116_ok : checkCert 4 6 reps4 cert4_116 = true := by decide +kernel
def cert4_117 : Cert := ⟨[4,3,1,2,0], false, [[[0,1,2,3,3],[0,2,3,3,1],[0,1,1,2,3],[1,0,0,2,3],[3,1,2,3,0]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[2,0,1,2,2]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_117_ok : checkCert 4 6 reps4 cert4_117 = true := by decide +kernel
def cert4_118 : Cert := ⟨[4,3,2,0,1], false, [[[0,1,2,3,3],[0,1,3,3,2],[2,0,1,2,3],[0,2,0,1,3],[2,3,1,3,0]],[[2,0,1,2,3],[0,2,0,1,3],[3,2,1,3,0]],[[0,1,2,2,2],[2,1,0,2,2],[1,2,0,2,2]],[[0,2,1,1,2]],[[0,1,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[0,2,0,1,1]],[[0,1,0,1,1]],[[0,1,0,0,1]],[[0,0,0,0,0]]]⟩
theorem cert4_118_ok : checkCert 4 6 reps4 cert4_118 = true := by decide +kernel
def cert4_119 : Cert := ⟨[4,3,2,1,0], false, [[[0,1,2,3,3],[0,1,3,3,2],[0,1,2,2,3],[2,0,0,1,3],[3,2,1,3,0]],[[0,1,2,2,3],[2,0,0,1,3],[2,1,3,3,0]],[[0,1,2,2,2],[2,0,0,1,2],[2,1,2,2,0]],[[2,0,1,1,2]],[[1,0,1,1,1]],[[0,0,1,1,2],[0,0,1,2,1],[2,0,0,1,1]],[[1,0,0,1,1]],[[0,1,1,1,0]],[[0,0,0,0,0]]]⟩
theorem cert4_119_ok : checkCert 4 6 reps4 cert4_119 = true := by decide +kernel
def certs4 : List Cert := [cert4_0,cert4_1,cert4_2,cert4_3,cert4_4,cert4_5,cert4_6,cert4_7,cert4_8,cert4_9,cert4_10,cert4_11,cert4_12,cert4_13,cert4_14,cert4_15,cert4_16,cert4_17,cert4_18,cert4_19,cert4_20,cert4_21,cert4_22,cert4_23,cert4_24,cert4_25,cert4_26,cert4_27,cert4_28,cert4_29,cert4_30,cert4_31,cert4_32,cert4_33,cert4_34,cert4_35,cert4_36,cert4_37,cert4_38,cert4_39,cert4_40,cert4_41,cert4_42,cert4_43,cert4_44,cert4_45,cert4_46,cert4_47,cert4_48,cert4_49,cert4_50,cert4_51,cert4_52,cert4_53,cert4_54,cert4_55,cert4_56,cert4_57,cert4_58,cert4_59,cert4_60,cert4_61,cert4_62,cert4_63,cert4_64,cert4_65,cert4_66,cert4_67,cert4_68,cert4_69,cert4_70,cert4_71,cert4_72,cert4_73,cert4_74,cert4_75,cert4_76,cert4_77,cert4_78,cert4_79,cert4_80,cert4_81,cert4_82,cert4_83,cert4_84,cert4_85,cert4_86,cert4_87,cert4_88,cert4_89,cert4_90,cert4_91,cert4_92,cert4_93,cert4_94,cert4_95,cert4_96,cert4_97,cert4_98,cert4_99,cert4_100,cert4_101,cert4_102,cert4_103,cert4_104,cert4_105,cert4_106,cert4_107,cert4_108,cert4_109,cert4_110,cert4_111,cert4_112,cert4_113,cert4_114,cert4_115,cert4_116,cert4_117,cert4_118,cert4_119]
theorem certs4_ok : (certs4.all (checkCert 4 6 reps4)) = true := by
  simp only [certs4, List.all_cons, List.all_nil, Bool.and_true, cert4_0_ok, cert4_1_ok, cert4_2_ok, cert4_3_ok, cert4_4_ok, cert4_5_ok, cert4_6_ok, cert4_7_ok, cert4_8_ok, cert4_9_ok, cert4_10_ok, cert4_11_ok, cert4_12_ok, cert4_13_ok, cert4_14_ok, cert4_15_ok, cert4_16_ok, cert4_17_ok, cert4_18_ok, cert4_19_ok, cert4_20_ok, cert4_21_ok, cert4_22_ok, cert4_23_ok, cert4_24_ok, cert4_25_ok, cert4_26_ok, cert4_27_ok, cert4_28_ok, cert4_29_ok, cert4_30_ok, cert4_31_ok, cert4_32_ok, cert4_33_ok, cert4_34_ok, cert4_35_ok, cert4_36_ok, cert4_37_ok, cert4_38_ok, cert4_39_ok, cert4_40_ok, cert4_41_ok, cert4_42_ok, cert4_43_ok, cert4_44_ok, cert4_45_ok, cert4_46_ok, cert4_47_ok, cert4_48_ok, cert4_49_ok, cert4_50_ok, cert4_51_ok, cert4_52_ok, cert4_53_ok, cert4_54_ok, cert4_55_ok, cert4_56_ok, cert4_57_ok, cert4_58_ok, cert4_59_ok, cert4_60_ok, cert4_61_ok, cert4_62_ok, cert4_63_ok, cert4_64_ok, cert4_65_ok, cert4_66_ok, cert4_67_ok, cert4_68_ok, cert4_69_ok, cert4_70_ok, cert4_71_ok, cert4_72_ok, cert4_73_ok, cert4_74_ok, cert4_75_ok, cert4_76_ok, cert4_77_ok, cert4_78_ok, cert4_79_ok, cert4_80_ok, cert4_81_ok, cert4_82_ok, cert4_83_ok, cert4_84_ok, cert4_85_ok, cert4_86_ok, cert4_87_ok, cert4_88_ok, cert4_89_ok, cert4_90_ok, cert4_91_ok, cert4_92_ok, cert4_93_ok, cert4_94_ok, cert4_95_ok, cert4_96_ok, cert4_97_ok, cert4_98_ok, cert4_99_ok, cert4_100_ok, cert4_101_ok, cert4_102_ok, cert4_103_ok, cert4_104_ok, cert4_105_ok, cert4_106_ok, cert4_107_ok, cert4_108_ok, cert4_109_ok, cert4_110_ok, cert4_111_ok, cert4_112_ok, cert4_113_ok, cert4_114_ok, cert4_115_ok, cert4_116_ok, cert4_117_ok, cert4_118_ok, cert4_119_ok]
theorem certs4_cover : (certs4.map Cert.p) = permutations 5 := by decide +kernel

theorem cover2 : coverCheck 2 4 reps2 = true := by decide +kernel
-- Individual cover subcomputations are added below.

def coverChunk (k rest : Nat) (ks : List Key) (pre : List Nat) : Bool :=
  (words k rest).all (fun w => ks.contains (csKey k (pre ++ w)))

theorem cover_chunks (k n m : Nat) (rs : List (List Nat)) (ks : List Key)
    (hm : m ≤ n) (hks : (renamedKeys k rs).eraseDups = ks)
    (hc : (words k m).all (coverChunk k (n-m) ks) = true) : coverCheck k n rs = true := by
  unfold coverCheck
  rw [hks]
  apply List.all_eq_true.mpr
  intro w hw
  obtain ⟨hl,hb⟩ := mem_words.mp hw
  have hpre : w.take m ∈ words k m := by
    apply mem_words.mpr
    constructor
    · simp [hl, Nat.min_eq_left hm]
    · intro a ha
      exact hb a (List.mem_of_mem_take ha)
  have hsuf : w.drop m ∈ words k (n-m) := by
    apply mem_words.mpr
    constructor
    · simp [hl]
    · intro a ha
      exact hb a (List.mem_of_mem_drop ha)
  have h := List.all_eq_true.mp (List.all_eq_true.mp hc _ hpre) _ hsuf
  simpa [List.take_append_drop] using h

def keys3 : List Key := [([1,1,3],[0,1]),([1,3,1],[0,2]),([1,1,3],[1,0]),([3,1,1],[1,2]),([1,3,1],[2,0]),([3,1,1],[2,1]),([1,2,2],[0]),([2,1,2],[1]),([2,2,1],[2]),([1,4,0],[0]),([1,0,4],[0]),([4,1,0],[1]),([0,1,4],[1]),([4,0,1],[2]),([0,4,1],[2]),([2,3,0],[]),([2,0,3],[]),([3,2,0],[]),([0,2,3],[]),([3,0,2],[]),([0,3,2],[]),([5,0,0],[]),([0,5,0],[]),([0,0,5],[])]
theorem keys3_eq : (renamedKeys 3 reps3).eraseDups = keys3 := by decide +kernel
theorem coverage3_0 : coverChunk 3 3 keys3 [0,0] = true := by decide +kernel
theorem coverage3_1 : coverChunk 3 3 keys3 [0,1] = true := by decide +kernel
theorem coverage3_2 : coverChunk 3 3 keys3 [0,2] = true := by decide +kernel
theorem coverage3_3 : coverChunk 3 3 keys3 [1,0] = true := by decide +kernel
theorem coverage3_4 : coverChunk 3 3 keys3 [1,1] = true := by decide +kernel
theorem coverage3_5 : coverChunk 3 3 keys3 [1,2] = true := by decide +kernel
theorem coverage3_6 : coverChunk 3 3 keys3 [2,0] = true := by decide +kernel
theorem coverage3_7 : coverChunk 3 3 keys3 [2,1] = true := by decide +kernel
theorem coverage3_8 : coverChunk 3 3 keys3 [2,2] = true := by decide +kernel
def prefixes3 : List (List Nat) := [[0,0],[0,1],[0,2],[1,0],[1,1],[1,2],[2,0],[2,1],[2,2]]
theorem prefixes3_eq : words 3 2 = prefixes3 := by decide +kernel
theorem chunks3_ok : (words 3 2).all (coverChunk 3 3 keys3) = true := by
  simp only [prefixes3_eq,prefixes3,List.all_cons,List.all_nil,Bool.and_true,coverage3_0,coverage3_1,coverage3_2,coverage3_3,coverage3_4,coverage3_5,coverage3_6,coverage3_7,coverage3_8]
theorem cover3 : coverCheck 3 5 reps3 = true := cover_chunks 3 5 2 reps3 keys3 (by decide) keys3_eq chunks3_ok
def keys4 : List Key := [([1,1,1,3],[0,1,2]),([1,1,3,1],[0,1,3]),([1,1,1,3],[0,2,1]),([1,3,1,1],[0,2,3]),([1,1,3,1],[0,3,1]),([1,3,1,1],[0,3,2]),([1,1,1,3],[1,0,2]),([1,1,3,1],[1,0,3]),([1,1,1,3],[1,2,0]),([3,1,1,1],[1,2,3]),([1,1,3,1],[1,3,0]),([3,1,1,1],[1,3,2]),([1,1,1,3],[2,0,1]),([1,3,1,1],[2,0,3]),([1,1,1,3],[2,1,0]),([3,1,1,1],[2,1,3]),([1,3,1,1],[2,3,0]),([3,1,1,1],[2,3,1]),([1,1,3,1],[3,0,1]),([1,3,1,1],[3,0,2]),([1,1,3,1],[3,1,0]),([3,1,1,1],[3,1,2]),([1,3,1,1],[3,2,0]),([3,1,1,1],[3,2,1]),([1,1,2,2],[0,1]),([1,2,1,2],[0,2]),([1,2,2,1],[0,3]),([1,1,2,2],[1,0]),([2,1,1,2],[1,2]),([2,1,2,1],[1,3]),([1,2,1,2],[2,0]),([2,1,1,2],[2,1]),([2,2,1,1],[2,3]),([1,2,2,1],[3,0]),([2,1,2,1],[3,1]),([2,2,1,1],[3,2]),([1,1,4,0],[0,1]),([1,1,0,4],[0,1]),([1,4,1,0],[0,2]),([1,0,1,4],[0,2]),([1,4,0,1],[0,3]),([1,0,4,1],[0,3]),([1,1,4,0],[1,0]),([1,1,0,4],[1,0]),([4,1,1,0],[1,2]),([0,1,1,4],[1,2]),([4,1,0,1],[1,3]),([0,1,4,1],[1,3]),([1,4,1,0],[2,0]),([1,0,1,4],[2,0]),([4,1,1,0],[2,1]),([0,1,1,4],[2,1]),([4,0,1,1],[2,3]),([0,4,1,1],[2,3]),([1,4,0,1],[3,0]),([1,0,4,1],[3,0]),([4,1,0,1],[3,1]),([0,1,4,1],[3,1]),([4,0,1,1],[3,2]),([0,4,1,1],[3,2]),([1,2,3,0],[0]),([1,2,0,3],[0]),([1,3,2,0],[0]),([1,0,2,3],[0]),([1,3,0,2],[0]),([1,0,3,2],[0]),([2,1,3,0],[1]),([2,1,0,3],[1]),([3,1,2,0],[1]),([0,1,2,3],[1]),([3,1,0,2],[1]),([0,1,3,2],[1]),([2,3,1,0],[2]),([2,0,1,3],[2]),([3,2,1,0],[2]),([0,2,1,3],[2]),([3,0,1,2],[2]),([0,3,1,2],[2]),([2,3,0,1],[3]),([2,0,3,1],[3]),([3,2,0,1],[3]),([0,2,3,1],[3]),([3,0,2,1],[3]),([0,3,2,1],[3]),([1,5,0,0],[0]),([1,0,5,0],[0]),([1,0,0,5],[0]),([5,1,0,0],[1]),([0,1,5,0],[1]),([0,1,0,5],[1]),([5,0,1,0],[2]),([0,5,1,0],[2]),([0,0,1,5],[2]),([5,0,0,1],[3]),([0,5,0,1],[3]),([0,0,5,1],[3]),([2,2,2,0],[]),([2,2,0,2],[]),([2,0,2,2],[]),([0,2,2,2],[]),([2,4,0,0],[]),([2,0,4,0],[]),([2,0,0,4],[]),([4,2,0,0],[]),([0,2,4,0],[]),([0,2,0,4],[]),([4,0,2,0],[]),([0,4,2,0],[]),([0,0,2,4],[]),([4,0,0,2],[]),([0,4,0,2],[]),([0,0,4,2],[]),([3,3,0,0],[]),([3,0,3,0],[]),([3,0,0,3],[]),([0,3,3,0],[]),([0,3,0,3],[]),([0,0,3,3],[]),([6,0,0,0],[]),([0,6,0,0],[]),([0,0,6,0],[]),([0,0,0,6],[])]
theorem keys4_eq : (renamedKeys 4 reps4).eraseDups = keys4 := by decide +kernel
theorem coverage4_0 : coverChunk 4 3 keys4 [0,0,0] = true := by decide +kernel
theorem coverage4_1 : coverChunk 4 3 keys4 [0,0,1] = true := by decide +kernel
theorem coverage4_2 : coverChunk 4 3 keys4 [0,0,2] = true := by decide +kernel
theorem coverage4_3 : coverChunk 4 3 keys4 [0,0,3] = true := by decide +kernel
theorem coverage4_4 : coverChunk 4 3 keys4 [0,1,0] = true := by decide +kernel
theorem coverage4_5 : coverChunk 4 3 keys4 [0,1,1] = true := by decide +kernel
theorem coverage4_6 : coverChunk 4 3 keys4 [0,1,2] = true := by decide +kernel
theorem coverage4_7 : coverChunk 4 3 keys4 [0,1,3] = true := by decide +kernel
theorem coverage4_8 : coverChunk 4 3 keys4 [0,2,0] = true := by decide +kernel
theorem coverage4_9 : coverChunk 4 3 keys4 [0,2,1] = true := by decide +kernel
theorem coverage4_10 : coverChunk 4 3 keys4 [0,2,2] = true := by decide +kernel
theorem coverage4_11 : coverChunk 4 3 keys4 [0,2,3] = true := by decide +kernel
theorem coverage4_12 : coverChunk 4 3 keys4 [0,3,0] = true := by decide +kernel
theorem coverage4_13 : coverChunk 4 3 keys4 [0,3,1] = true := by decide +kernel
theorem coverage4_14 : coverChunk 4 3 keys4 [0,3,2] = true := by decide +kernel
theorem coverage4_15 : coverChunk 4 3 keys4 [0,3,3] = true := by decide +kernel
theorem coverage4_16 : coverChunk 4 3 keys4 [1,0,0] = true := by decide +kernel
theorem coverage4_17 : coverChunk 4 3 keys4 [1,0,1] = true := by decide +kernel
theorem coverage4_18 : coverChunk 4 3 keys4 [1,0,2] = true := by decide +kernel
theorem coverage4_19 : coverChunk 4 3 keys4 [1,0,3] = true := by decide +kernel
theorem coverage4_20 : coverChunk 4 3 keys4 [1,1,0] = true := by decide +kernel
theorem coverage4_21 : coverChunk 4 3 keys4 [1,1,1] = true := by decide +kernel
theorem coverage4_22 : coverChunk 4 3 keys4 [1,1,2] = true := by decide +kernel
theorem coverage4_23 : coverChunk 4 3 keys4 [1,1,3] = true := by decide +kernel
theorem coverage4_24 : coverChunk 4 3 keys4 [1,2,0] = true := by decide +kernel
theorem coverage4_25 : coverChunk 4 3 keys4 [1,2,1] = true := by decide +kernel
theorem coverage4_26 : coverChunk 4 3 keys4 [1,2,2] = true := by decide +kernel
theorem coverage4_27 : coverChunk 4 3 keys4 [1,2,3] = true := by decide +kernel
theorem coverage4_28 : coverChunk 4 3 keys4 [1,3,0] = true := by decide +kernel
theorem coverage4_29 : coverChunk 4 3 keys4 [1,3,1] = true := by decide +kernel
theorem coverage4_30 : coverChunk 4 3 keys4 [1,3,2] = true := by decide +kernel
theorem coverage4_31 : coverChunk 4 3 keys4 [1,3,3] = true := by decide +kernel
theorem coverage4_32 : coverChunk 4 3 keys4 [2,0,0] = true := by decide +kernel
theorem coverage4_33 : coverChunk 4 3 keys4 [2,0,1] = true := by decide +kernel
theorem coverage4_34 : coverChunk 4 3 keys4 [2,0,2] = true := by decide +kernel
theorem coverage4_35 : coverChunk 4 3 keys4 [2,0,3] = true := by decide +kernel
theorem coverage4_36 : coverChunk 4 3 keys4 [2,1,0] = true := by decide +kernel
theorem coverage4_37 : coverChunk 4 3 keys4 [2,1,1] = true := by decide +kernel
theorem coverage4_38 : coverChunk 4 3 keys4 [2,1,2] = true := by decide +kernel
theorem coverage4_39 : coverChunk 4 3 keys4 [2,1,3] = true := by decide +kernel
theorem coverage4_40 : coverChunk 4 3 keys4 [2,2,0] = true := by decide +kernel
theorem coverage4_41 : coverChunk 4 3 keys4 [2,2,1] = true := by decide +kernel
theorem coverage4_42 : coverChunk 4 3 keys4 [2,2,2] = true := by decide +kernel
theorem coverage4_43 : coverChunk 4 3 keys4 [2,2,3] = true := by decide +kernel
theorem coverage4_44 : coverChunk 4 3 keys4 [2,3,0] = true := by decide +kernel
theorem coverage4_45 : coverChunk 4 3 keys4 [2,3,1] = true := by decide +kernel
theorem coverage4_46 : coverChunk 4 3 keys4 [2,3,2] = true := by decide +kernel
theorem coverage4_47 : coverChunk 4 3 keys4 [2,3,3] = true := by decide +kernel
theorem coverage4_48 : coverChunk 4 3 keys4 [3,0,0] = true := by decide +kernel
theorem coverage4_49 : coverChunk 4 3 keys4 [3,0,1] = true := by decide +kernel
theorem coverage4_50 : coverChunk 4 3 keys4 [3,0,2] = true := by decide +kernel
theorem coverage4_51 : coverChunk 4 3 keys4 [3,0,3] = true := by decide +kernel
theorem coverage4_52 : coverChunk 4 3 keys4 [3,1,0] = true := by decide +kernel
theorem coverage4_53 : coverChunk 4 3 keys4 [3,1,1] = true := by decide +kernel
theorem coverage4_54 : coverChunk 4 3 keys4 [3,1,2] = true := by decide +kernel
theorem coverage4_55 : coverChunk 4 3 keys4 [3,1,3] = true := by decide +kernel
theorem coverage4_56 : coverChunk 4 3 keys4 [3,2,0] = true := by decide +kernel
theorem coverage4_57 : coverChunk 4 3 keys4 [3,2,1] = true := by decide +kernel
theorem coverage4_58 : coverChunk 4 3 keys4 [3,2,2] = true := by decide +kernel
theorem coverage4_59 : coverChunk 4 3 keys4 [3,2,3] = true := by decide +kernel
theorem coverage4_60 : coverChunk 4 3 keys4 [3,3,0] = true := by decide +kernel
theorem coverage4_61 : coverChunk 4 3 keys4 [3,3,1] = true := by decide +kernel
theorem coverage4_62 : coverChunk 4 3 keys4 [3,3,2] = true := by decide +kernel
theorem coverage4_63 : coverChunk 4 3 keys4 [3,3,3] = true := by decide +kernel
def prefixes4 : List (List Nat) := [[0,0,0],[0,0,1],[0,0,2],[0,0,3],[0,1,0],[0,1,1],[0,1,2],[0,1,3],[0,2,0],[0,2,1],[0,2,2],[0,2,3],[0,3,0],[0,3,1],[0,3,2],[0,3,3],[1,0,0],[1,0,1],[1,0,2],[1,0,3],[1,1,0],[1,1,1],[1,1,2],[1,1,3],[1,2,0],[1,2,1],[1,2,2],[1,2,3],[1,3,0],[1,3,1],[1,3,2],[1,3,3],[2,0,0],[2,0,1],[2,0,2],[2,0,3],[2,1,0],[2,1,1],[2,1,2],[2,1,3],[2,2,0],[2,2,1],[2,2,2],[2,2,3],[2,3,0],[2,3,1],[2,3,2],[2,3,3],[3,0,0],[3,0,1],[3,0,2],[3,0,3],[3,1,0],[3,1,1],[3,1,2],[3,1,3],[3,2,0],[3,2,1],[3,2,2],[3,2,3],[3,3,0],[3,3,1],[3,3,2],[3,3,3]]
theorem prefixes4_eq : words 4 3 = prefixes4 := by decide +kernel
theorem chunks4_ok : (words 4 3).all (coverChunk 4 3 keys4) = true := by
  simp only [prefixes4_eq,prefixes4,List.all_cons,List.all_nil,Bool.and_true,coverage4_0,coverage4_1,coverage4_2,coverage4_3,coverage4_4,coverage4_5,coverage4_6,coverage4_7,coverage4_8,coverage4_9,coverage4_10,coverage4_11,coverage4_12,coverage4_13,coverage4_14,coverage4_15,coverage4_16,coverage4_17,coverage4_18,coverage4_19,coverage4_20,coverage4_21,coverage4_22,coverage4_23,coverage4_24,coverage4_25,coverage4_26,coverage4_27,coverage4_28,coverage4_29,coverage4_30,coverage4_31,coverage4_32,coverage4_33,coverage4_34,coverage4_35,coverage4_36,coverage4_37,coverage4_38,coverage4_39,coverage4_40,coverage4_41,coverage4_42,coverage4_43,coverage4_44,coverage4_45,coverage4_46,coverage4_47,coverage4_48,coverage4_49,coverage4_50,coverage4_51,coverage4_52,coverage4_53,coverage4_54,coverage4_55,coverage4_56,coverage4_57,coverage4_58,coverage4_59,coverage4_60,coverage4_61,coverage4_62,coverage4_63]
theorem cover4 : coverCheck 4 6 reps4 = true := cover_chunks 4 6 3 reps4 keys4 (by decide) keys4_eq chunks4_ok

/-- Exact literal finite weak reconstruction, arbitrary output type, all words and
    all valid coordinate permutations. All certificates checked by the kernel. -/
theorem weak_small {B : Type u} (k n : Nat) (F G : Key → B) (p : List Nat)
    (hk : (k = 2 ∧ n = 4) ∨ (k = 3 ∧ n = 5) ∨ (k = 4 ∧ n = 6))
    (hlen : p.length = n-1) (hb : Bounded (n-1) p) (hnd : p.Nodup)
    (hminor : EqualMinors k n F G p) : WeakEqual k n F G := by
  rcases hk with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact certificates_sound F G p (by decide) (by decide) hlen hb hnd hminor reps2 certs2 cover2 certs2_ok certs2_cover
  · exact certificates_sound F G p (by decide) (by decide) hlen hb hnd hminor reps3 certs3 cover3 certs3_ok certs3_cover
  · exact certificates_sound F G p (by decide) (by decide) hlen hb hnd hminor reps4 certs4 cover4 certs4_ok certs4_cover

#print axioms mem_words
#print axioms cs_eq_map
#print axioms checkPath_sound
#print axioms certificates_sound
#print axioms certs4_ok
#print axioms certs4_cover
#print axioms cover2
#print axioms cover3
#print axioms cover4
#print axioms weak_small
end WeakPaths45
