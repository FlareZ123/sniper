import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace CantorvalGrid41

def digits (ws : List Nat) : List Nat :=
  ws.foldl (fun ds w => ds ++ ds.map (w + ·)) [0]

-- All exact numerator values of finite subsums at the nth scale.
def sums (B : Nat) (D : List Nat) : Nat → List Nat
  | 0 => [0]
  | n+1 => (sums B D n).flatMap (fun x => D.map (fun d => B*x+d))

def states (cap mask : Nat) : List Nat :=
  (List.range (cap+1)).filter (fun i => mask.testBit i)

def step (B cap : Nat) (D : List Nat) (mask b : Nat) : List Nat :=
  (List.range (cap+1)).filter (fun q => (states cap mask).any (fun p =>
    D.any (fun d => d+q == B*p+b)))

-- A certificate may discard states, but may not invent states.
def transOK (B cap : Nat) (D : List Nat) (mask target b : Nat) : Bool :=
  (states cap target).all (fun q => (step B cap D mask b).contains q)

def closed (B c1 c2 : Nat) (D E : List Nat) (L : List (Nat × Nat)) : Bool :=
  L.all fun src => (List.range B).all fun b => L.any fun dst =>
    transOK B c1 D src.1 dst.1 b && transOK B c2 E src.2 dst.2 b

def live (c1 c2 : Nat) (L : List (Nat × Nat)) : Bool :=
  L.all fun s => !(states c1 s.1).isEmpty || !(states c2 s.2).isEmpty

-- A mask is valid at grid point k exactly when every carry in it has a
-- corresponding integer numerator of an actual finite subsum.
def Valid (B cap : Nat) (D : List Nat) (n k mask : Nat) : Prop :=
  ∀ q ∈ states cap mask, ∃ v ∈ sums B D n, v+q=k

