import Std

/- Exact finite certificate for the nine-label reserved-interval lift.
Affine pair (a,b) denotes a*r+b. Certificate encoding: in the sorted
support, x is row index, next two hexadecimal bytes give y and z indices. -/
namespace ReservePadding9
abbrev Aff := Int × Int
abbrev Row (α : Type) := α × α × α

def ev (r : Int) (p : Aff) : Int := p.1*r+p.2
def plus (p q : Aff) : Aff := (p.1+q.1,p.2+q.2)
def zeroRow (x : Row Aff) : Bool := plus (plus x.1 x.2.1) x.2.2 == (0,0)
def reserve : List Aff := [(-1,0),(-1,1),(0,-2),(0,-1),(0,0),(0,1),(0,2),(1,-1),(1,0)]
def digits : List Int := [-3,-2,-1,0,1,2,3]
def lifted : List Aff := digits.flatMap fun d => reserve.map fun p => plus p (2*d,d)
def extraLo (s : Nat) : List Aff := ((List.range s).reverse).map fun (i : Nat) => (-7,-4-(i:Int))
def extraHi (s : Nat) : List Aff := (List.range s).map fun (i : Nat) => (7,4+(i:Int))
def ambient (s : Nat) : List Aff := extraLo s ++ lifted ++ extraHi s
def target (s : Nat) : List Aff := reserve.map fun p => (7*p.1,(3+(s:Int))*p.1+p.2)
def residual (s : Nat) : List Aff := (ambient s).filter fun p => !(target s).contains p
def base (c : Nat) : List Int := ((List.range (c-3)).reverse.map fun (i : Nat) => -(3+(i:Int))) ++ (List.range (c-3)).map (fun (i : Nat) => 3+(i:Int))

def hex (c : Char) : Nat := if c ≤ '9' then c.toNat-'0'.toNat else c.toNat-'a'.toNat+10
def decode : List Char → List (Nat × Nat)
  | a::b::c::d::rest => (16*hex a+hex b,16*hex c+hex d)::decode rest
  | _ => []
def unpack {α : Type} [Inhabited α] (xs : List α) (s : String) : List (Row α) :=
  (xs.zip (decode s.toList)).map fun (x,i,j) => (x,xs[i]!,xs[j]!)
def p0 {α : Type} (x : Row α) := x.1
def p1 {α : Type} (x : Row α) := x.2.1
def p2 {α : Type} (x : Row α) := x.2.2

def paddingData : List String := [
  "070508030604010802060007040205000301",
  "2f1e25271e2d22282e1b193427201a31173314351d261f23241d13323311340f281a2a172b15350a0f2f310c0e2e102b2d0d2910320602302c05300006290c220825002c012a0b1f2603210703241b0b0421230112162002051c1c04160e111209190d141808071815090a13",
  "1d332827222c1f2e23292e1d1b34252420281c2b3615193113363216153235112a1b370d0c372b17142d310f330c0f2f2d100735271434062f0530030230260b0d23052a121c2c010b212407082229000325091e00261713042021021e040e18011f0a1a11121a081809160a0619100e",
  "262d2c26252c27292a251d3119391a3723283817341a321b183436152421351430180f381036390c1232152e370b0e332f111c232e10330a0d2f0135161f0430082b31012b062907052a07272d001e0e141c2802200906220a1d2105220300241f040220031e1312170d1b0809190b16110f0c13",
  "1f37272e292b2132232f242d20301e31183b25281d341b351c33143a22261339153612383811390f3a0d3610192c1a2a3b082c162a17350b330c340a3107370030063203260e2f042d0528090e222e0109252b02171a022916190524012704230620071e03210c1c0a1d0b1b1015001f11120f130d140818",
  "32272434381f332334212b29282b1d3a31203d181f30222c371b18391a361c331737123b103c39123a1036132a1e3b0c0e383c09350f11322919043d162a300a2e0b03350631072f1e1c2c08052e0a282f022d030d22012d2706082426052307250402261b111417002515140b1d2101190d20000f15091a0c16130e",
  "2b3126352c2e203921373f1d1f3c3c1e30243320272b1c3a2e22381c143f3e142428391719363d11123b361632191b2f0b3e3b0d0a3d370f0d3811331330340e350709323a0018210c2c25122d09082d003431022210072a2f01230c2a042805290302290327042505230126101b151516130e1a0f181e08061f1a0a1d06170b",
  "243b2d312b32283425362a301d411e3f292e2333262f1f3a18402037193d1c39163e222c1a38153c1b353c133e102127400c3d0e38123514390f41063f073a0b370d27172c1133093b0036042f0a172134032e08300532021122310108290a26052a012d022b09230328141b04250d20121a0f1c0b1f002413150e191016071e0c18061d"
]

def seedData : List String := [
  "181115131710121410151c0d0e1a0c1b0d191a0b081c061d1d051b0619070218031601171601130311041400040f00120f02070e0a0a0b080909050c",
  "13191a11141617121e0f0f1d11151c0e1f0a0e1a0c1b1d09071e051f1b08061c19030417150501181800160112040213001403101002090d0a0b080c0d060b07",
  "1619141a1a131b1117140f201e100c211d0f210a1f0b20090a1e190e091d061f081c031b1c0115071803041602170018051201151104120213000b0c10060d08070d0e05",
  "171b1c151917121d141a1a13220f1f11230c0e200a2313141e0d0b1f0821200805222105041c011e1b031d00061602191802150400181601100b031209100f0911060c0a070e0d07",
  "191c151f161d1a181d14251018171b1310220d24220e0e21230b121b07250823200a210824041f03031e0020051a1e001c0117050219140604150b1201160f0c13020a0f11070611090d0c09",
  "23151621171f1b1a181c12261e14141d1917250f1122260c270a0d23240b101e0924052706252109200422011d05012007191f001c021a031507001b021803160a130b110e0d0c0e130608100f080412",
  "1a2118221f1a20181c1b1229191c171d27112413290d11240c2821120d250b2628080827220c0a232507260023021b0903201e04021f1d030619001e0716051710101505140a0e0f160101150f0b13060414090e",
  "192525181f1d1d1e152a1e1b2a1321161427291127122b0d1b1712240a2b0b291023260c230e280809260d2100282205200603222400071c02201809011f0619041a1c011a0217040f101603130a08140c0f05150e0b1107",
  "1928231d1e211826211c1c202417201a2a142d10122a0f2c1d182b0e26120c2b0d291025072d2c072909250c0e2228020524270100271b0b061f01231f042200031e1a06041b160d11110b16021917030915130a1408081315050a0f",
  "2321291a271b1d2420202f15221c1e1f2418142c21191529122b17252c0f2d0d28112a0e1027092d2b0a062e042f2e040a222605002a01280226161603232500071d051e1c0619081f0118071b030b171a020e120c13130b0d1008140f0c1109",
  "1d2a281e1f2622221c27251d1e23182d2f152d16172b23190f312e110e302a1314280d2e2c0e2712092f31062b0b1025300426080c21002c02290b1f2900082003240a1c24012103190a20021a071b05051a160d1210011b110f130c1509061704180714",
  "1f2b24251a2e212623233218291b2f1917301d24182d201f2d161131122f142c300f0c32330a28142a112c0e0633162231062e08250b2609042a05282b012704012908211b0d00270a1c2203071d091a0220031e1e020d170e150f131c001010130c19050b121507"
]
def reserveRows : List (Row Aff) := unpack reserve paddingData[0]!
def residualRows (s : Nat) : List (Row Aff) := unpack (residual s) paddingData[s+1]!
def seedRows (c : Nat) : List (Row Int) := unpack (base c) seedData[c-18]!

