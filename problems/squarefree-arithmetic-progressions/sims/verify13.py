from pathlib import Path
import base64,zlib,hashlib
H=('0121021201210','0212012102120')
def sf(s):
    return all(s[i]!=s[i+d] or s[i:i+d]!=s[i+d:i+2*d] for d in range(1,len(s)//2+1) for i in range(len(s)-2*d+1))
def shift(s,a):return ''.join(str((int(x)+a)%3) for x in s)
def morph(s):
    # All twelve square-free ternary triples, modulo cyclic alphabet shift.
    return all(sf(''.join(shift(s,int(c)) for c in t)) for t in ('010','012','020','021'))
def decode(n,first,hexcode):
    s=list(first)
    for b in f'{int(hexcode,16):0{n-2}b}':
        s.append(s[-2] if b=='1' else str(3-int(s[-2])-int(s[-1])))
    assert len(s)==n
    return ''.join(s)
data=zlib.decompress(base64.b64decode(Path(__file__).with_name('positive13.dat.b64').read_text()))
assert hashlib.sha256(data).hexdigest()=='4918a4d912f290cb92cc42849a7c2d368cea5639392b32b2b9dcf35e1a27c8d6'
seen=set()
for row in data.decode().splitlines():
    q,d,hc,first,code=row.split();q,d=int(q),int(d);h,c=(H[int(i)] for i in hc);g=decode(q,first,code)
    assert all(map(morph,(h,g,c)))
    assert ''.join(str((int(g[(d+j*q)//13])+int(h[(d+j*q)%13]))%3) for j in range(13))==c
    assert q%13 and q not in seen;seen.add(q)
assert len(seen)==182 and all(q in seen for q in range(60,247) if q%13)
print('Verified',len(seen),'phase-composition witnesses')
w=decode(585,'02','2229114889444a22511288a4452229114889444a22911488a445222511288a4452229114889444a22511288a4452225112889444a229114889444a22511288a4452229114889444a22')
assert morph(w) and all(morph(w[r::13]) for r in range(13)) and morph(w[22::45])
print('Verified direct q=45 witness')
