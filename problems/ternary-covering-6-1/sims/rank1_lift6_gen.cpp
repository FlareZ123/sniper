// Generate all possible least-occupancy layer masks for a full-weight
// translation-invariant 72-word ternary length-six radius-one cover.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using M=__uint128_t;
constexpr M FULL=(M(1)<<81)-1;
constexpr uint32_t F=(1u<<27)-1;
M B[81];int sub[81][81];
vector<array<int,81>> actions;
int add(int a,int b){
 int x=0,p=1;for(int i=0;i<4;i++,p*=3){x+=(a%3+b%3)%3*p;a/=3;b/=3;}return x;
}
int pc(M x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int encode(int a){
 int t=a/27,q=0,p=1;for(int j=0;j<3;j++,p*=3){q+=(a%3-t+3)%3*p;a/=3;}return 27*t+q;
}
int demand(M I){
 M U=FULL^I;uint32_t a=U&F,b=(U>>27)&F,c=(U>>54)&F;
 return __builtin_popcount(a|b|c)+__builtin_popcount(a&b&c);
}
void init(){
 for(int a=0;a<81;a++){
  for(int b:{0,1,2,3,6,9,18,27,54})B[a]|=M(1)<<encode(add(a,b));
  for(int b=0;b<81;b++){
   int x=a,y=b,c=0,p=1;
   for(int j=0;j<4;j++,p*=3){c+=((x%3-y%3+3)%3)*p;x/=3;y/=3;}
   sub[a][b]=c;
  }
 }
 array<int,4>g{0,1,2,3};
 const int powers[4]={1,3,9,27};
 do{
  for(int s:{1,2}){
   array<int,81>a;
   for(int x=0;x<81;x++){
    int t=0;for(int j=0;j<4;j++)t+=(s*(x/powers[g[j]]%3)%3)*powers[j];
    a[x]=t;
   }
   actions.push_back(a);
  }
 }while(next_permutation(g.begin(),g.end()));
 assert(actions.size()==48);
}
uint64_t pack(vector<int> x){uint64_t a=0;for(int v:x)a=(a<<7)|v;return a;}
vector<int> unpack(uint64_t x,int k){
 vector<int>a(k);for(int i=k-1;i>=0;i--){a[i]=x&127;x>>=7;}return a;
}
void enumerate(int k,int lo,int left,M I,uint64_t packed,vector<uint64_t>& v){
 if(pc(I)+9*left<33+2*k)return;
 if(demand(I)-9*left>24-k)return;
 if(!left){v.push_back(packed);return;}
 for(int x=lo;x<=81-left;x++)enumerate(k,x+1,left-1,I|B[x],(packed<<7)|x,v);
}
int main(int argc,char**argv){
 assert(argc==3);
 int k=atoi(argv[1]);assert(k>=5&&k<=8);
 init();vector<uint64_t>v;
 enumerate(k,1,k-1,B[0],0,v);
 assert(is_sorted(v.begin(),v.end()));
 const uint64_t expected[9]={0,0,0,0,0,0,1284,287658,25574824};
 const uint64_t repsExpected[9]={0,0,0,0,0,0,12,924,68340};
 assert(v.size()==expected[k]);
 ofstream anch(argv[2]);assert(anch);
 for(uint64_t a:v){for(int x:unpack(a,k))anch<<x<<" ";anch<<"\n";}
 anch.close();
 vector<char>seen(v.size());
 uint64_t rep=0,marked=0;
 for(size_t i=0;i<v.size();i++)if(!seen[i]){
  auto s=unpack(v[i],k);
  M I=0;for(int x:s)I|=B[x];
  uint64_t before=marked;
  for(int x:s)for(const auto& a:actions){
   vector<int>t(k);
   for(int j=0;j<k;j++)t[j]=a[sub[s[j]][x]];
   sort(t.begin(),t.end());
   auto h=pack(t);auto it=lower_bound(v.begin(),v.end(),h);
   assert(it!=v.end()&&*it==h);
   size_t j=it-v.begin();if(!seen[j]){seen[j]=1;marked++;}
  }
  cout<<rep<<" "<<demand(I)<<" "<<pc(I)<<" "<<marked-before;
  for(int x:s)cout<<" "<<x;
  cout<<"\n";rep++;
 }
 assert(rep==repsExpected[k]&&marked==v.size());
 cerr<<"k="<<k<<" anchored="<<v.size()<<" reps="<<rep<<"\n";
}
