// Exhaustive relative-cover certificate for exclusion of 145 blocks.
// g++ -O3 -march=native -std=c++17 b12-near-tight-agent30.cpp -o check
// ./check automorphisms; ./check near3; ./check holes2; ./check partner
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
struct M {
 array<uint64_t,4> a{};
 void set(int i){a[i/64]|=1ull<<(i%64);}
 void reset(int i){a[i/64]&=~(1ull<<(i%64));}
 bool get(int i)const{return (a[i/64]>>(i%64))&1;}
 int count()const{int s=0;for(auto w:a)s+=__builtin_popcountll(w);return s;}
 M operator&(const M& b)const{M c;for(int i=0;i<4;i++)c.a[i]=a[i]&b.a[i];return c;}
 M operator~()const{M c;for(int i=0;i<4;i++)c.a[i]=~a[i];return c;}
 M operator|(const M& b)const{M c;for(int i=0;i<4;i++)c.a[i]=a[i]|b.a[i];return c;}
 void operator|=(const M& b){for(int i=0;i<4;i++)a[i]|=b.a[i];}
 void operator&=(const M& b){for(int i=0;i<4;i++)a[i]&=b.a[i];}
};
struct Block{int mask;vector<int> targets;M bits;bool special;int penalty=0;};
vector<int>A,T;bool a0[1024]={};vector<Block>C;vector<M>inc;
const vector<int> F={31,167,775,109,397,341,565,709,59,355,283,809,433,737,961,110,782,458,682,155,707,91,214,626,124,668,236,434,436,440,713,721,496,790,806,364,838,856,902,539,620,944};
using Levels=array<M,6>;
unsigned long long nodes=0,hist[3][55][16]={};int maxb,lo,hi,maxh;bool partner;
void init(){
 const vector<string> st={"1245","2356","3467","4578","5689","6790","1780","1289","2390","1340","1237","2348","3459","4560","1567","2678","3789","4890","1590","1260","1358","2469","3570","1468","2579","3680","1479","2580","1369","2470"};
 for(auto s:st){int b=0;for(char c:s)b|=1<<(c-'0');assert(!a0[b]);a0[b]=true;A.push_back(b);}
 for(int t=0;t<1024;t++)if(__builtin_popcount(t)==3){int x=0;for(int b:A)x+=(b&t)==t;assert(x==1);}
 for(int t=0;t<1024;t++)if(__builtin_popcount(t)==4&&!a0[t])T.push_back(t);
 assert(T.size()==180);inc.resize(T.size());
 for(int b=0;b<1024;b++)if(__builtin_popcount(b)==5){Block c{b,{},M{},false};for(int t=0;t<(int)T.size();t++)if((T[t]&b)==T[t]){c.targets.push_back(t);c.bits.set(t);inc[t].set(C.size());}assert(c.targets.size()==4||c.targets.size()==5);c.special=c.targets.size()==4;C.push_back(c);}
 assert(C.size()==252);
}
void aut(){
 array<int,10>p;for(int i=0;i<10;i++)p[i]=i;int cnt=0;set<int> orbit;set<vector<int>> orbitF;
 auto image=[&](int b){int m=0;for(int i=0;i<10;i++)if(b>>i&1)m|=1<<p[i];return m;};
 for(int t:T){int x=0;for(int b:F)x+=(t&b)==t;assert(x==1);}
 do{bool ok=true;for(int b:A)if(!a0[image(b)]){ok=false;break;}if(!ok)continue;cnt++;orbit.insert(image(31));vector<int> f;for(int b:F)f.push_back(image(b));sort(f.begin(),f.end());orbitF.insert(f);}while(next_permutation(p.begin(),p.end()));
 cout<<"automorphisms="<<cnt<<" special orbit="<<orbit.size()<<" exact size-42 orbit="<<orbitF.size()<<"\n";
 assert(cnt==1440&&orbit.size()==180&&orbitF.size()==12);
 for(auto b:C)assert((orbit.count(b.mask)>0)==b.special);
}
void record(int m,int h,int budget){if(m>=lo&&m<=hi&&(!partner||maxb-budget<=m-38))hist[h][m][maxb-budget]++;}
Levels cover(Levels lev,M u,int j){for(int t:C[j].targets)if(u.get(t)){M no=~inc[t];for(int k=5;k>=1;k--)lev[k]=(lev[k]&no)|(lev[k-1]&inc[t]);lev[0]&=no;}return lev;}
// u = unresolved targets, allowed = unused admissible blocks.
// lev[k] = blocks costing k further repetitions + fixed-partner penalty.
void dfs(M u,M allowed,const Levels& lev,int rem,int budget,int h,int m){
 ++nodes;if(m>hi||m+(max(0,rem-(maxh-h))+4)/5>hi||m+(rem+budget)/4<lo)return;
 if(rem==0){record(m,h,budget);if(m==hi||budget<4)return;
  for(int w=0;w<4;w++){uint64_t v=allowed.a[w];while(v){int j=64*w+__builtin_ctzll(v);v&=v-1;allowed.reset(j);int cost=C[j].targets.size()+C[j].penalty;if(cost<=budget)dfs(u,allowed,lev,0,budget-cost,h,m+1);}}return;}
 if(m==hi){if(rem<=maxh-h)record(m,h+rem,budget);return;}
 M affordable;for(int i=0;i<=min(5,budget);i++)affordable|=lev[i];allowed&=affordable;if(allowed.count()<lo-m)return;
 int best=257,pivot=-1;M choices;
 for(int w=0;w<3;w++){uint64_t v=u.a[w];while(v){int t=64*w+__builtin_ctzll(v);v&=v-1;M z=allowed&inc[t];int n=z.count();if(n<best){best=n;pivot=t;choices=z;if(n==0)break;}}if(best==0)break;}
 for(int w=0;w<4;w++){uint64_t v=choices.a[w];while(v){int j=64*w+__builtin_ctzll(v);v&=v-1;allowed.reset(j);int gain=(u&C[j].bits).count();int cost=C[j].targets.size()-gain+C[j].penalty;assert(cost<=budget);auto next=cover(lev,u,j);dfs(u&~C[j].bits,allowed,next,rem-gain,budget-cost,h,m+1);}}
 // This branch requires the pivot to remain permanently uncovered.
 if(h<maxh){u.reset(pivot);dfs(u,allowed&~inc[pivot],lev,rem-1,budget,h+1,m);}
}
int main(int argc,char**argv){
 init();string mode=argc>1?argv[1]:"automorphisms";if(mode=="automorphisms"){aut();return 0;}
 partner=mode=="partner";if(mode=="near3"){maxb=3;maxh=0;lo=39;hi=47;}else if(mode=="holes2"){maxb=2;maxh=2;lo=38;hi=47;}else if(partner){maxb=7;maxh=0;lo=42;hi=45;}else return 2;
 M u,a;for(int i=0;i<(int)T.size();i++)u.set(i);for(int j=0;j<(int)C.size();j++)a.set(j);Levels lev{};
 if(partner){set<int> f(F.begin(),F.end());for(int j=0;j<(int)C.size();j++){if(f.count(1023^C[j].mask))a.reset(j);else{C[j].penalty=C[j].special&&f.count(C[j].mask);lev[C[j].penalty].set(j);}}dfs(u,a,lev,T.size(),maxb,0,0);}
 else{lev[0]=a;int j=0;assert(C[j].mask==31&&C[j].special);a.reset(j);auto next=cover(lev,u,j);dfs(u&~C[j].bits,a,next,T.size()-C[j].targets.size(),maxb,0,1);}
 unsigned long long total=0;cout<<"mode="<<mode<<" nodes="<<nodes<<"\n";
 for(int h=0;h<=maxh;h++)for(int m=lo;m<=hi;m++)for(int r=0;r<=maxb;r++)if(hist[h][m][r]){cout<<"holes="<<h<<" size="<<m<<" cost="<<r<<" count="<<hist[h][m][r]<<"\n";total+=hist[h][m][r];}
 cout<<"total="<<total<<"\n";if(partner)assert(total==0);else assert(total==2&&hist[0][42][0]==2);
}
