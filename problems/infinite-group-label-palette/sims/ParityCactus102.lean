import Std
namespace ParityCactus102
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 3
abbrev P := Fin 8
abbrev Raw := List Nat
abbrev RT := P → P → Bool
abbrev WT := C → P → C → P → Bool

def px (a b : P) : P := Fin.ofNat 8 (a.val ^^^ b.val)
def cu (c : C) : P := Fin.ofNat 8 (1 <<< c.val)
@[simp] theorem px_zero : ∀ a : P, px a 0 = a := by decide
@[simp] theorem px_cancel : ∀ a b : P, px (px a b) b = a := by decide
theorem px_eq_iff : ∀ a b c : P, px a b = c ↔ a = px c b := by decide

def rsem (F : Raw) : RT := fun p v => (F.getD p.val 0).testBit v.val
def wsem (A : Raw) : WT := fun x p y q => (A.getD (8*x.val+p.val) 0).testBit (8*y.val+q.val)
def leaf : RT := fun _ v => decide (v=0)
def feasible (F : RT) (p ports : P) : Bool := F p (px p ports)
def merge (F G : RT) : RT := fun p v => decide (∃ a : P, F p a = true ∧ G p (px v a) = true)
def bridge (F : RT) : RT := fun p v => decide (∃ x : C, ∃ q : P, cu x = v ∧ p ≠ q ∧ feasible F q (cu x) = true)
def trans (F : RT) (m : Bool) : WT := fun x p y q =>
  decide (p ≠ q ∧ (m = true → x ≠ y)) && feasible F q (px (cu x) (cu y))
def comp (A B : WT) : WT := fun x p y q => decide (∃ c : C, ∃ t : P, A x p c t = true ∧ B c t y q = true)
def close (A : WT) (m : Bool) : RT := fun p v => decide (∃ x y : C, ∃ q : P,
  A x p y q = true ∧ q ≠ p ∧ (m = true → x ≠ y) ∧ px (cu x) (cu y) = v)
def accepts (F : RT) : Bool := decide (∃ p : P, F p p = true)
def rSub (F G : RT) : Prop := ∀ p v, F p v = true → G p v = true
def wSub (A B : WT) : Prop := ∀ x p y q, A x p y q = true → B x p y q = true
instance (F G : RT) : Decidable (rSub F G) := by unfold rSub; infer_instance
instance (A B : WT) : Decidable (wSub A B) := by unfold wSub; infer_instance

def rHas (L : List Raw) (F : RT) : Bool := L.any fun H => decide (rSub (rsem H) F)
def wHas (L : List Raw) (A : WT) : Bool := L.any fun B => decide (wSub (wsem B) A)

theorem rHas_sound {L F} (h : rHas L F = true) : ∃ H ∈ L, rSub (rsem H) F := by
  obtain ⟨H,hm,hH⟩ := List.any_eq_true.mp h
  exact ⟨H,hm,of_decide_eq_true hH⟩
theorem wHas_sound {L A} (h : wHas L A = true) : ∃ B ∈ L, wSub (wsem B) A := by
  obtain ⟨B,hm,hB⟩ := List.any_eq_true.mp h
  exact ⟨B,hm,of_decide_eq_true hB⟩
def enc (x : C) (p : P) : Fin 24 := ⟨8*x.val+p.val, by have := x.isLt; have := p.isLt; omega⟩
def decC (i : Fin 24) : C := ⟨i.val / 8, by have := i.isLt; omega⟩
def decP (i : Fin 24) : P := ⟨i.val % 8, Nat.mod_lt _ (by decide)⟩
theorem enc_dec (i : Fin 24) : enc (decC i) (decP i) = i := by
  apply Fin.ext
  change 8*(i.val/8) + i.val%8 = i.val
  omega

theorem getD_ofFn {n : Nat} (f : Fin n → Nat) (i : Fin n) :
  (List.ofFn f).getD i.val 0 = f i := by
  rw [← List.getElem_eq_getD (h:=by simp), List.getElem_ofFn]

def borMap (l : List α) (f : α → Nat) : Nat := l.foldr (fun a z => f a ||| z) 0

theorem borMap_sound {l : List α} {f : α → Nat} {i : Nat} :
    (borMap l f).testBit i = true → ∃ a ∈ l, (f a).testBit i = true := by
  induction l with
  | nil => simp [borMap]
  | cons a l ih =>
    simp only [borMap, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true, List.mem_cons]
    intro h
    rcases h with ha | hl
    · exact ⟨a,Or.inl rfl,ha⟩
    · obtain ⟨b,hb,h⟩ := ih hl
      exact ⟨b,Or.inr hb,h⟩

