import Std

namespace ThreeHalfLowMod85
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def pCoeffs : List Int := [34646943963311741952000, (-685824145739012809728000), 3604081501845530452431360, 32110403041014106458267648, (-665197200098337268884796416), 5576805536922979954180429824, (-30128643132545653635051122112), 117008499551294749985723206080, (-339855835850498047524253971552), 740005857650524964501347770096, (-1145557473174800961898544454582), 943082742888570085733914800372, 939368978754320416766999347296, (-5559437577063958639908492706569), 13026270908003775534409175555391, (-21561295525067926520047647862638), 27186089099699179142463033351178, (-24485713020021655185929902449522), 8500894794421678701710380061570, 22712122285575575677459046080176, (-65899044788928250841374661779064), 112203913967458906262737243232455, (-149535810964538788774052023511937), 167256876101383498734459148033782, (-160946074089867310647730619512162), 134361435855351350995647597090852, (-97263295189999760873427581253610), 60534029195076430180609846499820, (-31709186139852592752292790472840), 13259532172529722134974446300504, (-3698734197036200286992982022760), (-92585497402888609088503128224), 985211573280640136164791427504, (-819412878134023284684090624720), 468198723512045925382651920656, (-213630636259977413928486410528), 80755276485201675057826103936, (-25312271802186650689604061312), 6426640637806600278342321760, (-1240465299605629133826651008), 146408272363207843202035904, 5452240998527863829108480, (-7861606836170823541705856), 2168427544656861307238400, (-349119181150615472450304), 32158283272327444078592, (-894209013931915161600), (-118661036352536985600), 9391739324737536000]


/-- Homogenize the ascending coefficient list without division. -/
def homEval (cs : List Int) (n d : Int) : Int :=
  match cs with
  | [] => 0
  | c::rest => c*d^rest.length+n*homEval rest n d

theorem add_congr {a b a' b' m : Int}
    (ha : a%m=a'%m) (hb : b%m=b'%m) : (a+b)%m=(a'+b')%m := by
  calc
    (a+b)%m = (a%m+b%m)%m := Int.add_emod _ _ _
    _ = (a'%m+b'%m)%m := by rw [ha,hb]
    _ = (a'+b')%m := (Int.add_emod _ _ _).symm

theorem mul_congr {a b a' b' m : Int}
    (ha : a%m=a'%m) (hb : b%m=b'%m) : (a*b)%m=(a'*b')%m := by
  calc
    (a*b)%m = (a%m*(b%m))%m := Int.mul_emod _ _ _
    _ = (a'%m*(b'%m))%m := by rw [ha,hb]
    _ = (a'*b')%m := (Int.mul_emod _ _ _).symm

