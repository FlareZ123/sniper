"""Exact radix-13 boundary, seed, blind-recovery diagnostic (Python 3, stdlib).
The certificates were discovered by finite exact-cover MILP, but replay does
not depend on SciPy, floating point, or solver correctness. All certificate
indices, sums, partitions, and coordinate projections are checked exactly.
"""
from itertools import permutations, product
from random import Random
from collections import Counter
from many_carry40 import enumerate_matchings, check, center, interval

HOLES = (
    '004b61014u5h024y5c035257044t5f053r6g065056073z66083p6f093q6d0a3g6v0b3n6e0c3s680d4w530e4d5l0f3u630g435t0h3d6r0i4g5e0j3a6s0k3x5v0l485j0m336w0n3y5r0o425m0p4c5b0q4p4x0r3m5z0s445g0t3b6h0u316q0v49580w4h4z0x2q6y0y3w5i0z4l4s104755114n4o124f4v132y6k143v5d154651162w6j173965183f5y193t5a1a37641b2m6o1c4a4q1d2l6n1e30671f2h6p1g2t6c1h34601i2u691j236z1k414r1l266u1m2d6m1n216x1o2c6l1p385o1q226t1r325s1s2i6b1t355n1u296i1v365k1w2v5u1x2e6a1y3e591z2x5p202j62243o4k252k5w272o5q282g5x2a3k4i2b3i4j2f3j4e2n3c4m2p2s542r3l402z3h45',
    '003t68014m5c023k6g03455s044i5d054j5b064t50074o54083z5u094h590a3u5x0b3o630c3l650d4l510e4p4w0f445h0g4a5a0h4c560i3r5t0j4d530k425e0l3q5r0m396i0n46570o386h0p3n5q0q3d690r2x6q0s3m5o0t494y0u2z6l0v4e4q0w4g4n0x2t6o0y484u0z2v6k104f4k113c5z123f5m133w52142p6m153g5i163i5f172u6d18375y19404s1a32611b2w671c3y4r1d355v1e3b5n1f2l6f1g2h6j1h2k6e1i276r1j256s1k2y5w1l2j6b1m3a5g1n315p1o236p1p345k1q1x6t1r3h4v1s2c6c1t206n1u41471v2b6a1w2e661y2g621z2d64212s5l223358243v43262a6028364z2930552f2i5j2m3e4b2n3p3s2o3j3x2q2r4x',
    '004c5n014w51023m6e033j6h044q54054t50064j5a074k57084e5d09405s0a3l670b445l0c4f580d396r0e3s5w0f3n600g465e0h4p4s0i4l4v0j4i4y0k3k5y0l3u5m0m3r5p0n47560o3o5q0p3p5o0q3z5c0r2v6s0s4d4u0t45520u3y590v3h5r0w3b650x4b4r0y2r6q0z336b103w55113q5b124a4o132n6p143g5j15494m163562172z6818385x193t4z1a2u6a1b424n1c2l6i1d2h6m1e2m6f1f345u1g2x611h315v1i2i6g1j3e5f1k2c6k1l2q641m3a5g1n216t1o3x4h1p296j1q266l1r2g691s2o5z1t2b6c1u206n1v1y6o1w305i1x3c531z256d222s5k232a63242766282f5t2d2k5h2e3i482j2w4x2p374g2t3f3v2y3d41323643',
    '00535i013z6l02545f033r6r04505h054k5w064s5n074965084t5k094o5o0a3h730b4c5y0c52570d40680e3f710f4v5b0g4x580h42620i4q5d0j485u0k3s690l435x0m3c6w0n3d6u0o4w510p366z0q445r0r4g5e0s475m0t4n550u3o630v4e5c0w2t750x356s0y3j6d0z3w5q102s72114b59123u5p134j4z143m5v15465a164l4u173l5t183x5g193e671a2x6n1b376c1c3i601d2h701e3a661f2k6v1g306e1h2r6m1i3k5s1j4d4p1k2d6x1l2b6y1m2y6a1n2n6k1o22741p31641q2o6g1r2l6i1s3n561t2i6j1u4a4h1v266t1w296p1x2m6b1y2f6h1z2w5z20246q21256o232c6f27325l28335j2a2j612e3p4i2g3g4y2p3v412q3q452u3t3y2v384r2z394m343b4f',
    '004r5h014d5v024f5r033j6q043o6j05485w064y54074063084b5q093z620a4x510b4s550c4c5l0d3p690e465p0f475n0g3b6v0h4j580i455m0j4i570k4l530l4h560m3c6o0n4p4w0o336w0p495b0q4a590r4n4u0s4g500t435e0u4o4q0v3i5z0w3e6b0x3a6f0y3x5f0z3h6510316m113r5j123f6413306k14346e153t5d163n5i174152182k6x19424z1a2t6l1b444v1c3k5g1d2x6d1e2s6i1f37601g385y1h2g6s1i2u6c1j2c6u1k32611l2f6p1m365u1n3v4t1o355t1p2p6a1q266t1r276r1s1z6y1t2o671u1w6z1v2n661x2y5s1y2b6g20226n213q4k23256h242v5o2829682a2i5x2d3l4e2e2q5k2h2w5a2j3g4m2l2r5c2m3u3w2z3m3s393d3y',
    '004i5q013v6f023l6p034k5l044v58053s6e065051074y52083g6x09445x0a3t680b4p570c4w4z0d4e5h0e4q530f4j5a0g4u4x0h4g5b0i4h590j3f6n0k435n0l465i0m336y0n4f560o376r0p425j0q366q0r4o4s0s455c0t3u5o0u386k0v2w6w0w4l4r0x3n5r0y47540z3y5d102v6s113q5k123h62134d4t143r5g15405516346c17356a183b63193c611a326b1b4b4n1c2y6d1d3k5f1e4a4m1f2g6u1g3i5e1h3a5v1i2q6g1j3d5p1k2m6i1l2l6j1m2b6t1n315z1o2z601p305y1q2d6m1r484c1s2s641t2p661u216v1v1w6z1x2j691y276l1z2t5w20226o232r5u24256h262e65282u5m292a672c2k5t2f2h5s2i3m492n3o412o3p3z2x3j3w393e3x',
    '004s62014m6702406s03496i043t6x05595g06505o074j64084p5x094k610a486c0b4w5n0c565c0d4b660e3i770f46690g4t5l0h3y6f0i426a0j54570k4x5d0l4v5e0m3p6j0n3d730o3q6g0p4a5v0q4d5r0r4e5p0s4g5m0t4y530u4z510v3j6p0w4n5b0x4i5f0y3r650z415u10445q11396t12356w133z5s142u7515306y162o79173o5z18435j193h6d1a4q4u1b2s701c2n741d326o1e2q6z1f3l631g3n601h3w5h1i2a7b1j2c781k2y6l1l376b1m2x6k1n2f711o316e1p3x581q2i6v1r4f4o1s2p6m1t2t6h1u1z7a1v22761w2k6n1x2g6q1y3u5220217223266u24335w25276r283v4r292m682b2z5t2d365k2e2r5y2h345i2j3f552l385a2v3s472w3m4l3a3c4h3b3g4c3e3k45',
    '003n6y014w5k02426f03406g044o5p05515b064f5x074962083o6p094q5i0a4g5s0b4c5v0c4r5e0d4z550e3g700f3p6h0g3h6x0h3q6d0i4d5n0j3r6a0k3v650l4m5a0m3y600n4l590o475o0p3d6t0q4p520r33720s4b5f0t3t5y0u4k530v396r0w376s0x3w5r0y2u750z4n4v103a6l11415h122y6w134h4x144e50154j4t163i66172z6q18455619346j1a3x5d1b2r6v1c3c671d3e641e366c1f464y1g4a4s1h3j5u1i2f711j2g6z1k3s581l2s6k1m3u541n31681o2m6o1p2q6i1q3f5q1r2k6n1s22741t3l571u21731v296u1w2o6e1x444i1y3k5c1z2v63202c6m23305t242j6b252w5w26355l27385g282h692a2n612b325j2d3z482e2l5z2i2t5m2p3b4u2x3m43',
    '004s5o014v5k02565803436d045557054y5d064864074666083u6i093j720a4c5w0b4k5m0c51530d4z540e3q6g0f3y670g445z0h4x520i4l5e0j4m5c0k3k6q0l4h5f0m3o6b0n4t500o4j5a0p386y0q495j0r366z0s34700t4r4w0u4d5b0v4e590w4q4u0x3d6l0y3t5t0z3c6k103l60112t7312376m13405g143i68152y6t16316p17326n18356j193p5n1a3b6a1b4i4p1c3e651d3n5l1e3f621f3h5y1g2h711h3m5i1i2m6u1j3g5v1k4b4o1l2x6f1m29741n2g6v1o2z691p395x1q33631r2u6c1s2a6x1t2q6e1u4a4g1v1z751w3a5p1x2b6r1y3z4n20276s21226w23286o24305s252r61262c6h2d42472e2s5r2f3s4f2i2l5u2j2w5h2k2n5q2o3x412p3r452v3v3w',
    '004r6c01595t024t68033s78044u65054o6a063x70074p67084y5x093w6y0a5e5f0b3m7f0c466l0d4z5r0e565j0f4q5y0g446j0h3k7b0i3n770j4b690k585b0l4n5v0m4g610n4m5u0o4s5n0p4c620q4v5i0r3u6i0s4f5w0t505a0u49600v51570w347c0x3t6d0y3c720z4i5m104e5p11435z123y6313485s143d6v15386z163p6h174k5c183o6g194a5k1a3g6m1b2o7d1c376t1d2p7a1e2x711f3j6e1g356r1h316u1i405l1j3e6f1k2j791l2v6w1m366k1n4d531o2i761p306n1q267g1r277e1s2h731t2t6q1u2q6s1v207h1w2s6o1x2b741y29751z3964214h4l223z52232c6x243v5425414x282f6p2a2r6b2d474j2e3l5d2g3f5h2k2m662l335o2n2z5q2u325g2w3b552y3i4w3a3r423h3q45',
    '004b6g01555k023v6w034a6f044s5u054j6306575d074c6808565c094t5o0a4x5j0b4p5q0c505e0d4h5x0e3o6s0f49640g3q6o0h3j730i3u6h0j4m5l0k4e5t0l4f5r0m46600n4z540o4n5f0p4r5a0q475v0r4i5i0s3z620t3r6a0u3h6t0v3i6r0w3l6m0x3a6x0y3m6j0z4o53103p65114u4v124q4y134d5b14425m153n6b16455h172s77183y5n19435g1a3k691b2x6y1c48581d356n1e3e6c1f386i1g2r701h3g671i2t6v1j2g781k2m711l2v6q1m2a7b1n2b791o2h721p2j6z1q277a1r4g4k1s37661t2k6u1u29741v3b5y1w3c5w1x24761y3t521z237520365z213361222l6k252d6p262n6e282e6l2c2i6d2f315p2o3f512p2q5s2u3w442w30592y3x402z394w323s41343d4l',
    '004w5t01565i02585f034g6804525j054r5u06406n074v5n083t6s094a690a416i0b3i7b0c3s6q0d4p5o0e54570f51590g4y5b0h4f5v0i3v6g0j4j5p0k3u6f0l3j6z0m4e5r0n4z530o42620p4i5k0q465w0r4n5c0s4k5e0t35770u3p6b0v39710w3h6r0x4h5d0y33740z3c6t104b5g11455m123172134q4x144d5a154l50163a6o173w5q183l6a193b6k1a4c551b4o4s1c2w6y1d3d6e1e3e6c1f2x6u1g2v6v1h2i791i3n5y1j3q5l1k3k5z1l3f641m366d1n2d781o2e761p3o5h1q2k6x1r2r6p1s2g701t257a1u38631v28751w29731x37611y2o6l1z484m202c6w212y67222j6m232l6j24345x262u66272z602a2h6h2b325s2f2n652m3m4u2p3x492q3y472s3z432t3g4t303r44',
    '004w6g014z6c024x6d034o6l044e6u055463065j5n07496w08476x093z740a3x750b4j6i0c5g5k0d4q690e555t0f5b5m0g4h6f0h5a5l0i3u700j3p7d0k406s0l3s780m436n0n4v5u0o595f0p3b7l0q486e0r585d0s3v6p0t575c0u4t5p0v4i5z0w3m730x3e7a0y337k0z4p5o104567114l5q124d5x133979143q6r154g5r162t7m173g6y183776194b5s1a465w1b4n5e1c32771d2w7c1e3c6v1f4f5i1g2o7h1h3k6k1i3t6a1j2n7f1k2z721l3w5v1m3o6b1n2x711o2e7j1p4k531q4m501r2j7b1s2u6z1t3r611u4c561v237n1w3h681x2a7e1y3i651z247i20257g212r6t223j60262y6h272q6o284a4u2942512b34662c35642d2m6m2f2g6q2h2l6j2i31622k414r2p3f5h2s2v5y303n4y363d52383l4s3a3y44',
)
SEEDS = (
    '00242q01252o021x2v031y2t04272j051r2y06262i07232k081q2w091t2s0a1v2p0b282b0c1n340d1k360e1u2m0f1m320g212d0h1z2e0i222a0j1a3a0k1p2l0l1j2z0m1s2g0n1d330o1l2u0p133b0q16370r1o2f0s12390t15350u18310v10380w17300x192x0y1w200z1h2n111b2r141i2h1c1f2c1e1g29',
    '001y2j011p2t021z2g031v2k041m2u052329061q2n071o2p081t2h0922260a1x2a0b21250c1u2c0d20240e1w280f1r2d0g1h2y0h1l2i0i1e300j1n2e0k1s270l1j2r0m19320n18330o16340p1k2m0q1a2x0r1f2q0s172z0t14310u1b2s0v1d2o0w0x350y1i2f0z132w101c2l11122v151g2b',
    '00252b011z2h021x2i031s2o041l2v051n2s061w2g072326081q2l091u2f0a22240b1h330c1y270d1o2j0e1v290f1r2d0g20210h1t280i1p2c0j1d300k1i2t0l1a320m1e2w0n1f2u0o1m2a0p192z0q1j2m0r14340s15310t1g2n0u172x0v0z350w1c2p0x1k2e0y132y10182q11162r121b2k',
    '002e2p012f2n022b2q032h2j04282r05202y06232u072c2k081v30091x2x0a1u2z0b1w2w0c1j3h0d1p3a0e1q380f1m3b0g1z2o0h1t2t0i252g0j1s2s0k1g3c0l1i390m272a0n1l340o1a3e0p212d0q163g0r1f360s173d0t1h320u1r2i0v22260w1y290x103f0y1b330z1835111437121931131n2m151c2v1d1e2l1k1o24',
    '00202q011t2y02292f031z2p04222k051v2s06212j071s2t08262c09272a0a1u2o0b1r2r0c232b0d25280e1x2g0f1j370g1y2d0h1l320i1m300j1o2m0k1g350l1q2i0m1i310n1n2u0o1e340p1a380q1p2e0r1w240s1f2z0t15390u123b0v16360w113a0x1k2n0y1d2v0z1b2x10143313182w171h2h191c2l',
    '001x2u011r3102242j031w2s04262f051z2n06292a071v2q08202i091s2r0a27280b1t2o0c222c0d1y2g0e212b0f1g3a0g1o2p0h1k330i23250j1n2y0k1p2k0l1u2d0m1d370n1e350o1b380p1q2e0q1l2t0r1h2x0s17390t18360u133b0v1f2w0w19320x1a300y16340z1c2v101j2m111m2h121i2l14152z',
    '002834011w3f022e2w032k2p042533052h2q061z37072d2s082232091v380a232z0b272u0c20300d2c2n0e2f2j0f2b2m0g212v0h1y2x0i1i3l0j1k3i0k1u2y0l1m3e0m1q390n1e3k0o262i0p1r350q1f3g0r1h3d0s1a3j0t292a0u1g3b0v193h0w1j360x123m0y103n0z1l31111t2r13163c14173a151n2t181p2o1b1x241c1o2l1d1s2g',
    '002f2k01212y021x32031y3004222u05272n06282l072a2i081w2x09202r0a232m0b2b2d0c292e0d252h0e1l3f0f1r2w0g1u2s0h262c0i1z2j0j1p350k1t2p0l1h3d0m1s2o0n1i3a0o1o310p1a3h0q1v2g0r1g380s1q2v0t1e390u1f360v193c0w1d370x133g0y173b0z1m2t10123e111c33141834151j2q161b2z1k1n24',
    '002c2m011y32021w3303232t04272n05282l062b2h071u31081v2y091x2v0a252k0b1z2q0c242j0d1t2w0e262f0f292a0g1m3c0h212i0i1i3f0j1l3a0k202g0l222d0m1r2p0n1j380o1p300p1h390q1o2z0r193h0s1g370t1q2u0u1b3b0v163g0w1s2e0x1k2x0y1c360z1n2r10143d11123e131a34151735181f2s1d1e2o',
    '002k31012m2y02263d03283a04223f052o2s062a35072b3308253809213b0a2e2x0b2g2u0c27320d2j2p0e1o3s0f1x390g1t3l0h1u3j0i242z0j2f2n0k1l3p0l292r0m1r3h0n232v0o1k3m0p202w0q1e3q0r2d2h0s1w360t183t0u1m3e0v1n3c0w1b3n0x1d3k0y153r0z1f3g10163o111p34121y2l13193i141q30171g371a1z2c1c1s2q1h1v2i1i1j2t',
    '002b2x012j2o022h2p03203704223305272w06282u07232z082f2l09252v0a262s0b1z300c1s3i0d1w320e1y2y0f1o3k0g1u310h2d2e0i242n0j292g0k1j3l0l1p3d0m2a2c0n1r380o1n3c0p1i3h0q1v2q0r212i0s1l3b0t1a3m0u1x2k0v1b3j0w163n0x1m340y1d3e0z1k3510193g111e3a12183f131g36141c39151q2r171t2m1f1h2t',
    '002d2u012039022i2n031w3c042h2m05282v06242z07292s082b2o091z320a232w0b1v350c2f2g0d2a2k0e222t0f252p0g1x2y0h2c2e0i272j0j212q0k1u2x0l1m3g0m1n3e0n1t360o1p3a0p1f3l0q1s340r1y2l0s1l3b0t1d3k0u1e3h0v1r300w183m0x1a3j0y1j370z1c3f10133n111k3312163i14193d151i31171b381g1h2r1o1q26',
)