def compRaw (A B : Raw) : Raw := List.ofFn fun i : Fin 24 =>
  borMap (List.finRange 24) fun j => if (A.getD i.val 0).testBit j.val then B.getD j.val 0 else 0

theorem compRaw_sound (A B : Raw) : wSub (wsem (compRaw A B)) (comp (wsem A) (wsem B)) := by
  intro x p y q h
  change ((compRaw A B).getD (enc x p).val 0).testBit (enc y q).val = true at h
  unfold compRaw at h
  rw [getD_ofFn] at h
  obtain ⟨j,_,hj⟩ := borMap_sound h
  split at hj
  next hab =>
    apply decide_eq_true
    refine ⟨decC j,decP j,?_,?_⟩
    · change (A.getD (enc x p).val 0).testBit (enc (decC j) (decP j)).val = true
      rwa [enc_dec]
    · change (B.getD (enc (decC j) (decP j)).val 0).testBit (enc y q).val = true
      rwa [enc_dec]
  next => simp at hj

def rawSub (A B : Raw) : Bool := (List.range 24).all fun i => (A.getD i 0 &&& B.getD i 0) == A.getD i 0

theorem rawSub_sound {A B : Raw} (h : rawSub A B = true) : wSub (wsem A) (wsem B) := by
  intro x p y q hp
  have hrow := List.all_eq_true.mp h (enc x p).val (List.mem_range.mpr (enc x p).isLt)
  have he : A.getD (enc x p).val 0 &&& B.getD (enc x p).val 0 = A.getD (enc x p).val 0 := beq_iff_eq.mp hrow
  have hb := congrArg (fun n : Nat => n.testBit (enc y q).val) he
  rw [Nat.testBit_and] at hb
  change (A.getD (enc x p).val 0).testBit (enc y q).val = true at hp
  rw [hp, Bool.true_and] at hb
  exact hb

def wHasRaw (L : List Raw) (A : Raw) : Bool := L.any fun B => rawSub B A

theorem wHasRaw_comp_sound {L A B} (h : wHasRaw L (compRaw A B) = true) :
    ∃ D ∈ L, wSub (wsem D) (comp (wsem A) (wsem B)) := by
  obtain ⟨D,hm,hD⟩ := List.any_eq_true.mp h
  exact ⟨D,hm,fun x p y q h' => compRaw_sound A B x p y q (rawSub_sound hD x p y q h')⟩

def R : Fin 3 → List Raw
  | 0 => [[1,1,1,1,1,1,1,1]]
  | 1 => [[22,20,18,22,6,22,22,22]]
  | 2 => [[22,22,22,22,22,22,22,22],
  [104,104,104,104,104,104,104,104],
  [1,105,105,105,105,105,105,105],
  [105,65,33,105,9,105,105,105],
  [150,20,18,150,6,150,150,150]]
def B : Fin 3 → List Raw
  | 0 => []
  | 1 => [[22,20,18,22,6,22,22,22]]
  | 2 => [[22,22,22,22,22,22,22,22],
  [104,104,104,104,104,104,104,104],
  [1,105,105,105,105,105,105,105]]
def T : Bool → List Raw
  | false => [[2099200,2099201,2099201,2097153,2099201,2049,2099201,2099201,4194312,4194568,4194568,4194560,4194568,4194568,264,4194568,16416,81952,81952,81952,81952,81920,65568,81952],
  [9602560,9470976,9601536,9602560,8553984,9602560,9602560,1181184,9699462,9699460,9437314,9699462,8650886,9699462,9699462,1310726,38034,38032,37010,38034,33922,38034,38034,5138],
  [4743272,4809064,4809064,4284768,4809064,4800840,598312,4809064,2648160,2713697,2713697,2187361,2713697,608321,2697249,2713697,6826056,6826313,6826313,6299969,6826313,4720969,2631945,6826313]]
  | true => [[2099200,2099200,2099200,2097152,2099200,2048,2099200,2099200,4194312,4194312,4194312,4194304,4194312,4194312,8,4194312,16416,16416,16416,16416,16416,16384,32,16416],
  [9602560,9470976,9601536,9602560,8553984,9602560,9602560,1181184,9699462,9699460,9437314,9699462,8650886,9699462,9699462,1310726,38034,38032,37010,38034,33922,38034,38034,5138],
  [4743168,4808960,4808960,4284672,4808960,4800768,598272,4808960,2621536,2687073,2687073,2162785,2687073,589889,2687009,2687073,10312,10569,10569,8513,10569,2377,10505,10569]]
