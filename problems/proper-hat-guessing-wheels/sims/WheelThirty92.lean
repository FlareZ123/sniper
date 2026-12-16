import Std

namespace WheelThirty92
abbrev C := Fin 10
abbrev T := Fin 8
abbrev J := Fin 6
abbrev E := Fin 9
abbrev P := Fin 5

def states : Array (List T) := #[[2,3,4,5,6],[2,3,5,6],[2,4,6],[1,4,7],[1,7]]
def first (b : T) : List T := (List.finRange 8).filter (fun a => decide (a ≠ b ∧ a-b ∉ states[0]!))
def mid (i : Nat) (a c : T) : List T :=
  (List.finRange 8).filter (fun b => decide (a ≠ b ∧ b ≠ c ∧ a-b ∈ states[i]! ∧ b-c ∉ states[i+1]!))
def last (a : T) : List T := (List.finRange 8).filter (fun b => decide (a ≠ b ∧ a-b ∈ states[4]!))
def base (j : J) (a b : T) : List T :=
  if j.val = 0 then first b else if j.val = 5 then last a else mid (j.val-1) a b

theorem first_step (a b : T) (h : a ≠ b) (miss : a ∉ first b) : a-b ∈ states[0]! := by
  apply Classical.byContradiction
  intro hn
  exact miss (by simp [first,List.mem_finRange,h,hn])

theorem step (i : Nat) (a b c : T) (hab : a ≠ b) (hbc : b ≠ c)
    (he : a-b ∈ states[i]!) (miss : b ∉ mid i a c) : b-c ∈ states[i+1]! := by
  apply Classical.byContradiction
  intro hn
  exact miss (by simp [mid,List.mem_finRange,hab,hbc,he,hn])

theorem path_winning (a b c d e f : T)
    (proper : a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ f) :
    a ∈ first b ∨ b ∈ mid 0 a c ∨ c ∈ mid 1 b d ∨ d ∈ mid 2 c e ∨ e ∈ mid 3 d f ∨ f ∈ last e := by
  apply Classical.byContradiction
  intro hn
  simp only [not_or] at hn
  obtain ⟨hab,hbc,hcd,hde,hef⟩ := proper
  obtain ⟨h0,h1,h2,h3,h4,h5⟩ := hn
  have p0 := first_step a b hab h0
  have p1 := step 0 a b c hab hbc p0 h1
  have p2 := step 1 b c d hbc hcd p1 h2
  have p3 := step 2 c d e hcd hde p2 h3
  have p4 := step 3 d e f hde hef p3 h4
  exact h5 (by simp [last,List.mem_finRange,hef,p4])

def decoder : Array (Array C) := #[
  #[2,4,6,8,3,5,7,9], #[0,4,6,8,3,5,7,9], #[0,4,6,8,1,5,7,9],
  #[0,2,6,8,1,5,7,9], #[0,2,6,8,1,3,7,9], #[0,2,4,8,1,3,7,9],
  #[0,2,4,8,1,3,5,9], #[0,2,4,6,1,3,5,9], #[0,2,4,6,1,3,5,7]]
def u (e : E) : C := Fin.ofNat 10 e.val
def v (e : E) : C := Fin.ofNat 10 (e.val+1)
def dec (e : E) (x : T) : C := decoder[e.val]![x.val]!
def enc (e : E) (x : C) : T := ((List.finRange 8).find? (fun a => dec e a == x)).getD 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dec_enc : ∀ e : E, ∀ x : C, x ≠ u e → x ≠ v e → dec e (enc e x) = x := by decide

theorem enc_ne (e : E) (x y : C) (hx : x ≠ u e ∧ x ≠ v e) (hy : y ≠ u e ∧ y ≠ v e) (hn : x ≠ y) : enc e x ≠ enc e y := by
  intro he
  have h1 := dec_enc e x hx.1 hx.2
  have h2 := dec_enc e y hy.1 hy.2
  rw [he,h2] at h1
  exact hn h1.symm