OFF=((-5,1,4),(-4,-1,5),(-3,2,1),(3,-5,2),(2,3,-5),(1,-4,3),
     (-2,4,-2),(-1,5,-4),(4,-3,-1),(5,-2,-3))
G4=((-4,1,3),(-3,-1,4),(-2,3,-1),(-1,4,-3),(3,-4,1),
    (1,-3,2),(2,2,-4),(4,-2,-2))
G5=OFF
ZERO=(0,0,0); BASE=(1,0,-1)
T0=((-6,0,6),(0,6,-6),(6,-6,0))
T1=((-5,6,-1),(1,-6,5),(-6,0,6))
TAIL={ZERO:T0}
for p in permutations(range(3)):
    TAIL[tuple(BASE[j] for j in p)]=tuple(tuple(a[j] for j in p) for a in T1)
Q={s:tuple(tuple(a[j]+s[j] for j in range(3)) for a in OFF)+tail for s,tail in TAIL.items()}


def check_on(rows,V,mod=None):
    V=sorted(V)
    assert len(rows)==len(V)
    assert all(sorted(a[j] for a in rows)==V for j in range(3))
    assert all(sum(a)==0 if mod is None else sum(a)%mod==0 for a in rows)


def rotations(a): return (a,a[1:]+a[:1],a[2:]+a[:2])