def cert {α : Type} [BEq α] (isZero : Row α → Bool) (xs : List α) (rs : List (Row α)) : Bool :=
  rs.all isZero && (rs.map p0).isPerm xs && (rs.map p1).isPerm xs && (rs.map p2).isPerm xs

def order (p q : Aff) : Prop := p.1 ≤ q.1 ∧ ev 4 p < ev 4 q
instance (p q : Aff) : Decidable (order p q) := inferInstanceAs (Decidable (_ ∧ _))

def ordered (xs : List Aff) : Bool := decide (xs.Pairwise order)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem reserve_certificate : cert zeroRow reserve reserveRows = true ∧ ordered reserve = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad0 : cert zeroRow (residual 0) (residualRows 0) = true ∧ ordered (ambient 0) = true ∧ (target 0).all ((ambient 0).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad1 : cert zeroRow (residual 1) (residualRows 1) = true ∧ ordered (ambient 1) = true ∧ (target 1).all ((ambient 1).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad2 : cert zeroRow (residual 2) (residualRows 2) = true ∧ ordered (ambient 2) = true ∧ (target 2).all ((ambient 2).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad3 : cert zeroRow (residual 3) (residualRows 3) = true ∧ ordered (ambient 3) = true ∧ (target 3).all ((ambient 3).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad4 : cert zeroRow (residual 4) (residualRows 4) = true ∧ ordered (ambient 4) = true ∧ (target 4).all ((ambient 4).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad5 : cert zeroRow (residual 5) (residualRows 5) = true ∧ ordered (ambient 5) = true ∧ (target 5).all ((ambient 5).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pad6 : cert zeroRow (residual 6) (residualRows 6) = true ∧ ordered (ambient 6) = true ∧ (target 6).all ((ambient 6).contains) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed0 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 18) (seedRows 18) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed1 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 19) (seedRows 19) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed2 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 20) (seedRows 20) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed3 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 21) (seedRows 21) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed4 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 22) (seedRows 22) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed5 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 23) (seedRows 23) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed6 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 24) (seedRows 24) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed7 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 25) (seedRows 25) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed8 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 26) (seedRows 26) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed9 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 27) (seedRows 27) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed10 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 28) (seedRows 28) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem seed11 : cert (fun x => x.1+x.2.1+x.2.2 == 0) (base 29) (seedRows 29) = true := by decide
theorem padding_certificates (s : Fin 7) :
    cert zeroRow (residual s.val) (residualRows s.val) = true ∧
    ordered (ambient s.val) = true ∧
    (target s.val).all ((ambient s.val).contains) = true := by
  have h : s.val = 0 ∨ s.val = 1 ∨ s.val = 2 ∨ s.val = 3 ∨ s.val = 4 ∨ s.val = 5 ∨ s.val = 6 := by omega
  rcases h with h | h | h | h | h | h | h
  · simpa only [h] using pad0
  · simpa only [h] using pad1
  · simpa only [h] using pad2
  · simpa only [h] using pad3
  · simpa only [h] using pad4
  · simpa only [h] using pad5
  · simpa only [h] using pad6
theorem seed_certificates (i : Fin 12) :
    cert (fun x => x.1+x.2.1+x.2.2 == 0) (base (i.val+18)) (seedRows (i.val+18)) = true := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 ∨ i.val = 7 ∨ i.val = 8 ∨ i.val = 9 ∨ i.val = 10 ∨ i.val = 11 := by omega
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h
  · simpa only [h] using seed0
  · simpa only [h] using seed1
  · simpa only [h] using seed2
  · simpa only [h] using seed3
  · simpa only [h] using seed4
  · simpa only [h] using seed5
  · simpa only [h] using seed6
  · simpa only [h] using seed7
  · simpa only [h] using seed8
  · simpa only [h] using seed9
  · simpa only [h] using seed10
  · simpa only [h] using seed11

theorem order_eval {r : Int} (hr : 4 ≤ r) {p q : Aff} (h : order p q) : ev r p < ev r q := by
  have h1 : 0 ≤ (q.1-p.1)*(r-4) := Int.mul_nonneg (by exact Int.sub_nonneg.mpr h.1) (by omega)
  have he : (q.1-p.1)*(r-4) = q.1*r-p.1*r-(q.1*4-p.1*4) := by
    rw [Int.mul_sub, Int.sub_mul, Int.sub_mul]
  unfold order ev at *
  omega

theorem nodup_eval {r : Int} (hr : 4 ≤ r) {xs : List Aff} (h : ordered xs = true) : (xs.map (ev r)).Nodup := by
  have hp : xs.Pairwise order := of_decide_eq_true h
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  exact hp.imp (fun h => Int.ne_of_lt (order_eval hr h))

