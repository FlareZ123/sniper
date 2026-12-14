// Exhaustive excess-error search with u=0,v=1, unique reverse witness w=2.
// Every excess pair admits this normalization. All remaining labels are
// retained. Multiplying feasible counts by n(n-1)(n-2) restores the total
// number of labelled ordered factor pairs.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <tuple>
#include <string>
#include <vector>

int main(int argc,char **argv) {
  const int n=argc>1?std::atoi(argv[1]):7;
  if(n<5 || n>8) return 2;
  const std::string destination=argc>2?argv[2]:"excess_degree_sum44_normalized_extrema.csv";
  std::ofstream out(destination);
  std::vector<std::pair<int,int>> pairs, freePairs;
  int edgeIndex[8][8]{};
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){edgeIndex[i][j]=edgeIndex[j][i]=pairs.size();pairs.emplace_back(i,j);}
  freePairs.emplace_back(0,1);
  for(int x=3;x<n;++x)freePairs.emplace_back(2,x);
  for(int x=3;x<n;++x)for(int y=x+1;y<n;++y)freePairs.emplace_back(x,y);
  std::vector<unsigned> B(n),C(n);
  std::vector<int> trit(freePairs.size()),degree(n);
  struct W{int k,D,r,s,gap;std::uint64_t red,blue,target;};
  std::vector<W> bests;
  std::map<std::tuple<int,int,int,int>,std::uint64_t> profiles;
  int best=std::numeric_limits<int>::min();
  std::uint64_t outer=1,examined=0,feasible=0,selectedOuter=0;
  for(int x=3;x<n;++x)outer*=8;
  const std::pair<int,int> options[]={{0,0},{0,1},{0,2},{1,0},{1,1},{1,2},{2,0},{2,2}};
  for(std::uint64_t code=0;code<outer;++code){
    std::fill(B.begin(),B.end(),0);std::fill(C.begin(),C.end(),0);
    std::fill(trit.begin(),trit.end(),0);
    std::uint64_t red=0,blue=0;
    auto add=[&](int i,int j,int color){
      if(color==1){B[i]|=1u<<j;B[j]|=1u<<i;red|=1ull<<edgeIndex[i][j];}
      if(color==2){C[i]|=1u<<j;C[j]|=1u<<i;blue|=1ull<<edgeIndex[i][j];}
    };
    add(0,2,2);add(1,2,1);
    auto q=code;int forward=0;
    for(int x=3;x<n;++x){auto [a,b]=options[q%8];q/=8;add(0,x,a);add(1,x,b);if(a==1&&b==2)++forward;}
    if(forward<2)continue;
    ++selectedOuter;
    bool done=false;
    while(!done){
      ++examined;bool valid=true;std::uint64_t target=0;
      std::fill(degree.begin(),degree.end(),0);
      for(std::size_t e=0;e<pairs.size();++e){
        auto [i,j]=pairs[e];
        int a=__builtin_popcount(B[i]&C[j]),b=__builtin_popcount(B[j]&C[i]);
        bool edge;
        if(i==0&&j==1){assert(a==forward&&b==1);edge=true;}
        else if(a==b&&a<=1)edge=(a==1);
        else{valid=false;break;}
        if(edge){++degree[i];++degree[j];target|=1ull<<e;}
      }
      if(valid){
        ++feasible;int D=n-1-*std::min_element(degree.begin(),degree.end());
        int r=__builtin_popcount(B[1]),s=__builtin_popcount(C[0]),gap=r+s-D;
        assert(D<2||gap<=2);
        ++profiles[{forward-1,D,r,s}];
        if(gap>best){best=gap;bests.clear();}
        if(gap==best)bests.push_back({forward-1,D,r,s,gap,red,blue,target});
      }
      for(std::size_t e=0;;++e){
        if(e==freePairs.size()){done=true;break;}
        auto[i,j]=freePairs[e];unsigned bi=1u<<i,bj=1u<<j;auto mask=1ull<<edgeIndex[i][j];
        if(trit[e]==0){trit[e]=1;B[i]|=bj;B[j]|=bi;red|=mask;break;}
        if(trit[e]==1){trit[e]=2;B[i]&=~bj;B[j]&=~bi;red&=~mask;C[i]|=bj;C[j]|=bi;blue|=mask;break;}
        trit[e]=0;C[i]&=~bj;C[j]&=~bi;blue&=~mask;
      }
    }
  }
  out<<"n,u,v,w,k,D,r,s,gap,red_mask,blue_mask,target_mask\n";
  for(auto&w:bests)out<<n<<",0,1,2,"<<w.k<<','<<w.D<<','<<w.r<<','<<w.s<<','<<w.gap<<','<<w.red<<','<<w.blue<<','<<w.target<<'\n';
  std::cout<<"n="<<n<<" normalized_assignments="<<examined<<" selected_star_assignments="<<selectedOuter
    <<" normalized_excess="<<feasible<<" all_labelled_excess="<<feasible*n*(n-1)*(n-2)
    <<" max_gap="<<best<<" extremal_normalized_factor_pairs="<<bests.size()<<'\n';
  for(const auto &[profile,count]:profiles){auto [k,D,r,s]=profile;std::cout<<"profile k="<<k<<" D="<<D<<" r="<<r<<" s="<<s<<" count="<<count<<'\n';}
}