def signed(p): return sorted(p+[(-k,-c) for k,c in p])


def decode(cert,V):
    assert len(cert)==2*len(V) and len(V)%3==0
    idx=[int(cert[i:i+2],36) for i in range(0,len(cert),2)]
    assert sorted(idx)==list(range(len(V)))
    return [tuple(V[j] for j in idx[i:i+3]) for i in range(0,len(idx),3)]


def hpos(s):
    return [(2*d,d+c) for d in range(1,7) for c in range(-4,5)]+ \
           [(2*d+1,c) for d in range(6) for c in range(d-5,d+7)]+ \
           [(13,c) for c in range(1,s+1)]


def special(z): return 0 if z%3==0 else 4 if z%3==1 else 5


def boundary(s,r):
    p=hpos(s); k=special(s)
    omit={(i,0) for i in range(1,k+1)}
    assert omit<=set(p)
    v=signed([x for x in p if x not in omit])
    t=decode(HOLES[s],v)
    assert all(sum(x[0] for x in a)==sum(x[1] for x in a)==0 for a in t)
    ev=lambda x:x[0]*r+x[1]
    rows=[b for a in t for b in rotations(tuple(ev(x) for x in a))]
    if k: rows.extend(tuple(r*x for x in a) for a in (G4 if k==4 else G5))
    check_on(rows,[ev(x) for x in signed(p)])
    return rows


