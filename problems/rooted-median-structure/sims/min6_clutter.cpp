#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int m=6, ALL=(1<<m)-1;
using R=array<U,3>;
struct Type {int t; U compat; uint32_t anti; R roles;};
vector<Type> T; vector<int> triples; U rowmask[m]={};
U nodes=0, leaves=0, anti=0, clean=0; vector<U> sols;
inline bool bad(R a){return ((a[0]+0x0101010101010101ULL)|(a[1]+0x0101010101010101ULL)|(a[2]+0x0101010101010101ULL))&0x4040404040404040ULL;}
inline bool sub(U a,U b){return (a&b)==a;}
constexpr uint32_t fullAnti=(1u<<(m*(m-1)))-1;
void dfs(U s,U avail,uint32_t a,R r){
 ++nodes;
 if(!avail){++leaves; if(a==fullAnti){++anti;sols.push_back(s);}return;}
 int i=__builtin_ctzll(avail);avail&=avail-1;
 dfs(s,avail,a,r);
 R nr={r[0]|T[i].roles[0],r[1]|T[i].roles[1],r[2]|T[i].roles[2]};
 if(!bad(nr))dfs(s|(1ULL<<i),avail&T[i].compat,a|T[i].anti,nr);
}
int main(){
 for(int x=1;x<ALL;x++)if(__builtin_popcount(x)==3)triples.push_back(x);
 for(int k=m-2;k>=1;k--)for(int x=1;x<ALL;x++)if(__builtin_popcount(x)==k)T.push_back({x,0,0,{0,0,0}});
 assert(T.size()==56);
 for(int j=0;j<(int)T.size();j++){
  auto &z=T[j];int x=z.t;
  for(int q=0;q<(int)T.size();q++)if((x|T[q].t)!=ALL)z.compat|=1ULL<<q;
  int t=0;for(int a=0;a<m;a++)for(int b=0;b<m;b++)if(a!=b){if((x>>a&1)&&!(x>>b&1))z.anti|=1u<<t;t++;}
  for(int i=0;i<m;i++)if(x>>i&1)rowmask[i]|=1ULL<<j;
  for(int p=0;p<(int)triples.size();p++){
    int I=triples[p],r=0;
    if(!(x&I))r=x;
    else if(__builtin_popcount(x&I)==1)r=x&I;
    z.roles[p/8]|=U(r)<<(8*(p%8));
  }
 }
 dfs(0,(1ULL<<T.size())-1,0,{0,0,0});
 cerr<<"nodes "<<nodes<<" pair-compatible clean-subsets "<<leaves<<" antichains "<<anti<<'\n';
 for(U s:sols)cout<<s<<'\n';
}
