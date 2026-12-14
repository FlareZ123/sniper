#include <array>
#include <iostream>
#include <map>
#include <vector>
#include <utility>
using Vec=std::array<int,10>;
using Quad=std::array<int,6>;
int rank(std::vector<Vec> a) {
  int r=0;
  for(int c=0;c<10 && r<(int)a.size();++c) {
    int p=r; while(p<(int)a.size() && a[p][c]==0) ++p;
    if(p==(int)a.size()) continue;
    std::swap(a[p],a[r]);
    if(a[r][c]==2) for(int j=c;j<10;++j) a[r][j]=a[r][j]*2%3;
    for(int i=r+1;i<(int)a.size();++i) if(a[i][c]) {
      int f=a[i][c];
      for(int j=c;j<10;++j) a[i][j]=(a[i][j]-f*a[r][j]+6)%3;
    }
    ++r;
  }
  return r;
}
int main() {
  std::array<std::array<int,3>,6> qs{{{2,0,0},{1,1,0},{1,0,1},{0,2,0},{0,1,1},{0,0,2}}};
  std::array<std::array<int,3>,10> cs{{{3,0,0},{2,1,0},{2,0,1},{1,2,0},{1,1,1},{1,0,2},{0,3,0},{0,2,1},{0,1,2},{0,0,3}}};
  int mul[3][6];
  for(int x=0;x<3;++x) for(int j=0;j<6;++j) { auto e=qs[j]; ++e[x]; for(int z=0;z<10;++z) if(e==cs[z]) mul[x][j]=z; }
  std::map<int,long long> byh3,bydelta;
  std::map<std::pair<int,int>,long long> pairs;
  long long spaces=0,powerclasses=0;
  int best=-1;
  Quad besti[2],bestq{};
  int besth3=-1;
  for(int p0=0;p0<6;++p0) for(int p1=p0+1;p1<6;++p1) {
    std::vector<std::pair<int,int>> free;
    for(int j=p0+1;j<6;++j) if(j!=p1) free.push_back({0,j});
    for(int j=p1+1;j<6;++j) free.push_back({1,j});
    int total=1;for(std::size_t j=0;j<free.size();++j) total*=3;
    std::vector<int> nonpivot; for(int j=0;j<6;++j) if(j!=p0 && j!=p1) nonpivot.push_back(j);
    for(int code=0;code<total;++code) {
      Quad ir[2]{}; ir[0][p0]=ir[1][p1]=1;
      int t=code; for(auto [i,j]:free) { ir[i][j]=t%3;t/=3; }
      std::vector<Vec> base;
      for(int a=0;a<2;++a) for(int x=0;x<3;++x) { Vec v{}; for(int j=0;j<6;++j) v[mul[x][j]]=ir[a][j]; base.push_back(v); }
      int h3=10-rank(base); ++spaces; ++byh3[h3];
      for(int acode=0;acode<81;++acode) {
        Quad q{}; t=acode; for(int j:nonpivot) { q[j]=t%3;t/=3; }
        auto mat=base;
        for(int x=0;x<3;++x) {
          Vec v{}; v[x==0?0:x==1?6:9]=1;
          for(int j=0;j<6;++j) v[mul[x][j]]=(v[mul[x][j]]+q[j])%3;
          mat.push_back(v);
        }
        int delta=10-rank(mat); ++powerclasses; ++bydelta[delta]; ++pairs[{h3,delta}];
        if(delta>best) { best=delta;besti[0]=ir[0];besti[1]=ir[1];bestq=q;besth3=h3; }
      }
    }
  }
  std::cout << "{\"spaces\":" << spaces << ",\"power_classes\":" << powerclasses;
  std::cout << ",\"h3_histogram\":{"; bool first=true;for(auto [k,v]:byh3){if(!first)std::cout<<",";first=false;std::cout<<"\""<<k<<"\":"<<v;}std::cout<<"}";
  std::cout << ",\"delta_histogram\":{";first=true;for(auto [k,v]:bydelta){if(!first)std::cout<<",";first=false;std::cout<<"\""<<k<<"\":"<<v;}std::cout<<"}";
  std::cout << ",\"joint_histogram\":[";first=true;for(auto [k,v]:pairs){if(!first)std::cout<<",";first=false;std::cout<<"["<<k.first<<","<<k.second<<","<<v<<"]";}std::cout<<"]";
  std::cout << ",\"maximum\":"<<best<<",\"witness\":{\"h3\":"<<besth3<<",\"I2\":[";
  for(int i=0;i<2;++i){if(i)std::cout<<",";std::cout<<"[";for(int j=0;j<6;++j){if(j)std::cout<<",";std::cout<<besti[i][j];}std::cout<<"]";}std::cout<<"],\"Q\":[";
  for(int j=0;j<6;++j){if(j)std::cout<<",";std::cout<<bestq[j];}std::cout<<"]}}\n";
  if(spaces!=11011 || powerclasses!=891891 || best!=4) return 1;
}