def evalRow (r : Int) (x : Row Aff) : Row Int := (ev r x.1,ev r x.2.1,ev r x.2.2)
def perfect (xs : List Int) (rs : List (Row Int)) : Prop :=
  xs.Nodup ∧ (∀ row ∈ rs, row.1+row.2.1+row.2.2=0) ∧
  (rs.map p0).Perm xs ∧ (rs.map p1).Perm xs ∧ (rs.map p2).Perm xs

theorem ev_plus (r : Int) (p q : Aff) : ev r (plus p q) = ev r p + ev r q := by
  simp only [ev, plus, Int.add_mul]
  omega

theorem cert_eval {r : Int} {xs : List Aff} {rs : List (Row Aff)}
    (hn : (xs.map (ev r)).Nodup) (hc : cert zeroRow xs rs = true) :
    perfect (xs.map (ev r)) (rs.map (evalRow r)) := by
  simp only [cert, Bool.and_eq_true] at hc
  obtain ⟨⟨⟨hz,h0⟩,h1⟩,h2⟩ := hc
  refine ⟨hn, ?_, ?_, ?_, ?_⟩
  · intro row hm
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    have h := List.all_eq_true.mp hz a ha
    have he : plus (plus a.1 a.2.1) a.2.2 = (0,0) := by simpa [zeroRow] using h
    have he' := congrArg (ev r) he
    rw [ev_plus, ev_plus] at he'
    simpa [evalRow, ev] using he'
  · simpa only [List.map_map, Function.comp_def, p0, evalRow] using (List.isPerm_iff.mp h0).map (ev r)
  · simpa only [List.map_map, Function.comp_def, p1, evalRow] using (List.isPerm_iff.mp h1).map (ev r)
  · simpa only [List.map_map, Function.comp_def, p2, evalRow] using (List.isPerm_iff.mp h2).map (ev r)

theorem reserve_perfect (r : Int) (hr : 4 ≤ r) :
    perfect (reserve.map (ev r)) (reserveRows.map (evalRow r)) :=
  cert_eval (nodup_eval hr reserve_certificate.2) reserve_certificate.1

theorem padding_perfect (r : Int) (hr : 4 ≤ r) (s : Fin 7) :
    perfect ((residual s.val).map (ev r)) ((residualRows s.val).map (evalRow r)) := by
  have h := padding_certificates s
  apply cert_eval _ h.1
  have hn := nodup_eval hr h.2.1
  unfold residual
  rw [List.nodup_iff_pairwise_ne] at hn ⊢
  rw [List.pairwise_map] at hn ⊢
  exact hn.filter _

def interval (r x : Int) : Prop := -r ≤ x ∧ x ≤ r
def reserved (r x : Int) : Prop := -2 ≤ x ∧ x ≤ 2 ∨ x = -r ∨ x = 1-r ∨ x = r-1 ∨ x = r
def punctured (r x : Int) : Prop := interval r x ∧ ¬reserved r x

theorem reserve_eval_mem (r x : Int) : x ∈ reserve.map (ev r) ↔ reserved r x := by
  simp [reserve, ev, reserved]
  omega

theorem reserved_in_interval {r x : Int} (hr : 4 ≤ r) (h : reserved r x) : interval r x := by
  unfold reserved interval at *
  omega

theorem target_eval_eq (r : Int) (s : Nat) :
    (target s).map (ev r) = reserve.map (ev (7*r+3+(s:Int))) := by
  simp [target, reserve, ev]
  congr 1 <;> omega

theorem digit_cases {d : Int} (h : d ∈ digits) : d = -3 ∨ d = -2 ∨ d = -1 ∨ d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 := by
  simpa [digits] using h

theorem digit_mem {d : Int} (h : -3 ≤ d ∧ d ≤ 3) : d ∈ digits := by
  simp [digits]
  omega

theorem balanced_bounds {r y d : Int} (hr : 0 ≤ r) (hy : interval r y) (hd : d ∈ digits) : interval (7*r+3) (y+d*(2*r+1)) := by
  unfold interval at *
  rcases digit_cases hd with h|h|h|h|h|h|h <;> subst d <;> omega

theorem balanced_unique {r y z d e : Int} (hr : 0 ≤ r)
    (hy : interval r y) (hz : interval r z) (hd : d ∈ digits) (he : e ∈ digits)
    (h : y+d*(2*r+1)=z+e*(2*r+1)) : y=z ∧ d=e := by
  unfold interval at *
  rcases digit_cases hd with hd'|hd'|hd'|hd'|hd'|hd'|hd' <;> subst d <;>
    rcases digit_cases he with he'|he'|he'|he'|he'|he'|he' <;> subst e <;> omega

theorem balanced_cover {r x : Int} (hr : 0 ≤ r) (hx : interval (7*r+3) x) :
    ∃ y d : Int, interval r y ∧ d ∈ digits ∧ x=y+d*(2*r+1) := by
  unfold interval at *
  by_cases h0 : x ≤ -5*r-3
  · exact ⟨x+3*(2*r+1),-3,by omega,by decide,by omega⟩
  by_cases h1 : x ≤ -3*r-2
  · exact ⟨x+2*(2*r+1),-2,by omega,by decide,by omega⟩
  by_cases h2 : x ≤ -r-1
  · exact ⟨x+(2*r+1),-1,by omega,by decide,by omega⟩
  by_cases h3 : x ≤ r
  · exact ⟨x,0,by omega,by decide,by omega⟩
  by_cases h4 : x ≤ 3*r+1
  · exact ⟨x-(2*r+1),1,by omega,by decide,by omega⟩
  by_cases h5 : x ≤ 5*r+2
  · exact ⟨x-2*(2*r+1),2,by omega,by decide,by omega⟩
  · exact ⟨x-3*(2*r+1),3,by omega,by decide,by omega⟩

theorem eval_digit (r d : Int) (p : Aff) : ev r (plus p (2*d,d)) = ev r p + d*(2*r+1) := by
  rw [ev_plus]
  simp only [ev]
  rw [Int.mul_add, Int.mul_one, Int.mul_comm 2 d, Int.mul_assoc]

def liftedReserved (r x : Int) : Prop := ∃ y d : Int, reserved r y ∧ d ∈ digits ∧ x=y+d*(2*r+1)
def liftedPunctured (r x : Int) : Prop := ∃ y d : Int, punctured r y ∧ d ∈ digits ∧ x=y+d*(2*r+1)

