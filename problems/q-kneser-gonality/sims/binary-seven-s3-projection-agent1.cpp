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
int main(int argc,char**argv){auto a=flats(3),b=flats(2);cerr<<"flats "<<a.size()<<" "<<b.size()<<"\n";assert(a.size()==620&&b.size()==1240);struct Dec{u32 a,b;int type;};unordered_map<u64,vector<Dec>> holes;
for(auto p:a)for(auto q:a)if(p.mask<q.mask){int d=dimsum(p.dir,q.dir);if(d==4 && !(p.mask&q.mask))holes[key(p.mask|q.mask,0)].push_back({p.dir,q.dir,1}); if(d==5 && (p.mask&q.mask))holes[key(p.mask|q.mask,p.mask&q.mask)].push_back({p.dir,q.dir,2});}
for(auto p:a)for(auto q:b)if(dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,q.mask)].push_back({p.dir,q.dir,4});
for(auto p:b)for(auto q:b)if(p.mask<q.mask&&dimsum(p.dir,q.dir)==4&&!(p.mask&q.mask))holes[key(p.mask|q.mask,p.mask|q.mask)].push_back({p.dir,q.dir,8});
cerr<<"holes "<<holes.size()<<"\n";
vector<Kernel> ks;auto ss=spaces(8,3);assert(ss.size()==97155);for(auto &basis:ss){auto pts=span(basis);int u=0;unsigned hp=0;int k=0;bool ok=true;for(int v:pts){hp|=1u<<(v&7);if(v && (v&15)==0){int z=v>>4;if(z<4||((z&3)==0)){ok=false;break;}}if(v&&!(v&7))k=v;}if(!ok)continue;u=__builtin_ctz((unsigned)__builtin_popcount(hp));if(u<2 || (u==2&&(hp&2)))continue;Kernel K;copy(pts.begin(),pts.end(),K.pts.begin());K.u=u;K.k=k;
array<int,256> mp;mp.fill(-1);for(int v:pts)mp[v]=0;vector<int> extended=pts;int nextbit=1;for(int i=0;i<8;i++){int v=1<<i;if(mp[v]>=0)continue;int len=extended.size();for(int j=0;j<len;j++){int w=extended[j];assert(mp[w^v]<0);mp[w^v]=mp[w]|nextbit;extended.push_back(w^v);}nextbit<<=1;}assert(nextbit==32&&extended.size()==256);
for(int i=0;i<12;i++){int t=2+i/2,a=i%2;int c=t+8*a;for(int s=0;s<2;s++)for(int o=0;o<4;o++){u32 m=0;for(int j=0;j<4;j++){int z=s?(o|(j<<2)):(j|(o<<2));m|=1u<<mp[c+(z<<4)];}assert(__builtin_popcount(m)==4);K.cell[i][s][o]=m;}}
K.mp=mp;ks.push_back(K);}cerr<<"kernels "<<ks.size()<<"\n";assert(ks.size()==58368);
ifstream in(argc>1?argv[1]:"configs.txt");int mask;array<int,12> off;int n=0,surv=0;long long all=0;unordered_map<int,array<int,6>> by;
while(in>>mask){for(int&i:off)in>>i;int counts[2]={},shape[4]={};array<int,256> used{};vector<int> both;for(int x=1;x<256;x++)both.push_back(x);for(auto &K:ks){u32 once=0,twice=0;bool ok=true;for(int i=0;i<12;i++){u32 m=K.cell[i][mask>>i&1][off[i]];if(twice&m){ok=false;break;}twice|=once&m;once|=m;}if(!ok)continue;u32 f1=~twice,f2=~once;int z=__builtin_popcount(f2);if(z!=0&&z!=2&&z!=4&&z!=8)continue;auto it=holes.find(key(f1,f2));if(it==holes.end())continue;int ty=0;for(const auto &d:it->second){ty|=d.type;u32 common=d.a&d.b;both.erase(remove_if(both.begin(),both.end(),[&](int v){return !(common>>K.mp[v]&1);}),both.end());}counts[K.u-2]++;for(int i=0;i<4;i++)if(ty>>i&1)shape[i]++;for(int v:K.pts)if(v)used[v]++;}int cnt=counts[0]+counts[1];auto &r=by[mask];r[0]++;r[1]+=(cnt>0);if(r[0]==1)r[2]=cnt;else r[2]=min(r[2],cnt);r[3]=max(r[3],cnt);r[4]+=(counts[0]>0 && counts[1]==0);r[5]+=(counts[1]>0&&counts[0]==0);surv+=(cnt>0);all+=cnt;n++;if(n%100==0)cerr<<n<<" "<<surv<<"\n";cout<<mask<<":";for(int i:off)cout<<i;cout<<" u="<<counts[0]<<","<<counts[1]<<" shapes=";for(int s:shape)cout<<s<<",";cout<<" union="<<count_if(used.begin(),used.end(),[](int a){return a>0;})<<" v="; for(int v=8;v<256;v+=8)if(used[v])cout<<v<<",";cout<<" both=";for(int x:both)cout<<x<<",";cout<<" usedboth=";for(int x:both)if(used[x])cout<<x<<",";cout<<"\n";}
cerr<<"total "<<n<<" survivors "<<surv<<" local pairs "<<all<<"\n";vector<int> keys;for(auto&[m,r]:by)keys.push_back(m);sort(keys.begin(),keys.end());for(int m:keys){cerr<<m;for(int z:by[m])cerr<<" "<<z;cerr<<"\n";}}
