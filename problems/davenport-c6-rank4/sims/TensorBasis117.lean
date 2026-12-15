import OriginalQuartic117
open Lean.Grind
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false
namespace DavenportTensorBasis117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportQuartic117 DavenportLiteralCoefficient117 DavenportAtomCubic117 DavenportLowWalsh117 DavenportOriginalQuartic117

-- The three adjacent swaps generate all permutations of the arguments.
-- This verifies the symmetric coefficient convention of PairDomainsZero79.cpp.
theorem quarticMon_swap12 (m : Mon) (a b c d : V) : quarticMon m a b c d=quarticMon m b a c d := by
  rcases m with ⟨v,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => rfl
        | cons l is => cases is <;> simp [quarticMon,quadCore,triCore] <;> grind

theorem quartic_swap12 (p : Poly) (a b c d : V) : quartic p a b c d=quartic p b a c d := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [quartic,quarticMon_swap12 m a b c d,ih]

theorem quarticMon_swap23 (m : Mon) (a b c d : V) : quarticMon m a b c d=quarticMon m a c b d := by
  rcases m with ⟨v,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => rfl
        | cons l is => cases is <;> simp [quarticMon,quadCore,triCore] <;> grind

theorem quartic_swap23 (p : Poly) (a b c d : V) : quartic p a b c d=quartic p a c b d := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [quartic,quarticMon_swap23 m a b c d,ih]

theorem quarticMon_swap34 (m : Mon) (a b c d : V) : quarticMon m a b c d=quarticMon m a b d c := by
  rcases m with ⟨v,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is with
      | nil => rfl
      | cons k is => cases is with
        | nil => rfl
        | cons l is => cases is <;> simp [quarticMon,quadCore,triCore] <;> grind

theorem quartic_swap34 (p : Poly) (a b c d : V) : quartic p a b c d=quartic p a b d c := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [quartic,quarticMon_swap34 m a b c d,ih]

def bilinMon (m : Mon) (x y : V) : F :=
  match m with
  | (a,[i,j]) => 3*a*(x i*y j+y i*x j)
  | _ => 0

def bilin (p : Poly) (x y : V) : F :=
  match p with
  | [] => 0
  | m::p => bilinMon m x y+bilin p x y

def constMon (m : Mon) : F := if m.2=[] then m.1 else 0
def constant (p : Poly) : F := sumF (p.map constMon)

theorem bilinMon_swap (m : Mon) (x y : V) : bilinMon m x y=bilinMon m y x := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is <;> simp [bilinMon] <;> grind

theorem bilinMon_add (m : Mon) (x y z : V) : bilinMon m (addV x y) z=bilinMon m x z+bilinMon m y z := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => rfl
  | cons i is => cases is with
    | nil => rfl
    | cons j is => cases is <;> simp [bilinMon,addV] <;> grind

theorem bilinMon_mul (m : Mon) (s : F) (x y : V) : bilinMon m (mulV s x) y=s*bilinMon m x y := by
  rcases m with ⟨a,is⟩
  cases is with
  | nil => simp [bilinMon,Fin.mul_zero]
  | cons i is => cases is with
    | nil => simp [bilinMon,Fin.mul_zero]
    | cons j is => cases is <;> simp [bilinMon,mulV,Fin.mul_zero] <;> grind

theorem bilin_swap (p : Poly) (x y : V) : bilin p x y=bilin p y x := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [bilin,bilinMon_swap m x y,ih]

theorem bilin_add (p : Poly) (x y z : V) : bilin p (addV x y) z=bilin p x z+bilin p y z := by
  induction p with
  | nil => rfl
  | cons m p ih => simp only [bilin,bilinMon_add,ih]; grind

theorem bilin_mul (p : Poly) (s : F) (x y : V) : bilin p (mulV s x) y=s*bilin p x y := by
  induction p with
  | nil => simp [bilin,Fin.mul_zero]
  | cons m p ih => simp only [bilin,bilinMon_mul,ih]; grind

