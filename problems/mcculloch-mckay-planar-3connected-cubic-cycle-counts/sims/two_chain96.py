"""Exact two-stage square-root interval certificate; standard library only."""
from itertools import product
from three_chain96 import decode, counts, SEEDS

# delta, gamma, spherical rotation, root, substitution slot, omitted
# slot-neighbor index for small path, output small path pair index.
MACROS=[
 (262,62,"BCDADEAEFAGBBHCCIJDJKELMFMNFOGGPLHKMHLIIQRJSTKTQNPRNQSORTOSP",18,5,2,1),
 (263,70,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHNOIPQJQRJOKKNSLTQLPMMTSORTPSR",0,10,0,1),
 (266,70,"BCDADEAFGAHBBIFCEGCFJDKIEHLGLMHNOIPJJQRKROKNSLSQMPTMTNOTPQSR",0,11,0,1),
 (268,72,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMKHJNIOPJQRKROLNSLSQMPTMTNOTPQSR",0,10,0,1),
 (270,70,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMKHJNIOPJQNKMRLSPLOQMPTNTSORTQSR",0,10,2,1),
 (272,62,"BCDADEAEFAGBBHCCHIDJKELFFMJGINGOPHQMILQJROKNPKOSLTMNTSPRTQSR",15,5,1,0),
 (276,70,"BCDADEAEFAGBBHCCIJDJKELMFNJFIGGNOHPMHLQIRKKRPLOSMSTNTOPTQQSR",16,10,1,2),
 (278,70,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHNOIPQJRSJTKKTPLOQLPRMQSMRTNSO",0,10,1,1),
 (280,61,"BCDADEAEFAGBBHCCIJDKLEMNFNJFIKGJOGPQHRNHMIKSPLOQLPTMTSORTQSR",16,4,0,0),
 (281,64,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHNOIPQJQRJOKKNSLTQLPMMTSORTPSR",0,15,1,1),
 (282,64,"BCDADEAEFAGBBHCCIGDFJEKLFMNGOKHJLHKPIQNIMRJSPLOQMPTNTSORTQSR",17,2,2,2),
 (283,62,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHNOIPQJQRJOKKNSLTQLPMMTSORTPSR",0,19,0,1),
 (284,61,"BCDADEAEFAGBBHCCIJDKLEMNFOJFIKGJLGKMHLPHQRIRSMTQNPTNSOORTPSQ",19,2,0,1),
 (286,62,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHOPIQRJRSJTOKNTKSQLPRLQMMPTNSO",0,15,0,1),
 (288,64,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHOPIPMJLQJROKNRKSLMSTNTOPTQQSR",0,15,2,1),
 (290,64,"BCDADEAFGAHBBIFCEGCFJDKIEHLGMNHNOIPMJLQJRKKRPLOSMSTNTOPTQQSR",0,15,1,1),
 (291,62,"BCDADEAEFAGBBHCCHIDJKELFFMJGIKGJNHOMILPKQRLRSMSTNTRNQOOTPPSQ",19,5,2,0),
 (296,62,"BCDADEAEFAGBBHCCIJDKLEMNFOPFQKGJLGKMHLRHSOINPIOQJPTMTSNRTQSR",14,4,2,1),
 (300,64,"BCDADEAEFAGBBHCCIJDJKELMFMNFOGGOPHQRHNIIMSJTKKTQLPRLQSNRTOSP",11,4,2,2),
 (312,72,"BCDADEAFGAHBBIFCEJCJKDLIEHMFMGGNOHPQIQJKRSKSPLOTLRMNQTNTOPSR",0,12,2,1),
 (319,70,"BCDADEAEFAGBBHCCIJDJKELMFNJFIGGOPHQMHLRIROKNPKOSLSTMTNPTQQSR",3,10,0,1),
 (320,72,"BCDADEAEFAGBBHCCIJDJKELMFNJFIGGNOHOPHPQIRKKSLLTMMTRNQSORTPSQ",3,10,0,1),
]
PREP=[
 (5,1,9,1,"BCDADEAEFAGBBHCCHGDFHEGF",3,2,2,1),
 (8,2,16,2,"BCDADEAFGAHBBIFCEGCFJDJIEHJGIH",0,9,1,1),
 (9,2,18,2,"BCDADEAFGAHBBIFCEGCFJDJIEHJGIH",0,9,0,1),
]
def check_map(lam,b,d,g,s,r,v,p,z):
    a=counts(decode(s),r,v,p)
    assert a[z]==(lam,b)
    assert all(a[i]==(2*lam,2*b) for i in range(3) if i!=z)
    assert a[3]==(d,g)

def main():
    for row in MACROS:check_map(128,30,*row)
    for row in PREP:check_map(*row)
    for t,d,s,r in SEEDS[:2]:
        a=counts(decode(s),r)
        assert sorted(b for c,b in a[:3])==[t,2*t,2*t] and a[3]==(0,d)
    pre={a:b for a,b,*_ in PREP}
    def seed(t,steps):
        for a in steps:t=a*t+pre[a]
        return t
    t1=seed(7,[9,9,8,9,9,9,9])
    t2=seed(4,[8,5,5,5,8,5,5,8])
    assert (t1,t2)==(30825218,6850050)
    A1,A2=127*t1+30,127*t2+30
    assert (A1,A2)==(3914802716,869956380)
    D=[(d-262,g-62) for d,g,*_ in MACROS]
    P={}
    for (d,g),(e,h) in product(D,repeat=2):
        P.setdefault(9*d+2*e,(d,e,g,h))
    assert len(P)==328
    V={}
    for p,q in product(P,repeat=2):
        v=p+128*q
        if not 7833<=v<=41550:continue
        d,e,g,h=P[p];f,i,j,k=P[q]
        a=A1*(d+128*f)+A2*(e+128*i)
        b=127*(g+h+j+k)-30*(d+e+f+i)
        V.setdefault(v,(a,b))
    vs=sorted(V.items())
    assert len(vs)==29557
    assert vs[0]==(7833,(3407184034044,2222))
    assert vs[-1]==(41550,(18073339442768,-1000))
    G=max(abs(y[1][0]-x[1][0]) for x,y in zip(vs,vs[1:]))
    W=vs[-1][1][0]-vs[0][1][0]
    B=max(b for a,b in V.values())-min(b for a,b in V.values())
    assert (G,W,B)==(871600456,14666155408724,8057)
    assert W-16384*G==385853537620>2*B
    assert G+B<=127*(6863060+1)
    assert 5796*40**3-510>=39*6863060
    L=6863060
    for n in range(10):
        k=16384**n
        assert all((a*k+b)%127==0 for a,b in V.values())
        vals=[(a*k+b)//127 for _,(a,b) in vs]
        assert max(abs(y-x) for x,y in zip(vals,vals[1:]))<=L+1
        L+=max(vals)-min(vals)
        assert 127*L>=W*k-B
    print("PASS 25 macros, actual seeds, 29557 exact coefficients, ten overlap stages",G,W,B)
if __name__=="__main__":main()
