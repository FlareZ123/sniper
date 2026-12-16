import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
namespace SixGenerator86

def dot : List Nat → List Nat → Nat
  | g::gs, a::as => g*a + dot gs as
  | _, _ => 0

def factors : List Nat → Nat → List (List Nat)
  | [], s => if s = 0 then [[]] else []
  | g::gs, s => (List.range (s/g+1)).flatMap fun a =>
      (factors gs (s-g*a)).map (a::·)

theorem factor_mem (gs : List Nat) (hpos : ∀ g ∈ gs, 0 < g) (s : Nat) (as : List Nat) :
    as ∈ factors gs s ↔ as.length = gs.length ∧ dot gs as = s := by
  induction gs generalizing s as with
  | nil =>
    cases as <;> simp [factors, dot, eq_comm]
  | cons g gs ih =>
    have hg : 0 < g := hpos g (by simp)
    have hgs : ∀ g ∈ gs, 0 < g := by
      intro g' h; exact hpos g' (by simp [h])
    cases as with
    | nil => simp [factors, dot, List.mem_flatMap]
    | cons a as =>
      simp only [factors, List.mem_flatMap, List.mem_range, List.mem_map, List.cons.injEq,
        List.length_cons, Nat.add_right_cancel_iff, dot]
      constructor
      · rintro ⟨b,hb,c,hc,hba,hca⟩
        subst b; subst c
        obtain ⟨hl,hd⟩ := (ih hgs _ _).mp hc
        refine ⟨hl,?_⟩
        have hle : a ≤ s/g := by omega
        have hm : g*a ≤ s := by
          rw [Nat.mul_comm]
          exact (Nat.le_div_iff_mul_le hg).mp hle
        omega
      · rintro ⟨hl,hd⟩
        have hm : g*a ≤ s := by omega
        have ha : a ≤ s/g := (Nat.le_div_iff_mul_le hg).mpr (by simpa [Nat.mul_comm] using hm)
        refine ⟨a,by omega,as,(ih hgs _ _).mpr ⟨hl,by omega⟩,rfl,rfl⟩


private theorem isolate_dvd (c g a r s : Nat) (hc : Nat.Coprime c g)
    (hs : c ∣ s) (hr : c ∣ r) (he : g*a+r=s) : c ∣ a := by
  apply hc.dvd_of_dvd_mul_left
  apply (Nat.dvd_add_iff_left hr).mpr
  rwa [he]

def G : List Nat := [8720120409, 8737934751, 8750224392, 8787301614, 8817190395, 8862406756]
def C : List Nat := [109, 89, 79, 59, 49, 39]
def D : List Nat := [11, 9, 8, 6, 5, 4]
def S : Nat := 2160211646775
def L : Nat := 86408465871
def j : Nat := 246

theorem generators : G.Nodup ∧ (∀ g ∈ G, 8720120409 ≤ g ∧ g < 2*8720120409) ∧
    G.foldl Nat.gcd 0 = 1 := by
  exact ⟨by decide, by decide, by rfl⟩

