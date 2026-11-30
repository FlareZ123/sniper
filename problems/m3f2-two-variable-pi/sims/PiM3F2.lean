import Std.Tactic.BVDecide

namespace PiM3F2
abbrev Mat := BitVec 9
abbrev Coeff := BitVec 127

def ent (a b : Mat) (i j : Nat) : Bool :=
  ((a.getLsbD (3*i) && b.getLsbD j) ^^ (a.getLsbD (3*i+1) && b.getLsbD (3+j))) ^^ (a.getLsbD (3*i+2) && b.getLsbD (6+j))

def mul (a b : Mat) : Mat :=
  (if ent a b 0 0 then 1 else 0) |||
  (if ent a b 0 1 then 2 else 0) |||
  (if ent a b 0 2 then 4 else 0) |||
  (if ent a b 1 0 then 8 else 0) |||
  (if ent a b 1 1 then 16 else 0) |||
  (if ent a b 1 2 then 32 else 0) |||
  (if ent a b 2 0 then 64 else 0) |||
  (if ent a b 2 1 then 128 else 0) |||
  (if ent a b 2 2 then 256 else 0)

def word (a b : Mat) (w : Nat) : Mat :=
  if h : w ≤ 1 then 273 else
    mul (word a b (w / 2)) (if w % 2 = 0 then a else b)
termination_by w
decreasing_by omega

def row (a b : Mat) (k : Nat) : Coeff :=
  (List.range 127).foldl (fun r j => r ||| (if (word a b (j+1)).getLsbD k then (1 : Coeff) <<< j else 0)) 0

def dotN {w : Nat} (a b : BitVec w) : Nat → Bool
  | 0 => false
  | n+1 => dotN a b n ^^ (a.getLsbD n && b.getLsbD n)

theorem dot_xor_left {w : Nat} (a b c : BitVec w) (n : Nat) :
    dotN (a ^^^ b) c n = (dotN a c n ^^ dotN b c n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dotN, ih, BitVec.getLsbD_xor]
    generalize dotN a c n = u
    generalize dotN b c n = v
    generalize a.getLsbD n = x
    generalize b.getLsbD n = y
    generalize c.getLsbD n = z
    cases u <;> cases v <;> cases x <;> cases y <;> cases z <;> decide

theorem dot_zero_left {w : Nat} (c : BitVec w) (n : Nat) : dotN 0 c n = false := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [dotN, ih]
    simp

def combine (rs : List Coeff) (c : Coeff) (i : Nat) : Coeff :=
  match rs with
  | [] => 0
  | r::rest => (if c.getLsbD i then r else 0) ^^^ combine rest c (i+1)

theorem dot_combine_zero (p c : Coeff) (rs : List Coeff) (i : Nat)
    (h : ∀ r ∈ rs, dotN r p 127 = false) : dotN (combine rs c i) p 127 = false := by
  induction rs generalizing i with
  | nil => exact dot_zero_left p 127
  | cons r rs ih =>
    have hr : dotN r p 127 = false := h r (by simp)
    have hrest : ∀ q ∈ rs, dotN q p 127 = false := by
      intro q hq
      exact h q (by simp [hq])
    rw [combine, dot_xor_left, ih (i+1) hrest]
    split
    · rw [hr]; rfl
    · rw [dot_zero_left]; rfl

theorem singleton_bit (i j : Nat) (hi : i < 127) :
    ((1 : Coeff) <<< i).getLsbD j = decide (j = i) := by
  simp only [BitVec.getLsbD_shiftLeft, BitVec.getLsbD_one]
  by_cases h : j = i
  · subst j; simp [hi]
  · by_cases hj : j < i
    · simp [hj, h]
    · have hh : j - i ≠ 0 := by omega
      simp [hh, h]

theorem dot_singleton (p : Coeff) (i n : Nat) (hi : i < 127) :
    dotN ((1 : Coeff) <<< i) p n = (if i < n then p.getLsbD i else false) := by
  induction n with
  | zero => simp [dotN]
  | succ n ih =>
    rw [dotN, ih, singleton_bit i n hi]
    by_cases h : n = i
    · subst n; simp
    · by_cases hlt : i < n
      · have h2 : i < n+1 := by omega
        simp [h, hlt, h2]
      · have h2 : ¬ i < n+1 := by omega
        simp [h, hlt, h2]