theorem lifted_eval_mem (r x : Int) : x ∈ lifted.map (ev r) ↔ liftedReserved r x := by
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    obtain ⟨d,hd,hp'⟩ := List.mem_flatMap.mp hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp'
    refine ⟨ev r q,d,(reserve_eval_mem _ _).mp (List.mem_map.mpr ⟨q,hq,rfl⟩),hd,?_⟩
    exact eval_digit r d q
  · rintro ⟨y,d,hy,hd,rfl⟩
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ((reserve_eval_mem _ _).mpr hy)
    exact List.mem_map.mpr ⟨plus q (2*d,d),List.mem_flatMap.mpr ⟨d,hd,List.mem_map.mpr ⟨q,hq,rfl⟩⟩,eval_digit r d q⟩

theorem extraLo_eval_mem (r x : Int) (s : Nat) :
    x ∈ (extraLo s).map (ev r) ↔ -(7*r+3+(s:Int)) ≤ x ∧ x < -(7*r+3) := by
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hp
    have hi' := List.mem_range.mp (List.mem_reverse.mp hi)
    simp [ev]
    omega
  · intro h
    let i := (-x-7*r-4).toNat
    have hi : i < s := by unfold i; omega
    have hei : (i:Int) = -x-7*r-4 := Int.toNat_of_nonneg (by omega)
    refine List.mem_map.mpr ⟨(-7,-4-(i:Int)),List.mem_map.mpr ⟨i,List.mem_reverse.mpr (List.mem_range.mpr hi),rfl⟩,?_⟩
    simp [ev]
    omega

theorem extraHi_eval_mem (r x : Int) (s : Nat) :
    x ∈ (extraHi s).map (ev r) ↔ 7*r+3 < x ∧ x ≤ 7*r+3+(s:Int) := by
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hp
    have hi' := List.mem_range.mp hi
    simp [ev]
    omega
  · intro h
    let i := (x-7*r-4).toNat
    have hi : i < s := by unfold i; omega
    have hei : (i:Int) = x-7*r-4 := Int.toNat_of_nonneg (by omega)
    refine List.mem_map.mpr ⟨(7,4+(i:Int)),List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩,?_⟩
    simp [ev]
    omega

theorem ambient_eval_mem (r x : Int) (s : Nat) :
    x ∈ (ambient s).map (ev r) ↔
    (-(7*r+3+(s:Int)) ≤ x ∧ x < -(7*r+3)) ∨ liftedReserved r x ∨
    (7*r+3 < x ∧ x ≤ 7*r+3+(s:Int)) := by
  simp [ambient, List.map_append, List.mem_append, extraLo_eval_mem, lifted_eval_mem, extraHi_eval_mem, or_assoc]

theorem lift_partition {r x : Int} (hr : 4 ≤ r) (s : Nat) :
    interval (7*r+3+(s:Int)) x ↔ liftedPunctured r x ∨ x ∈ (ambient s).map (ev r) := by
  rw [ambient_eval_mem]
  constructor
  · intro hx
    by_cases h1 : x < -(7*r+3)
    · exact Or.inr (Or.inl ⟨hx.1,h1⟩)
    by_cases h2 : 7*r+3 < x
    · exact Or.inr (Or.inr (Or.inr ⟨h2,hx.2⟩))
    obtain ⟨y,d,hy,hd,he⟩ := balanced_cover (by omega : 0 ≤ r) (by unfold interval; omega : interval (7*r+3) x)
    by_cases hres : reserved r y
    · exact Or.inr (Or.inr (Or.inl ⟨y,d,hres,hd,he⟩))
    · exact Or.inl ⟨y,d,⟨hy,hres⟩,hd,he⟩
  · intro h
    rcases h with hp|hl|hm|hh
    · obtain ⟨y,d,hy,hd,rfl⟩ := hp
      have hb := balanced_bounds (by omega : 0 ≤ r) hy.1 hd
      unfold interval at *
      omega
    · unfold interval; omega
    · obtain ⟨y,d,hy,hd,rfl⟩ := hm
      have hb := balanced_bounds (by omega : 0 ≤ r) (reserved_in_interval hr hy) hd
      unfold interval at *
      omega
    · unfold interval; omega

theorem lift_disjoint {r x : Int} (hr : 4 ≤ r) (s : Nat) (hp : liftedPunctured r x) : x ∉ (ambient s).map (ev r) := by
  obtain ⟨y,d,hy,hd,hx⟩ := hp
  intro ha
  rw [ambient_eval_mem] at ha
  have hb := balanced_bounds (by omega : 0 ≤ r) hy.1 hd
  rcases ha with hl|hm|hh
  · unfold interval at hb; omega
  · obtain ⟨z,e,hz,he,hxe⟩ := hm
    have heq := balanced_unique (by omega : 0 ≤ r) hy.1 (reserved_in_interval hr hz) hd he (hx.symm.trans hxe)
    exact hy.2 (heq.1 ▸ hz)
  · unfold interval at hb; omega

