// Exact six-atom exclusion for arbitrary nonnegative moment amplitudes,
// overlapping covers disjoint from the center, one ray per support. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
using Mask=uint64_t;
using W=array<int64_t,6>;
constexpr int FULL=63;
constexpr Mask SINGLE=(1ULL<<1)|(1ULL<<2)|(1ULL<<4)|(1ULL<<8)|(1ULL<<16)|(1ULL<<32);
vector<int> high,low;
array<vector<pair<int,int>>,64> splits;
int c[6],budget;
long long tested,certified,low_tested,rank_possible,actual_dual;
int64_t largest;
int pc(int m){return __builtin_popcount((unsigned)m);}
bool has(Mask v,int m){return (v>>m)&1;}
int64_t wt(int m,const W& v){int64_t s=0;while(m){int i=__builtin_ctz(m);m&=m-1;s+=v[i];}return s;}

// Return true only upon finding an EXACT positive subinvariant. Give each
// row every size<=3 mask optimistically, and the full complement for k<=2.
// This includes or dominates every actual allowed row of a design with high masks H.
bool dual(Mask H, bool opt=true){
  vector<pair<int,int>> rows[6];
  for(int i=0;i<6;i++){
    int C=FULL^(1<<i); bool ok[4][64]={};
    if(opt){ok[min(2,c[i])][C]=true;
    if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))ok[3][m]=true;}
    else{vector<int> vs;for(int m=C;m;m=(m-1)&C)if(has(H|SINGLE,m))vs.push_back(m);
      for(int m:vs){ok[c[i]][m]=true;for(int q:vs){ok[min(2,c[i])][m|q]=true;for(int z:vs)ok[1][m|q|z]=true;}}}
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
      // Direct verification of ALL rows, not just maximal ones.
      for(int i=0;i<6;i++){
        int C=FULL^(1<<i);
        if(opt){assert(2*wt(C,v)<=14*v[i]);
        if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))assert(3*wt(m,v)<=13*v[i]);}
        else{vector<int> vs;for(int m=C;m;m=(m-1)&C)if(has(H|SINGLE,m))vs.push_back(m);
          for(int m:vs){assert(c[i]*wt(m,v)<=(16-c[i])*v[i]);for(int q:vs){assert(2*wt(m|q,v)<=14*v[i]);for(int z:vs)assert(wt(m|q|z,v)<=15*v[i]);}}}
      }
      largest=max(largest,*max_element(v.begin(),v.end()));return true;
    }
  }
  // No claim of infeasibility from failure, cap, or iteration count.
  return false;
}

// Optimistic structural rank conditions for arbitrary nonnegative shapes.
// Potential parents are unions of two proper children (overlap allowed).
// For each parent, actual child pairs form a matching by the 2D cone lemma.
// Every atom in any auxiliary must occur in a singleton relation.
// Finally, full rank requires a matching of relation rows to auxiliary columns.
bool spans(Mask H,Mask L){
  Mask V=SINGLE|H|L,U=H|L;
  int k=__builtin_popcountll(U),ids[64];fill(ids,ids+64,-1);assert(k<=8);
  int z=0;for(int m=1;m<63;m++)if(has(U,m))ids[m]=z++;
  vector<int> rows;int atom_union=0,single_in_rel=0;int max_rel=0;
  for(int m=1;m<63;m++)if(has(U,m))atom_union|=m;
  for(int m=1;m<63;m++)if(has(U,m)){Mask child=0;for(auto [a,b]:splits[m])if(has(V,a)&&has(V,b)){child|=(1ULL<<a)|(1ULL<<b);
    int v=1<<ids[m];if(ids[a]>=0)v|=1<<ids[a];else single_in_rel|=a;if(ids[b]>=0)v|=1<<ids[b];else single_in_rel|=b;rows.push_back(v);
  } max_rel+=__builtin_popcountll(child)/2;}
  if(max_rel<k||rows.size()<k||(atom_union&~single_in_rel))return false;
  // Maximum matching via reachable subsets, since only eight columns.
  bool can[256]={};can[0]=true;
  for(int row:rows){for(int s=(1<<k)-1;s>=0;s--)if(can[s]){int t=row&~s;while(t){int b=t&-t;t-=b;can[s|b]=true;}}if(can[(1<<k)-1])return true;}
  return can[(1<<k)-1];
}
// Enumerate EVERY low-mask completion of a high family not positively certified.
void helper(Mask H,Mask L,int pos,int rem){
  ++low_tested;if(spans(H,L)){++rank_possible;if(dual(H|L,false)){++actual_dual;}else{cout<<"POSSIBLE H=";for(int m:high)if(has(H,m))cout<<m<<",";cout<<" L=";for(int m:low)if(has(L,m))cout<<m<<",";cout<<endl;exit(1);}}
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
  for(int m=1;m<63;m++)if(pc(m)>=2){
    if(pc(m)>=4)high.push_back(m);else low.push_back(m);
    for(int a=(m-1)&m;a;a=(a-1)&m)for(int b=(m-1)&m;b;b=(b-1)&m)if(a<b&&(a|b)==m)splits[m].push_back({a,b});
  }
  assert(high.size()==21&&low.size()==35);
  for(int D:{18,17}){
    tested=certified=low_tested=largest=rank_possible=actual_dual=0;budget=25-D;
    for(int i=0;i<6;i++)c[i]=3;if(D==17)c[5]=2;
    enumerate(0,0,0);
    if(D==18)assert(tested==198440&&certified==130208&&low_tested==2679897&&rank_possible==0&&actual_dual==0&&largest==543);
    else assert(tested==401930&&certified==351318&&low_tested==5055542&&rank_possible==120&&actual_dual==120&&largest==486);
    cout<<"D="<<D<<" budget="<<budget<<" high="<<tested<<" positive dual="<<certified
      <<" low completions="<<low_tested<<" structural possible="<<rank_possible<<" actual dual="<<actual_dual<<" max certificate entry="<<largest<<" PASS\n";
  }
}
