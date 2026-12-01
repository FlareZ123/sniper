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
ifstream in(argc>1?argv[1]:"configs.txt");int mask;array<int,12> off;int n=0,surv=0;long long all=0;unordered_map<int,array<int,8>> by;
while(in>>mask){for(int&i:off)in>>i;int counts[2]={},shape[4]={};array<int,256> used{};vector<int> both;for(int x=1;x<256;x++)both.push_back(x);struct Accepted{int ki;u64 key;};vector<Accepted> accepted;
for(int ki=0;ki<(int)ks.size();ki++){auto &K=ks[ki];u32 once=0,twice=0;bool ok=true;for(int i=0;i<12;i++){u32 m=K.cell[i][mask>>i&1][off[i]];if(twice&m){ok=false;break;}twice|=once&m;once|=m;}if(!ok)continue;u32 f1=~twice,f2=~once;int z=__builtin_popcount(f2);if(z!=0&&z!=2&&z!=4&&z!=8)continue;auto it=holes.find(key(f1,f2));if(it==holes.end())continue;int ty=0;for(const auto &d:it->second){ty|=d.type;u32 common=d.a&d.b;both.erase(remove_if(both.begin(),both.end(),[&](int v){return !(common>>K.mp[v]&1);}),both.end());}counts[K.u-2]++;for(int i=0;i<4;i++)if(ty>>i&1)shape[i]++;for(int v:K.pts)if(v)used[v]++;accepted.push_back({ki,key(f1,f2)});}
// Exact previous residual predicate, for five masks known to contain all survivors.
bool layer=false;for(int v=8;v<256;v+=16)if(used[v])layer=true;
if(!(counts[1]||layer)||!both.empty()||shape[1]+shape[2]+shape[3])continue;
n++;all+=accepted.size();auto&r=by[mask];r[0]++;
array<int,256> used2{};vector<int> both2;for(int v=1;v<256;v++)both2.push_back(v);int c2[2]={},decs=0;int phi0=0,phi1=0;
for(auto x:accepted){auto&K=ks[x.ki];bool ok=false;for(auto&d:holes.at(x.key)){assert(d.type==1);if(!split_ok(K,d))continue;ok=true;decs++;if(pull(K,space_sum(d.a,d.b))==65535)phi0++;else phi1++;u32 common=d.a&d.b;both2.erase(remove_if(both2.begin(),both2.end(),[&](int v){return !(common>>K.mp[v]&1);}),both2.end());}if(ok){c2[K.u-2]++;for(int v:K.pts)if(v)used2[v]++;}}
if(c2[0]+c2[1]==0){r[1]++;continue;}int witness=0;for(int x:both2)if(!used2[x]&&((x&15)||((x>>4)==1||(x>>4)==2||(x>>4)==3||(x>>4)==4||(x>>4)==8||(x>>4)==12))){witness=x;break;}if(witness){r[2]++;continue;}
vector<int>vs;bool layer2=false;for(int v=8;v<256;v+=8)if(used2[v]){vs.push_back(v);if(v&8)layer2=true;}
if(!c2[1]&&!layer2){r[3]++;continue;}r[4]++;r[5]+=layer2;r[6]+=!c2[1];r[7]+=!c2[0];surv++;
cout<<mask<<":";for(int i:off)cout<<i;cout<<" old="<<accepted.size()<<" new="<<c2[0]<<","<<c2[1]<<" decs="<<decs<<" phi="<<phi0<<","<<phi1<<" v=";for(int v:vs)cout<<v<<",";cout<<" both=";for(int v:both2)cout<<v<<",";cout<<"\n";
}
cerr<<"baseline "<<n<<" pairs "<<all<<" survivors "<<surv<<"\n";vector<int>keys;for(auto&[m,r]:by)keys.push_back(m);sort(keys.begin(),keys.end());for(int m:keys){cerr<<m;for(int z:by[m])cerr<<" "<<z;cerr<<"\n";}
assert(n==246&&all==246672&&surv==246);
}
