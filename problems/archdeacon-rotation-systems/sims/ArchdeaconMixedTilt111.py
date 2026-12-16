#!/usr/bin/env python3
"""Replay Agent111 mixed-moment tilted census, all integer arithmetic."""
import base64,gzip,hashlib,math,os,re,subprocess,tempfile
from pathlib import Path
from fractions import Fraction
P=Path(__file__).resolve().parent
raw=gzip.decompress(base64.b64decode((P/'ArchdeaconOddTilt80.cpp.gz.b64').read_text().strip()))
assert hashlib.sha256(raw).hexdigest()=='90fe3a9af5a8b2edff41bde033889fce2f99dc52fc53f5e4c3b5a4222d7be21c'
s=raw.decode()
s=s.replace('uint8_t dt[1<<20];int B=4,D=1,A=16;int reward[16];',r'''// Generalized local reward: W=4B*c - D*(2k + E*ell), E=0 or 1.
// A=1 because dt already includes 4B.
int dt[1<<20];constexpr int INVALID=100000000;
int B=4,D=1,A=1,E=1,minlocal=0;int reward[16];
int aux5(int key){
 int m[5],o=0,k=0,ell=0,outs[2]{};
 for(int i=0;i<5;i++){m[i]=(key>>(4*i))&15;if(odd(m[i])){if(o<2)outs[o]=i;o++;}}
 assert(o==0||o==2||o==4);
 if(o==2){int i=outs[0],j=outs[1];for(int l=0;l<5;l++)if(l!=i&&l!=j){
  int x=(m[l]>>(i-(i>l)))&1,y=(m[l]>>(j-(j>l)))&1;k+=x==y;
 }}
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(odd(m[i])&&odd(m[j])){
  int x=((m[i]>>(j-1))&1)^((4-j)&1),y=((m[j]>>i)&1)^((3-i)&1);ell+=x==y?1:-1;
 }
 assert(4*k+2*ell<=5*o);
 return 2*k+E*ell;
}''')
s=s.replace('fill(dt,dt+(1<<20),127)','fill(dt,dt+(1<<20),INVALID)').replace('==127','==INVALID').replace('!=127','!=INVALID')
s=s.replace('dt[k]=x;ct++','dt[k]=4*B*x-D*aux5(k);minlocal=min(minlocal,dt[k]);ct++')
s=s.replace('base-scale*max(B,D)*C(a,2)>limit','base+minlocal*C(a,3)-scale*max(B,D)*C(a,2)>limit')
s=s.replace('A=4*B;assert(B>0','A=1;E=0;if(const char* x=getenv("ELL"))E=atoi(x);assert(E==0||E==1);assert(B>0')
assert hashlib.sha256(s.encode()).hexdigest()=='fef7e9ebceec1a6bdeb97df39810f4c6c6aa1b2dc8c8624ecf4823f2262db1d3'
s=s.replace('int B=4,D=1,A=1,E=1,minlocal=0;','int B=4,D=1,A=1,E=1,S=0,T=0,minlocal=0;')
s=s.replace('int m[5],o=0,k=0,ell=0,outs[2]{};','int m[5],o=0,k=0,ell=0,gamma=0,outs[2]{};')
s=s.replace('if(odd(m[i])&&odd(m[j])){','if(odd(m[i])||odd(m[j])){')
s=s.replace('ell+=x==y?1:-1;','if(odd(m[i])&&odd(m[j]))ell+=x==y?1:-1;else gamma+=x==y?1:-1;')
s=s.replace('return 2*k+E*ell;','return 2*D*k+T*ell+S*gamma;')
s=s.replace('4*B*x-D*aux5(k)','4*B*x-aux5(k)')
s=s.replace('A=1;E=0;if(const char* x=getenv("ELL"))E=atoi(x);assert(E==0||E==1);','A=1;T=D;if(const char* x=getenv("T"))T=atoi(x);if(const char* x=getenv("S"))S=atoi(x);assert(T>=0&&4*B*T>=S*S);')
assert hashlib.sha256(s.encode()).hexdigest()=='8604cb8630ac210461fb0e1440cd7246f94da093e8b70170662bf8f485e324ae'
# Order, inclusive cut, minimum (None for empty), class count, exact stdout hash.
ROWS=[
(6,-54,-120,10,'bdcb52b20e51cef695eef581f7be4f46e1e2d9b132e13e1bdda7b860ec09704c'),
(7,-220,-350,24,'0389cc47cee3993a9c784c56e2b8e6d72a95748f86f684fcdff0e7493a01bb38'),
(8,-628,-900,61,'33da9e24df166ad2a855c1b68bb676d5c8bf77ec6f886b709353585b10d2f8a3'),
(9,-1480,-1890,233,'b030c609263204e7467bb3c7e1b0d22f9f395c8490583952f9daba8a8b8504fa'),
(10,-3042,-3600,336,'046e7d2456b6b3ddee9c8c63978984ede0705f5b319f9d365e0830fc6afe2857'),
(11,-5670,-6500,557,'adb821bc6d037482fbf74166534fb84997e6661b489f4db0a8b9e0be3459d0f1'),
(12,-9838,-10720,458,'f5d9e38f62fe121abfd6c904c71b6f6b25a1c9914a8c99ff5fd2a923babe70c1'),
(13,-16097,-17000,200,'f32823fa0e2b71fae5590557fc7f10c05893ca8a0be93df5db20af8802a181c2'),
(14,-25140,-26100,69,'8bc474712ea965252ff8c6862a4b9796d6ca53255f67d6ad1d5a8ba03f011e24'),
(15,-37805,-38500,16,'57073496288d7ed5f99889d9f9e2c046ee57c512a3fe84139cacba973705880e'),
(16,-55051,-55200,1,'a851d857d6c0537d7d2dc55637366dfd83bc6dea52b8ace1780579be44b8b4c2'),
(17,-78001,None,0,'9f538e6efa38e7ea5a69086ea4249f96bb3e3c9c9ecbfa4a30765063b0cd067a')]
with tempfile.TemporaryDirectory() as tmp:
    wd=Path(tmp);cpp=wd/'engine.cpp';exe=wd/'engine'
    cpp.write_text(s)
    subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
    for n,cap,minimum,count,sha in ROWS:
        if n==6:
            args=['seed6','5','6',str(cap)]
        else:
            _,prev,l,_,_=ROWS[n-7]
            assert (n-5)*cap<l+(n-1)*(prev+1),(n,cap,l,prev)
            args=['stage','5','6',str(n),str(wd/f'{n-1}.txt'),str(prev),str(cap)]
        out=subprocess.check_output([str(exe),*args],env={**os.environ,'S':'18','T':'17'})
        (wd/f'{n}.txt').write_bytes(out)
        assert hashlib.sha256(out).hexdigest()==sha,(n,'output digest')
        t=out.decode()
        groups=[(int(a),int(b)) for a,b in re.findall(r'^score (-?\d+) classes=(\d+)',t,re.M)]
        assert sum(b for a,b in groups)==count and all(a<=cap for a,b in groups)
        assert (groups[0][0] if groups else None)==minimum
        assert t.count('\nclass ')==count
        print('PASS',n,cap,minimum,count,flush=True)
L=Fraction(-78000,5*math.comb(17,5))
a=Fraction(12)
coef=Fraction(8,3)*(25+L+a*Fraction(3,8))/(65+a)
assert L==Fraction(-300,119) and coef==Fraction(25684,27489)
assert coef>Fraction(4756,5117)
print('G17 >= -78000; coefficient',coef,float(coef))