-- Binary-tree word indices: 1 is empty; 2w appends X, 2w+1 appends Y.
def points : List (Nat × Nat × Nat) := [
  (0, 0, 0), (0, 1, 0), (0, 2, 1), (0, 10, 0), (0, 11, 0), (0, 11, 1), (0, 12, 5), (1, 0, 0),
  (1, 1, 0), (1, 2, 1), (1, 3, 1), (1, 8, 3), (1, 9, 3), (1, 10, 0), (1, 10, 1), (1, 10, 3),
  (1, 10, 4), (1, 11, 0), (1, 11, 1), (1, 11, 3), (1, 11, 4), (1, 12, 5), (1, 13, 5), (1, 18, 1),
  (1, 19, 1), (1, 24, 3), (1, 25, 3), (1, 26, 0), (1, 26, 1), (1, 26, 3), (1, 26, 4), (1, 27, 0),
  (1, 27, 4), (1, 28, 5), (1, 29, 5), (1, 30, 2), (1, 30, 5), (1, 34, 2), (1, 35, 2), (1, 42, 5),
  (1, 82, 7), (1, 86, 1), (1, 90, 6), (1, 90, 7), (1, 96, 3), (1, 97, 3), (1, 98, 0), (1, 162, 1),
  (1, 168, 3), (2, 0, 1), (2, 1, 1), (2, 8, 0), (2, 8, 1), (2, 8, 3), (2, 8, 4), (2, 9, 0),
  (2, 9, 1), (2, 9, 3), (2, 9, 4), (2, 10, 0), (2, 10, 1), (2, 10, 3), (2, 10, 4), (2, 11, 0),
  (2, 11, 1), (2, 12, 2), (2, 12, 5), (2, 13, 2), (2, 16, 1), (2, 17, 1), (2, 32, 2), (2, 64, 7),
  (2, 80, 7), (2, 88, 7), (10, 0, 0), (10, 1, 0), (10, 1, 1), (10, 1, 3), (10, 1, 4), (10, 2, 0),
  (10, 2, 1), (10, 2, 3), (10, 2, 4), (10, 3, 0), (10, 4, 2), (10, 5, 2), (10, 5, 5), (10, 6, 2),
  (10, 6, 5), (10, 9, 0), (10, 10, 0), (10, 11, 1), (10, 11, 3), (10, 11, 4), (10, 12, 2), (10, 12, 5),
  (10, 20, 2), (10, 64, 6), (10, 65, 6), (10, 65, 7), (10, 66, 7), (10, 67, 6), (10, 68, 0), (10, 68, 1),
  (10, 68, 2), (10, 68, 3), (10, 68, 5), (10, 68, 8), (10, 70, 0), (11, 0, 0), (11, 0, 1), (11, 1, 0),
  (11, 1, 1), (11, 1, 3), (11, 1, 4), (11, 2, 0), (11, 2, 1), (11, 2, 4), (11, 4, 2), (11, 4, 5),
  (11, 5, 2), (11, 5, 5), (11, 64, 6), (11, 65, 6), (12, 0, 5), (12, 2, 5), (85, 2, 1)]

def rows : List Coeff := points.map fun (a,b,k) => row (BitVec.ofNat 9 a) (BitVec.ofNat 9 b) k

