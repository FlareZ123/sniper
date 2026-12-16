// Root first-neighbor support forest relaxation; independent of half-square search.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std; using I=__int128_t; using L=long long;
struct State{L f,r,i;}; // f top-layer rooted paths, r all rooted paths, i disjoint support pairs
struct Key{int x,y,a;bool operator<(const Key&k)const{return x!=k.x?x<k.x:y!=k.y?y<k.y:a<k.a;}};
using Table=map<Key,vector<State>>;
L add(L a,L b){I c=I(a)+b;assert(c>=0&&c<=INT64_MAX);return c;} L mul(L a,L b){I c=I(a)*b;assert(c>=0&&c<=INT64_MAX);return c;}
State join(State a,State b){return {add(a.f,b.f),add(a.r,b.r),add(add(a.i,b.i),mul(a.r,b.r))};}
State grow(State a,int w){L f=mul(a.f,w);return {f,add(a.r,f),a.i};}
void prune(vector<State>&v){if(v.size()<2)return;sort(v.begin(),v.end(),[](auto a,auto b){return a.f!=b.f?a.f>b.f:a.r!=b.r?a.r>b.r:a.i>b.i;});vector<L> ranks;for(auto a:v)ranks.push_back(a.r);sort(ranks.begin(),ranks.end(),greater<L>());ranks.erase(unique(ranks.begin(),ranks.end()),ranks.end());vector<L> bit(ranks.size()+1,-1);size_t pos=0;for(auto a:v){int j=lower_bound(ranks.begin(),ranks.end(),a.r,greater<L>())-ranks.begin()+1;L best=-1;for(int z=j;z>0;z-=z&-z)best=max(best,bit[z]);if(best>=a.i)continue;v[pos++]=a;for(int z=j;z<(int)bit.size();z+=z&-z)bit[z]=max(bit[z],a.i);}v.resize(pos);}
// All nonempty lists of components, with additive budgets. The total-size
// order makes each convolution depend on already computed smaller states.
Table forest(const Table&tree,int X,int Y,bool dropF){Table f;f[{0,0,0}].push_back({0,0,0});vector<vector<pair<Key,const vector<State>*>>> by(X+Y+1);for(auto&kv:tree)by[kv.first.x+kv.first.y].push_back({kv.first,&kv.second});for(int n=0;n<X+Y;n++){vector<Key> keys;for(auto&kv:f)if(kv.first.x+kv.first.y==n)keys.push_back(kv.first);for(auto key:keys){auto&v=f[key];prune(v);for(int m=1;m<=X+Y-n;m++)for(auto [k,p]:by[m]){if(key.x+k.x>X||key.y+k.y>Y)continue;Key out{key.x+k.x,key.y+k.y,key.a+k.a};auto&dest=f[out];for(auto a:v)for(auto b:*p){State c=join(a,b);if(dropF)c.f=0;dest.push_back(c);}if(dest.size()>100000)prune(dest);}}}for(auto&kv:f)prune(kv.second);return f;}
int main(int argc,char**argv){int X=argc>1?atoi(argv[1]):19,Y=argc>2?atoi(argv[2]):19;int maxd=argc>3?atoi(argv[3]):X+Y;assert(X>=1&&Y>=0&&X+Y<=38);Table t,all; t[{1,0,1}]={{1,1,0}};all=t;for(int h=2;h<=maxd;h++){auto f=forest(t,X,Y,false);Table next;long long size=0;for(auto&kv:f){auto k=kv.first;if(k.x+k.y==0)continue;for(int w=1;w<=(h%2?X-k.x:Y-k.y);w++){Key nk{k.x+(h%2?w:0),k.y+(h%2?0:w),k.a};auto&dest=next[nk];for(auto z:kv.second)dest.push_back(grow(z,w));}}for(auto&kv:next){prune(kv.second);size+=kv.second.size();auto&v=all[kv.first];for(auto z:kv.second){z.f=0;v.push_back(z);}prune(v);}t=move(next);cerr<<"height "<<h<<" keys "<<t.size()<<" states "<<size<<"\n";if(t.empty())break;}
for(auto&kv:all)for(auto&z:kv.second)z.f=0;for(auto&kv:all)prune(kv.second);auto f=forest(all,X,Y,true);cerr<<"final keys "<<f.size()<<"\n";
for(int a=1;a<=X;a++){vector<State>v;for(auto&kv:f)if(kv.first.a==a&&kv.first.x<=X&&kv.first.y<=Y)v.insert(v.end(),kv.second.begin(),kv.second.end());prune(v);cout<<"a "<<a<<" states "<<v.size();L maxr=0,maxj=0;for(auto z:v){maxr=max(maxr,z.r+1);maxj=max(maxj,add(add(z.r,z.i),1));}cout<<" maxR "<<maxr<<" maxJ "<<maxj<<"\n";for(auto z:v)cout<<"  "<<z.r+1<<" "<<z.i<<"\n";}}