def table : Array (Array Nat) := #[
  #[
    492085351568,232871450626,17247371412,349258712453,163881967714,496387954487,86176334980,343752137049,336991798,1349546098
  ],
  #[
    73300775712,232871450624,224214274096,349258713168,370850944592,288887346992,86175676528,433862366800,69056468528,27254093936,
    492085351424,2,17247371267,353570521090,353570414594,500699395074,500639626242,343674361346,2492896770,1349545986,
    487773540400,232871448579,206967210033,349258711173,370850922597,496387952755,487755116679,433946447973,421072995,27254091911,
    492085315904,25904545794,17247371412,137977921569,163881943138,500699235444,500640646260,412393801366,2492860054,25904545906,
    487773444400,12935267586,12935233683,349258646917,345057022033,496387495735,487747258247,343751562645,420485433,1349552007,
    142287738000,25904054274,275952042132,142287569026,163879870562,275951796289,86167946372,412317292182,1090950806,25904054402,
    492043835696,12888068098,12888068243,159458066514,159450681426,496337622839,519698411633,343601142105,1644857,21482205298,
    141768660016,425210183682,287830310979,141752860802,421043134562,287762945076,279181427844,412390285409,68556342,8421506,
    71178556560,808472578,808472724,1383202898,1383092306,2466411636,7500916,154753369,2425393297,1349546098,
    8893109296,26713020418,18055843907,4850779525,26443015525,14009111604,17456858244,70669910,336991798,27925708929
  ],
  #[
    232871450704,232871450624,362194300976,362194274384,232870930272,232868243296,297430177872,360915163216,70136526448,18596918896,
    492085351424,492085351426,362194300931,362194272258,492085212674,492076168706,297436091394,360820413442,1417049602,18596918786,
    509366276144,509366276099,349258739845,349258711173,509365715062,509356740726,90471760005,348052357253,1366388854,5661356150,
    509366241600,509366239234,17247371412,17247372436,509365716598,509356279414,17189831828,275022087316,67503734,17247372918,
    496396962176,496396965890,4311744664,4311746712,496396932919,496387495735,4295006360,68873656472,16783159,4311750455,
    163880470912,163880409090,68988305560,68987914392,163879870562,163879870562,4295530648,68720040088,268460130,268460130,
    150864484688,150864484610,21474902165,21475886485,150860730418,150860730418,21478594905,343601142105,1052722,21475889202,
    214790472832,214790472706,279189717124,279173923972,214884683826,214748368946,279181427844,279214982276,1052722,1052722,
    69561635920,842159106,1349546068,1349518420,589328498,838889586,3298388,36852820,1349546098,1349546098,
    9432093776,9432093698,17516859476,17516856404,13474207286,9429194294,17451603028,36852820,336991798,17516860982
  ],
  #[
    362194302576,362194302464,349258739760,86241249120,73300711216,73300055584,90463867680,279190770464,70180607776,17516860976,
    362194302464,362194302466,345057460227,17247371266,28674,24578,21474836482,274877906946,1349545986,17253294082,
    232871448624,519842627587,509366276214,509366239350,496396927091,27917910113,12888657969,206293172273,808779889,808779875,
    96661997408,492085313538,509366239350,509366240886,519842037873,163879845986,8599371809,137481027617,538968178,538968161,
    349353039952,345057038338,349258645637,145,4311783576,68987951256,21474874773,68736286849,1349537873,4311765073,
    280263923744,275951817730,68988534913,275951649940,68987951256,68988475544,37009,279173039236,147521,5385633857,
    81874327328,492049559554,519692554353,519691042929,496337164087,8589934625,150861778994,214749417522,7368818,13422825521,
    425270318624,137512378370,412333703265,412384362593,206175211569,420906819682,214749417522,214749417522,33,68556342,
    69545039136,2459079682,151584849,2425357460,959484049,536907921,3758425,33701953,842159188,842159188,
    26713020496,8623636482,25904545925,27925676097,12935266433,26440925313,13424939089,42108036,842159188,9432093780
  ],
  #[
    73300775712,492085351424,487773540400,492085315904,487773444400,142287738000,492043835696,141768660016,71178556560,8893109296,
    232871450624,2,232871448579,25904545794,12935267586,25904054274,12888068098,425210183682,808472578,26713020418,
    224214274096,17247371267,206967210033,17247371412,12935233683,275952042132,12888068243,287830310979,808472724,18055843907,
    349258713168,353570521090,349258711173,137977921569,349258646917,142287569026,159458066514,141752860802,1383202898,4850779525,
    370850944592,353570414594,370850922597,163881943138,345057022033,163879870562,159450681426,421043134562,1383092306,26443015525,
    288887346992,500699395074,496387952755,500699235444,496387495735,275951796289,496337622839,287762945076,2466411636,14009111604,
    86175676528,500639626242,487755116679,500640646260,487747258247,86167946372,519698411633,279181427844,7500916,17456858244,
    433862366800,343674361346,433946447973,412393801366,343751562645,412317292182,343601142105,412390285409,154753369,70669910,
    69056468528,2492896770,421072995,2492860054,420485433,1090950806,1644857,68556342,2425393297,336991798,
    27254093936,1349545986,27254091911,25904545906,1349552007,25904054402,21482205298,8421506,1349546098,27925708929
  ],
  #[
    492085351568,232871450626,17247371412,349258712453,163881967714,496387954487,86176334980,343752137049,336991798,1349546098
  ]
]

