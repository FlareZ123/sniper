#!/usr/bin/env python3
"""Exact finite hypotheses for independent dyadic-scale flips.
The unbounded proof and automaticity iff criterion are in
../im-results/gap-scale-choice-agent29.md. Run without python -O.
"""
from pathlib import Path
import base64, json, zlib
from gap_glue103 import decode, verify
import gap14_full_agent29 as old14

HERE = Path(__file__).resolve().parent
SITES = {
    14:(-197,1),16:(-13,-1),18:(-30,1),20:(-98,1),
    22:(-174,-1),24:(5,1),26:(-206,-1),28:(-115,1),
    30:(-100,-1),32:(-143,1),34:(-53,1),36:(-281,1),
    38:(-115,-1),40:(-198,1),42:(-148,-1),44:(-183,1),
    46:(-223,1),48:(-237,1),50:(-244,1),52:(-197,1),
    54:(-10,1),56:(-257,1),58:(-280,1),60:(-291,-1),
    62:(-286,-1),64:(-305,1),66:(-307,-1),68:(-237,-1),
    70:(-336,-1),72:(-138,-1),74:(-137,-1),76:(-370,-1),
    80:(-188,1),84:(-130,1),90:(-177,1),
}

def load_rows():
    yield [14,2,3,old14.R,old14.C0,[3,3,4],[3,4,5,5],
           -165,old14.FH,-147,old14.GH,list(old14.P0),old14.PH]
    for name in ('gap_cert_data103.b64','gap_cert_extra103.b64',
                 'gap_cert_extra2_103.b64','gap_cert_agent29.b64'):
        yield from json.loads(zlib.decompress(base64.b64decode(
            (HERE/name).read_text())))
    for s,agent in ((54,86),(58,57),(62,86),(64,86),(66,86),
                    (68,86),(70,86)):
        yield json.loads((HERE/f'gap{s}-agent{agent}.json').read_text())

def check_site(row,t,delta):
    s,p,q,R,C,*_ = row
    assert -R<t<R and delta in (-1,1)
    A,B,f,g,a,P,F,G = decode(row)
    v=f(t)+delta
    assert v-f(t-1) in (0,1) and f(t+1)-v in (0,1)
    assert g(v+f(t-s)) == t
    assert g(f(t+s)+v) == t+s
    lo,hi=-R-s-10,R+s+10
    while g(lo)+g(lo-s)>=t:lo-=s+q+2*p
    while g(hi)+g(hi-s)<=t:hi+=s+q+2*p
    assert g(lo)+g(lo-s)<t<g(hi)+g(hi-s)
    assert all(g(u)+g(u-s)!=t for u in range(lo,hi+1))
    # Extra exhaustive check on the whole finite inverse interface domain.
    def f1(u):return f(u)+(delta if u==t else 0)
    for u in range(-R-1,R+s+1):
        assert f1(u+1)-f1(u) in (0,1)
        assert g(f1(u)+f1(u-s))==u
        assert f1(g(u)+g(u-s))==u
    # Tails and endpoint inequalities used in the original block proof.
    assert f1(-R)+f1(-R-s)<=-R
    assert f1(R+s)+f1(R)>=R
    # Compute a sufficient J for any desired shared prefix, here initial cut.
    X,Y,K=2*p+q,2*(p+q),p+q
    L=X*C-R
    top=max([L]+[a(n)+a(n-s) for n in range(s+1,L)])
    J=0
    while X*C*2**J+t<=top:J+=1
    assert X*C*2**J+t>top
    return J

def main():
    rows={r[0]:r for r in load_rows()}
    assert set(SITES)<=set(rows)
    for s,(t,delta) in sorted(SITES.items()):
        row=rows[s]
        baseline=verify(row)
        J=check_site(row,t,delta)
        print('PASS',s,'site',t,delta,'start scale >=',J,
              'extrema',baseline[-2:])
    print('PASS all',len(SITES),'full gluing and two-interface flip certificates')

if __name__=='__main__':main()