theorem scaling (a b c d e f : Nat) (h : 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f = 2160211646775) :
    ∃ u v w x y z : Nat, a = 109*u ∧ b = 89*v ∧ c = 79*w ∧
      d = 59*x ∧ e = 49*y ∧ f = 39*z ∧ 11*u+9*v+8*w+6*x+5*y+4*z=25 := by
  have ha0 : 109 ∣ a := isolate_dvd 109 8720120409 a (8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f) 2160211646775
    (by rfl) (⟨19818455475, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨80164539, by rfl⟩ : 109 ∣ 8737934751) b) (Nat.dvd_mul_right_of_dvd (⟨80277288, by rfl⟩ : 109 ∣ 8750224392) c)) (Nat.dvd_mul_right_of_dvd (⟨80617446, by rfl⟩ : 109 ∣ 8787301614) d)) (Nat.dvd_mul_right_of_dvd (⟨80891655, by rfl⟩ : 109 ∣ 8817190395) e)) (Nat.dvd_mul_right_of_dvd (⟨81306484, by rfl⟩ : 109 ∣ 8862406756) f)) (by calc
      8720120409*a + (8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  have ha1 : 89 ∣ b := isolate_dvd 89 8737934751 b (8720120409*a + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f) 2160211646775
    (by rfl) (⟨24272040975, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨97978881, by rfl⟩ : 89 ∣ 8720120409) a) (Nat.dvd_mul_right_of_dvd (⟨98317128, by rfl⟩ : 89 ∣ 8750224392) c)) (Nat.dvd_mul_right_of_dvd (⟨98733726, by rfl⟩ : 89 ∣ 8787301614) d)) (Nat.dvd_mul_right_of_dvd (⟨99069555, by rfl⟩ : 89 ∣ 8817190395) e)) (Nat.dvd_mul_right_of_dvd (⟨99577604, by rfl⟩ : 89 ∣ 8862406756) f)) (by calc
      8737934751*b + (8720120409*a + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  have ha2 : 79 ∣ c := isolate_dvd 79 8750224392 c (8720120409*a + 8737934751*b + 8787301614*d + 8817190395*e + 8862406756*f) 2160211646775
    (by rfl) (⟨27344451225, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨110381271, by rfl⟩ : 79 ∣ 8720120409) a) (Nat.dvd_mul_right_of_dvd (⟨110606769, by rfl⟩ : 79 ∣ 8737934751) b)) (Nat.dvd_mul_right_of_dvd (⟨111231666, by rfl⟩ : 79 ∣ 8787301614) d)) (Nat.dvd_mul_right_of_dvd (⟨111610005, by rfl⟩ : 79 ∣ 8817190395) e)) (Nat.dvd_mul_right_of_dvd (⟨112182364, by rfl⟩ : 79 ∣ 8862406756) f)) (by calc
      8750224392*c + (8720120409*a + 8737934751*b + 8787301614*d + 8817190395*e + 8862406756*f) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  have ha3 : 59 ∣ d := isolate_dvd 59 8787301614 d (8720120409*a + 8737934751*b + 8750224392*c + 8817190395*e + 8862406756*f) 2160211646775
    (by rfl) (⟨36613756725, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨147798651, by rfl⟩ : 59 ∣ 8720120409) a) (Nat.dvd_mul_right_of_dvd (⟨148100589, by rfl⟩ : 59 ∣ 8737934751) b)) (Nat.dvd_mul_right_of_dvd (⟨148308888, by rfl⟩ : 59 ∣ 8750224392) c)) (Nat.dvd_mul_right_of_dvd (⟨149443905, by rfl⟩ : 59 ∣ 8817190395) e)) (Nat.dvd_mul_right_of_dvd (⟨150210284, by rfl⟩ : 59 ∣ 8862406756) f)) (by calc
      8787301614*d + (8720120409*a + 8737934751*b + 8750224392*c + 8817190395*e + 8862406756*f) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  have ha4 : 49 ∣ e := isolate_dvd 49 8817190395 e (8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8862406756*f) 2160211646775
    (by rfl) (⟨44085951975, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨177961641, by rfl⟩ : 49 ∣ 8720120409) a) (Nat.dvd_mul_right_of_dvd (⟨178325199, by rfl⟩ : 49 ∣ 8737934751) b)) (Nat.dvd_mul_right_of_dvd (⟨178576008, by rfl⟩ : 49 ∣ 8750224392) c)) (Nat.dvd_mul_right_of_dvd (⟨179332686, by rfl⟩ : 49 ∣ 8787301614) d)) (Nat.dvd_mul_right_of_dvd (⟨180865444, by rfl⟩ : 49 ∣ 8862406756) f)) (by calc
      8817190395*e + (8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8862406756*f) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  have ha5 : 39 ∣ f := isolate_dvd 39 8862406756 f (8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e) 2160211646775
    (by rfl) (⟨55390042225, by rfl⟩) (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_add (Nat.dvd_mul_right_of_dvd (⟨223592831, by rfl⟩ : 39 ∣ 8720120409) a) (Nat.dvd_mul_right_of_dvd (⟨224049609, by rfl⟩ : 39 ∣ 8737934751) b)) (Nat.dvd_mul_right_of_dvd (⟨224364728, by rfl⟩ : 39 ∣ 8750224392) c)) (Nat.dvd_mul_right_of_dvd (⟨225315426, by rfl⟩ : 39 ∣ 8787301614) d)) (Nat.dvd_mul_right_of_dvd (⟨226081805, by rfl⟩ : 39 ∣ 8817190395) e)) (by calc
      8862406756*f + (8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e) = 8720120409*a + 8737934751*b + 8750224392*c + 8787301614*d + 8817190395*e + 8862406756*f := by ac_rfl
      _ = 2160211646775 := h)
  obtain ⟨u, h0⟩ := ha0
  obtain ⟨v, h1⟩ := ha1
  obtain ⟨w, h2⟩ := ha2
  obtain ⟨x, h3⟩ := ha3
  obtain ⟨y, h4⟩ := ha4
  obtain ⟨z, h5⟩ := ha5
  refine ⟨u,v,w,x,y,z,h0,h1,h2,h3,h4,h5,?_⟩
  rw [h0,h1,h2,h3,h4,h5] at h
  omega