def W : Bool → List Raw
  | false => [[4276480,6375680,6375680,2181120,6375680,6293760,6375680,6375680,2162721,6357033,6357033,4259880,6357033,6357033,6291465,6357033,2313,18729,18729,18729,18729,16680,18465,18729],
  [9737366,9868950,9868950,9606802,9868950,9864838,9868950,9868950,9606802,9868950,9868950,9737366,9868950,9868950,9864838,9868950,9864838,9868950,9868950,9868950,9868950,9737366,9606802,9868950],
  [6908265,6908265,6908265,4745577,6908265,6905961,6908265,6908265,6908265,6908265,6908265,2648425,6908265,6908265,6908256,6908265,6908265,6908265,6908265,6908265,6908265,6891625,6908232,6908265],
  [4276520,4276520,4276520,4276520,4276520,4276520,4276520,4276520,2181153,2181153,2181153,2181153,2181153,2181153,2181153,2181153,6293769,6293769,6293769,6293769,6293769,6293769,6293769,6293769],
  [9737366,9737366,9737366,9737366,9737366,9737366,9737366,9737366,9606802,9606802,9606802,9606802,9606802,9606802,9606802,9606802,9864838,9864838,9864838,9864838,9864838,9864838,9864838,9864838]]
  | true => [[4210688,6309888,6309888,2115584,6309888,6293504,6309888,6309888,2097184,6291496,6291496,4194344,6291496,6291496,6291464,6291496,2056,18472,18472,18472,18472,16424,18464,18472],
  [2165097,6908265,6908265,4745545,6908265,6905953,6908265,6908265,4286729,6908265,6908265,2632041,6908265,6908265,6906208,6908265,6897953,6908265,6908265,6908265,6908265,2697321,4811080,6908265],
  [4210728,4210728,4210728,4210728,4210728,4210728,4210728,4210728,2115616,2115616,2115616,2115616,2115616,2115616,2115616,2115616,6293512,6293512,6293512,6293512,6293512,6293512,6293512,6293512],
  [4276480,4276480,4276480,81920,4276480,4194560,4276480,4276480,2162721,2162721,2162721,65568,2162721,2162721,2097153,2162721,2313,2313,2313,2313,2313,264,2049,2313],
  [9737366,9737366,9737366,38034,9737366,9699462,9737366,9737366,9606802,9606802,9606802,38034,9606802,9606802,9602560,9606802,9864838,9864838,9864838,9864838,9864838,9699462,9602560,9864838],
  [6908265,6908265,6908265,4720969,6908265,2187361,6908265,6908265,6908265,6908265,6908265,2631945,6908265,6908265,4284768,6908265,6908265,6908265,6908265,6908265,6908265,2697249,4800840,6908265],
  [65832,4276520,4276520,4276488,4276520,4276512,4276520,4276520,83969,2181153,2181153,2164769,2181153,2181153,2179105,2181153,6291713,6293769,6293769,6293769,6293769,2099465,4196617,6293769],
  [2165033,2165033,2165033,2165033,2165033,2165033,2165033,2165033,4278537,4278537,4278537,4278537,4278537,4278537,4278537,4278537,6373665,6373665,6373665,6373665,6373665,6373665,6373665,6373665],
  [4276520,4276520,4276520,16680,4276520,4259880,4276520,4276520,2181153,2181153,2181153,18465,2181153,2181153,2181120,2181153,6293769,6293769,6293769,6293769,6293769,6291465,6293760,6293769],
  [6908265,6908265,6908265,6891625,6908265,2648425,6908265,6908265,6908265,6908265,6908265,6908232,6908265,6908265,4745577,6908265,6908265,6908265,6908265,6908265,6908265,6908256,6905961,6908265],
  [6375721,6375721,6375721,6293769,6375721,2181153,6375721,6375721,6375721,6375721,6375721,6293769,6375721,6375721,4276520,6375721,6375721,6375721,6375721,6375721,6375721,2181153,4276520,6375721],
  [9868950,9868950,9868950,9864838,9868950,9606802,9868950,9868950,9868950,9868950,9868950,9864838,9868950,9868950,9737366,9868950,9868950,9868950,9868950,9868950,9868950,9606802,9737366,9868950]]

