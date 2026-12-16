// Exact degree-eight obstruction for U_{2,5}(2) + U_{1,2}(2).
// Compile: g++ -O3 -std=c++17 rank_two_five53.cpp -o rank53
// Run: ./rank53 R [START END], for R in 2 6 8 12 24 32 46 188.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint32_t;
constexpr U Q=256, MOD=0x11b;
constexpr int m=8;
U r;
array<U,Q*Q> tab{};
array<U,Q> invs{};
U mul(U a,U b){return tab[a*Q+b];}
U rawmul(U a,U b){U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=MOD;}return c;}
struct V{U a,b;V operator^(V v)const{return {a^v.a,b^v.b};}};
U det(V u,V v){return mul(u.a,v.b)^mul(u.b,v.a);}
struct Basis{
  array<U,32> a{};int rank=0;
  bool insert(U x){while(x){int i=31-__builtin_clz(x);if(a[i])x^=a[i];else{a[i]=x;rank++;return true;}}return false;}
  bool has(U x)const{while(x){int i=31-__builtin_clz(x);if(a[i])x^=a[i];else return false;}return true;}
};
vector<V> points(const vector<V>& S){vector<V> p{{0,0}};for(auto u:S){int n=p.size();for(int j=0;j<n;j++)p.push_back(p[j]^u);}return p;}
bool valid(const vector<V>& S){auto P=points(S);for(int i=1;i<(int)P.size();i++){if(P[i].a==0&&P[i].b==0)return false;Basis B;for(auto v:S){U x=det(P[i],v);B.insert(x);B.insert(mul(r,x));}if(B.rank!=2*((int)S.size()-1))return false;}return true;}
vector<vector<char>> forbids(const vector<V>& S,const vector<V>& P){vector<vector<char>> F;for(int i=1;i<(int)P.size();i++){Basis B;for(auto v:S){U x=det(P[i],v);B.insert(x);B.insert(mul(r,x));}vector<char> f(Q);for(U x=0;x<Q;x++)f[x]=B.has(x)||B.has(mul(r,x))||B.has(mul(r^1,x));F.push_back(move(f));}return F;}
using Key=array<U,7>;
Key canon(Key h){Key best=h;sort(best.begin(),best.end());for(U z:h){assert(z);Key t;for(int i=0;i<7;i++)t[i]=mul(h[i],invs[z]);sort(t.begin(),t.end());if(t<best)best=t;}return best;}
vector<pair<Key,vector<V>>> triples(){map<Key,vector<V>> H;for(U a=2;a<Q;a++)for(U b=a+1;b<Q;b++){if(b==(a^1))continue;Key h{1,a,b,a^1,b^1,a^b,a^b^1};Key k=canon(h);if(H.count(k))continue;Basis B;for(U x:{1u,a,b}){B.insert(x);B.insert(mul(r,x));}if(B.rank==6)H[k]={{1,0},{0,1},{a,b}};}return vector<pair<Key,vector<V>>>(H.begin(),H.end());}
// Unique quotient representatives: zero in every pivot position of S.
vector<V> extendfast(const vector<V>& S,bool stop,uint64_t &surv){
  auto P=points(S);auto F=forbids(S,P);vector<V> result;Basis B;for(V v:S)B.insert((v.a<<m)|v.b);
  U maskA=0,maskB=0;for(int j=0;j<2*m;j++)if(B.a[j]){if(j>=m)maskA|=1u<<(j-m);else maskB|=1u<<j;}
  vector<U> aa,bb;for(U a=0;a<Q;a++){if(!(a&maskA))aa.push_back(a);if(!(a&maskB))bb.push_back(a);}
  for(U a:aa){bool p=true;for(int i=1;i<(int)P.size();i++)if(P[i].a==0&&F[i-1][mul(P[i].b,a)]){p=false;break;}if(!p)continue;
    vector<U> shifts(P.size());for(int i=1;i<(int)P.size();i++)shifts[i]=mul(P[i].b,a);
    for(U b:bb){bool ok=true;for(int i=1;i<(int)P.size();i++)if(F[i-1][mul(P[i].a,b)^shifts[i]]){ok=false;break;}if(!ok)continue;
      surv++;vector<V> R=S;R.push_back({a,b});if(valid(R)){result.push_back({a,b});if(stop)return result;}
    }
  }return result;
}
// Enumerate all hyperplanes of S4. Retain the minimum determinant-space key.
bool minimal3(const vector<V>& S,const Key& start){for(int f=1;f<16;f++){int idx=__builtin_ctz(f);vector<V> base;for(int j=0;j<4;j++)if(j!=idx){V v=S[j];if((f>>j)&1)v=v^S[idx];base.push_back(v);}U a=det(base[0],base[1]),b=det(base[0],base[2]),c=det(base[1],base[2]);Key h{a,b,c,a^b,a^c,b^c,a^b^c};if(canon(h)<start)return false;}return true;}
vector<U> ratio_reps(){array<bool,Q> seen{};vector<U> out;for(U x=2;x<Q;x++)if(!seen[x]){out.push_back(x);vector<U> orb{x};seen[x]=true;for(size_t i=0;i<orb.size();i++){U y=orb[i];for(U w:{y^1,invs[y],mul(y,y)})if(!seen[w]){assert(w>1);seen[w]=true;orb.push_back(w);}}}return out;}
int main(int argc,char**argv){
  assert(argc==2||argc==4);for(U a=0;a<Q;a++)for(U c=0;c<Q;c++)tab[a*Q+c]=rawmul(a,c);
  for(U x=1;x<Q;x++){for(U y=1;y<Q;y++)if(mul(x,y)==1){invs[x]=y;break;}assert(invs[x]);} // Every nonzero element invertible.
  auto rs=ratio_reps();assert((rs==vector<U>{2,6,8,12,24,32,46,188}));r=stoul(argv[1]);assert(find(rs.begin(),rs.end(),r)!=rs.end());
  auto H=triples();assert(H.size()==(r==188?360:320));int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):H.size();assert(0<=start&&start<end&&end<=(int)H.size());
  uint64_t sv3=0,good4=0,min4=0,sv4=0;
  for(int j=start;j<end;j++){auto& [key,S]=H[j];auto ex=extendfast(S,false,sv3);good4+=ex.size();for(V z:ex){vector<V> T=S;T.push_back(z);if(!minimal3(T,key))continue;min4++;auto last=extendfast(T,true,sv4);if(!last.empty()){T.push_back(last[0]);cout<<"WITNESS r="<<r;for(V v:T)cout<<" ("<<v.a<<","<<v.b<<")";cout<<"\n";return 1;}}}
  cout<<"PASS r="<<r<<" start="<<start<<" end="<<end<<" sv3="<<sv3<<" good4="<<good4<<" min4="<<min4<<" sv4="<<sv4<<"\n";
}