theorem scaled_value (u v w x y z : Nat) (h : 11*u+9*v+8*w+6*x+5*y+4*z=25) :
    8720120409*(109*u) + 8737934751*(89*v) + 8750224392*(79*w) + 8787301614*(59*x) + 8817190395*(49*y) + 8862406756*(39*z) = 2160211646775 := by omega

theorem reversed_length (u v w x y z : Nat) (h : 11*u+9*v+8*w+6*x+5*y+4*z=25) :
    109*u+89*v+79*w+59*x+49*y+39*z + (u+v+w+x+y+z) = 250 := by omega

def reducedFiber : List (List Nat) := (factors D 25).filter (fun a => a.sum ≤ 4)

def expected : List (List Nat) := [
  [0,0,1,2,1,0], [0,0,2,0,1,1], [0,1,0,1,2,0], [0,1,0,2,0,1],
  [0,1,1,0,0,2], [0,1,2,0,0,0], [1,0,0,0,2,1], [1,0,0,1,0,2],
  [1,0,1,1,0,0], [1,1,0,0,1,0]]

theorem reduced_exact : reducedFiber = expected := by decide

theorem reduced_iff (a : List Nat) : a ∈ expected ↔ a.length = 6 ∧ dot D a = 25 ∧ a.sum ≤ 4 := by
  rw [←reduced_exact]
  simp only [reducedFiber, List.mem_filter, decide_eq_true_eq]
  rw [factor_mem D (by decide)]
  simp [D, and_assoc]

-- A face mask on vertices 0..6. Vertex 6 is the cone vertex.
def liftMask (a : List Nat) : Nat :=
  (a.zipIdx.foldl (fun m (x,i) => if x>0 then m + 2^i else m) 0) +
  (if a.sum < 4 then 64 else 0)

def facets := expected.map liftMask

def contained (a b : Nat) : Bool := (a &&& b) == a

def faces (fs : List Nat) : List Nat := (List.range 128).filter (fun a => fs.any (contained a))

def collapse (K : List Nat) (maximal free : Nat) : List Nat := K.filter (fun a => a != maximal && a != free)

def validPair (K : List Nat) (maximal free : Nat) : Bool :=
  (K.contains maximal) && (K.contains free) && contained free maximal &&
  ((List.range 7).filter (fun i => (maximal.testBit i) && !(free.testBit i))).length == 1 &&
  ((K.filter (fun a => a != free && contained free a)) == [maximal])

def K0 := faces facets
def K1 := collapse K0 83 82  -- 0146,146
def K2 := collapse K1 81 80  -- 046,46
def K3 := collapse K2 77 76  -- 0236,236
def K4 := collapse K3 73 72  -- 036,36

theorem four_collapses : validPair K0 83 82 = true ∧ validPair K1 81 80 = true ∧
    validPair K2 77 76 = true ∧ validPair K3 73 72 = true := by decide

theorem final_complex : K4 = faces [67,69,70,19,13,41,49,38,42,26,52,28] := by decide

theorem base_pattern : faces [7,19,13,41,49,38,42,26,52,28] =
    (List.range 64).filter (fun a => [7,19,13,41,49,38,42,26,52,28].any (contained a)) := by decide

#print axioms factor_mem
#print axioms generators
#print axioms scaling
#print axioms scaled_value
#print axioms reversed_length
#print axioms reduced_exact
#print axioms reduced_iff
#print axioms four_collapses
#print axioms final_complex
#print axioms base_pattern
end SixGenerator86