theorem extendValid {B cap n k mask target b : Nat} {D : List Nat}
    (h : Valid B cap D n k mask)
    (he : transOK B cap D mask target b = true) :
    Valid B cap D (n+1) (B*k+b) target := by
  intro q hq
  have hmem : q ∈ step B cap D mask b := by
    simpa using List.all_eq_true.mp he q hq
  have hh := (List.mem_filter.mp hmem).2
  obtain ⟨p,hp,hp'⟩ := List.any_eq_true.mp hh
  obtain ⟨d,hd,hd'⟩ := List.any_eq_true.mp hp'
  have heq : d+q=B*p+b := by simpa using hd'
  obtain ⟨v,hv,hv'⟩ := h p hp
  refine ⟨B*v+d, ?_, ?_⟩
  · simp only [sums, List.mem_flatMap, List.mem_map]
    exact ⟨v,hv,d,hd,rfl⟩
  · calc
      B*v+d+q = B*v+(d+q) := by omega
      _ = B*v+(B*p+b) := by rw [heq]
      _ = B*(v+p)+b := by rw [Nat.mul_add]; omega
      _ = B*k+b := by rw [hv']

-- Entire integer-grid coverage at arbitrary depth, not a bounded-word test.
theorem allGrid {B c1 c2 : Nat} {D E : List Nat} {L : List (Nat × Nat)}
    (hB : 0 < B) (hc : closed B c1 c2 D E L = true)
    (n j : Nat) (src : Nat × Nat) (hs : src ∈ L)
    (hD : Valid B c1 D 0 j src.1) (hE : Valid B c2 E 0 j src.2)
    (k : Nat) (hk : k < B^n) :
    ∃ dst ∈ L, Valid B c1 D n (j*B^n+k) dst.1 ∧
      Valid B c2 E n (j*B^n+k) dst.2 := by
  induction n generalizing k with
  | zero =>
    have hk0 : k=0 := by simpa using hk
    subst k
    exact ⟨src,hs,by simpa using hD,by simpa using hE⟩
  | succ n ih =>
    have hdiv : k/B < B^n := (Nat.div_lt_iff_lt_mul hB).mpr (by simpa [Nat.pow_succ] using hk)
    obtain ⟨prev,hprev,h1,h2⟩ := ih (k/B) hdiv
    have hb : k%B < B := Nat.mod_lt k hB
    obtain ⟨dst,hdst,hd⟩ := List.any_eq_true.mp
      (List.all_eq_true.mp (List.all_eq_true.mp hc prev hprev) (k%B) (List.mem_range.mpr hb))
    have he : transOK B c1 D prev.1 dst.1 (k%B) = true ∧
        transOK B c2 E prev.2 dst.2 (k%B) = true := by simpa using hd
    have hm : B*(j*B^n+k/B)+k%B=j*B^(n+1)+k := by
      rw [Nat.mul_add, Nat.pow_succ]
      rw [show B*(j*B^n)=j*(B^n*B) by ac_rfl]
      have h := Nat.mod_add_div k B
      omega
    exact ⟨dst,hdst,hm ▸ extendValid h1 he.1,hm ▸ extendValid h2 he.2⟩

theorem capBound {cap mask q : Nat} (h : q ∈ states cap mask) : q ≤ cap := by
  have h' := List.mem_range.mp (List.mem_filter.mp h).1
  omega

theorem nonemptyApprox {B c1 c2 n k : Nat} {D E : List Nat} {L : List (Nat × Nat)}
    {dst : Nat × Nat} (hl : live c1 c2 L = true) (hmem : dst ∈ L)
    (hD : Valid B c1 D n k dst.1) (hE : Valid B c2 E n k dst.2) :
    (∃ v ∈ sums B D n, ∃ q ≤ c1, v+q=k) ∨
    (∃ v ∈ sums B E n, ∃ q ≤ c2, v+q=k) := by
  have h := List.all_eq_true.mp hl dst hmem
  simp only [Bool.or_eq_true, Bool.not_eq_true'] at h
  rcases h with h | h
  · obtain ⟨q,hq⟩ := List.exists_mem_of_ne_nil _ (List.isEmpty_eq_false_iff.mp h)
    obtain ⟨v,hv,heq⟩ := hD q hq
    exact Or.inl ⟨v,hv,q,capBound hq,heq⟩
  · obtain ⟨q,hq⟩ := List.exists_mem_of_ne_nil _ (List.isEmpty_eq_false_iff.mp h)
    obtain ⟨v,hv,heq⟩ := hE q hq
    exact Or.inr ⟨v,hv,q,capBound hq,heq⟩

def A8 := digits [1,4,6]
def B8 := digits [3,12,18]
def L8 : List (Nat × Nat) := [(1, 1), (3, 2), (2, 4), (0, 9), (1, 18), (3, 4), (3, 8), (3, 16), (3, 0), (3, 1), (3, 9), (2, 18), (0, 4), (1, 9), (3, 18), (0, 18), (1, 4), (2, 9)]

theorem closed8 : closed 8 1 4 A8 B8 L8 = true := by decide
theorem live8 : live 1 4 L8 = true := by decide

theorem originalGrid (n k : Nat) (hk : k<8^n) :
    (∃ v ∈ sums 8 A8 n, ∃ q ≤ 1, v+q=k) ∨
    (∃ v ∈ sums 8 B8 n, ∃ q ≤ 4, v+q=k) := by
  have h1 : Valid 8 1 A8 0 0 1 := by
    intro q hq
    have hh : q=0 := by change q ∈ [0] at hq; simpa using hq
    subst q
    exact ⟨0,by simp [sums],rfl⟩
  have h2 : Valid 8 4 B8 0 0 1 := by
    intro q hq
    have hh : q=0 := by change q ∈ [0] at hq; simpa using hq
    subst q
    exact ⟨0,by simp [sums],rfl⟩
  obtain ⟨dst,hm,hA,hB⟩ := allGrid (by decide : 0<8) closed8 n 0 (1,1) (by decide) h1 h2 k hk
  simpa using nonemptyApprox live8 hm hA hB

def A6 := digits [2,7,9]
def B6 := digits [3,4,11]
def L6 : List (Nat × Nat) := [(0,6),(0,11),(0,12),(1,1),(2,2),(4,3),(5,0),(6,0),(10,0)]

theorem closed6 : closed 6 3 3 A6 B6 L6 = true := by decide
theorem live6 : live 3 3 L6 = true := by decide

theorem pureGrid (n j k : Nat) (hj : j ≤ 1) (hk : k<6^n) :
    (∃ v ∈ sums 6 A6 n, ∃ q ≤ 3, v+q=j*6^n+k) ∨
    (∃ v ∈ sums 6 B6 n, ∃ q ≤ 3, v+q=j*6^n+k) := by
  have hjs : j=0 ∨ j=1 := by omega
  have hs : (2^j,2^j) ∈ L6 := by rcases hjs with h|h <;> subst j <;> decide
  have hh : states 3 (2^j) = [j] := by rcases hjs with h|h <;> subst j <;> decide
  have h1 : Valid 6 3 A6 0 j (2^j) := by
    intro q hq
    have hq' : q=j := by rw [hh] at hq; simpa using hq
    exact ⟨0,by simp [sums],by simp [hq']⟩
  have h2 : Valid 6 3 B6 0 j (2^j) := by
    intro q hq
    have hq' : q=j := by rw [hh] at hq; simpa using hq
    exact ⟨0,by simp [sums],by simp [hq']⟩
  obtain ⟨dst,hm,hA,hB⟩ := allGrid (by decide : 0<6) closed6 n j (2^j,2^j) hs h1 h2 k hk
  exact nonemptyApprox live6 hm hA hB

#print axioms extendValid
#print axioms allGrid
#print axioms nonemptyApprox
#print axioms closed8
#print axioms live8
#print axioms originalGrid
#print axioms closed6
#print axioms live6
#print axioms pureGrid
end CantorvalGrid41
