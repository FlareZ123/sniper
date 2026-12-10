// Exhaustive scalar endpoint masks, followed by three-color partitions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using U=uint64_t;
using Pair=array<int,2>; using Triple=array<int,3>; using Seat=array<int,5>;
struct Signature{array<U,6> bits{}; unsigned mask=0;};
int main(int argc,char**argv){
 vector<Pair> pairs; vector<Triple> triples; vector<Seat> seats; map<Pair,int> pi; map<Triple,int> ti;
 for(int a=0;a<5;++a)for(int b=0;b<5;++b)if(a!=b){
   pi[{a,b}]=pairs.size();pairs.push_back({a,b});
   for(int c=0;c<5;++c)if(c!=a&&c!=b){ti[{a,b,c}]=triples.size();triples.push_back({a,b,c});}
 }
 Seat p{0,1,2,3,4};do{seats.push_back(p);}while(next_permutation(p.begin(),p.end()));
 array<vector<int>,60>L,R;
 for(auto s:seats)for(int j=0;j<3;++j){
  int k=ti.at({s[j],s[j+1],s[j+2]});
  L[k].push_back(pi.at({s[0],s[1]}));R[k].push_back(pi.at({s[3],s[4]}));
 }
 for(int k=0;k<60;++k)assert(L[k].size()==6&&R[k].size()==6);
 vector<vector<Pair>> types={
 {{0,1},{0,2},{0,3},{0,4},{1,2}},
 {{0,1},{0,2},{0,3},{1,2},{1,3}},
 {{0,1},{0,2},{0,3},{1,2},{1,4}},
 {{0,1},{0,2},{0,3},{1,2},{3,4}},
 {{0,1},{0,2},{0,3},{1,4},{2,4}},
 {{0,1},{0,2},{1,3},{2,4},{3,4}}};
 for(int mode=0;mode<6;++mode){
  if(argc>1&&mode!=atoi(argv[1]))continue;
  auto allowed=types[mode];vector<int> variable(20,-1);int nv=0;
  for(int i=0;i<20;++i){auto[a,b]=pairs[i];Pair u{min(a,b),max(a,b)};
   bool split=find(allowed.begin(),allowed.end(),u)!=allowed.end();
   if(!split&&variable[pi.at({b,a})]>=0)variable[i]=variable[pi.at({b,a})];else variable[i]=nv++;
  }
  assert(nv==15);
  auto sigs=[&](const array<vector<int>,60>& M,bool complement){
   vector<Signature> out;
   for(unsigned x=0;x<(1u<<nv);++x){
    Signature s;
    for(int i=0;i<20;++i)if((x>>variable[i])&1)s.mask|=1u<<i;
    for(int k=0;k<60;++k){unsigned v=0;
     for(int j=0;j<6;++j)if((s.mask>>M[k][j])&1)v|=1u<<j;
     if(v==63||v==0)v=0;else if(complement)v^=63;
     for(int j=0;j<6;++j)if((v>>j)&1)s.bits[j]|=U(1)<<k;
    }out.push_back(s);
   }return out;
  };
  auto ls=sigs(L,false),rs=sigs(R,true);map<U,U> candidates;unsigned full=(1u<<20)-1;
  for(auto &l:ls)if(!(l.mask&1))for(auto&r:rs){
   U dif=0;for(int j=0;j<6;++j)dif|=l.bits[j]^r.bits[j];
   if(__builtin_popcountll(dif)<=35){
    candidates.emplace(U(l.mask)|(U(r.mask)<<20),dif);
    candidates.emplace(U(full^l.mask)|(U(full^r.mask)<<20),dif);
   }
  }
  map<U,U> unions;U full40=(U(1)<<40)-1;U pc=0;
  for(auto[x,dx]:candidates)for(auto[y,dy]:candidates){
   if(x>y||x&y)continue;U z=full40^(x|y);if(y>z)continue;
   auto it=candidates.find(z);if(it==candidates.end())continue;
   U m=dx|dy|it->second;if(__builtin_popcountll(m)<=35){++pc;++unions[m];}
  }
  cout<<"mode="<<mode<<" candidates="<<candidates.size()<<" triples="<<pc<<" masks="<<unions.size()<<"\n";
  for(auto[m,n]:unions)cout<<"M "<<m<<" "<<n<<"\n";
 }
}
