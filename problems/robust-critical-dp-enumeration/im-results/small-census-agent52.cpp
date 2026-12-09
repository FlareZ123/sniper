// Exhaustive labelled K4-free 4-critical graph census for n<=8.
// Independent of networkx/graph atlas. g++ -O3 -std=c++17 small_census.cpp -o census
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Census{
 int n;array<int,8>a{};array<int,8>colors{};Mask bit[8][8]{};
 uint64_t eligible=0,non3=0,critical=0;unordered_map<Mask,int> known;vector<uint64_t>counts,orbit;
 Census(int n,vector<string> reps):n(n){
  int t=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)bit[i][j]=bit[j][i]=1u<<t++;
  counts.resize(reps.size());orbit.resize(reps.size());
  for(int id=0;id<(int)reps.size();id++){
   vector<int> p(n);iota(p.begin(),p.end(),0);
   do{Mask mask=0;auto s=reps[id];for(int i=0;i<(int)s.size();i+=2)mask|=bit[p[s[i]-'0']][p[s[i+1]-'0']];
    auto [it,newone]=known.emplace(mask,id);assert(it->second==id);orbit[id]+=newone;
   }while(next_permutation(p.begin(),p.end()));
  }
 }
 bool color(int U,int used){
  if(!U)return true;int best=-1,avail=0,score=100;
  for(int v=0;v<n;v++)if(U>>v&1){int forbid=0;for(int w=a[v];w;w&=w-1)forbid|=colors[__builtin_ctz(w)];
   int opts=((1<<min(3,used+1))-1)&~forbid;if(!opts)return false;
   int s=8*__builtin_popcount((unsigned)opts)-__builtin_popcount((unsigned)a[v]);if(s<score){score=s;best=v;avail=opts;}
  }
  while(avail){int c=avail&-avail;avail^=c;colors[best]=c;if(color(U^(1<<best),max(used,32-__builtin_clz((unsigned)c)))){colors[best]=0;return true;}}
  colors[best]=0;return false;
 }
 bool three(){colors.fill(0);return color((1<<n)-1,0);}
 void check(Mask mask){
  eligible++;if(three())return;non3++;
  for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[i]>>j&1){a[i]^=1<<j;a[j]^=1<<i;bool ok=three();a[i]^=1<<j;a[j]^=1<<i;if(!ok)return;}
  critical++;auto it=known.find(mask);if(it==known.end()){cerr<<"unknown labelled graph n="<<n<<" mask="<<mask<<endl;abort();}counts[it->second]++;
 }
 bool triangle(int S){for(int R=S;R;R&=R-1){int i=__builtin_ctz((unsigned)R);int N=a[i]&R;for(int T=N;T;T&=T-1){int j=__builtin_ctz((unsigned)T);if(a[j]&N)return true;}}return false;}
 void rec(int v,Mask mask){
  if(v==n){check(mask);return;}
  int rem=n-v-1;int mandatory=0;for(int i=0;i<v;i++){int d=__builtin_popcount((unsigned)a[i]);if(d+rem+1<3)return;if(d+rem<3)mandatory|=1<<i;}
  for(int S=0;S<(1<<v);S++)if((S&mandatory)==mandatory&&__builtin_popcount((unsigned)S)+rem>=3&&!triangle(S)){
    a[v]=S;Mask next=mask;for(int i=0;i<v;i++)if(S>>i&1){a[i]|=1<<v;next|=bit[i][v];}
    rec(v+1,next);for(int i=0;i<v;i++)a[i]&=~(1<<v);a[v]=0;
  }
 }
 void run(){rec(0,0);assert(counts==orbit);cout<<"n="<<n<<" eligible="<<eligible<<" non3="<<non3<<" labelled critical="<<critical<<" orbits";for(auto c:counts)cout<<" "<<c;cout<<endl;}
};
int main(){
 Census(4,{}).run();
 Census(5,{}).run();
 Census(6,{"01040512152325343545"}).run();
 Census(7,{"0102030412162634354556","030406131516242526343545"}).run();
 Census(8,{"0106071217232734374547565767","0106071213141723273445565767","0104061215161723273437455767","0103061214232735374546475767","01040712161723273435455667"}).run();
 cout<<"PASS\n";
}