theorem evenMon_decomp (m : Mon) (x : V) (h : m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) :
    m.1*product m.2 x = constMon m + bilinMon m x x + quarticMon m x x x x := by
  rcases m with ⟨a,is⟩
  rcases h with h|h|h
  · have he : is=[] := by simpa using h
    subst is; simp [constMon,bilinMon,quarticMon,product,Fin.mul_one]
  · cases is with
    | nil => simp at h
    | cons i is => cases is with
      | nil => simp at h
      | cons j is =>
        have he : is=[] := by simpa using h
        subst is; simp [constMon,bilinMon,quarticMon,product]; grind
  · rw [quarticMon_diag (a,is) x h]
    cases is with
    | nil => simp at h
    | cons i is => cases is with
      | nil => simp at h
      | cons j is => cases is with
        | nil => simp at h
        | cons k is => simp [constMon,bilinMon,Fin.zero_add]

theorem even_decomp (p : Poly) (x : V) (h : ∀ m ∈ p, m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) :
    eval p x=constant p+bilin p x x+quartic p x x x x := by
  induction p with
  | nil => rfl
  | cons m p ih =>
    have he := evenMon_decomp m x (h m List.mem_cons_self)
    have ht := ih (fun m' hm => h m' (List.mem_cons_of_mem _ hm))
    rcases m with ⟨a,is⟩
    simp only [eval,constant,List.map_cons,sumF,bilin,quartic] at ht he ⊢
    rw [ht,he]; grind

-- Coordinate expansion of any genuinely linear function; basis vectors
-- are the literal four standard coordinate vectors, not abstract symbols.
def e (i : Fin 4) : V := fun j => if j=i then 1 else 0
def coords : List (Fin 4) := [0,1,2,3]

theorem vector_basis (x : V) :
    x=addV (mulV (x 0) (e 0)) (addV (mulV (x 1) (e 1)) (addV (mulV (x 2) (e 2)) (mulV (x 3) (e 3)))) := by
  funext k
  have hk : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases hk with rfl|rfl|rfl|rfl <;> simp [e,addV,mulV,Fin.mul_zero,Fin.mul_one,Fin.zero_add,Fin.add_zero]

theorem linear_basis (f : V → F) (ha : ∀ x y, f (addV x y)=f x+f y) (hm : ∀ s x, f (mulV s x)=s*f x) (x : V) :
    f x=sumOver coords (fun i => x i*f (e i)) := by
  conv => lhs; rw [vector_basis x]
  simp only [ha,hm,sumOver,coords,List.map_cons,List.map_nil,sumF,Fin.add_zero]

