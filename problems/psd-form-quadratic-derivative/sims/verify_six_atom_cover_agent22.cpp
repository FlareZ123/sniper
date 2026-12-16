// Exhaustive exact 25-coordinate exclusion for weighted singleton/disjoint-cover
// designs on six atoms with spanning three-column transfers. C++17, no libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint64_t;
using W=array<int64_t,6>;
constexpr int FULL=63, P=101;
constexpr Mask SINGLE=(1ULL<<1)|(1ULL<<2)|(1ULL<<4)|(1ULL<<8)|(1ULL<<16)|(1ULL<<32);
vector<int> high,low;
array<vector<pair<int,int>>,64> splits;
int c[6],budget,inv[P];
long long tested,certified,low_tested;
int64_t largest;
int pc(int m){return __builtin_popcount((unsigned)m);}
bool has(Mask v,int m){return (v>>m)&1;}
int64_t wt(int m,const W& v){int64_t s=0;while(m){int i=__builtin_ctz(m);m&=m-1;s+=v[i];}return s;}
int mod(int a){a%=P;return a<0?a+P:a;}

// Return true only upon finding an EXACT positive subinvariant. Give each
// row every size<=3 mask optimistically, and the full complement for k<=2.
// This includes or dominates every actual allowed row of a design with high masks H.
bool dual(Mask H){
  vector<pair<int,int>> rows[6];
  for(int i=0;i<6;i++){
    int C=FULL^(1<<i); bool ok[4][64]={};
    ok[min(2,c[i])][C]=true;
    if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))ok[3][m]=true;
    // Remove weaker rows only when a row with superset and >= copy count exists.
    for(int k=1;k<=c[i];k++)for(int m=1;m<=FULL;m++)if(ok[k][m]){
      bool dom=false;for(int l=k;l<=c[i]&&!dom;l++)for(int q=1;q<=FULL;q++)
        if(ok[l][q]&&(q&m)==m&&(q!=m||l!=k)){dom=true;break;}
      if(!dom)rows[i].push_back({m,k});
    }
  }
  W v;for(int i=0;i<6;i++)v[i]=128*c[i];
  for(int iter=0;iter<2000;iter++){
    bool changed=false;
    for(int i=0;i<6;i++)for(auto [m,k]:rows[i]){
      int64_t a=k*wt(m,v),b=16-k,t=(a+b-1)/b;
      if(t>v[i]){v[i]=t;changed=true;}
      if(v[i]>10000000)return false;
    }
    if(!changed){
      // Independent direct verification of ALL optimistic rows, not just maximal ones.
      for(int i=0;i<6;i++){
        int C=FULL^(1<<i);
        assert(2*wt(C,v)<=14*v[i]);
        if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))assert(3*wt(m,v)<=13*v[i]);
      }
      largest=max(largest,*max_element(v.begin(),v.end()));return true;
    }
  }
  // No claim of infeasibility from failure, cap, or iteration count.
  return false;
}

// The distinct-column auxiliary relation matrix consists of disjoint union rows.
// Rank over F_101 equals rank over Q for <=8 columns: a nonzero minor of
// order r has |det| <= 3^(r/2) <=81 by Hadamard, so cannot vanish mod 101.
bool spans(Mask H,Mask L){
  Mask V=SINGLE|H|L,U=H|L;
  int k=__builtin_popcountll(U),ids[64];fill(ids,ids+64,-1);assert(k<=8);
  int z=0;for(int m=1;m<63;m++)if(has(U,m))ids[m]=z++;
  int rows[8][8]={};bool piv[8]={};int rank=0;
  for(int m=1;m<63;m++)if(has(U,m))for(auto [a,b]:splits[m])if(has(V,a)&&has(V,b)){
    int v[8]={};v[ids[m]]=1;if(ids[a]>=0)v[ids[a]]=100;if(ids[b]>=0)v[ids[b]]=100;
    for(int j=0;j<k;j++)if(v[j]){
      if(piv[j]){int t=v[j];for(int l=j;l<k;l++)v[l]=mod(v[l]-t*rows[j][l]);}
      else{int t=inv[v[j]];for(int l=j;l<k;l++)rows[j][l]=mod(t*v[l]);piv[j]=true;++rank;break;}
    }
    if(rank==k)return true;
  }
  return rank==k;
}

// Enumerate EVERY low-mask completion of a high family not positively certified.
// No assumptions of tree structure, decomposability, or numerical feasibility.
void helper(Mask H,Mask L,int pos,int rem){
  ++low_tested;assert(!spans(H,L));
  if(!rem)return;
  for(int i=pos;i<(int)low.size();i++)helper(H,L|(1ULL<<low[i]),i+1,rem-1);
}
void enumerate(Mask H,int pos,int used){
  ++tested;
  if(dual(H))++certified;else helper(H,0,0,budget-used);
  if(used==budget)return;
  for(int i=pos;i<(int)high.size();i++)enumerate(H|(1ULL<<high[i]),i+1,used+1);
}
int main(){
  for(int a=1;a<P;a++)for(int b=1;b<P;b++)if(a*b%P==1)inv[a]=b;
  for(int m=1;m<63;m++)if(pc(m)>=2){
    if(pc(m)>=4)high.push_back(m);else low.push_back(m);
    for(int a=(m-1)&m;a;a=(a-1)&m){int b=m^a;if(a<b)splits[m].push_back({a,b});}
  }
  assert(high.size()==21&&low.size()==35);
  for(int D:{18,17}){
    tested=certified=low_tested=largest=0;budget=25-D;
    for(int i=0;i<6;i++)c[i]=3;if(D==17)c[5]=2;
    enumerate(0,0,0);
    if(D==18)assert(tested==198440&&certified==130208&&low_tested==2679897&&largest==543);
    else assert(tested==401930&&certified==351318&&low_tested==5055542&&largest==486);
    cout<<"D="<<D<<" budget="<<budget<<" high="<<tested<<" positive dual="<<certified
      <<" low completions rank-deficient="<<low_tested<<" max certificate entry="<<largest<<" PASS\n";
  }
}