def capAdd (s t : Fin 3) : Fin 3 := Fin.ofNat 3 (min 2 (s.val+t.val))
def capSucc (s : Fin 3) : Fin 3 := capAdd s 1

theorem leaf_check : rHas (R 0) leaf = true := by decide

theorem accept_check : ∀ i : Fin (R 2).length, accepts (rsem ((R 2).get i)) = true := by decide

theorem bridge_check : ∀ (s : Fin 3) (i : Fin (R s).length),
    rHas (B (capSucc s)) (bridge (rsem ((R s).get i))) = true := by decide

theorem merge_check : ∀ (s t : Fin 3) (i : Fin (R s).length) (j : Fin (B t).length),
    rHas (R (capAdd s t)) (merge (rsem ((R s).get i)) (rsem ((B t).get j))) = true := by decide

theorem trans_check : ∀ (s : Fin 3) (m : Bool) (i : Fin (R s).length),
    wHas (T m) (trans (rsem ((R s).get i)) m) = true := by decide

theorem pair_check : ∀ (m n : Bool) (i : Fin (T m).length) (j : Fin (T n).length),
    (m = false ∨ n = false) → wHasRaw (W (m || n)) (compRaw ((T m).get i) ((T n).get j)) = true := by decide

theorem extend_check : ∀ (m n : Bool) (i : Fin (W m).length) (j : Fin (T n).length),
    (m = false ∨ n = false) → wHasRaw (W (m || n)) (compRaw ((W m).get i) ((T n).get j)) = true := by decide

theorem close_check : ∀ (m : Bool) (i : Fin (W m).length),
    rHas (B 2) (close (wsem ((W m).get i)) (!m)) = true := by decide

#print axioms wHasRaw_comp_sound
#print axioms leaf_check
#print axioms accept_check
#print axioms bridge_check
#print axioms merge_check
#print axioms trans_check
#print axioms pair_check
#print axioms extend_check
#print axioms close_check
-- A rooted decoration is a collection of blocks at a common root. Each cycle
-- has at least two interior vertices and exactly one marked vertex. The mark
-- is at the attachment root iff its interior walk has no mark.
mutual
  inductive Dec where
    | leaf : Dec
    | merge : Dec → Block → Dec
  inductive Block where
    | bridge : Dec → Block
    | cycle : {m : Bool} → Walk m → Block
  inductive Walk : Bool → Type where
    | pair (m n : Bool) (ok : m = false ∨ n = false) : Dec → Dec → Walk (m || n)
    | snoc (m n : Bool) (ok : m = false ∨ n = false) : Walk m → Dec → Walk (m || n)
end

-- The integer sizes count nonroot vertices; a walk counts its own vertices.
mutual
  def decSize : Dec → Nat
    | .leaf => 0
    | .merge d b => decSize d + blockSize b
  def blockSize : Block → Nat
    | .bridge d => decSize d + 1
    | .cycle w => walkSize w
  def walkSize : {m : Bool} → Walk m → Nat
    | _, .pair _ _ _ a b => decSize a + decSize b + 2
    | _, .snoc _ _ _ w d => walkSize w + decSize d + 1
end

theorem walk_size_ge_two {m} (w : Walk m) : 2 ≤ walkSize w := by
  cases w with
  | pair => simp [walkSize]
  | snoc m n ok w d =>
    have h := walk_size_ge_two w
    simp [walkSize]; omega
termination_by structural w

def tag (s : Nat) : Fin 3 := ⟨min 2 s, by omega⟩
def dTag (d : Dec) : Fin 3 := tag (decSize d)
def bTag (b : Block) : Fin 3 := tag (blockSize b)
@[simp] theorem tag_zero : tag 0 = 0 := rfl
@[simp] theorem tag_add (a b : Nat) : tag (a+b) = capAdd (tag a) (tag b) := by
  apply Fin.ext
  change min 2 (a+b) = (min 2 (min 2 a + min 2 b)) % 3
  omega
@[simp] theorem tag_one : tag 1 = 1 := rfl
@[simp] theorem dTag_leaf : dTag .leaf = 0 := rfl
@[simp] theorem dTag_merge (d : Dec) (b : Block) : dTag (.merge d b) = capAdd (dTag d) (bTag b) := by
  simp [dTag,bTag,decSize]
