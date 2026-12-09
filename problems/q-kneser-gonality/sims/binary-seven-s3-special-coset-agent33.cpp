// Agent 33: special-coset strengthening of the Agent 1 local affine lift checker.
// Input: the orbit-size augmented 32 representatives from the uniform-colour proof.
#include <array>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <set>
#include <functional>
#include <string>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
vector<vector<int>> spaces(int n,int d){vector<vector<int>> ret;vector<int> b; auto rec=[&](auto&&self,int start){if((int)b.size()==d){ret.push_back(b);return;}for(int p=start;p<n;p++){int avail=((1<<n)-1)^((1<<(p+1))-1); for(int tail=avail;;tail=(tail-1)&avail){int v=(1<<p)|tail;bool ok=true;for(int w:b)if(w&(1<<p)){ok=false;break;}if(ok){b.push_back(v);self(self,p+1);b.pop_back();}if(!tail)break;}}};rec(rec,0);return ret;}
vector<int> span(const vector<int>& b){vector<int>s={0};for(int v:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^v);}return s;}
struct Flat {u32 mask; u32 dir;};
vector<Flat> flats(int d){vector<Flat>out;for(auto&b:spaces(5,d)){auto s=span(b);u32 dm=0;for(int x:s)dm|=1u<<x;u32 seen=0;for(int a=0;a<32;a++)if(!(seen>>a&1)){u32 m=0;for(int x:s)m|=1u<<(x^a);seen|=m;out.push_back({m,dm});}}return out;}
int dimsum(u32 a,u32 b){return __builtin_ctz((unsigned)(__builtin_popcount(a)*__builtin_popcount(b)/__builtin_popcount(a&b)));}
u64 key(u32 f1,u32 f2){return (u64(f1)<<32)|f2;}
struct Kernel {array<array<array<u32,4>,2>,12> cell; array<int,8> pts; int u;int k;array<int,256> mp;};
struct Dec{u32 a,b,ma,mb;int type;};
// V0 has bits 0,1 and V1 bits 2,3 in the 4D vertical coordinate.
const unsigned V0=15,V1=(1u<<0)|(1u<<4)|(1u<<8)|(1u<<12);
unsigned pull(const Kernel&K,u32 d){unsigned b=0;for(int v=0;v<16;v++)if(d>>K.mp[v<<4]&1)b|=1u<<v;return b;}
u32 space_sum(u32 a,u32 b){u32 ret=0;for(int x=0;x<32;x++)if(a>>x&1)for(int y=0;y<32;y++)if(b>>y&1)ret|=1u<<(x^y);return ret;}
unsigned split_sum(unsigned a,unsigned b){unsigned ret=0;for(int x=0;x<16;x++)if(a>>x&1)for(int y=0;y<16;y++)if(b>>y&1)ret|=1u<<(x^y);return ret;}
bool split_ok(const Kernel&K,const Dec&d){
 assert(d.type==1);unsigned a=pull(K,d.a),b=pull(K,d.b),h=pull(K,space_sum(d.a,d.b));
 if(h==65535){auto f=[](unsigned x){return __builtin_popcount(x)==8 && ((x&V0)==V0 ||(x&V1)==V1);};return f(a)&&f(b);}
 assert(__builtin_popcount(h)==8);
 unsigned need=(h&V0)==V0?V0:(h&V1)==V1?V1:split_sum(h&V0,h&V1);
 assert(__builtin_popcount(need)==4);return a==need&&b==need;
}
int main(int argc,char**argv){auto a=flats(3),b=flats(2);assert(a.size()==620&&b.size()==1240);unordered_map<u64,vector<Dec>> holes;
for(auto p:a)for(auto q:a)if(p.mask<q.mask){int d=dimsum(p.dir,q.dir);if(d==4 && !(p.mask&q.mask))holes[key(p.mask|q.mask,0)].push_back({p.dir,q.dir,p.mask,q.mask,1}); if(d==5 && (p.mask&q.mask))holes[key(p.mask|q.mask,p.mask&q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,2});}
for(auto p:a)for(auto q:b)if(dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,4});
for(auto p:b)for(auto q:b)if(p.mask<q.mask&&dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,p.mask|q.mask)].push_back({p.dir,q.dir,p.mask,q.mask,8});
vector<Kernel> ks;auto ss=spaces(8,3);assert(ss.size()==97155);for(auto &basis:ss){auto pts=span(basis);int u=0;unsigned hp=0;int k=0;bool ok=true;for(int v:pts){hp|=1u<<(v&7);if(v && (v&15)==0){int z=v>>4;if(z<4||((z&3)==0)){ok=false;break;}}if(v&&!(v&7))k=v;}if(!ok)continue;u=__builtin_ctz((unsigned)__builtin_popcount(hp));if(u<2 || (u==2&&(hp&2)))continue;Kernel K;copy(pts.begin(),pts.end(),K.pts.begin());K.u=u;K.k=k;
array<int,256> mp;mp.fill(-1);for(int v:pts)mp[v]=0;vector<int> extended=pts;int nextbit=1;for(int i=0;i<8;i++){int v=1<<i;if(mp[v]>=0)continue;int len=extended.size();for(int j=0;j<len;j++){int w=extended[j];assert(mp[w^v]<0);mp[w^v]=mp[w]|nextbit;extended.push_back(w^v);}nextbit<<=1;}assert(nextbit==32&&extended.size()==256);
for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a;for(int s=0;s<2;s++)for(int o=0;o<4;o++){u32 m=0;for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));m|=1u<<mp[c+(z<<4)];}assert(__builtin_popcount(m)==4);K.cell[i][s][o]=m;}}K.mp=mp;ks.push_back(K);}assert(ks.size()==58368);
ifstream in(argc>1?argv[1]:"reps.txt");int mask;array<int,12>off;int nr=0;
string mode=argc>3?argv[3]:"search";
assert(mode=="search"||mode=="export"||mode=="dual");
using Bits=array<u64,8>;
auto add=[](Bits&a,int v){a[v>>6]|=1ull<<(v&63);};
auto has=[](const Bits&a,int v){return (a[v>>6]>>(v&63))&1ull;};
auto merge=[](Bits&a,const Bits&b){for(int i=0;i<8;i++)a[i]|=b[i];};
auto inter=[](Bits&a,const Bits&b){for(int i=0;i<8;i++)a[i]&=b[i];};
struct Sys{array<u64,51>b{};array<int,51>a{};int rank=0;bool ok=true;void add(u64 v,int rhs){while(v){int j=63-__builtin_clzll(v);if(b[j]){v^=b[j];rhs^=a[j];}else{b[j]=v;a[j]=rhs;rank++;return;}}if(rhs)ok=false;}u64 solve(u64 v,bool hom){for(int j=0;j<51;j++)if(b[j]&&(__builtin_parityll(v&b[j])!=(!hom&&a[j])))v^=1ull<<j;return v;}};
struct DK{Sys sys;int kid;array<u64,3>forms,deriv;array<int,3>v;array<u64,16>off;vector<u64>free;};
struct KK{array<int,8>pts;array<array<int,7>,8> lifts;array<Bits,8>dirs;};
auto mult=[](int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&8)a^=11;}return x;};
set<array<int,8>> actions;
for(int a=2;a<8;a++)for(int b=2;b<8;b++)if(b!=a&&b!=(a^1)){
 array<int,8> phi,inv;
 for(int t=0;t<8;t++){phi[t]=((t&1)?1:0)^((t&2)?a:0)^((t&4)?b:0);inv[phi[t]]=t;}
 array<int,8> g;
 for(int x=0;x<8;x++){array<int,3> rows{};for(int t=0;t<3;t++){int y=inv[mult(phi[1<<t],x)];for(int j=0;j<3;j++)if(y>>j&1)rows[j]|=1<<t;}g[x]=rows[0]|rows[1]<<8|rows[2]<<16;}
 sort(g.begin(),g.end());actions.insert(g);
}
assert(actions.size()==8);
vector<uint8_t> goodF(1<<24);vector<int> touched;
set<int> keep={1,8,10,12,13,14,15,16,17,18,22,23,24,25,26,27,28,32};
while(in>>mask){for(int&i:off)in>>i;int orb;in>>orb;nr++;if(!keep.count(nr)||(argc>2&&stoi(argv[2])&&nr!=stoi(argv[2])))continue;
 vector<int>C;for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a,s=(mask>>i)&1,o=off[i];for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));C.push_back(c+(z<<4));}}assert(C.size()==48);
 Sys base;int basis[9]={};int r=0;for(int i=0;i<48;i++){int v=1|(C[i]<<1);while(v){int j=31-__builtin_clz(v);if(basis[j])v^=basis[j];else{basis[j]=v;r++;base.add(1ull<<i,0);break;}}}assert(r==9);
 for(int j=0;j<9;j++){u64 v=0;for(int i=0;i<48;i++)if((1|(C[i]<<1))>>j&1)v|=1ull<<i;base.add(v,0);}assert(base.ok&&base.rank==18&&base.b[0]);
 vector<int>bucketpos;for(int i=0;i<48&&bucketpos.size()<4;i++)if(!base.b[i])bucketpos.push_back(i);assert(bucketpos.size()==4);
 auto bucket=[&](u64 x){int b=0;for(int j=0;j<4;j++)b|=((x>>bucketpos[j])&1ull)<<j;return b;};
 vector<DK>ds;vector<KK>kk;array<u64,256> pairs{};array<int,256>paircount{};
 for(int i=0;i<48;i++)for(int j=i+1;j<48;j++){int v=C[i]^C[j];pairs[v]|=(1ull<<i)|(1ull<<j);paircount[v]++;}
 for(auto&K:ks){u32 once=0,twice=0;bool ok=true;for(int i=0;i<12;i++){u32 m=K.cell[i][mask>>i&1][off[i]];if(twice&m){ok=false;break;}twice|=once&m;once|=m;}if(!ok||once!=0xffffffffu)continue;auto it=holes.find(key(~twice,0));if(it==holes.end())continue;
 array<int,32> bins;bins.fill(-1);Sys sys=base;
 for(int i=0;i<48;i++){int q=K.mp[C[i]];if(bins[q]<0){bins[q]=i;continue;}int j=bins[q],w=C[i]^C[j];int z=find(K.pts.begin(),K.pts.end(),w)-K.pts.begin();assert(z>0&&z<8);sys.add((1ull<<i)|(1ull<<j)|(u64(z)<<48),1);}
 assert(sys.ok);bool good=false;
 for(const Dec&dec:it->second){if(mode=="dual"?dec.type!=1:!split_ok(K,dec))continue;good=true;Sys S=sys;
  for(u32 hole:{dec.ma,dec.mb}){int bas[6]={};u64 lift[6]={};int rr=0;
   for(int q=0;q<32;q++)if(hole>>q&1){int i=bins[q];assert(i>=0);int v=1|(q<<1);u64 a=1ull<<i;while(v){int j=31-__builtin_clz(v);if(bas[j]){v^=bas[j];a^=lift[j];}else{bas[j]=v;lift[j]=a;rr++;break;}}if(!v){int w=0;for(int k=0;k<48;k++)if(a>>k&1)w^=C[k];int z=find(K.pts.begin(),K.pts.end(),w)-K.pts.begin();assert(z<8);S.add(a|(u64(z)<<48),0);}}assert(rr==4);}
  if(mode=="dual"){if(!S.ok)continue;}else assert(S.ok&&S.rank==36&&S.b[48]&&S.b[49]&&S.b[50]);
  DK d{};d.sys=S;d.kid=kk.size();int j=0;
  for(int w=1;w<32;w++)if((dec.a&dec.b)>>w&1){int q=__builtin_ctz(dec.ma),a=bins[q],b=bins[q^w],q2=__builtin_ctz(dec.mb),c=bins[q2],e=bins[q2^w];assert(a>=0&&b>=0&&c>=0&&e>=0);int v=C[a]^C[b],v2=C[c]^C[e];int z=find(K.pts.begin(),K.pts.end(),v^v2)-K.pts.begin();assert(z<8&&j<3);d.v[j]=v;d.deriv[j]=(1ull<<a)|(1ull<<b);d.forms[j]=d.deriv[j]^(1ull<<c)^(1ull<<e)^(u64(z)<<48);j++;}assert(j==3);
  if(mode=="search"){
   u64 origin=S.solve(0,false);vector<u64>free;for(int i=0;i<51;i++)if(!S.b[i])free.push_back(S.solve(1ull<<i,true));assert(free.size()==15);
   array<u64,4>bp{};for(u64 a:free){int z=bucket(a);while(z){int i=31-__builtin_clz(z);if(bp[i]){a^=bp[i];z=bucket(a);}else{bp[i]=a;break;}}if(!z)d.free.push_back(a);}
   d.off.fill(~0ull);vector<u64>bb;for(u64 a:bp)if(a)bb.push_back(a);assert(d.free.size()+bb.size()==15);
   vector<u64>bs{origin};for(u64 a:bb){int n=bs.size();for(int i=0;i<n;i++)bs.push_back(bs[i]^a);}for(u64 a:bs){assert(d.off[bucket(a)]==~0ull);d.off[bucket(a)]=a;}
  }
  ds.push_back(move(d));
 }
 if(good){KK k{};k.pts=K.pts;for(int t=0;t<8;t++)for(int j=1;j<8;j++){int v=K.pts[j]+256*__builtin_parity(t&j);k.lifts[t][j-1]=v;add(k.dirs[t],v);}kk.push_back(k);}
 }
 assert(ds.size()<16384);cerr<<"row "<<nr<<" mask "<<mask<<" kernels "<<kk.size()<<" decomps "<<ds.size()<<endl;
 if(mode!="search"){
  assert(argc>4);ifstream log(argv[4]);string line;int rn=0;vector<u64>pats;
  if(mode=="export"){while(getline(log,line)){if(line.rfind("row ",0)==0)rn=stoi(line.substr(4));if(rn==nr&&line.rfind("survivor ",0)==0)pats.push_back(stoull(line.substr(9),nullptr,16));}}
  else {string pp;double value;int nn;while(log>>rn>>pp>>nn>>value)if(rn==nr)pats.push_back(stoull(pp,nullptr,16));}
  cerr<<"patterns "<<pats.size()<<endl;
  for(u64 ell:pats){vector<int>allk;vector<char>seen(kk.size()*8);
   for(auto&d:ds)for(int t=0;t<8;t++){u64 x=ell|(u64(t)<<48);bool ok=true;for(int j=0;j<51;j++)if(d.sys.b[j]&&__builtin_parityll(x&d.sys.b[j])!=d.sys.a[j]){ok=false;break;}if(!ok)continue;if(!__builtin_parityll(x&d.forms[0])&&!__builtin_parityll(x&d.forms[1]))continue;int k=8*d.kid+t;if(!seen[k]){seen[k]=1;allk.push_back(k);}}
   assert(allk.size()>=6);cout<<nr<<" "<<hex<<ell<<dec<<" "<<allk.size()<<"\n";for(int k:allk){for(int v:kk[k/8].lifts[k&7])cout<<v<<" ";cout<<"\n";}
  }continue;
 }
 vector<array<u64,4>> high(kk.size());vector<vector<int>> maps(kk.size());
 for(size_t j=0;j<kk.size();j++)for(int v:kk[j].pts)if(v&7)high[j][v>>6]|=1ull<<(v&63);
 auto buildMaps=[&](int j){if(!maps[j].empty())return;vector<int> a;
  for(int f=0;f<256;f++){bool ok=true;for(int v:kk[j].pts)if(__builtin_parity(f&v)){ok=false;break;}if(ok)a.push_back(f);}
  assert(a.size()==32);
  for(int u:a)if(u>>3)for(int v:a)if((v>>3)&&(v>>3)!=(u>>3))for(int w:a)if((w>>3)&&(w>>3)!=(u>>3)&&(w>>3)!=(v>>3)&&(w>>3)!=((u^v)>>3))maps[j].push_back(u|v<<8|w<<16);
 };
 long long records=0,patterns=0,large=0,capok=0,univok=0,hitok=0,collisionok=0,cosetpack=0,cosetexact=0;vector<int>seen(kk.size()*8),allk;int epoch=0;vector<int>cap(512);vector<size_t>ct(65536);
 auto safe=[&](int w){return pairs[w]||(w&15)||w==16||w==32||w==48||w==64||w==128||w==192;};
 for(int buck=0;buck<16;buck++){
  vector<u64>rec;size_t mx=0;for(auto&d:ds)if(d.off[buck]!=~0ull)mx+=1ull<<d.free.size();rec.reserve(mx);
  for(int id=0;id<(int)ds.size();id++){auto&d=ds[id];u64 x=d.off[buck];if(x==~0ull)continue;int n=1<<d.free.size();for(int z=0;z<n;z++){
   if(__builtin_parityll(x&d.forms[0])||__builtin_parityll(x&d.forms[1])){u64 ell=x&((1ull<<48)-1);assert(!(ell&1));rec.push_back(((ell>>1)<<17)|(u64(id)<<3)|(x>>48));}
   if(z+1<n)x^=d.free[__builtin_ctz((unsigned)(z+1))];
  }}records+=rec.size();vector<u64>tmp(rec.size());
  for(int sh=0;sh<64;sh+=16){fill(ct.begin(),ct.end(),0);for(u64 a:rec)ct[(a>>sh)&65535]++;size_t sum=0;for(auto&c:ct){size_t z=c;c=sum;sum+=z;}for(u64 a:rec)tmp[ct[(a>>sh)&65535]++]=a;swap(tmp,rec);}vector<u64>().swap(tmp);
  for(size_t st=0;st<rec.size();){size_t en=st+1;u64 pat=rec[st]>>17;while(en<rec.size()&&(rec[en]>>17)==pat)en++;patterns++;if(en-st<8){st=en;continue;}
   epoch++;if(epoch==0){fill(seen.begin(),seen.end(),0);epoch=1;}allk.clear();Bits U{};
   for(size_t z=st;z<en;z++){int id=(rec[z]>>3)&16383,t=rec[z]&7,kid=ds[id].kid,k=8*kid+t;if(seen[k]==epoch)continue;seen[k]=epoch;allk.push_back(k);merge(U,kk[kid].dirs[t]);}
   if(allk.size()<8){st=en;continue;}large++;
   int caps=0,cocc=0;
   for(int v=1;v<256;v++){
    int n=has(U,v)+has(U,v+256);
    if(n){int one,both;
     if(v&7){one=22;both=23;}else if(v&8){one=2;both=4;}else{one=safe(v)?22:64;both=safe(v)?36:80;}
     if(pairs[v]){assert(n==1);if(!(v&7))one=both=2;else both=22;}
     int c=n==1?one:both;caps+=c;cocc+=c*paircount[v];cap[v]=has(U,v)?one:0;cap[v+256]=has(U,v+256)?one:0;
    }else cap[v]=cap[v+256]=0;
   }
   cap[256]=0;assert(!has(U,256));
   if(caps<840||cocc<1920){st=en;continue;}
   int summax=0;for(int k:allk){int a=1000;for(int v:kk[k/8].lifts[k&7])a=min(a,cap[v]);summax+=a;}if(summax<120){st=en;continue;}capok++;
   int pc=0;
   for(int i=0;i<48;i++){int a=0,ex=0;for(int j=0;j<48;j++)if(j!=i){int v=C[i]^C[j];if(has(U,v)||has(U,v+256)){a+=(v&7)?14:2;ex|=(v&7)!=0;}}pc+=min(120,a+(ex?8:0));}
   if(pc<3840){st=en;continue;}collisionok++;
   Bits B;B.fill(~0ull);u64 ell=pat<<1;
   for(size_t z=st;z<en;z++){int id=(rec[z]>>3)&16383,t=rec[z]&7;auto&d=ds[id];u64 x=ell|(u64(t)<<48);int j=-1;for(int i=0;i<3;i++)if(!__builtin_parityll(x&d.forms[i])){assert(j<0);j=i;}assert(j>=0);int v=d.v[j]+256*__builtin_parityll(x&d.deriv[j]);auto&k=kk[d.kid];Bits bb=k.dirs[t];add(bb,0);add(bb,v);for(int w:k.lifts[t])add(bb,v^w);inter(B,bb);}
   st=en;bool ok=true;for(int v=1;v<512;v++)if(has(B,v)&&!has(U,v)&&safe(v&255)){ok=false;break;}if(!ok)continue;univok++;
   vector<int>rem=allk;int bd=0;while(!rem.empty()&&bd<120){array<int,512>ct{};for(int k:rem)for(int v:kk[k/8].lifts[k&7])ct[v]++;int best=0;for(int v=1;v<512;v++)if(ct[v]&&(!best||ct[v]*cap[best]>ct[best]*cap[v]))best=v;assert(best&&cap[best]);bd+=cap[best];rem.erase(remove_if(rem.begin(),rem.end(),[&](int k){return has(kk[k/8].dirs[k&7],best);}),rem.end());}if(bd<120)continue;
   hitok++;
   vector<int> ids;for(int k:allk)ids.push_back(k/8);sort(ids.begin(),ids.end());ids.erase(unique(ids.begin(),ids.end()),ids.end());if(ids.size()<8)continue;
   auto disj=[&](int a,int b){for(int i=0;i<4;i++)if(high[a][i]&high[b][i])return false;return true;};
   function<bool(vector<int>&,int)> pack=[&](vector<int>&v,int n){if(n==0)return true;if((int)v.size()<n)return false;for(int j=0;j+n<=(int)v.size();j++){vector<int>w;for(size_t k=j+1;k<v.size();k++)if(disj(v[j],v[k]))w.push_back(v[k]);if(pack(w,n-1))return true;}return false;};
   if(!pack(ids,8))continue;cosetpack++;
   for(int j:ids){buildMaps(j);for(int f:maps[j])if(!goodF[f]){goodF[f]=1;touched.push_back(f);}}
   bool exact=false;for(auto&g:actions){for(int f:touched){bool ok=true;for(int x:g)if(!goodF[f^x]){ok=false;break;}if(ok){exact=true;break;}}if(exact)break;}
   for(int f:touched)goodF[f]=0;touched.clear();if(!exact)continue;cosetexact++;
   cout<<nr<<" "<<hex<<ell<<dec<<" "<<allk.size()<<"\n";for(int k:allk){for(int v:kk[k/8].lifts[k&7])cout<<v<<" ";cout<<"\n";}cout.flush();
  }
  cerr<<"bucket "<<buck<<" rec="<<rec.size()<<" patterns="<<patterns<<" >=6="<<large<<" cap="<<capok<<" collision="<<collisionok<<" universal="<<univok<<" hit="<<hitok<<endl;
 }
 cerr<<"RESULT "<<nr<<" "<<orb<<" "<<records<<" "<<patterns<<" "<<large<<" "<<capok<<" "<<collisionok<<" "<<hitok<<" "<<cosetpack<<" "<<cosetexact<<endl;
}}