theorem quartic_add2 (p : Poly) (a b c d x' : V) : quartic p a (addV b x') c d=quartic p a b c d+quartic p a x' c d := by
  rw [quartic_swap12 p a (addV b x') c d, quartic_swap12 p a b c d, quartic_swap12 p a x' c d]
  exact quartic_add _ _ _ _ _ _

theorem quartic_mul2 (p : Poly) (s : F) (a b c d : V) : quartic p a (mulV s b) c d=s*quartic p a b c d := by
  rw [quartic_swap12 p a (mulV s b) c d, quartic_swap12 p a b c d]
  exact quartic_mul _ _ _ _ _ _

theorem quartic_add3 (p : Poly) (a b c d x' : V) : quartic p a b (addV c x') d=quartic p a b c d+quartic p a b x' d := by
  rw [quartic_swap23 p a b (addV c x') d, quartic_swap12 p a (addV c x') b d, quartic_swap23 p a b c d, quartic_swap12 p a c b d, quartic_swap23 p a b x' d, quartic_swap12 p a x' b d]
  exact quartic_add _ _ _ _ _ _

theorem quartic_mul3 (p : Poly) (s : F) (a b c d : V) : quartic p a b (mulV s c) d=s*quartic p a b c d := by
  rw [quartic_swap23 p a b (mulV s c) d, quartic_swap12 p a (mulV s c) b d, quartic_swap23 p a b c d, quartic_swap12 p a c b d]
  exact quartic_mul _ _ _ _ _ _

theorem quartic_add4 (p : Poly) (a b c d x' : V) : quartic p a b c (addV d x')=quartic p a b c d+quartic p a b c x' := by
  rw [quartic_swap34 p a b c (addV d x'), quartic_swap23 p a b (addV d x') c, quartic_swap12 p a (addV d x') b c, quartic_swap34 p a b c d, quartic_swap23 p a b d c, quartic_swap12 p a d b c, quartic_swap34 p a b c x', quartic_swap23 p a b x' c, quartic_swap12 p a x' b c]
  exact quartic_add _ _ _ _ _ _

theorem quartic_mul4 (p : Poly) (s : F) (a b c d : V) : quartic p a b c (mulV s d)=s*quartic p a b c d := by
  rw [quartic_swap34 p a b c (mulV s d), quartic_swap23 p a b (mulV s d) c, quartic_swap12 p a (mulV s d) b c, quartic_swap34 p a b c d, quartic_swap23 p a b d c, quartic_swap12 p a d b c]
  exact quartic_mul _ _ _ _ _ _

theorem bilin_add2 (p : Poly) (x y z : V) : bilin p x (addV y z)=bilin p x y+bilin p x z := by
  rw [bilin_swap p x (addV y z),bilin_swap p x y,bilin_swap p x z,bilin_add]

theorem bilin_mul2 (p : Poly) (s : F) (x y : V) : bilin p x (mulV s y)=s*bilin p x y := by
  rw [bilin_swap p x (mulV s y),bilin_swap p x y,bilin_mul]

-- The scanner uses all ordered coordinate tuples but identifies symmetric
-- tensor values using the index of the increasing coordinate tuple.
abbrev Pair := Fin 4 × Fin 4
abbrev Quad := Fin 4 × Fin 4 × Fin 4 × Fin 4
def orderedPairs : List Pair := coords.flatMap fun i => coords.map fun j => (i,j)
def orderedQuads : List Quad := coords.flatMap fun i => coords.flatMap fun j => coords.flatMap fun k => coords.map fun l => (i,j,k,l)
def sortedPairs := orderedPairs.filter fun q => q.1≤q.2
def sortedQuads := orderedQuads.filter fun q => q.1≤q.2.1 && q.2.1≤q.2.2.1 && q.2.2.1≤q.2.2.2

def sortPair (q : Pair) : Pair := if q.1≤q.2 then q else (q.2,q.1)
def q12 (q : Quad) : Quad := if q.1≤q.2.1 then q else (q.2.1,q.1,q.2.2.1,q.2.2.2)
def q23 (q : Quad) : Quad := if q.2.1≤q.2.2.1 then q else (q.1,q.2.2.1,q.2.1,q.2.2.2)
def q34 (q : Quad) : Quad := if q.2.2.1≤q.2.2.2 then q else (q.1,q.2.1,q.2.2.2,q.2.2.1)
def sortQuad (q : Quad) : Quad := q12 (q23 (q12 (q34 (q23 (q12 q)))))

theorem pair_count : sortedPairs.length=10 := by decide
theorem quad_count : sortedQuads.length=35 := by decide
theorem sortPair_mem : ∀ i j : Fin 4, sortPair (i,j) ∈ sortedPairs := by decide
theorem sortQuad_mem : ∀ i j k l : Fin 4, sortQuad (i,j,k,l) ∈ sortedQuads := by decide

def pairIndex (q : Pair) : Fin 10 := ⟨sortedPairs.idxOf (sortPair q),by
  rcases q with ⟨i,j⟩
  rw [←pair_count]; exact List.idxOf_lt_length_iff.mpr (sortPair_mem i j)⟩
def quadIndex (q : Quad) : Fin 35 := ⟨sortedQuads.idxOf (sortQuad q),by
  rcases q with ⟨i,j,k,l⟩
  rw [←quad_count]; exact List.idxOf_lt_length_iff.mpr (sortQuad_mem i j k l)⟩
def pairAt (i : Fin 10) : Pair := sortedPairs[i.val]'(by rw [pair_count]; exact i.isLt)
def quadAt (i : Fin 35) : Quad := sortedQuads[i.val]'(by rw [quad_count]; exact i.isLt)
theorem pairAt_index (q : Pair) : pairAt (pairIndex q)=sortPair q := by
  unfold pairAt pairIndex; exact List.getElem_idxOf _
theorem quadAt_index (q : Quad) : quadAt (quadIndex q)=sortQuad q := by
  unfold quadAt quadIndex; exact List.getElem_idxOf _

def pairValue (p : Poly) (q : Pair) : F := bilin p (e q.1) (e q.2)
def quadValue (p : Poly) (q : Quad) : F := quartic p (e q.1) (e q.2.1) (e q.2.2.1) (e q.2.2.2)
theorem pairValue_sort (p : Poly) (q : Pair) : pairValue p (sortPair q)=pairValue p q := by
  unfold sortPair; split
  · rfl
  · exact bilin_swap _ _ _
theorem quadValue_q12 (p : Poly) (q : Quad) : quadValue p (q12 q)=quadValue p q := by
  unfold q12; split
  · rfl
  · exact quartic_swap12 _ _ _ _ _
theorem quadValue_q23 (p : Poly) (q : Quad) : quadValue p (q23 q)=quadValue p q := by
  unfold q23; split
  · rfl
  · exact quartic_swap23 _ _ _ _ _
theorem quadValue_q34 (p : Poly) (q : Quad) : quadValue p (q34 q)=quadValue p q := by
  unfold q34; split
  · rfl
  · exact quartic_swap34 _ _ _ _ _
theorem quadValue_sort (p : Poly) (q : Quad) : quadValue p (sortQuad q)=quadValue p q := by
  simp only [sortQuad,quadValue_q12,quadValue_q23,quadValue_q34]

def bcoef (p : Poly) (i : Fin 10) : F := pairValue p (pairAt i)
def qcoef (p : Poly) (i : Fin 35) : F := quadValue p (quadAt i)
theorem bcoef_index (p : Poly) (q : Pair) : bcoef p (pairIndex q)=pairValue p q := by
  rw [bcoef,pairAt_index,pairValue_sort]
theorem qcoef_index (p : Poly) (q : Quad) : qcoef p (quadIndex q)=quadValue p q := by
  rw [qcoef,quadAt_index,quadValue_sort]

def evalB (b : Fin 10 → F) (x y : V) : F :=
  sumOver orderedPairs (fun q => x q.1*y q.2*b (pairIndex q))
def evalQ (c : Fin 35 → F) (a b d e' : V) : F :=
  sumOver orderedQuads (fun q => a q.1*b q.2.1*d q.2.2.1*e' q.2.2.2*c (quadIndex q))

theorem bilin_basis (p : Poly) (x y : V) : bilin p x y=evalB (bcoef p) x y := by
  rw [linear_basis (fun v => bilin p v y) (fun u v => bilin_add p u v y) (fun s v => bilin_mul p s v y)]
  unfold evalB orderedPairs
  rw [sumOver_flatMap]
  apply sumOver_congr; intro i hi
  rw [linear_basis (fun v => bilin p (e i) v) (bilin_add2 p (e i)) (fun s v => bilin_mul2 p s (e i) v),←sumOver_mul]
  simp only [sumOver,List.map_map,Function.comp_def,bcoef_index,pairValue]
  congr 1
  apply List.map_congr_left; intro j hj; grind

theorem quartic_basis (p : Poly) (a b c d : V) : quartic p a b c d=evalQ (qcoef p) a b c d := by
  rw [linear_basis (fun v => quartic p v b c d) (fun x y => quartic_add p x y b c d) (fun s v => quartic_mul p s v b c d)]
  unfold evalQ orderedQuads
  rw [sumOver_flatMap]
  apply sumOver_congr; intro i hi
  rw [linear_basis (fun v => quartic p (e i) v c d) (fun x y => quartic_add2 p (e i) x c d y) (fun s v => quartic_mul2 p s (e i) v c d),←sumOver_mul,sumOver_flatMap]
  apply sumOver_congr; intro j hj
  rw [linear_basis (fun v => quartic p (e i) (e j) v d) (fun x y => quartic_add3 p (e i) (e j) x d y) (fun s v => quartic_mul3 p s (e i) (e j) v d),←sumOver_mul,←sumOver_mul,sumOver_flatMap]
  apply sumOver_congr; intro k hk
  rw [linear_basis (fun v => quartic p (e i) (e j) (e k) v) (fun x y => quartic_add4 p (e i) (e j) (e k) x y) (fun s v => quartic_mul4 p s (e i) (e j) (e k) v),←sumOver_mul,←sumOver_mul,←sumOver_mul]
  simp only [sumOver,List.map_map,Function.comp_def,qcoef_index,quadValue]
  congr 1
  apply List.map_congr_left; intro l hl; grind

theorem even_46 (p : Poly) (x : V) (h : ∀ m ∈ p, m.2.length=0 ∨ m.2.length=2 ∨ m.2.length=4) :
    eval p x=constant p+evalB (bcoef p) x x+evalQ (qcoef p) x x x x := by
  rw [even_decomp p x h,bilin_basis,quartic_basis]

-- The scanner uses S=-sum of original singletons and a=retained+removed
-- endpoints. The center must use S-a, not the total of a different list.
theorem pair_center_identity (xs : List CRTVec) (bs : List (List CRTVec)) (ys : Fin 12 → V)
    (g : Fin 12) (a b : V) (ha : atomCRT xs)
    (hp : xs.Perm (bs.flatten++singletonList ys++[(bin g,a),(bin g,b)]))
    (hbs : ∀ q ∈ bs, q.length=2) :
    sumV ((bs.map blockSumCRT).map Prod.snd)=subV (negativeOddSum (singletonList ys)) (addV a b) := by
  have hc := split_pair_compressed xs bs ys g a b ha hp hbs
  have hz := (sumV_zero _).mpr hc.2.1.2
  simp only [List.map_append,sumV_append,List.map_cons,List.map_nil,sumV] at hz
  funext k
  have hk := congrFun hz k
  simp only [negativeOddSum,subV,addV,zeroV] at hk ⊢
  grind

-- Literal input to the 46-column quartic deletion screen. No assumption
-- of distinct odd values, rank, a selected tensor, or a valid certificate.
theorem original_deletion_46 (xs : List CRTVec) (bs : List (List CRTVec)) (ys : Fin 12 → V)
    (g : Fin 12) (a b : V) (ha : atomCRT xs)
    (hp : xs.Perm (bs.flatten++singletonList ys++[(bin g,a),(bin g,b)]))
    (hbs : ∀ q ∈ bs, q.length=2 ∧ (blockSumCRT q).1=fun _ => 0) (hlen : bs.length=12) :
    ∃ c : F, ∃ B : Fin 10 → F, ∃ Q : Fin 35 → F,
      (∀ u, let x := subV (negativeOddSum (selectedList ys u)) (halfV (subV (negativeOddSum (singletonList ys)) (addV a b)))
        c+evalB B x x+evalQ Q x x x x=(if u=0 then 1 else 0)) ∧
      (∀ t : Tr, distinct t=true → avoids g (tc t) →
        sumOver (sortedTriples.filter (fun s => tc s==tc t)) (fun s => evalQ Q (ys g) (ys s.1) (ys s.2.1) (ys s.2.2))=2) := by
  obtain ⟨p,hp',he,hr⟩ := actual_pair_deletion xs bs ys g a b ha hp hbs hlen
  have hcenter := pair_center_identity xs bs ys g a b ha hp (fun q hq => (hbs q hq).1)
  rw [hcenter] at he
  refine ⟨constant p,bcoef p,qcoef p,?_,?_⟩
  · intro u; dsimp only
    rw [←even_46 _ _ hp']
    exact he u
  · intro t hd hav
    simpa only [←quartic_basis] using hr t hd hav

#print axioms pair_center_identity
#print axioms original_deletion_46
#print axioms pair_count
#print axioms quad_count
#print axioms bilin_basis
#print axioms quartic_basis
#print axioms even_46
#print axioms quartic_swap12
#print axioms quartic_swap23
#print axioms quartic_swap34
#print axioms even_decomp
#print axioms linear_basis
end DavenportTensorBasis117
