#include <array>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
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
ifstream in(argc>1?argv[1]:"reps.txt");int mask;array<int,12> off;int nr=0;
using Bits=array<u64,4>;
auto add=[](Bits&a,int v){a[v>>6]|=1ull<<(v&63);};
auto has=[](const Bits&a,int v){return (a[v>>6]>>(v&63))&1ull;};
auto merge=[](Bits&a,const Bits&b){for(int i=0;i<4;i++)a[i]|=b[i];};
auto inter=[](Bits&a,const Bits&b){for(int i=0;i<4;i++)a[i]&=b[i];};
struct DK{int kid,h1,h2;Bits common;array<u64,18> groups;};
struct KK{array<int,8> pts;Bits dirs;};
while(in>>mask){for(int&i:off)in>>i;nr++;
 if(argc>2 && nr!=stoi(argv[2]))continue;
 vector<int>C;for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a,s=(mask>>i)&1,o=off[i];for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));C.push_back(c+(z<<4));}}
 assert(C.size()==48);
 array<u64,256> pairs{};array<array<int,256>,48> partner;for(auto&a:partner)a.fill(-1);
 for(int i=0;i<48;i++)for(int j=i+1;j<48;j++){int v=C[i]^C[j];pairs[v]|=(1ull<<i)|(1ull<<j);partner[i][v]=j;partner[j][v]=i;}
 vector<DK> ds;vector<KK> kk;
 for(auto&K:ks){u32 once=0,twice=0;bool ok=true;for(int i=0;i<12;i++){u32 m=K.cell[i][mask>>i&1][off[i]];if(twice&m){ok=false;break;}twice|=once&m;once|=m;}if(!ok||once!=0xffffffffu)continue;auto it=holes.find(key(~twice,0));if(it==holes.end())continue;
 array<u64,32> bins{};for(int i=0;i<48;i++)bins[K.mp[C[i]]]|=1ull<<i;
 array<u64,18> g{};int n=0;for(int x=0;x<32;x++)if(__builtin_popcountll(bins[x])==2)g[n++]=bins[x];assert(n==16);
 bool good=false;
 for(auto&d:it->second){if(!split_ok(K,d))continue;good=true;g[16]=g[17]=0;for(int x=0;x<32;x++){if(d.ma>>x&1)g[16]|=bins[x];if(d.mb>>x&1)g[17]|=bins[x];}assert(__builtin_popcountll(g[16])==8&&__builtin_popcountll(g[17])==8);
 Bits cm{};for(int v=1;v<256;v++)if((d.a&d.b)>>K.mp[v]&1)add(cm,v);
 ds.push_back({int(kk.size()),__builtin_ctzll(g[16]),__builtin_ctzll(g[17]),cm,g});
 }
 if(good){Bits b{};for(int v:K.pts)if(v)add(b,v);kk.push_back({K.pts,b});}
 }
 assert(ds.size()<65536);cerr<<"row "<<nr<<" mask "<<mask<<" kernels "<<kk.size()<<" decomps "<<ds.size()<<endl;
 vector<u64> rec;rec.reserve(ds.size()*16384ull);
 for(int j=0;j<(int)ds.size();j++){
  int basis[8]={};u64 lift[8]={};vector<u64> free;
  for(u64 a:ds[j].groups){if(a&1)continue;int v=0;for(int i=0;i<48;i++)if(a>>i&1)v^=C[i];while(v){int k=31-__builtin_clz(v);if(basis[k]){v^=basis[k];a^=lift[k];}else{basis[k]=v;lift[k]=a;break;}}if(!v)free.push_back(a);}
  assert(free.size()==14);u64 pat=0;for(int z=0;z<(1<<14);z++){rec.push_back((pat<<16)|j);if(z+1<(1<<14))pat^=free[__builtin_ctz((unsigned)(z+1))];}
 }
 assert(rec.size()==ds.size()*16384ull);
 vector<u64> tmp(rec.size());vector<size_t> ct(65536);
 for(int sh=0;sh<64;sh+=16){fill(ct.begin(),ct.end(),0);for(u64 a:rec)ct[(a>>sh)&65535]++;size_t sum=0;for(auto&c:ct){size_t z=c;c=sum;sum+=z;}for(u64 a:rec)tmp[ct[(a>>sh)&65535]++]=a;swap(tmp,rec);}
 vector<u64>().swap(tmp);cerr<<"sorted "<<rec.size()<<endl;
 long long patterns=0,large=0,capok=0,typesok=0,pointok=0,univok=0,hitok=0;array<long long,49> sizehist{};array<long long,17> rhist{};vector<int> cap(256);vector<int> local[3];vector<int> allk;vector<array<int,3>> keytypes(kk.size());vector<int> seen(kk.size(),0);int epoch=0;
 for(size_t st=0;st<rec.size();){size_t en=st+1;u64 pat=rec[st]>>16;while(en<rec.size()&&(rec[en]>>16)==pat)en++;patterns++;if(en-st<6){st=en;continue;}
  epoch++;if(epoch==0){fill(seen.begin(),seen.end(),0);epoch=1;}allk.clear();for(int t=0;t<3;t++)local[t].clear();
  Bits U[3]{},B[3];for(int t=0;t<3;t++)B[t].fill(~0ull);
  for(size_t z=st;z<en;z++){auto &d=ds[rec[z]&65535];int kid=d.kid,t=((pat>>d.h1)&1)+((pat>>d.h2)&1);if(seen[kid]!=epoch){seen[kid]=epoch;keytypes[kid]={0,0,0};allk.push_back(kid);}if(!keytypes[kid][t]){keytypes[kid][t]=1;local[t].push_back(kid);merge(U[t],kk[kid].dirs);}inter(B[t],d.common);}
  st=en;if(allk.size()<6)continue;large++;
  Bits allU{};for(int t=0;t<3;t++)merge(allU,U[t]);int caps=0;
  for(int v=1;v<256;v++)if(has(allU,v)){if(pairs[v]){u64 q=pat&pairs[v];cap[v]=(q&&q!=pairs[v])?15:22;}else cap[v]=(v&15)?36:80;caps+=cap[v];}else cap[v]=0;
  if(caps<840)continue;
  int summax=0;for(int kid:allk){int a=1000;for(int v:kk[kid].pts)if(v)a=min(a,cap[v]);summax+=a;}if(summax<120)continue;capok++;
  int ub[3]={};
  for(int t=0;t<3;t++){int c=0;for(int v=1;v<256;v++)if(has(U[t],v))c+=cap[v];ub[t]=c/7;int a=0;for(int kid:local[t]){int kcap=1000;for(int v:kk[kid].pts)if(v)kcap=min(kcap,cap[v]);a+=kcap;}ub[t]=min(ub[t],a);
   if(!local[t].empty()){Bits J=kk[local[t][0]].dirs;for(int kid:local[t])inter(J,kk[kid].dirs);for(int v=1;v<256;v++)if(has(J,v))ub[t]=min(ub[t],cap[v]);}
  }
  int n1=__builtin_popcountll(pat);vector<int> rs;
  auto req=[](int r){return array<int,3>{(16-r)*(15-r)/2,r*(16-r),r*(r-1)/2};};
  for(int r=0;r<=16;r++){auto q=req(r);if(r<=n1&&16-r<=48-n1&&q[0]<=ub[0]&&q[1]<=ub[1]&&q[2]<=ub[2])rs.push_back(r);}
  if(rs.empty())continue;typesok++;
  int pcb[2]={120,120};for(int c=0;c<48;c++){int b=pat>>c&1,t=2*(1-b),count=0;for(int v=1;v<256;v++)if(partner[c][v]>=0&&has(U[t],v))count+=cap[v];pcb[b]=min(pcb[b],count);}
  rs.erase(remove_if(rs.begin(),rs.end(),[&](int r){auto q=req(r);return q[0]>pcb[1]||q[2]>pcb[0];}),rs.end());if(rs.empty())continue;pointok++;
  rs.erase(remove_if(rs.begin(),rs.end(),[&](int r){auto q=req(r);Bits b;b.fill(~0ull);Bits u{};for(int t=0;t<3;t++)if(q[t]){inter(b,B[t]);merge(u,U[t]);}for(int v=1;v<256;v++)if(has(b,v)&&!has(u,v)&&(pairs[v]||(v&15)||v==16||v==32||v==48||v==64||v==128||v==192))return true;return false;}),rs.end());
  if(rs.empty())continue;univok++;
  auto hitbound=[&](const vector<int>&klist,int cutoff){vector<int> rem=klist;int bound=0;while(!rem.empty()&&bound<cutoff){array<int,256> cnt{};for(int k:rem)for(int v:kk[k].pts)if(v)cnt[v]++;int best=0;for(int v=1;v<256;v++)if(cnt[v]&&(!best||cnt[v]*cap[best]>cnt[best]*cap[v]))best=v;assert(best&&cap[best]);bound+=cap[best];rem.erase(remove_if(rem.begin(),rem.end(),[&](int k){return has(kk[k].dirs,best);}),rem.end());}return bound;};
  if(hitbound(allk,120)<120)continue;
  for(int t=0;t<3;t++){int maxreq=0;for(int r:rs)maxreq=max(maxreq,req(r)[t]);ub[t]=min(ub[t],hitbound(local[t],maxreq));}
  rs.erase(remove_if(rs.begin(),rs.end(),[&](int r){auto q=req(r);return q[0]>ub[0]||q[1]>ub[1]||q[2]>ub[2];}),rs.end());if(rs.empty())continue;
  hitok++;sizehist[n1]++;for(int r:rs)rhist[r]++;
  cerr<<"survivor "<<hex<<pat<<dec<<" n1="<<n1<<" kernels="<<allk.size()<<" r=";for(int r:rs)cerr<<r<<",";cerr<<endl;
 }
 cout<<nr<<" "<<mask<<":";for(int i:off)cout<<i;cout<<" patterns="<<patterns<<" >=6="<<large<<" cap="<<capok<<" types="<<typesok<<" points="<<pointok<<" universal="<<univok<<" hit="<<hitok<<" sizes=";for(int i=0;i<=48;i++)if(sizehist[i])cout<<i<<":"<<sizehist[i]<<",";cout<<" r=";for(int i=0;i<=16;i++)if(rhist[i])cout<<i<<":"<<rhist[i]<<",";cout<<endl;
}}