def guess (j : J) (h a b : C) : C :=
  let row := if j.val = 0 then b.val else if j.val = 5 then a.val else 10*a.val+b.val
  Fin.ofNat 10 ((table[j.val]![row]! >>> (4*h.val)) % 16)

-- The literal certificate, checked by kernel reduction for every local template view.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cover : ∀ e : E, ∀ j : J, ∀ a b x : T,
    x ∈ base j a b →
    guess j (u e) (dec e a) (dec e b) = dec e x ∨ guess j (v e) (dec e a) (dec e b) = dec e x := by decide

-- Both ends ignore one neighbor. This is the essential legal observation restriction.
theorem end0 (h a a' b : C) : guess 0 h a b = guess 0 h a' b := rfl
theorem end5 (h a b b' : C) : guess 5 h a b = guess 5 h a b' := rfl

-- Each legal observed state has a guess different from the observed path neighbors and hub.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem legal : ∀ j : J, ∀ h a b : C,
    (j.val = 0 ∨ a ≠ h) → (j.val = 5 ∨ b ≠ h) →
    guess j h a b ≠ h ∧ (j.val = 0 ∨ guess j h a b ≠ a) ∧ (j.val = 5 ∨ guess j h a b ≠ b) := by decide

def paths : Array (Array C) := #[
  #[0,9,1,8,2,7,3,6,4,5], #[1,0,2,9,3,8,4,7,5,6],
  #[2,1,3,0,4,9,5,8,6,7], #[3,2,4,1,5,0,6,9,7,8], #[4,3,5,2,6,1,7,0,8,9]]
def unren (t : P) (c : C) : C := paths[t.val]![c.val]!
def ren (t : P) (c : C) : C := ((List.finRange 10).find? (fun x => unren t x == c)).getD 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ren_inv : ∀ t : P, ∀ c : C, unren t (ren t c) = c := by decide

theorem ren_ne (t : P) (a b : C) (h : a ≠ b) : ren t a ≠ ren t b := by
  intro he
  exact h ((ren_inv t a).symm.trans ((congrArg (unren t) he).trans (ren_inv t b)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_cover : ∀ x y : C, x ≠ y → ∃ t : P, ∃ e : E,
    (ren t x = u e ∧ ren t y = v e) ∨ (ren t y = u e ∧ ren t x = v e) := by decide

def blockGuess (t : P) (j : J) (h a b : C) : C := unren t (guess j (ren t h) (ren t a) (ren t b))
def prev (j : J) : J := Fin.ofNat 6 (j.val+5)
def next (j : J) : J := Fin.ofNat 6 (j.val+1)
abbrev Rim := P → J → C
def Proper (r : Rim) : Prop := ∀ t, r t 0 ≠ r t 1 ∧ r t 1 ≠ r t 2 ∧ r t 2 ≠ r t 3 ∧ r t 3 ≠ r t 4 ∧ r t 4 ≠ r t 5
def Possible (r : Rim) (h : C) : Prop := ∀ t j, r t j ≠ h
def Hit (r : Rim) (h : C) : Prop := ∃ t j, blockGuess t j h (r t (prev j)) (r t (next j)) = r t j

theorem ordered_pair (r : Rim) (hr : Proper r) (x y : C) (hx : Possible r x) (hy : Possible r y)
    (t : P) (e : E) (hu : ren t x = u e) (hv : ren t y = v e) : Hit r x ∨ Hit r y := by
  let w : J → T := fun j => enc e (ren t (r t j))
  have allow : ∀ j, ren t (r t j) ≠ u e ∧ ren t (r t j) ≠ v e := by
    intro j; rw [← hu,← hv]; exact ⟨ren_ne t _ _ (hx t j),ren_ne t _ _ (hy t j)⟩
  have decw : ∀ j, dec e (w j) = ren t (r t j) := fun j => dec_enc e _ (allow j).1 (allow j).2
  have wn : ∀ j k, r t j ≠ r t k → w j ≠ w k := fun j k h => enc_ne e _ _ (allow j) (allow k) (ren_ne t _ _ h)
  obtain ⟨h0,h1,h2,h3,h4⟩ := hr t
  have hw := path_winning (w 0) (w 1) (w 2) (w 3) (w 4) (w 5)
    ⟨wn _ _ h0,wn _ _ h1,wn _ _ h2,wn _ _ h3,wn _ _ h4⟩
  have trans : ∀ j : J, w j ∈ base j (w (prev j)) (w (next j)) → Hit r x ∨ Hit r y := by
    intro j hm
    have hc := cover e j _ _ _ hm
    rw [decw,decw,decw,← hu,← hv] at hc
    rcases hc with h|h
    · left; exact ⟨t,j,by simp [blockGuess,h,ren_inv]⟩
    · right; exact ⟨t,j,by simp [blockGuess,h,ren_inv]⟩
  rcases hw with h|h|h|h|h|h
  · exact trans 0 h
  · exact trans 1 h
  · exact trans 2 h
  · exact trans 3 h
  · exact trans 4 h
  · exact trans 5 h

theorem two_worlds (r : Rim) (hr : Proper r) (x y : C) (hne : x ≠ y) (hx : Possible r x) (hy : Possible r y) : Hit r x ∨ Hit r y := by
  obtain ⟨t,e,h⟩ := pair_cover x y hne
  rcases h with ⟨hu,hv⟩|⟨hu,hv⟩
  · exact ordered_pair r hr x y hx hy t e hu hv
  · exact (ordered_pair r hr y x hy hx t e hu hv).symm

noncomputable def bad (r : Rim) : List C := by
  classical
  exact (List.finRange 10).filter (fun h => decide (Possible r h ∧ ¬ Hit r h))
noncomputable def hubGuess (r : Rim) : C := (bad r).head?.getD 0

theorem bad_mem (r : Rim) (h : C) : h ∈ bad r ↔ Possible r h ∧ ¬ Hit r h := by
  classical
  simp [bad,List.mem_finRange]

theorem bad_unique (r : Rim) (hr : Proper r) (x y : C) (hx : x ∈ bad r) (hy : y ∈ bad r) : x = y := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨px,nx⟩ := (bad_mem r x).mp hx
  obtain ⟨py,ny⟩ := (bad_mem r y).mp hy
  exact (two_worlds r hr x y hn px py).elim nx ny

theorem block_winning (r : Rim) (hr : Proper r) (h : C) (hp : Possible r h) : Hit r h ∨ hubGuess r = h := by
  classical
  by_cases hh : Hit r h
  · exact Or.inl hh
  · right
    have hb := (bad_mem r h).mpr ⟨hp,hh⟩
    cases he : bad r with
    | nil => simp [he] at hb
    | cons x xs =>
      have hx : x ∈ bad r := by simp [he]
      have eq := bad_unique r hr x h hx hb
      simp [hubGuess,he,eq]

#print axioms path_winning
#print axioms cover
#print axioms legal
#print axioms pair_cover
#print axioms block_winning
end WheelThirty92
