#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using A=array<int,4>; using Row=pair<int,int>;
struct State{int s,t; A a;};
int d; vector<Row> uv; vector<int> stamp; int tick;
array<vector<A>,4> W;
long long total,considered,aligned,actual,early,envs,maxKminusR;
int code(A const &a){int r=0;for(int i=0;i<3;i++){int v=a[i]%d;if(v<0)v+=d;r=r*d+v;}return r;}
A sub(A a,A b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
A add(A a,A b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
A mx(A a,A b){for(int i=0;i<4;i++)a[i]=max(a[i],b[i]);return a;}
bool le(A a,A b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
void insert(vector<A>&v,A a){for(auto b:v)if(le(b,a))return;v.erase(remove_if(v.begin(),v.end(),[&](A b){return le(a,b);}),v.end());v.push_back(a);}
int cap(A a, vector<State> const &H){int best=-1;for(auto h:H){if(!le(h.a,a))continue;int k=h.s+h.t;for(int i=0;i<4;i++)k+=(a[i]-h.a[i])/d;best=max(best,k);}return best;}
void solve(){
 ++total;
 int g=d;for(int i=0;i<4;i++)for(int j=0;j<i;j++)g=gcd(g,abs(uv[i].first*uv[j].second-uv[i].second*uv[j].first));
 if(d>=11&&g==1)return;
 ++considered;++tick;vector<State> H;H.reserve(d*d);map<int,vector<int>> groups;
 for(int s=0;s<d;s++)for(int t=0;t<d;t++){A a;for(int i=0;i<4;i++)a[i]=s*uv[i].first+t*uv[i].second;int r=code(a);stamp[r]=tick;H.push_back({s,t,a});}
 bool align=false;for(auto w:W[0]){bool ok=true;for(int i=1;i<4;i++){bool hit=false;for(auto z:W[i])if(stamp[code(sub(z,w))]==tick){hit=true;break;}if(!hit){ok=false;break;}}if(ok){align=true;break;}}
 if(!align)return;++aligned;
 for(int i=0;i<(int)H.size();i++)groups[code(H[i].a)].push_back(i);
 int R=0;for(auto& [r,L]:groups)for(int j:L){auto h=H[j];bool red=false;for(int i:L){auto k=H[i];if(k.s+k.t<h.s+h.t&&le(k.a,h.a)){red=true;break;}}if(!red)R=max(R,h.s+h.t);}
 array<map<int,vector<A>>,4> req;
 for(int i=0;i<4;i++)for(auto h:H)for(auto w:W[i]){A a=add(h.a,w);insert(req[i][code(a)],a);}
 int best=1000000;A witness{};
 for(auto&[r,V]:req[0]){
  if(!req[1].count(r)||!req[2].count(r)||!req[3].count(r))continue;
  vector<A> Q=V;
  for(int i=1;i<4;i++){vector<A> next;for(auto a:Q)for(auto b:req[i][r])insert(next,mx(a,b));Q.swap(next);}
  for(auto a:Q){++envs;int sum=accumulate(a.begin(),a.end(),0);assert((sum-2)%d==0);int k=(sum-2)/d;assert(k>=0);assert(*min_element(a.begin(),a.end())>=0);if(k<1||k>=best||cap(a,H)>=k)continue;best=k;witness=a;}
 }
 if(best<1000000){++actual;if(best<=R)++early;maxKminusR=max(maxKminusR,(long long)best-R);if(best>R){cout<<"FAIL d="<<d<<" R="<<R<<" K="<<best<<" uv=";for(auto [u,v]:uv)cout<<u<<","<<v<<";";cout<<" a=";for(auto x:witness)cout<<x<<",";cout<<endl;}}
}
void gen(int a,int b,int pos,vector<Row>const&all){
 if(uv.size()==3){if(a<0||b<0||a>=d||b>=d||(!a&&!b)||Row(a,b)<uv.back())return;uv.emplace_back(a,b);vector<Row> swapuv;for(auto [u,v]:uv)swapuv.emplace_back(v,u);sort(swapuv.begin(),swapuv.end());if(uv<=swapuv&&!all_of(uv.begin(),uv.end(),[](auto p){return p.first==p.second;}))solve();uv.pop_back();return;}
 for(int i=pos;i<(int)all.size();i++){auto [u,v]=all[i];if(u>a||v>b)continue;uv.emplace_back(u,v);gen(a-u,b-v,i,all);uv.pop_back();}
}
int main(int argc,char**argv){for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=j;k<4;k++)for(int l=k;l<4;l++)if(j!=i&&k!=i&&l!=i){A a{};a[i]=-1;++a[j];++a[k];++a[l];W[i].push_back(a);}for(d=argc>1?atoi(argv[1]):8;d<=(argc>2?atoi(argv[2]):24);d++){
 total=considered=aligned=actual=early=envs=0;maxKminusR=-999;stamp.assign(d*d*d,0);tick=0;vector<Row> all;for(int u=0;u<d;u++)for(int v=0;v<d;v++)if(u||v)all.emplace_back(u,v);gen(d,d,0,all);cout<<"d="<<d<<" total="<<total<<" considered="<<considered<<" aligned="<<aligned<<" actual="<<actual<<" early="<<early<<" envelopes="<<envs<<" maxK-R="<<maxKminusR<<endl;
 }}
