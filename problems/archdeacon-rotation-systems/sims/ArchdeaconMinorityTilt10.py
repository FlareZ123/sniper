#!/usr/bin/env python3
"""Exact A10 minority-position flag tilt. Reconstructs A80 engine, replays all stages."""
from pathlib import Path
import base64,gzip,hashlib,math,os,re,subprocess,tempfile
from fractions import Fraction
P=Path(__file__).resolve().parent
s=gzip.decompress(base64.b64decode((P/'ArchdeaconOddTilt80.cpp.gz.b64').read_text().strip())).decode()
assert hashlib.sha256(s.encode()).hexdigest()=='90fe3a9af5a8b2edff41bde033889fce2f99dc52fc53f5e4c3b5a4222d7be21c'
s=s.replace('uint8_t dt[1<<20];int B=4,D=1,A=16;int reward[16];',r'''int dt[1<<20];constexpr int INVALID=100000000;
int B=4,D=1,A=1,minlocal=0;int reward[16];
int M[3][3];
int kind(int m,int pos){if(!odd(m))return 0;return (((m>>pos)&1)==(__builtin_popcount((unsigned)m)==1))?1:2;}
array<int,7> feat5(int key){
 int m[5],o=0,k=0,outs[2]{};array<int,7> f{};
 for(int i=0;i<5;i++){m[i]=(key>>(4*i))&15;if(odd(m[i])){if(o<2)outs[o]=i;o++;}}
 assert(o==0||o==2||o==4);
 if(o==2){int i=outs[0],j=outs[1];for(int l=0;l<5;l++)if(l!=i&&l!=j){
  int x=(m[l]>>(i-(i>l)))&1,y=(m[l]>>(j-(j>l)))&1;k+=x==y;
 }}
 f[0]=cost5(key);f[1]=k;
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)if(odd(m[i])||odd(m[j])){
  int x=((m[i]>>(j-1))&1)^((4-j)&1),y=((m[j]>>i)&1)^((3-i)&1);
  int a=kind(m[i],j-1),b=kind(m[j],i);if(a>b)swap(a,b);
  int idx=a==0?1+b:(a==1?3+b:6);assert(idx>=2&&idx<=6);f[idx]+=x==y?1:-1;
 }
 assert(4*k+2*(f[4]+f[5]+f[6])<=5*o);
 return f;
}
array<int,7> ft[1<<20];
int local5(int k){auto f=feat5(k);ft[k]=f;return 4*B*f[0]-2*D*f[1]-M[0][1]*f[2]-M[0][2]*f[3]-M[1][1]*f[4]-M[1][2]*f[5]-M[2][2]*f[6];}
void setup(){
 M[0][0]=4*B;const char* q=getenv("MATRIX");assert(q);int a,b,c,d,e;assert(sscanf(q,"%d,%d,%d,%d,%d",&a,&b,&c,&d,&e)==5);
 M[0][1]=M[1][0]=a;M[0][2]=M[2][0]=b;M[1][1]=c;M[1][2]=M[2][1]=d;M[2][2]=e;
 long long A=4*B;assert(c>=0&&e>=0&&c+3*e<=16*B);assert(A*c>=1LL*a*a&&A*e>=1LL*b*b&&1LL*c*e>=1LL*d*d);assert(A*(1LL*c*e-1LL*d*d)-1LL*a*a*e-1LL*b*b*c+2LL*a*b*d>=0);
}''')
s=s.replace('fill(dt,dt+(1<<20),127)','fill(dt,dt+(1<<20),INVALID)').replace('==127','==INVALID').replace('!=127','!=INVALID')
s=s.replace('dt[k]=x;ct++','dt[k]=local5(k);minlocal=min(minlocal,dt[k]);ct++')
s=s.replace('base-scale*max(B,D)*C(a,2)>limit','base+minlocal*C(a,3)-scale*max(B,D)*C(a,2)>limit')
s=s.replace('A=4*B;assert(B>0','A=1;setup();assert(B>0')
s=s.replace('Res out;long long total=0;int x[6]{};','Res out;long long total=0;int x[6]{};bool profiles=getenv("PROFILE")!=nullptr;map<array<int,9>,long long> fp;')
s=s.replace('p.c+=dt[key];}int g=score(6,p);','p.c+=dt[key];}if(profiles){array<int,9> f{};f[0]=p.p;f[1]=p.o;for(int v=0;v<n;v++){int key=0;for(int j=0;j<5;j++)key|=m[delq[v][j]]<<(4*j);for(int i=0;i<7;i++)f[2+i]+=ft[key][i];}fp[f]++;total++;continue;}int g=score(6,p);')
s=s.replace('assert(total==7962624);return out;','assert(total==7962624);if(profiles){for(auto [f,c]:fp){for(auto x:f)cout<<x<<" ";cout<<c<<"\\n";}cerr<<"profiles="<<fp.size()<<"\\n";}return out;')
a=s.index('struct Prof{');b=s.index('\nint score',a)
s=s[:a]+'''struct Prof{int p=0,o=0,c=0;};Prof profile(const Sys&s){Prof x;int n=s.size();int pos[24][24]{};uint8_t qmask[24][24][24][24]{};for(int a=0;a<n;a++)for(int j=0;j<n-1;j++)pos[a][s[a][j]]=j;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){
 int q[4]={i,j,k,l},m=0;for(int v=0;v<4;v++){int t[3],h=0;for(int u=0;u<4;u++)if(u!=v)t[h++]=pos[q[v]][q[u]];m|=(((t[0]>t[1])+(t[0]>t[2])+(t[1]>t[2])+v)&1)<<v;}qmask[i][j][k][l]=m;x.p+=planar(m);x.o+=odd(m);
 }for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++)for(int t=l+1;t<n;t++){int key=qmask[j][k][l][t]|(qmask[i][k][l][t]<<4)|(qmask[i][j][l][t]<<8)|(qmask[i][j][k][t]<<12)|(qmask[i][j][k][l]<<16);int d=dt[key];assert(d!=INVALID);x.c+=d;}return x;}
'''+s[b:]
s=s.replace('void glue(const Sys&sa,const Sys&sb,int limit,Res&r){','void glue(const Sys&sa,const Sys&sb,int limit,Res&r,const Sys&common,const Prof&ps,const Prof&pt,const Prof&pc){')
s=s.replace('Sys common=del(sa,a);assert(del(sb,a)==common);auto ps=profile(sa),pt=profile(sb),pc=profile(common);','')
s=s.replace('auto autos=isos(c,c);vector<Sys> ss;','auto autos=isos(c,c);Prof pc=profile(c);vector<Sys> ss;')
s=s.replace('vector<vector<Sys>> images(ss.size());','vector<Prof> profs;for(auto&s:ss){assert(del(s,a)==c);profs.push_back(profile(s));}vector<vector<Sys>> images(ss.size());')
s=s.replace('glue(ss[i],t,limit,r);','glue(ss[i],t,limit,r,c,profs[i],profs[j],pc);')
assert hashlib.sha256(s.encode()).hexdigest()=='7273497b1e78045d870a5f7dc24eaf9f9c79d9ae88764369d9bcc619d8f91277'
# n, inclusive cutoff, minimum (None for empty), class count, exact stdout SHA256.
ROWS=[
    (6, -265, -600, 21, 'f111c9c731082db5c890a146f1f303f375a0ebe82747cca933430d1f4ea2c611'),
    (7, -1093, -1750, 129, '91dee5b92fec3c4cadbcb19892ce4b2f95c5c55ffab5009d0c8e617870cf4b8d'),
    (8, -3132, -4500, 559, '66c5a3c36808599b8e97f19cf09c62cb13fa91f4dcf2d9596204f14afeb76f7a'),
    (9, -7388, -9450, 1630, '087ea789624ab90371a0de03dae6f3131bc8c7f640940eee78d1eb202edb27a6'),
    (10, -15187, -18000, 3159, '8d434992539ecac09d47b0e3a675dd550b7df80732abb8de38ac4e3125b130af'),
    (11, -28311, -32500, 3844, 'f6b03aa06d38808547129915f3a37339db6385dca10496a596aae0580c18eb34'),
    (12, -49131, -53600, 2233, 'eb7fc09439accbdf209c83332341239a33b4980e5d6b38ba3049718b0d66d240'),
    (13, -80396, -85000, 598, '58e3ecaf629d1df6e93cc8665faddc7fa9319c22efd447a2a7e7a773fc043c52'),
    (14, -125571, -130500, 219, '1e479aca6b4128f01195fde4238fd42ff14d7d37696e0143f0bcdc2888ca27a2'),
    (15, -188849, -192500, 23, 'cea9b07ac91aed009c9a9c397130ea9195571b5e046b90361d85f0194248ee7e'),
    (16, -275021, -276000, 2, 'e423d61833f572cf729390c66ae14c9f934b549ccddaeb02fabda43a3da0b30f'),
    (17, -389694, None, 0, 'e92d0fa283e820eadad9b943c50fec9bc106facae3d0c6f346e525c3378f7f12'),
]
B,D=25,35
with tempfile.TemporaryDirectory() as tmp:
    wd=Path(tmp);cpp=wd/'engine.cpp';exe=wd/'engine';cpp.write_text(s)
    subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
    env={**os.environ,'MATRIX':'90,100,81,90,100'};env.pop('PROFILE',None)
    for i,(n,cap,minimum,count,sha) in enumerate(ROWS):
        if n==6:args=['seed6',str(B),str(D),str(cap)]
        else:
            pn,prev,l,_,_=ROWS[i-1]
            assert pn==n-1 and l is not None and (n-5)*cap<l+(n-1)*(prev+1),(n,cap,l,prev)
            args=['stage',str(B),str(D),str(n),str(wd/f'{n-1}.txt'),str(prev),str(cap)]
        out=subprocess.check_output([str(exe),*args],env=env)
        (wd/f'{n}.txt').write_bytes(out)
        assert hashlib.sha256(out).hexdigest()==sha,(n,'output digest')
        t=out.decode();groups=[(int(a),int(b)) for a,b in re.findall(r'^score (-?\d+) classes=(\d+)',t,re.M)]
        assert sum(b for a,b in groups)==count and all(a<=cap for a,b in groups)
        assert (groups[0][0] if groups else None)==minimum
        assert t.count('\nclass ')==count
        print('PASS',n,cap,minimum,count,flush=True)
L=Fraction(-389693,25*math.comb(17,5));a=Fraction(14)
coef=Fraction(8,3)*(25+L+a*Fraction(3,8))/(65+a)
assert L==Fraction(-389693,154700) and coef==Fraction(2859988,3055325)
assert coef>Fraction(25684,27489)
print('G17 >= -389693; coefficient',coef,float(coef))