def seed(t):
    assert 60<=t<=71
    p=list(range(5,5+t));k=special(t)
    omit={5*i for i in range(1,k+1)}
    v=sorted([x for x in p if x not in omit]+[-x for x in p if x not in omit])
    triples=decode(SEEDS[t-60],v)
    assert all(sum(a)==0 for a in triples)
    rows=[b for a in triples for b in rotations(a)]
    if k: rows.extend(tuple(5*x for x in a) for a in (G4 if k==4 else G5))
    check_on(rows,p+[-x for x in p])
    return rows


def J(r): return tuple(x for x in range(-r,r+1) if 5<=abs(x)<=r-6)


def reserved(r):
    rows=[]
    for i,j in ((0,2),(1,5),(3,4)):
        a=(r-5+i,-(r-5+j),j-i)
        rows.extend(rotations(a));rows.extend(rotations(tuple(-x for x in a)))
    rows.extend(rotations((-3,0,3)))
    check_on(rows,set(range(-r,r+1))-set(J(r)))
    return rows


def rounded(H,K,n,V,rng):
    # Scale the shifted fractional values by 2n. Vertex sums integral.
    labels=[(j,x) for j in range(3) for x in V];den=2*n
    v0=[-2*x+(n if j==0 else -n if j==1 else 0) for j,x in labels]
    L=[v//den for v in v0];v=[x-den*l for x,l in zip(v0,L)]
    k=len(V)
    locH={(j,x):i for i,row in enumerate(H) for j,x in enumerate(row)}
    locK={(j,x):i+k for i,row in enumerate(K) for j,x in enumerate(row)}
    endpoints=[(locH[z],locK[z]) for z in labels]
    adj=[[] for _ in range(2*k)]
    for e,(a,b) in enumerate(endpoints):adj[a].append(e);adj[b].append(e)
    original=[sum(v[e] for e in es) for es in adj]
    assert all(z%den==0 for z in original)
    while True:
        frac={e for e,z in enumerate(v) if 0<z<den}
        if not frac:break
        u=endpoints[min(frac)][0];pos={};path=[];last=-1
        while u not in pos:
            pos[u]=len(path);nxt=next(e for e in adj[u] if e in frac and e!=last)
            path.append(nxt);a,b=endpoints[nxt];u=a+b-u;last=nxt
        cyc=path[pos[u]:];assert len(cyc)>=2 and len(cyc)%2==0
        plus,minus=cyc[::2],cyc[1::2]
        alpha=min([den-v[e] for e in plus]+[v[e] for e in minus])
        beta=min([v[e] for e in plus]+[den-v[e] for e in minus])
        delta=alpha if rng.randrange(alpha+beta)<beta else -beta
        for e in plus:v[e]+=delta
        for e in minus:v[e]-=delta
        assert all(0<=z<=den for z in v)
        assert all(sum(v[e] for e in es)==z for es,z in zip(adj,original))
        assert any(v[e] in (0,den) for e in cyc)
    f={z:l+x//den for z,l,x in zip(labels,L,v)}
    for h in H:assert sum(f[j,x] for j,x in enumerate(h))==-sum(h)//n
    for a in K:assert sum(f[j,x] for j,x in enumerate(a))==0
    for (j,x),z in f.items():assert z in allowed(j,x)
    sigma={(j,x):tuple(f[l,y] for l,y in enumerate(a)) for a in K for j,x in enumerate(a)}
    assert set(sigma.values())<={ZERO,(1,-1,0),(1,0,-1),(0,-1,1)}
    return f,sigma


def allowed(j,x):
    return (0,1) if j==0 else (-1,0) if j==1 else (0,-1) if x>0 else (0,1) if x<0 else (0,)


def blind_decode(out,n,V):
    # No supplied f or sigma. Classify modular slots solely by decoded
    # inner row and candidate sign/floor-compatible rounding vector.
    f={};sigma={};inputs=[[] for _ in range(13)];tails=[]
    for a in out:
        x=tuple(center(y,n) for y in a);d=tuple((y-z)//n for y,z in zip(a,x))
        assert all(z in V for z in x)
        candidates=[]
        for i,o in enumerate(OFF):
            c=tuple(d[j]-o[j] for j in range(3))
            if all(c[j] in allowed(j,x[j]) for j in range(3)):candidates.append((i,c))
        assert len(candidates)<=1
        if candidates:
            i,c=candidates[0];inputs[i].append(x)
            for j in range(3):
                assert f.setdefault((j,x[j]),c[j])==c[j]
        else:tails.append((x,d))
    assert len(f)==3*len(V)
    for x,d in tails:
        s=tuple(f[j,x[j]] for j in range(3));assert s in Q
        i=Q[s].index(d);assert i>=10
        inputs[i].append(x)
        for j in range(3):assert sigma.setdefault((j,x[j]),s)==s
    assert len(sigma)==3*len(V)
    return f,sigma,inputs


def lift(Hs,Ks,n,V,f,sigma):
    assert len(Hs)==10 and len(Ks)==3
    out=[]
    for i,M in enumerate(Hs+Ks):
        out.extend(tuple(x+n*Q[sigma[j,x]][i][j] for j,x in enumerate(a)) for a in M)
    check_on(out,[x+n*d for x in V for d in range(-6,7)])
    ff,ss,inputs=blind_decode(out,n,set(V))
    assert ff==f and ss==sigma
    assert all(sorted(a)==sorted(b) for a,b in zip(inputs,Hs+Ks))
    return out


def trial():
    for s,T in Q.items():check_on(T,range(-6,7))
    for r in (30,31,70,100,1000,10000):
        reserved(r)
        for s in range(13):
            N=13*(2*r+1)+2*s;R=N//2
            data={x+d*(2*r+1) for x in J(r) for d in range(-6,7)}
            B=boundary(s,r)
            assert data.isdisjoint(a[0] for a in B)
            assert data|{a[0] for a in B}==set(J(R))
    for t in range(60,72):seed(t)
    rng=Random(4013);stats=Counter()
    for n in (1,3,5,7,9):
        V=interval(n);T,Z=enumerate_matchings(n)
        pairs=product(T,Z) if n<=7 else ((rng.choice(T),rng.choice(Z)) for _ in range(500))
        for H,K in pairs:
            f,sigma=rounded(H,K,n,V,rng)
            A=[h for h in T if all(sum(f[j,x] for j,x in enumerate(a))==-sum(a)//n for a in h)]
            B=[k for k in Z if all(all(sigma[j,x]==tuple(f[l,y] for l,y in enumerate(a)) for j,x in enumerate(a)) for a in k)]
            Hs=[rng.choice(A) for _ in range(10)];Ks=[rng.choice(B) for _ in range(3)]
            out=lift(Hs,Ks,n,V,f,sigma)
            stats['lifts']+=1;stats['rows']+=len(out)
            stats['nonliteral_slots']+=sum(any(sum(a)!=0 for a in h) for h in Hs)
    # Test padded lift with literal seeds of all twelve residue classes.
    for t in range(60,72):
        r=t+10;n=2*r+1;V=J(r);K=tuple(seed(t))
        H=tuple(tuple(a[j] for j in (1,2,0)) for a in K)
        f,sigma=rounded(H,K,n,V,rng)
        out=lift([H]*10,[K]*3,n,V,f,sigma)
        for s in range(13):
            R=13*r+6+s;B=boundary(s,r)
            check_on(out+B,J(R));check_on(out+B+reserved(R),range(-R,R+1))
            stats['padded_lifts']+=1;stats['padded_rows']+=len(out+B+reserved(R))
    print(dict(stats))

if __name__=='__main__':trial()