theorem pow_congr {a a' m : Int} (ha : a%m=a'%m) (e : Nat) :
    (a^e)%m=(a'^e)%m := by
  induction e with
  | zero => simp
  | succ e ih =>
    rw [Int.pow_succ,Int.pow_succ]
    exact mul_congr ih ha

theorem hom_congr (cs : List Int) {n d n' d' m : Int}
    (hn : n%m=n'%m) (hd : d%m=d'%m) :
    homEval cs n d % m = homEval cs n' d' % m := by
  induction cs with
  | nil => rfl
  | cons c rest ih =>
    simp only [homEval]
    exact add_congr (mul_congr rfl (pow_congr hd rest.length)) (mul_congr hn ih)

/-- Complete projective root check over F_41, including denominator zero. -/
def pRootCheck (u v : Nat) : Bool :=
  (u == 0 && v == 0) || homEval pCoeffs (u:Int) (v:Int) % 41 != 0

theorem p_finite : (List.range 41).all (fun u => (List.range 41).all (fun v => pRootCheck u v)) = true := by
  decide

theorem p_no_projective_root (n d : Int) (h : ¬ (n%41=0 ∧ d%41=0)) :
    homEval pCoeffs n d % 41 ≠ 0 := by
  let u := (n%41).toNat
  let v := (d%41).toNat
  have hu0 : 0 ≤ n%41 := Int.emod_nonneg _ (by decide)
  have hv0 : 0 ≤ d%41 := Int.emod_nonneg _ (by decide)
  have hu : (u:Int)=n%41 := Int.toNat_of_nonneg hu0
  have hv : (v:Int)=d%41 := Int.toNat_of_nonneg hv0
  have hu41 : u<41 := (Int.toNat_lt hu0).mpr (Int.emod_lt_of_pos _ (by decide))
  have hv41 : v<41 := (Int.toNat_lt hv0).mpr (Int.emod_lt_of_pos _ (by decide))
  have hh := List.all_eq_true.mp (List.all_eq_true.mp p_finite u (List.mem_range.mpr hu41)) v (List.mem_range.mpr hv41)
  have hnot : ¬ (u=0 ∧ v=0) := by
    intro H
    apply h
    omega
  have hnon : homEval pCoeffs (u:Int) (v:Int) % 41 ≠ 0 := by
    simp only [pRootCheck, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hh
    exact hh.resolve_left hnot
  have hc : homEval pCoeffs n d % 41 = homEval pCoeffs (u:Int) (v:Int) % 41 := by
    apply hom_congr
    · rw [hu, Int.emod_emod]
    · rw [hv, Int.emod_emod]
  rw [hc]
  exact hnon

/-- Clearing a rational denominator cannot produce a root when numerator
and denominator are coprime. -/
theorem p_no_coprime_root (n d : Int) (hg : Int.gcd n d = 1) :
    homEval pCoeffs n d ≠ 0 := by
  have h : ¬ (n%41=0 ∧ d%41=0) := by
    intro H
    have hdvd : (41:Nat) ∣ Int.gcd n d := Int.dvd_gcd
      (Int.dvd_iff_emod_eq_zero.mpr H.1) (Int.dvd_iff_emod_eq_zero.mpr H.2)
    rw [hg] at hdvd
    omega
  intro hz
  have hp := p_no_projective_root n d h
  rw [hz] at hp
  exact hp (by decide)

/-- Homogenized quartic for the all-equal fourth-root phases. -/
def quartic (a c n d : Int) : Int :=
  9*a^4*(n-d)^2+2*a^3*c*(n-d)*(2*n+9*d)+a*a*c*c*(4*n*d+9*d*d)
    +4*a*c^3*n*(n-d)-9*c^4*n*n

theorem sub_congr {a b a' b' m : Int}
    (ha : a%m=a'%m) (hb : b%m=b'%m) : (a-b)%m=(a'-b')%m := by
  calc
    (a-b)%m = (a%m-b%m)%m := Int.sub_emod _ _ _
    _ = (a'%m-b'%m)%m := by rw [ha,hb]
    _ = (a'-b')%m := (Int.sub_emod _ _ _).symm

theorem neg_congr {a a' m : Int} (h : a%m=a'%m) : (-a)%m=(-a')%m := by
  simpa only [Int.zero_sub] using (sub_congr (a:=0) (a':=0) rfl h)

theorem quartic_congr {a c n d a' c' n' d' : Int}
    (ha : a%8=a'%8) (hc : c%8=c'%8) (hn : n%8=n'%8) (hd : d%8=d'%8) :
    quartic a c n d % 8 = quartic a' c' n' d' % 8 := by
  unfold quartic
  repeat' first | assumption | rfl | apply sub_congr | apply add_congr | apply mul_congr | apply pow_congr | apply neg_congr

def odds : List Int := [1,3,5,7]

theorem quartic_table : odds.all (fun a => odds.all (fun c => odds.all (fun n =>
    odds.all (fun d => quartic a c n d % 8 == 4)))) = true := by decide

theorem odd_mod8_mem (x : Int) (h : x%2=1) : x%8 ∈ odds := by
  simp [odds]
  omega

theorem quartic_odd (a c n d : Int) (ha : a%2=1) (hc : c%2=1) (hn : n%2=1) (hd : d%2=1) :
    quartic a c n d % 8 = 4 := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
    (List.all_eq_true.mp quartic_table (a%8) (odd_mod8_mem a ha))
    (c%8) (odd_mod8_mem c hc)) (n%8) (odd_mod8_mem n hn)) (d%8) (odd_mod8_mem d hd)
  have he := quartic_congr (a:=a) (c:=c) (n:=n) (d:=d)
    (a':=a%8) (c':=c%8) (n':=n%8) (d':=d%8)
    (Int.emod_emod a 8).symm (Int.emod_emod c 8).symm (Int.emod_emod n 8).symm (Int.emod_emod d 8).symm
  rw [he]
  exact beq_iff_eq.mp h

#print axioms quartic_table
#print axioms quartic_odd
#print axioms p_finite
#print axioms p_no_projective_root
#print axioms p_no_coprime_root
end ThreeHalfLowMod85
