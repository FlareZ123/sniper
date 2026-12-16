import itertools as I
Q=range(9)
# Each 81-digit string encodes row-major (left,right) guesses for one hub/site.
# Inactive hubs and illegal observations are not used; 'x' denotes absent entry.
# A missing left/right observation at the union's two endpoints is ignored.
CERTS={}
CERTS[1] = {
    (0,0): "x27733554x27733554x27733554x27733554x27733554x27733554x27733554x27733554x27733554",
    (1,0): "2x88664222x88664222x88664222x88664222x88664222x88664222x88664222x88664222x8866422",
    (0,1): "xxxxxxxxxx73726854x31166564x87766861x85731567x81734844x88731813x28816864x25716164",
    (1,1): "2x3222222xxxxxxxxx3x55343432x88228272x75223232x88223232x78223272x55645442x7564547",
    (2,1): "13x11111138x534563xxxxxxxxx17x11455417x11685317x11646317x11455418x13455317x134553",
    (0,2): "xxxxxxxxxx63858527x38868886x71256557x61636336x38838814x88818831x64466856x45757757",
    (1,2): "2x3222222xxxxxxxxx3x36363332x57727222x32622222x47747472x32323222x56545442x4474544",
    (2,2): "13x11111137x776856xxxxxxxxx16x71711617x71311714x41313114x43311414x85855417x433534",
    (0,3): "xxxxxxxxxx23532555x36616166x88888886x76166766x28888331x71777742x61556555x77477717",
    (1,3): "2x3222222xxxxxxxxx3x44644442x55585552x36333332x38338832x72222272x52222222x4734444",
    (2,3): "13x11111138x888333xxxxxxxxx16x16611116x57755518x13111314x43433314x46484614x164141",
    (0,4): "xxxxxxxxx555555555111111111111111111888888888111111111777777777888888888777777777",
    (2,4): "111111111444444444xxxxxxxxx555555555666666666444444444333333333333333333666666666",
}
CERTS[2] = {
    (0,0): "x27627356x27627356x27627356x27627356x27627356x27627356x27627356x27627356x27627356",
    (1,0): "2x48324852x48324852x48324852x48324852x48324852x48324852x48324852x48324852x4832485",
    (0,1): "xxxxxxxxxx23222222x37886336x28287751x27857735x24266236x24457225x24464333x24456125",
    (1,1): "2x3222222xxxxxxxxx3x86677632x78582252x87823532x64743232x72747542x88862562x7264256",
    (0,2): "xxxxxxxxxx83483736x35454551x64454754x61887717x81263136x83553737x83454336x65567716",
    (1,2): "2x3222222xxxxxxxxx3x48888842x52205222x76668862x36263222x72273222x48838842x7656557",
    (2,2): "13x11111136x557544xxxxxxxxx18x58711618x55313616x48771417x48711416x58311417x453134",
    (0,3): "xxxxxxxxxx33488832x36556566x44488484x27766757x68788881x37777757x34463434x35253552",
    (1,3): "2x3222222xxxxxxxxx3x56674552x88048402x66770662x38333332x52222222x30343432x7522225",
    (2,3): "13x11111134x653554xxxxxxxxx16x16681116x15051118x16671714x45353414x18881116x766737",
    (0,4): "xxxxxxxxxx43552566x31111111x41866444x51766566x31111313x31787337x41152514x71111233",
    (2,4): "13x11111135x466444xxxxxxxxx17x78886617x55773718x88883417x81888315x51144513x767317",
    (0,5): "xxxxxxxxx666666666111111111555555555333333333777777777111111111666666666111111111",
    (2,5): "111111111888888888xxxxxxxxx444444444555555555888888888333333333444444444777777777",
}

def guess(s,h,i,a,b):
    x=CERTS[s][h,i][9*a+b]
    assert x!='x', (s,h,i,a,b)
    x=int(x)
    # The table at either outer endpoint ignores its exterior observation.
    # Guesses equal to that unobserved-for-the-strategy colour need not be
    # illegal in the original puzzle; they simply cannot hit. For any
    # actual two-neighbour view, legalize such guesses without losing hits.
    if x in (h,a,b):
        x=next(z for z in Q if z not in (h,a,b))
    return x

def proper_words(D,n):
    if n==0:
        yield ()
    else:
        for w in proper_words(D,n-1):
            for x in D:
                if not w or x!=w[-1]:yield w+(x,)

def verify(s):
    for start,e in ((0,(0,1)),(s,(0,2))):
        D=tuple(x for x in Q if x not in e)
        n=0
        for w in proper_words(D,6):
            # w[0] and w[5] are the two exterior neighbours.
            assert any(guess(s,h,start+j,w[j],w[j+2])==w[j+1]
                       for h in e for j in range(4)), (s,start,e,w)
            n+=1
        assert n==7*6**5
        print(f'shift {s}, arc {start}, pair {e}: {n} proper six-word checks PASS')
    # Literal shared hub, both arcs overlap, and each actual rule is defined
    # on every relevant view.  Arbitrary unused hubs can always guess legally.
    assert {0,1,2,3}&set(range(s,s+4)) and (0,0) in CERTS[s]

if __name__=='__main__':
    for s in CERTS:verify(s)