@[simp] theorem bTag_bridge (d : Dec) : bTag (.bridge d) = capSucc (dTag d) := by
  simp [bTag,dTag,blockSize,capSucc]
@[simp] theorem bTag_cycle {m} (w : Walk m) : bTag (.cycle w) = 2 := by
  have h := walk_size_ge_two w
  apply Fin.ext
  change min 2 (walkSize w) = 2
  omega

-- Witness predicates, independent of all computed tables. A decoration
-- carries final parity p and partial contribution v at its root. A walk
-- carries the incoming/outgoing colors and preceding/current final parities.
mutual
  inductive DGood : Dec → P → P → Prop where
    | leaf : DGood .leaf p 0
    | merge : DGood d p a → BGood b p v → DGood (.merge d b) p (px a v)
  inductive BGood : Block → P → P → Prop where
    | bridge : p ≠ q → DGood d q (px q (cu x)) → BGood (.bridge d) p (cu x)
    | cycle {m : Bool} {w : Walk m} : WGood w x p y q → q ≠ p →
        (m = false → x ≠ y) → BGood (.cycle w) p (px (cu x) (cu y))
  inductive SGood : Dec → Bool → C → P → C → P → Prop where
    | step : p ≠ q → (m = true → x ≠ y) → DGood d q (px q (px (cu x) (cu y))) → SGood d m x p y q
  inductive WGood : {m : Bool} → Walk m → C → P → C → P → Prop where
    | pair {m n : Bool} {ok : m = false ∨ n = false} :
        SGood a m x p c t → SGood b n c t y q → WGood (.pair m n ok a b) x p y q
    | snoc {m n : Bool} {ok : m = false ∨ n = false} {w : Walk m} :
        WGood w x p c t → SGood d n c t y q → WGood (.snoc m n ok w d) x p y q
end

def DCover (d : Dec) : Prop := ∃ F ∈ R (dTag d), ∀ p v, rsem F p v = true → DGood d p v
def BCover (b : Block) : Prop := ∃ F ∈ B (bTag b), ∀ p v, rsem F p v = true → BGood b p v
def SCover (d : Dec) (m : Bool) : Prop := ∃ A ∈ T m, ∀ x p y q, wsem A x p y q = true → SGood d m x p y q
def WCover {m} (w : Walk m) : Prop := ∃ A ∈ W m, ∀ x p y q, wsem A x p y q = true → WGood w x p y q

private theorem px_merge_cancel : ∀ a v : P, px a (px v a) = v := by decide

theorem leaf_cover : DCover .leaf := by
  obtain ⟨F,hF,h⟩ := rHas_sound leaf_check
  refine ⟨F,hF,?_⟩
  intro p v hv
  have hv0 : v = 0 := of_decide_eq_true (h p v hv)
  subst v
  exact .leaf

theorem merge_cover {d b} (hd : DCover d) (hb : BCover b) : DCover (.merge d b) := by
  obtain ⟨F,hF,f⟩ := hd
  obtain ⟨G,hG,g⟩ := hb
  obtain ⟨i,hi⟩ := List.get_of_mem hF
  obtain ⟨j,hj⟩ := List.get_of_mem hG
  have h := merge_check (dTag d) (bTag b) i j
  rw [hi,hj] at h
  obtain ⟨H,hH,hsub⟩ := rHas_sound h
  refine ⟨H,by simpa using hH,?_⟩
  intro p v hv
  have h0 := hsub p v hv
  obtain ⟨a,ha,hb⟩ := of_decide_eq_true h0
  have hm := DGood.merge (f p a ha) (g p (px v a) hb)
  rwa [px_merge_cancel] at hm

theorem bridge_cover {d} (hd : DCover d) : BCover (.bridge d) := by
  obtain ⟨F,hF,f⟩ := hd
  obtain ⟨i,hi⟩ := List.get_of_mem hF
  have h := bridge_check (dTag d) i
  rw [hi] at h
  obtain ⟨G,hG,hsub⟩ := rHas_sound h
  refine ⟨G,by simpa using hG,?_⟩
  intro p v hv
  obtain ⟨x,q,hv0,hneq,hf⟩ := of_decide_eq_true (hsub p v hv)
  subst v
  exact BGood.bridge hneq (f q _ hf)

