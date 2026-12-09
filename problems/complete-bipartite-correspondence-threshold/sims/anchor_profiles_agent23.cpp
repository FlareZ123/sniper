#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <set>
using namespace std;
using Mask=uint16_t;
int Hn,H[36][36],A[20],I[16],D[36][4],R[36][36],M[576][36],Q[36][16];
vector<Mask> choices[36][5];
int countv[36]={};
vector<int> active;
long long orbit[7]={}, feasible[7]={}, eligible[7]={}, passed[7]={};
unordered_map<uint64_t,bool> cache;
set<array<int,36>> result;
using Packed=array<uint64_t,5>;
Packed pp[36];
struct Inact {Packed p{}; array<unsigned char,16> c{};};
vector<Inact> inacts;
bool cover(const vector<vector<Mask>>& o,int j,Mask s,int missing){
 if(s==65535)return true;
 if(j==(int)o.size()||__builtin_popcount((unsigned)(65535^s))>missing)return false;
 int mx=0; for(Mask a:o[j]) mx=max(mx,__builtin_popcount((unsigned)a));
 for(Mask a:o[j]) if(cover(o,j+1,s|a,missing-mx))return true;
 return false;
}
bool possible(const int* c){
 vector<vector<Mask>> o; int m=0;
 for(int i:A){if(c[i]>=4)return true;if(c[i]){o.push_back(choices[i][c[i]]);m+=c[i];}}
 if(m<4)return false;
 sort(o.begin(),o.end(),[](auto& a,auto& b){return a.size()<b.size();});
 return cover(o,0,0,4*m);
}
bool local(int y){
 int c[36]={},m=0;uint64_t key=0;
 for(int i=0;i<36;i++)if(countv[i]&&D[R[y][i]][0]){c[R[y][i]]=countv[i];m+=countv[i];if(countv[i]>=4)return true;}
 if(m>=8)return true;
 for(int i:A)for(int j=0;j<c[i];j++)key=(key<<6)|(i+1);
 auto it=cache.find(key);if(it!=cache.end())return it->second;
 bool b=possible(c);cache.emplace(key,b);return b;
}
bool canon(){
 for(int h=0;h<Hn;h++){
  vector<int> b;for(int i:active)b.push_back(H[h][i]);sort(b.begin(),b.end());
  if(b<active)return false;
 }
 return true;
}
void record(const Packed&p,int m){
 for(int y=1;y<36;y++)if(((p[y/8]>>(8*(y%8)))&255)<8&&!local(y))return;
 passed[m]++;
 // Canonicalize over all 36 right translations and 36 anchor stabilizers.
 array<int,36> best{};bool first=true;
 for(int y=0;y<36;y++)for(int h=0;h<Hn;h++){
  array<int,36> c{};for(int i=0;i<36;i++)c[H[h][R[y][i]]]=countv[i];
  if(first||c<best){best=c;first=false;}
 }
 result.insert(best);
}
void handle(int m){
 if(!canon())return;orbit[m]++;
 if(!possible(countv))return;feasible[m]++;
 Packed a{};for(int i:active)for(int j=0;j<5;j++)a[j]+=pp[i][j];
 // Each lane uses at most 13, so addition and guarded subtraction have no inter-lane carries.
 constexpr uint64_t U=0x0101010101010101ULL,HIGH=0x8080808080808080ULL;
 for(auto&z:inacts){
  Packed p{};bool ok=true;
  for(int j=0;j<5;j++){
   p[j]=a[j]+z.p[j];
   uint64_t mask=j==4?0x80808080ULL:HIGH;
   if((((p[j]|HIGH)-U*m)&mask)!=mask){ok=false;break;}
  }
  if(!ok)continue;
  eligible[m]++;
  for(int j=0;j<16;j++)countv[I[j]]=z.c[j];
  record(p,m);
  for(int j=0;j<16;j++)countv[I[j]]=0;
 }
}
void gen(int m,int j,int k){
 if(k==0){handle(m);return;}
 for(int i=j;i<20;i++){countv[A[i]]++;active.push_back(A[i]);gen(m,i,k-1);active.pop_back();countv[A[i]]--;}
}
void genI(int j,int k,Inact&z){
 if(k==0){inacts.push_back(z);return;}
 for(int i=j;i<16;i++){z.c[i]++;for(int q=0;q<5;q++)z.p[q]+=pp[I[i]][q];genI(i,k-1,z);for(int q=0;q<5;q++)z.p[q]-=pp[I[i]][q];z.c[i]--;}
}
int main(){cin>>Hn;for(int h=0;h<Hn;h++)for(int&i:H[h])cin>>i;for(int&i:A)cin>>i;for(int&i:I)cin>>i;for(auto&r:D)for(int&i:r)cin>>i;for(auto&r:R)for(int&i:r)cin>>i;for(auto&r:M)for(int&i:r)cin>>i;for(auto&r:Q)for(int&i:r)cin>>i;assert(cin);
 for(int i:A)for(int s=1;s<16;s++){Mask u=0;for(int j=0;j<4;j++)if(s>>j&1)u|=D[i][j];choices[i][__builtin_popcount((unsigned)s)].push_back(u);}
 for(int i=0;i<36;i++)for(int y=0;y<36;y++)if(D[R[y][i]][0])pp[i][y/8]|=1ULL<<(8*(y%8));
 for(int m=4;m<=6;m++){inacts.clear();Inact z;genI(0,13-m,z);gen(m,0,m);cerr<<m<<" "<<orbit[m]<<" "<<feasible[m]<<" inactive "<<inacts.size()<<" eligible "<<eligible[m]<<" passed "<<passed[m]<<" unique "<<result.size()<<" cache "<<cache.size()<<endl;}
 for(auto&c:result){for(int n:c)cout<<n<<" ";cout<<"\n";}
}
