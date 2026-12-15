#!/usr/bin/env python3
"""Replay Agent111 repair-conflict tilted census, all integer arithmetic."""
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
# order, inclusive cutoff, minimum (None for empty), classes, full stdout digest
ROWS=[
(6,-7,-138,48,'397a6332e0b7d4ba5896cd4b1ea1b6056677e05d91adbcf84b454035473abfe1'),
(7,-90,-483,397,'0bd8fc0e6aef3a887d98601a036c7a72905a3997712e71f5b5d63eb02f5c5c92'),
(8,-371,-592,102,'b17cc7d5d2c95354d9158a8b305a5e79cfe231e333641b13237440f296524e61'),
(9,-889,-1134,169,'d01f338e7c1eefb82162ed47692e24eccda63896b5450e443cd2ff0c44946575'),
(10,-1826,-2160,249,'e6ad938acc84d970d99bc0bcc7fcad8c02e9b29d270b02db8c03537cd0d9d0b8'),
(11,-3403,-3900,420,'542ee0ce5faad7f9068c4f0546c84bb0e1754890cea278734b519a0b48cc57ef'),
(12,-5904,-6432,401,'89c2bad71f421803abe2275c91fe65c3de4a5c87010074b2786c2644c19c602a'),
(13,-9659,-10200,194,'35054d85027c53d13352dec76001e79eb6eb1900d430d834f1a8db0eb9071c9e'),
(14,-15084,-15660,69,'88ff8e8f8c8c229736490d825193fb2c317cf8f207e995b7a0411c9402288fcc'),
(15,-22683,-23100,16,'80e7b2fdca74a7d34dcb19dc736afee4f891c57b1793d2b7a664aa31ad6d9a6f'),
(16,-33031,-33120,1,'7fd9e2f4d4d5af41400ce0423cade8236b6879c4cd42a18e2da30df33c7e5fd9'),
(17,-46801,None,0,'aa677e8f82653f4efb863c48838538cd4ccde6c4b8d1992e381ab95cdd9fc084')]
with tempfile.TemporaryDirectory() as tmp:
    wd=Path(tmp);cpp=wd/'engine.cpp';exe=wd/'engine'
    cpp.write_text(s)
    subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
    for n,cap,minimum,count,sha in ROWS:
        if n==6:
            args=['seed6','3','2',str(cap)]
        else:
            _,prev,l,_,_=ROWS[n-7]
            assert (n-5)*cap<l+(n-1)*(prev+1),(n,cap,l,prev)
            args=['stage','3','2',str(n),str(wd/f'{n-1}.txt'),str(prev),str(cap)]
        out=subprocess.check_output([str(exe),*args],env={**os.environ,'ELL':'1'})
        (wd/f'{n}.txt').write_bytes(out)
        assert hashlib.sha256(out).hexdigest()==sha,(n,'output digest')
        t=out.decode()
        groups=[(int(a),int(b)) for a,b in re.findall(r'^score (-?\d+) classes=(\d+)',t,re.M)]
        assert sum(b for a,b in groups)==count and all(a<=cap for a,b in groups)
        assert (groups[0][0] if groups else None)==minimum
        assert t.count('\nclass ')==count
        print('PASS',n,cap,minimum,count,flush=True)
L=Fraction(-46800,3*math.comb(17,5))
a=Fraction(20,3)
coef=Fraction(8,3)*(25+L+a*Fraction(3,8))/(65+a)
assert L==Fraction(-300,119) and coef==Fraction(4756,5117)
assert coef>Fraction(4586,4947)
print('G17 >= -46800; coefficient',coef,float(coef))