theorem eval_inj_on {r : Int} (hr : 4 ≤ r) {xs : List Aff} (h : xs.Pairwise order) {p q : Aff}
    (hp : p ∈ xs) (hq : q ∈ xs) (he : ev r p = ev r q) : p=q := by
  induction xs with
  | nil => simp at hp
  | cons a xs ih =>
    have hpw := List.pairwise_cons.mp h
    rcases List.mem_cons.mp hp with rfl|hp'
    · rcases List.mem_cons.mp hq with rfl|hq'
      · rfl
      · have ht := order_eval hr (hpw.1 q hq'); omega
    · rcases List.mem_cons.mp hq with rfl|hq'
      · have ht := order_eval hr (hpw.1 p hp'); omega
      · exact ih hpw.2 hp' hq'

theorem target_subset {s : Nat} (hc : (target s).all ((ambient s).contains)=true) {p : Aff} (hp : p ∈ target s) : p ∈ ambient s :=
  List.contains_iff_mem.mp (List.all_eq_true.mp hc p hp)

theorem residual_eval_mem {r : Int} (hr : 4 ≤ r) (s : Nat)
    (ha : ordered (ambient s)=true) (ht : (target s).all ((ambient s).contains)=true) (x : Int) :
    x ∈ (residual s).map (ev r) ↔ x ∈ (ambient s).map (ev r) ∧ x ∉ (target s).map (ev r) := by
  have hpw : (ambient s).Pairwise order := of_decide_eq_true ha
  constructor
  · intro h
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    obtain ⟨hp',hn⟩ := List.mem_filter.mp hp
    refine ⟨List.mem_map.mpr ⟨p,hp',rfl⟩,?_⟩
    intro hq
    obtain ⟨q,hq,heq⟩ := List.mem_map.mp hq
    have he := eval_inj_on hr hpw hp' (target_subset ht hq) heq.symm
    subst q
    simp at hn
    exact hn hq
  · rintro ⟨h,hnot⟩
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    refine List.mem_map.mpr ⟨p,List.mem_filter.mpr ⟨hp,?_⟩,rfl⟩
    simp
    exact fun hm => hnot (List.mem_map.mpr ⟨p,hm,rfl⟩)

theorem partition_punctured {r : Int} (hr : 4 ≤ r) (s : Nat)
    (ha : ordered (ambient s)=true) (ht : (target s).all ((ambient s).contains)=true) (x : Int) :
    punctured (7*r+3+(s:Int)) x ↔ liftedPunctured r x ∨ x ∈ (residual s).map (ev r) := by
  have htarget : x ∈ (target s).map (ev r) ↔ reserved (7*r+3+(s:Int)) x := by
    rw [target_eval_eq]; exact reserve_eval_mem _ _
  have hta : x ∈ (target s).map (ev r) → x ∈ (ambient s).map (ev r) := by
    intro h
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp h
    exact List.mem_map.mpr ⟨p,target_subset ht hp,rfl⟩
  rw [residual_eval_mem hr s ha ht]
  unfold punctured
  rw [lift_partition hr s, ← htarget]
  constructor
  · rintro ⟨h,hnot⟩
    rcases h with h|h
    · exact Or.inl h
    · exact Or.inr ⟨h,hnot⟩
  · intro h
    rcases h with h|⟨h,hn⟩
    · exact ⟨Or.inl h,fun hh => lift_disjoint hr s h (hta hh)⟩
    · exact ⟨Or.inr h,hn⟩


theorem literal_padding (r : Int) (hr : 4 ≤ r) (s : Fin 7) :
  perfect ((residual s.val).map (ev r)) ((residualRows s.val).map (evalRow r)) ∧
  (∀ x, punctured (7*r+3+(s.val:Int)) x ↔ liftedPunctured r x ∨ x ∈ (residual s.val).map (ev r)) ∧
  (∀ x, liftedPunctured r x → x ∉ (residual s.val).map (ev r)) := by
  have h := padding_certificates s
  refine ⟨padding_perfect r hr s,fun x => partition_punctured hr s.val h.2.1 h.2.2 x,?_⟩
  intro x hx hm
  exact lift_disjoint hr s.val hx ((residual_eval_mem hr s.val h.2.1 h.2.2 x).mp hm).1

abbrev Matching := Row Int → Prop

def coord (j : Fin 3) (a : Row Int) : Int := if j = 0 then a.1 else if j = 1 then a.2.1 else a.2.2

def PredPerfect (P : Int → Prop) (M : Matching) : Prop :=
  (∀ a, M a → ∀ j, P (coord j a)) ∧
  (∀ j x, P x → ∃ a, M a ∧ coord j a = x ∧ ∀ b, M b → coord j b = x → b=a)

def ZeroSum (a : Row Int) : Prop := a.1+a.2.1+a.2.2=0

theorem nodup_map_inj_on {α β : Type} {xs : List α} {f : α → β} (hn : (xs.map f).Nodup)
    {p q : α} (hp : p ∈ xs) (hq : q ∈ xs) (he : f p=f q) : p=q := by
  induction xs with
  | nil => simp at hp
  | cons a xs ih =>
    have h := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hp with rfl|hp'
    · rcases List.mem_cons.mp hq with rfl|hq'
      · rfl
      · exact False.elim (h.1 (List.mem_map.mpr ⟨q,hq',he.symm⟩))
    · rcases List.mem_cons.mp hq with rfl|hq'
      · exact False.elim (h.1 (List.mem_map.mpr ⟨p,hp',he⟩))
      · exact ih h.2 hp' hq'

theorem list_predperfect {xs : List Int} {rs : List (Row Int)} (hp : perfect xs rs) :
    PredPerfect (fun x => x ∈ xs) (fun a => a ∈ rs) ∧ ∀ a ∈ rs, ZeroSum a := by
  obtain ⟨hn,hz,h0,h1,h2⟩ := hp
  have perm (j : Fin 3) : (rs.map (coord j)).Perm xs := by
    have hj : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases hj with hj|hj|hj <;> subst j
    · exact h0
    · exact h1
    · exact h2
  refine ⟨⟨?_,?_⟩,hz⟩
  · intro a ha j
    exact (perm j).mem_iff.mp (List.mem_map.mpr ⟨a,ha,rfl⟩)
  · intro j x hx
    obtain ⟨a,ha,he⟩ := List.mem_map.mp ((perm j).mem_iff.mpr hx)
    refine ⟨a,ha,he,?_⟩
    intro b hb hbx
    exact nodup_map_inj_on ((perm j).nodup_iff.mpr hn) hb ha (hbx.trans he.symm)

abbrev DigitSystem := Fin 7 → Fin 3 → Int → Int

def DigitPerfect (r : Int) (D : DigitSystem) : Prop :=
  (∀ i j x, punctured r x → D i j x ∈ digits) ∧
  (∀ j x d, punctured r x → d ∈ digits → ∃ i, D i j x=d ∧ ∀ k, D k j x=d → k=i)

def encode (r : Int) (D : DigitSystem) (i : Fin 7) (a : Row Int) : Row Int :=
  (a.1+D i 0 a.1*(2*r+1),a.2.1+D i 1 a.2.1*(2*r+1),a.2.2+D i 2 a.2.2*(2*r+1))

theorem coord_encode (r : Int) (D : DigitSystem) (i : Fin 7) (a : Row Int) (j : Fin 3) :
  coord j (encode r D i a) = coord j a + D i j (coord j a)*(2*r+1) := by
  have hj : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases hj with h|h|h <;> subst j <;> rfl

theorem coord_inj {a b : Row Int} (h : ∀ j, coord j a=coord j b) : a=b := by
  obtain ⟨x,y,z⟩ := a; obtain ⟨u,v,w⟩ := b
  have h0 := h 0; have h1 := h 1; have h2 := h 2
  simp [coord] at h0 h1 h2
  simp [h0,h1,h2]

def Lift (r : Int) (D : DigitSystem) (M : Fin 7 → Matching) : Matching :=
  fun b => ∃ i a, M i a ∧ b=encode r D i a

theorem encode_injective {r : Int} (hr : 4 ≤ r) (D : DigitSystem) (hD : DigitPerfect r D)
    (i k : Fin 7) (a b : Row Int)
    (ha : ∀ j, punctured r (coord j a)) (hb : ∀ j, punctured r (coord j b))
    (he : encode r D i a=encode r D k b) : i=k ∧ a=b := by
  have hh (j : Fin 3) : coord j a=coord j b ∧ D i j (coord j a)=D k j (coord j b) := by
    apply balanced_unique (by omega : 0 ≤ r) (ha j).1 (hb j).1 (hD.1 i j _ (ha j)) (hD.1 k j _ (hb j))
    have h := congrArg (coord j) he
    simpa only [coord_encode] using h
  have hab := coord_inj (fun j => (hh j).1)
  subst b
  obtain ⟨l,hl,hu⟩ := hD.2 0 (coord 0 a) (D i 0 (coord 0 a)) (ha 0) (hD.1 i 0 _ (ha 0))
  exact ⟨(hu i rfl).trans (hu k (hh 0).2.symm).symm,rfl⟩

theorem lift_perfect {r : Int} (hr : 4 ≤ r) (D : DigitSystem) (M : Fin 7 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, PredPerfect (punctured r) (M i)) :
    PredPerfect (liftedPunctured r) (Lift r D M) := by
  constructor
  · intro b hb j
    obtain ⟨i,a,ha,rfl⟩ := hb
    have h := (hM i).1 a ha j
    exact ⟨coord j a,D i j (coord j a),h,hD.1 i j _ h,coord_encode r D i a j⟩
  · intro j y hy
    obtain ⟨x,d,hx,hd,hy⟩ := hy
    obtain ⟨i,hi,hu⟩ := hD.2 j x d hx hd
    obtain ⟨a,ha,hax,hau⟩ := (hM i).2 j x hx
    refine ⟨encode r D i a,⟨i,a,ha,rfl⟩,?_,?_⟩
    · rw [coord_encode,hax,hi,←hy]
    · intro b hb hby
      obtain ⟨k,c,hc,rfl⟩ := hb
      rw [coord_encode] at hby
      obtain ⟨hcx,hcd⟩ := balanced_unique (by omega : 0 ≤ r) ((hM k).1 c hc j).1 hx.1
        (hD.1 k j _ ((hM k).1 c hc j)) hd (hby.trans hy)
      rw [hcx] at hcd
      have hk := hu k hcd
      subst k
      have hca := hau c hc hcx
      subst c
      rfl

theorem lift_zero (r : Int) (D : DigitSystem) (M : Fin 7 → Matching)
    (h : ∀ i a, M i a → a.1+a.2.1+a.2.2+
      (D i 0 a.1 + D i 1 a.2.1 + D i 2 a.2.2)*(2*r+1)=0) :
    ∀ b, Lift r D M b → ZeroSum b := by
  intro b hb
  obtain ⟨i,a,ha,rfl⟩ := hb
  dsimp only [ZeroSum,encode]
  have hh := h i a ha
  simp only [Int.add_mul] at hh
  omega

theorem union_perfect {P Q : Int → Prop} {M N : Matching}
    (hp : PredPerfect P M) (hq : PredPerfect Q N) (hd : ∀ x, P x → ¬Q x) :
    PredPerfect (fun x => P x ∨ Q x) (fun a => M a ∨ N a) := by
  constructor
  · intro a ha j
    rcases ha with ha|ha
    · exact Or.inl (hp.1 a ha j)
    · exact Or.inr (hq.1 a ha j)
  · intro j x hx
    rcases hx with hx|hx
    · obtain ⟨a,ha,he,hu⟩ := hp.2 j x hx
      refine ⟨a,Or.inl ha,he,?_⟩
      intro b hb hbx
      rcases hb with hb|hb
      · exact hu b hb hbx
      · exact False.elim (hd x hx (hbx ▸ hq.1 b hb j))
    · obtain ⟨a,ha,he,hu⟩ := hq.2 j x hx
      refine ⟨a,Or.inr ha,he,?_⟩
      intro b hb hbx
      rcases hb with hb|hb
      · exact False.elim (hd x (hbx ▸ hp.1 b hb j) hx)
      · exact hu b hb hbx

theorem perfect_congr {P Q : Int → Prop} {M : Matching} (h : ∀ x, P x ↔ Q x) (hp : PredPerfect P M) : PredPerfect Q M := by
  constructor
  · intro a ha j; exact (h _).mp (hp.1 a ha j)
  · intro j x hx; exact hp.2 j x ((h x).mpr hx)

def Padding (r : Int) (s : Fin 7) : Matching := fun a => a ∈ (residualRows s.val).map (evalRow r)
def Padded (r : Int) (s : Fin 7) (D : DigitSystem) (M : Fin 7 → Matching) : Matching :=
  fun a => Lift r D M a ∨ Padding r s a

theorem padded_lift {r : Int} (hr : 4 ≤ r) (s : Fin 7) (D : DigitSystem) (M : Fin 7 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, PredPerfect (punctured r) (M i))
    (hz : ∀ i a, M i a → a.1+a.2.1+a.2.2+
      (D i 0 a.1+D i 1 a.2.1+D i 2 a.2.2)*(2*r+1)=0) :
    PredPerfect (punctured (7*r+3+(s.val:Int))) (Padded r s D M) ∧
    ∀ a, Padded r s D M a → ZeroSum a := by
  obtain ⟨hp,he,hd⟩ := literal_padding r hr s
  have hpad := list_predperfect hp
  have hcore := lift_perfect hr D M hD hM
  refine ⟨perfect_congr (fun x => (he x).symm) (union_perfect hcore hpad.1 hd),?_⟩
  intro a ha
  rcases ha with ha|ha
  · exact lift_zero r D M hz a ha
  · exact hpad.2 a ha

theorem padded_recover {r : Int} (hr : 4 ≤ r) (s : Fin 7) (D : DigitSystem) (M N : Fin 7 → Matching)
    (hD : DigitPerfect r D) (hM : ∀ i, PredPerfect (punctured r) (M i))
    (hN : ∀ i, PredPerfect (punctured r) (N i))
    (he : ∀ a, Padded r s D M a ↔ Padded r s D N a) : ∀ i a, M i a ↔ N i a := by
  have hpad := (list_predperfect (padding_perfect r hr s)).1
  have hd := (literal_padding r hr s).2.2
  have recoverOne (A B : Fin 7 → Matching) (hA : ∀ i, PredPerfect (punctured r) (A i))
      (hB : ∀ i, PredPerfect (punctured r) (B i)) (h : ∀ a, Padded r s D A a → Padded r s D B a)
      (i : Fin 7) (a : Row Int) (ha : A i a) : B i a := by
    have hl := lift_perfect hr D A hD hA
    have ha' : Lift r D A (encode r D i a) := ⟨i,a,ha,rfl⟩
    have hnew := h (encode r D i a) (Or.inl ha')
    rcases hnew with hnew|hnew
    · obtain ⟨k,b,hb,hab⟩ := hnew
      obtain ⟨hik,hab'⟩ := encode_injective hr D hD i k a b ((hA i).1 a ha) ((hB k).1 b hb) hab
      subst k; subst b; exact hb
    · exact False.elim (hd (coord 0 (encode r D i a)) (hl.1 _ ha' 0) (hpad.1 _ hnew 0))
  intro i a
  exact ⟨recoverOne M N hM hN (fun a => (he a).mp) i a,
    recoverOne N M hN hM (fun a => (he a).mpr) i a⟩


-- Seven-point templates, in the ordering used by CarryLift32 (credited).
def zeroTable : Fin 7 → Row Int := fun i =>
  [(0,0,0),(1,2,-3),(2,-3,1),(-3,1,2),(-1,-2,3),(-2,3,-1),(3,-1,-2)][i.val]!
def nonzeroTable : Fin 7 → Row Int := fun i =>
  [(1,0,-1),(-3,1,2),(-2,2,0),(-1,-2,3),(0,3,-3),(2,-3,1),(3,-1,-2)][i.val]!
def perm (t : Fin 7) (j : Fin 3) : Fin 3 :=
  (([([0,1,2] : List (Fin 3)),[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]] : List (List (Fin 3)))[t.val-1]!)[j.val]!
def template (t i : Fin 7) (j : Fin 3) : Int :=
  if t=0 then coord j (zeroTable i) else coord (perm t j) (nonzeroTable i)

theorem template_bound : ∀ t i j, template t i j ∈ digits := by decide
theorem template_zero : ∀ t i, template t i 0+template t i 1+template t i 2=0 := by decide
theorem template_inj : ∀ t j i k, template t i j=template t k j → i=k := by decide
theorem template_range : ∀ t j (d : Fin 7), ∃ i, template t i j=(d.val:Int)-3 := by decide

def digitsFrom (S : Fin 3 → Int → Fin 7) : DigitSystem := fun i j x => template (S j x) i j

theorem digit_template (r : Int) (S : Fin 3 → Int → Fin 7) : DigitPerfect r (digitsFrom S) := by
  constructor
  · intro i j x hx; exact template_bound (S j x) i j
  · intro j x d hx hd
    have hb : 0 ≤ d+3 ∧ d+3 < 7 := by rcases digit_cases hd with h|h|h|h|h|h|h <;> omega
    let k : Fin 7 := ⟨(d+3).toNat, by omega⟩
    obtain ⟨i,hi⟩ := template_range (S j x) j k
    have hk : (k.val:Int)-3=d := by dsimp [k]; omega
    rw [hk] at hi
    refine ⟨i,hi,?_⟩
    intro l hl
    exact template_inj (S j x) j l i (hl.trans hi.symm)

theorem padded_carry {r : Int} (hr : 4 ≤ r) (s : Fin 7) (S : Fin 3 → Int → Fin 7)
    (M : Fin 7 → Matching) (hM : ∀ i, PredPerfect (punctured r) (M i))
    (hH : ∀ a, M 0 a → a.1+a.2.1+a.2.2+
      (template (S 0 a.1) 0 0+template (S 1 a.2.1) 0 1+template (S 2 a.2.2) 0 2)*(2*r+1)=0)
    (hK : ∀ i a, i≠0 → M i a → ZeroSum a ∧ S 0 a.1=S 1 a.2.1 ∧ S 1 a.2.1=S 2 a.2.2) :
    PredPerfect (punctured (7*r+3+(s.val:Int))) (Padded r s (digitsFrom S) M) ∧
      ∀ a, Padded r s (digitsFrom S) M a → ZeroSum a := by
  refine padded_lift hr s _ M (digit_template r S) hM ?_
  intro i a ha
  by_cases hi : i=0
  · subst i; exact hH a ha
  · obtain ⟨hz,h01,h12⟩ := hK i a hi ha
    unfold digitsFrom
    rw [← h12,← h01]
    have ht := template_zero (S 0 a.1) i
    unfold ZeroSum at hz
    rw [hz,ht,Int.zero_mul,Int.zero_add]

def ReserveMatching (r : Int) : Matching := fun a => a ∈ reserveRows.map (evalRow r)

theorem fill_reserve {r : Int} (hr : 4 ≤ r) (M : Matching)
    (hm : PredPerfect (punctured r) M) (hz : ∀ a, M a → ZeroSum a) :
    PredPerfect (interval r) (fun a => M a ∨ ReserveMatching r a) ∧
      ∀ a, M a ∨ ReserveMatching r a → ZeroSum a := by
  have hres := list_predperfect (reserve_perfect r hr)
  have hres' := perfect_congr (fun x => reserve_eval_mem r x) hres.1
  have hu := union_perfect hm hres' (fun x h => h.2)
  refine ⟨perfect_congr (fun x => ?_) hu,?_⟩
  · constructor
    · intro h; rcases h with hp|hp
      · exact hp.1
      · exact reserved_in_interval hr hp
    · intro h
      by_cases hp : reserved r x
      · exact Or.inr hp
      · exact Or.inl ⟨h,hp⟩
  · intro a ha
    rcases ha with ha|ha
    · exact hz a ha
    · exact hres.2 a ha

-- Faithfulness of the row-set representation to additive permutations.
def PermI (r : Int) (p : Int → Int) : Prop :=
  (∀ x, interval r x → interval r (p x)) ∧
  (∀ y, interval r y → ∃ x, interval r x ∧ p x=y ∧ ∀ z, interval r z → p z=y → z=x)
def Additive (r : Int) (p : Int → Int) : Prop := PermI r p ∧ PermI r (fun x => x+p x)
def RowsOf (r : Int) (p : Int → Int) : Matching := fun a =>
  ∃ x, interval r x ∧ a=(x,p x,-x-p x)

theorem additive_to_rows (r : Int) (p : Int → Int) (hp : Additive r p) :
    PredPerfect (interval r) (RowsOf r p) ∧ ∀ a, RowsOf r p a → ZeroSum a := by
  have hz : ∀ x, interval r x → interval r (-x-p x) := by
    intro x hx
    have h := hp.2.1 x hx
    unfold interval at *; dsimp at h; omega
  constructor
  · constructor
    · intro a ha j
      obtain ⟨x,hx,rfl⟩ := ha
      have hj : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases hj with hj|hj|hj <;> subst j
      · exact hx
      · exact hp.1.1 x hx
      · exact hz x hx
    · intro j y hy
      have hj : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases hj with hj|hj|hj <;> subst j
      · refine ⟨(y,p y,-y-p y),⟨y,hy,rfl⟩,rfl,?_⟩
        intro a ha h; obtain ⟨z,hz,rfl⟩ := ha; change z=y at h; subst z; rfl
      · obtain ⟨x,hx,hxy,hu⟩ := hp.1.2 y hy
        refine ⟨(x,p x,-x-p x),⟨x,hx,rfl⟩,hxy,?_⟩
        intro a ha h; obtain ⟨z,hz,rfl⟩ := ha
        have hzx := hu z hz h; subst z; rfl
      · have hy' : interval r (-y) := by unfold interval at *; omega
        obtain ⟨x,hx,hxy,hu⟩ := hp.2.2 (-y) hy'
        refine ⟨(x,p x,-x-p x),⟨x,hx,rfl⟩,?_,?_⟩
        · change -x-p x=y; dsimp at hxy; omega
        · intro a ha h; obtain ⟨z,hz,rfl⟩ := ha
          change -z-p z=y at h
          have hzx := hu z hz (by dsimp; omega); subst z; rfl
  · intro a ha; obtain ⟨x,hx,rfl⟩ := ha; dsimp [ZeroSum]; omega

theorem rows_to_additive (r : Int) (M : Matching) (hm : PredPerfect (interval r) M)
    (hz : ∀ a, M a → ZeroSum a) : ∃ p, Additive r p ∧ ∀ a, M a ↔ RowsOf r p a := by
  classical
  let row : Int → Row Int := fun x => if hx : interval r x then Classical.choose (hm.2 0 x hx) else (0,0,0)
  have spec (x : Int) (hx : interval r x) : M (row x) ∧ coord 0 (row x)=x ∧
      ∀ a, M a → coord 0 a=x → a=row x := by
    simp only [row,dite_eq_left hx]; exact Classical.choose_spec (hm.2 0 x hx)
  let p : Int → Int := fun x => coord 1 (row x)
  have repr (x : Int) (hx : interval r x) : row x=(x,p x,-x-p x) := by
    have h := hz (row x) (spec x hx).1
    have h0 := (spec x hx).2.1
    apply coord_inj
    intro j
    have hj : j=0 ∨ j=1 ∨ j=2 := by omega
    rcases hj with hj|hj|hj <;> subst j
    · exact h0
    · rfl
    · dsimp [coord,p,ZeroSum] at h h0 ⊢; omega
  have get (a : Row Int) (ha : M a) : interval r (coord 0 a) ∧ row (coord 0 a)=a := by
    have hx := hm.1 a ha 0
    exact ⟨hx,((spec (coord 0 a) hx).2.2 a ha rfl).symm⟩
  refine ⟨p,⟨?_,?_⟩,?_⟩
  · constructor
    · intro x hx; exact hm.1 _ (spec x hx).1 1
    · intro y hy
      obtain ⟨a,ha,hay,hu⟩ := hm.2 1 y hy
      obtain ⟨hx,hr⟩ := get a ha
      refine ⟨coord 0 a,hx,?_,?_⟩
      · dsimp [p]; rw [hr,hay]
      · intro z hz hzy
        have hh := hu (row z) (spec z hz).1 hzy
        have h0 := (spec z hz).2.1
        rw [hh] at h0; exact h0.symm
  · constructor
    · intro x hx
      have h := hm.1 _ (spec x hx).1 2
      rw [repr x hx] at h
      change interval r (-x-p x) at h
      unfold interval at *; dsimp; omega
    · intro y hy
      have hy' : interval r (-y) := by unfold interval at *; omega
      obtain ⟨a,ha,hay,hu⟩ := hm.2 2 (-y) hy'
      obtain ⟨hx,hr⟩ := get a ha
      have h := hz a ha
      unfold ZeroSum at h
      change a.2.2=-y at hay
      refine ⟨coord 0 a,hx,?_,?_⟩
      · dsimp [p]; rw [hr]; dsimp [coord]; omega
      · intro z hzi hzy
        have hh := hu (row z) (spec z hzi).1 (by rw [repr z hzi]; change -z-p z=-y; dsimp at hzy; omega)
        have h0 := (spec z hzi).2.1
        rw [hh] at h0; exact h0.symm
  · intro a
    constructor
    · intro ha
      obtain ⟨hx,hr⟩ := get a ha
      exact ⟨coord 0 a,hx,hr.symm.trans (repr _ hx)⟩
    · intro ha
      obtain ⟨x,hx,rfl⟩ := ha
      rw [← repr x hx]; exact (spec x hx).1

#print axioms reserve_certificate
#print axioms padding_certificates
#print axioms seed_certificates
#print axioms reserve_perfect
#print axioms padding_perfect
#print axioms balanced_cover
#print axioms balanced_unique
#print axioms partition_punctured
#print axioms literal_padding
#print axioms padded_lift
#print axioms padded_recover
#print axioms padded_carry
#print axioms fill_reserve
#print axioms additive_to_rows
#print axioms rows_to_additive
end ReservePadding9