theorem step_cover {d} (hd : DCover d) (m : Bool) : SCover d m := by
  obtain ⟨F,hF,f⟩ := hd
  obtain ⟨i,hi⟩ := List.get_of_mem hF
  have h := trans_check (dTag d) m i
  rw [hi] at h
  obtain ⟨A,hA,hsub⟩ := wHas_sound h
  refine ⟨A,hA,?_⟩
  intro x p y q hq
  have hp := hsub x p y q hq
  simp only [trans,Bool.and_eq_true] at hp
  obtain ⟨hneq,hm⟩ := of_decide_eq_true hp.1
  exact SGood.step hneq hm (f q _ hp.2)

theorem pair_cover {a b m n} (ok : m = false ∨ n = false) (ha : SCover a m) (hb : SCover b n) :
    WCover (.pair m n ok a b) := by
  obtain ⟨A,hA,f⟩ := ha
  obtain ⟨B,hB,g⟩ := hb
  obtain ⟨i,hi⟩ := List.get_of_mem hA
  obtain ⟨j,hj⟩ := List.get_of_mem hB
  have h := pair_check m n i j ok
  rw [hi,hj] at h
  obtain ⟨D,hD,hsub⟩ := wHasRaw_comp_sound h
  refine ⟨D,hD,?_⟩
  intro x p y q hq
  obtain ⟨c,t,hf,hg⟩ := of_decide_eq_true (hsub x p y q hq)
  exact WGood.pair (f x p c t hf) (g c t y q hg)

theorem snoc_cover {m n} {w : Walk m} {d} (ok : m = false ∨ n = false) (ha : WCover w) (hb : SCover d n) :
    WCover (.snoc m n ok w d) := by
  obtain ⟨A,hA,f⟩ := ha
  obtain ⟨B,hB,g⟩ := hb
  obtain ⟨i,hi⟩ := List.get_of_mem hA
  obtain ⟨j,hj⟩ := List.get_of_mem hB
  have h := extend_check m n i j ok
  rw [hi,hj] at h
  obtain ⟨D,hD,hsub⟩ := wHasRaw_comp_sound h
  refine ⟨D,hD,?_⟩
  intro x p y q hq
  obtain ⟨c,t,hf,hg⟩ := of_decide_eq_true (hsub x p y q hq)
  exact WGood.snoc (f x p c t hf) (g c t y q hg)

theorem cycle_cover {m} {w : Walk m} (hw : WCover w) : BCover (.cycle w) := by
  obtain ⟨A,hA,f⟩ := hw
  obtain ⟨i,hi⟩ := List.get_of_mem hA
  have h := close_check m i
  rw [hi] at h
  obtain ⟨G,hG,hsub⟩ := rHas_sound h
  refine ⟨G,by simpa using hG,?_⟩
  intro p v hv
  obtain ⟨x,y,q,hw,hneq,hm,heq⟩ := of_decide_eq_true (hsub p v hv)
  subst v
  exact BGood.cycle (f x p y q hw) hneq (fun hh => hm (by simp [hh]))

mutual
  theorem dec_cover (d : Dec) : DCover d := by
    cases d with
    | leaf => exact leaf_cover
    | merge d b => exact merge_cover (dec_cover d) (block_cover b)
  termination_by structural d
  theorem block_cover (b : Block) : BCover b := by
    cases b with
    | bridge d => exact bridge_cover (dec_cover d)
    | cycle w => exact cycle_cover (walk_cover w)
  termination_by structural b
  theorem walk_cover {m} (w : Walk m) : WCover w := by
    cases w with
    | pair m n ok a b => exact pair_cover ok (step_cover (dec_cover a) m) (step_cover (dec_cover b) n)
    | snoc m n ok w d => exact snoc_cover ok (walk_cover w) (step_cover (dec_cover d) n)
  termination_by structural w
end

theorem all_marked_cactus_parity (d : Dec) (h : 2 ≤ decSize d) : ∃ p : P, DGood d p p := by
  obtain ⟨F,hF,f⟩ := dec_cover d
  have ht : dTag d = 2 := by apply Fin.ext; change min 2 (decSize d) = 2; omega
  rw [ht] at hF
  obtain ⟨i,hi⟩ := List.get_of_mem hF
  have ha := accept_check i
  rw [hi] at ha
  obtain ⟨p,hp⟩ := of_decide_eq_true ha
  exact ⟨p,f p p hp⟩

#print axioms dec_cover
#print axioms all_marked_cactus_parity

end ParityCactus102
