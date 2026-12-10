#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int m=6, ALL=(1<<m)-1;
using R=array<U,3>;
struct Type {int t; U compat; uint32_t anti; R roles;};
vector<Type> T; vector<int> triples; U rowmask[m]={}, antiWitness[m*(m-1)]={};
U nodes=0, leaves=0; unordered_set<U> sols;
inline bool bad(R a){return ((a[0]+0x0101010101010101ULL)|(a[1]+0x0101010101010101ULL)|(a[2]+0x0101010101010101ULL))&0x4040404040404040ULL;}
inline bool sub(U a,U b){return (a&b)==a;}
constexpr uint32_t fullAnti=(1u<<(m*(m-1)))-1;
void dfs(U s,U avail,uint32_t a,R r){
 ++nodes;
 if(!avail){if(a==fullAnti){++leaves;sols.insert(s);}return;}
 // Every still-unmet antichain witness must be supplied by a remaining type.
 // Branch on the first selected type in the tightest witness set; branches are disjoint.
 if(a!=fullAnti){
  U options=0;int best=64;
  uint32_t missing=fullAnti&~a;
  while(missing){int b=__builtin_ctz(missing);missing&=missing-1;U p=avail&antiWitness[b];int n=__builtin_popcountll(p);if(!n)return;if(n<best){best=n;options=p;if(n==1)break;}}
  while(options){int i=__builtin_ctzll(options);U bit=1ULL<<i;options^=bit;avail^=bit;
   R nr={r[0]|T[i].roles[0],r[1]|T[i].roles[1],r[2]|T[i].roles[2]};
   if(!bad(nr))dfs(s|bit,avail&T[i].compat,a|T[i].anti,nr);
  }
  return;
 }
 int i=__builtin_ctzll(avail);avail&=avail-1;
 dfs(s,avail,a,r);
 R nr={r[0]|T[i].roles[0],r[1]|T[i].roles[1],r[2]|T[i].roles[2]};
 if(!bad(nr))dfs(s|(1ULL<<i),avail&T[i].compat,a|T[i].anti,nr);
}
bool literal(U s){
 vector<int> chosen;for(int i=0;i<(int)T.size();i++)if(s>>i&1)chosen.push_back(T[i].t);
 for(int x:chosen)for(int y:chosen)if((x|y)==ALL)return false;
 array<U,m> M{};for(int i=0;i<m;i++)M[i]=s&rowmask[i];
 for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(i!=j&&sub(M[i],M[j]))return false;
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++){
  U x=M[i],y=M[j],z=M[k],u=x|y|z;
  if(!(x&~(y|z))||!(y&~(x|z))||!(z&~(x|y)))continue;
  bool found=false;for(int l=0;l<m;l++)if(l!=i&&l!=j&&l!=k&&sub(M[l],u))found=true;
  if(!found)return false;
 }
 return true;
}
int main(int argc,char**argv){
 for(int x=1;x<ALL;x++)if(__builtin_popcount(x)==3)triples.push_back(x);
 for(int k=m-2;k>=1;k--)for(int x=1;x<ALL;x++)if(__builtin_popcount(x)==k)T.push_back({x,0,0,{0,0,0}});
 assert(T.size()==56);
 int pos[64];fill(pos,pos+64,-1);
 for(int j=0;j<(int)T.size();j++){
  auto &z=T[j];int x=z.t;pos[x]=j;
  for(int q=0;q<(int)T.size();q++)if((x|T[q].t)!=ALL)z.compat|=1ULL<<q;
  int t=0;for(int a=0;a<m;a++)for(int b=0;b<m;b++)if(a!=b){if((x>>a&1)&&!(x>>b&1)){z.anti|=1u<<t;antiWitness[t]|=1ULL<<j;}t++;}
  for(int i=0;i<m;i++)if(x>>i&1)rowmask[i]|=1ULL<<j;
  for(int p=0;p<(int)triples.size();p++){
    int I=triples[p],r=0;
    if(!(x&I))r=x;
    else if(__builtin_popcount(x&I)==1)r=x&I;
    z.roles[p/8]|=U(r)<<(8*(p%8));
  }
 }
 dfs(0,(1ULL<<T.size())-1,0,{0,0,0});
 cerr<<"nodes "<<nodes<<" antichains "<<leaves<<" unique "<<sols.size()<<'\n';assert(leaves==sols.size());
 if(argc>1){ifstream f(argv[1]);U s=0,n=0;unordered_set<U> seen;while(f>>s){assert(sols.count(s));assert(seen.insert(s).second);n++;}cerr<<"previous list "<<n<<" / "<<sols.size()<<'\n';assert(n==sols.size());}
 // Generate exact permutation orbits, then independently check every canonical representative.
 vector<array<U,56>> maps;array<int,m>P={0,1,2,3,4,5};
 do{array<U,56> a{};for(int j=0;j<56;j++){int t=0;for(int i=0;i<m;i++)if(T[j].t>>i&1)t|=1<<P[i];a[j]=1ULL<<pos[t];}maps.push_back(a);}while(next_permutation(P.begin(),P.end()));
 assert(maps.size()==720);
 vector<U> canonical;U total=0;
 while(!sols.empty()){
  U s=*sols.begin(),least=s;vector<U> orbit;for(auto const&a:maps){U z=0;for(U u=s;u;u&=u-1)z|=a[__builtin_ctzll(u)];orbit.push_back(z);least=min(least,z);}sort(orbit.begin(),orbit.end());orbit.erase(unique(orbit.begin(),orbit.end()),orbit.end());
  for(U z:orbit)assert(sols.erase(z)==1);
  total+=orbit.size();assert(literal(least));canonical.push_back(least);
 }
 sort(canonical.begin(),canonical.end());cerr<<"orbits "<<canonical.size()<<" total "<<total<<'\n';assert(total==leaves);
 for(U s:canonical)cout<<s<<'\n';
}
