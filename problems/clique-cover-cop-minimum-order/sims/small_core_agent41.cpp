// Standalone exhaustive local support certificate for the five-core theorem.
// g++ -std=c++20 -O2 small_core_agent41.cpp -o /tmp/small_core && /tmp/small_core
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint32_t;
void require(bool b,const char* why){if(!b)throw runtime_error(why);}
int main(){
 vector<int> rows; for(int a=0;a<32;a++)if(popcount(U(a))==2||popcount(U(a))==3)rows.push_back(a);
 require(rows.size()==20,"row universe");
 U has[5]={}, bad[20]={}, comp[20]={};
 for(int i=0;i<20;i++)for(int j=0;j<20;j++){
  if(popcount(U(rows[i]&~rows[j]))<2)bad[i]|=1u<<j;
  if((rows[i]&~rows[j])&&(rows[j]&~rows[i])&&((rows[i]|rows[j])!=31))comp[i]|=1u<<j;
 }
 for(int v=0;v<5;v++)for(int i=0;i<20;i++)if(rows[i]>>v&1)has[v]|=1u<<i;
 auto indices=[](U x){vector<int> out;while(x){out.push_back(countr_zero(x));x&=x-1;}return out;};
 auto proj=[&](U a){for(int v=0;v<5;v++){U W=a&has[v],R=a&~has[v]; if(!W||!R)return false; bool ok=false;for(int i:indices(R))if(!(bad[i]&W)){ok=true;break;}if(!ok)return false;}return true;};
 vector<U> ss; vector<char> good(1<<20); for(U a=1;a<(1u<<20);a++)if(proj(a)){ss.push_back(a);good[a]=1;}
 vector<array<int,20>> maps; array<int,5> p={0,1,2,3,4};do{array<int,20> m;for(int i=0;i<20;i++){int b=0;for(int v=0;v<5;v++)if(rows[i]>>v&1)b|=1<<p[v];m[i]=lower_bound(rows.begin(),rows.end(),b)-rows.begin();}maps.push_back(m);}while(next_permutation(p.begin(),p.end()));
 require(maps.size()==120,"permutations");
 auto perm=[&](U a,const array<int,20>& p){U s=0;for(int i:indices(a))s|=1u<<p[i];return s;};
 auto show=[&](U a){for(int i:indices(a))cout<<rows[i]<<",";};
 auto full=[&](U a,U b){for(int v=0;v<5;v++){bool ok=false;for(int i:indices(a&~has[v])){bool yes=true;for(int j:indices(a&has[v]))for(int k:indices(b))if(!(rows[i]&~(rows[j]|rows[k])))yes=false;if(yes){ok=true;break;}}if(!ok)return false;}return true;};
 set<pair<U,U>> reps;uint64_t count=0;
 for(U a:ss){U cand=(1u<<20)-1;for(int i:indices(a))cand&=comp[i];for(U b=cand;b;b=(b-1)&cand)if(good[b]&&full(a,b)&&full(b,a)){count++;pair<U,U> best={a,b};for(auto p:maps){U x=perm(a,p),y=perm(b,p);best=min(best,min(pair{x,y},pair{y,x}));}reps.insert(best);}}
 require(ss.size()==132&&count==2502&&reps.size()==19,"support census");
 auto dominates=[&](U s,int r,int w){return !(s&has[r]&~has[w]);};
 auto rotation=[&](U a,U b,int i,int j){for(int r=0;r<5;r++)if(!((rows[i]|rows[j])>>r&1)){bool trapped=false;for(int w=0;w<5;w++)if(((rows[j]>>w&1)&&dominates(a,r,w))||((rows[i]>>w&1)&&dominates(b,r,w)))trapped=true;if(!trapped)return false;}return true;};
 auto cycle=[&](U s){if(popcount(s)!=5)return false;for(int i:indices(s))if(popcount(U(rows[i]))!=2)return false;for(int r=0;r<5;r++)if(popcount(s&has[r])!=2)return false;return true;};
 int exceptions=0;
 for(auto [a,b]:reps){int wi=-1,wj=-1;for(int i:indices(a))for(int j:indices(b))if(rotation(a,b,i,j)){wi=i;wj=j;}show(a);cout<<" | ";show(b);if(wi>=0)cout<<" rotate "<<rows[wi]<<","<<rows[wj]<<"\n";else{require(cycle(a)&&cycle(b)&&!(a&b),"non-cycle exception");exceptions++;cout<<" complementary cycles\n";}}
 require(exceptions==1,"exception count");
 array<int,5> e,f;for(int i=0;i<5;i++){e[i]=(1<<i)|(1<<((i+1)%5));f[i]=(1<<i)|(1<<((i+2)%5));}
 auto admissible=[&](const array<int,5>& z,int t,int r,int flags){if(z[t]>>r&1)return false;for(int w=0;w<5;w++)if(z[t]>>w&1){U d=0;for(int h=0;h<5;h++)if((z[h]>>r&1)&&!(z[h]>>w&1))d|=1u<<h;if(!d||(popcount(d)==1&&!(d&flags)))return false;}return true;};
 int feasible=0,best=10;for(int b=0;b<32;b++)for(int c=0;c<32;c++){bool ok=true;for(int i=0;i<5;i++)for(int j=0;j<5;j++){bool yes=false;for(int r=0;r<5;r++)if(admissible(e,i,r,b)&&admissible(f,j,r,c))yes=true;if(!yes)ok=false;}if(ok){feasible++;best=min(best,popcount(U(b))+popcount(U(c)));}}
 require(feasible==26&&best==8,"cycle flag bound");
 cout<<"PASS supports="<<ss.size()<<" ordered="<<count<<" quotient="<<reps.size()<<" rotate="<<reps.size()-exceptions<<" exceptions="<<exceptions<<" flags="<<feasible<<" min_flags="<<best<<"\n";
}