def cert : Array Coeff := #[
  1, 562949953421312, 4, 21267647932558653966460912964485513216,
  1180591620717411303424, 2361183241434822606848, 64, 21268296969665989709380973705060941824,
  996920996858030898383310079416861188, 222344484061250843492743748902670, 1743832619350542861937, 1139060125233710802026626001526792761,
  885598526780621193314, 2643745274596803778660, 92, 1947111321950560361261886076878976,
  664613997892457936451903530140172804, 69717841143616496178762147425493459845, 16241018766464151622460571480914848452, 63803166141879988293357825393923392313,
  79537648935984433133526466654, 17652509000656584280565, 7980569389630617879637, 6455972266829696960987287994913464889,
  17902553741252855912210761006001089166, 98741380994152069456440150801, 73786976866071019534, 1951876897612252127410332217866033135,
  7981148103197426270829, 78416677160758699574, 54, 21268296969665970819914479276526665856,
  996920996838688085269476012621562368, 91152291612453084099764116180784403184, 602609472998604265760445301746258, 222187277505199008457755725982212,
  162259450915419292325592689737229, 643650333978984617856975522781700, 4607009297788434413728473358514, 91152291612455483061941354610226909808,
  602629260696382824522629473331798, 222344484061250847433393422851854, 1706939131203123758709, 643174292221838719868424637262976,
  231305076777695821332, 17652729680314266894887, 8230143109551162130467, 1139060283690035830555301188614693437,
  162259276830101258811792277306889, 633063394869959483090197313823490, 20302738902116466969416163376190, 222345580277758980143559045343872,
  885589519581366452326, 17413890542332891695189, 8042935239958833988152, 633509129155977291311401173863093,
  24889438244253218671742519943356, 15052975566912206409780, 8052773341284822958607, 32085831210251065123126318284,
  8045232075768792941110, 204143668069069326421, 82, 21269595043880623416288106329143246977,
  664613997911801930157358314346774532, 85402898729217586321229337703524521139, 16241296223517086464257379651160688295, 154477544258534102811827435452546083763,
  3323510360007097844183914051079296545, 3521898164482793419326580891429799110, 4607009290416680911677245646062, 154455903690132712241287579667917831695,
  440370448094981799504554418033185, 166569422390073337192541138962458, 81149542177530960059922443929191, 56569638863170087415905108833434,
  85736667055438382039438380572912, 431031422110298087108151946466237, 8230143250151203143786, 90674600461162771329521651632534645683,
  3323510359678271201838103833156834336, 166567855507103470297048973112614, 81149542178203722972006335989334, 222344204026393975086500466852665,
  79537647755390560616301477983, 351550511438179294825780550997166, 142661655791154, 3521842387856392671318208277551608152,
  85736667055208230084321762156732, 351550511438179294636906139634585, 142018738127384, 431031422117912858525179607854905,
  199204311399499, 520292077016292, 10910579311111, 6455972108373374293641854242648173113,
  17902391481976026696550475994342888613, 3568390041937219907723373149411894009, 20302738902042679993048303320123, 466496162564117199662503310430427,
  101471585204192214233383665317910, 82784013808018158616665566431738, 8042935228569636372512, 3568364690494446649767663070933461979,
  101471585205077803752960734705717, 98741378632950813623108061968, 571232813134, 82784013824841463637767972635045,
  57623691132517, 305035722094105, 13152286933588, 1952096518585889871872586543137834366,
  24889438236880886340498783181960, 82785534051420794794421064639678, 8052773342376818459159, 82785534065293178647129945877660,
  58191701540430, 304574928783384, 13074975490602, 32085831288668022669427215603,
  8045232122003284295171, 305563496015456, 13074974376533, 204143967136198527004,
  3179367694891, 1098096801287, 127]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cert_ok : ∀ i : Fin 127, combine rows cert[i.val]! 0 = (1 : Coeff) <<< i.val := by
  native_decide

theorem no_identity_degree6 (p : Coeff)
    (h : ∀ a b : Mat, ∀ k : Nat, dotN (row a b k) p 127 = false) : p = 0 := by
  have hz : ∀ r ∈ rows, dotN r p 127 = false := by
    intro r hr
    obtain ⟨⟨a,b,k⟩, _, rfl⟩ := List.mem_map.mp hr
    exact h (BitVec.ofNat 9 a) (BitVec.ofNat 9 b) k
  apply BitVec.eq_of_getLsbD_eq_iff.mpr
  intro i hi
  have hc := dot_combine_zero p cert[i]! rows 0 hz
  rw [cert_ok ⟨i,hi⟩, dot_singleton p i 127 hi, if_pos hi] at hc
  simpa using hc

#print axioms no_identity_degree6

def comm (a b : Mat) : Mat := mul a b ^^^ mul b a

def identity (a b : Mat) : Mat :=
  let a2 := mul a a
  let a3 := mul a2 a
  let a4 := mul a3 a
  comm (comm (a3 ^^^ a4) b) (comm a b) ^^^ comm (comm a3 b) (comm a2 b)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem identity_finite : ∀ a b : Fin 512, identity (BitVec.ofNat 9 a.val) (BitVec.ofNat 9 b.val) = 0 := by
  native_decide

theorem identity_zero (a b : Mat) : identity a b = 0 := by
  simpa using identity_finite a.toFin b.toFin

#print axioms identity_zero
end PiM3F2
