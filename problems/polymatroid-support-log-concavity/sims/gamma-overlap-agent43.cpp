// Exact finite certificate for signed matchable-pair overlap inequalities.
// g++ -O3 -std=c++17 gamma-overlap-agent43.cpp -o check && ./check
#include <cassert>
#include <array>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
int main() {
  long long total=0, positive=0;
  for(int p=0;p<=1;p++) for(int q=0;q<=1;q++)
  for(int r=0;p+q+r<=2;r++) {
    int a=4-2*p-r,b=4-2*q-r,nt=p+r+a,nh=q+r+b,v=0;
    vector<int> tv,hv,tm,hm;
    for(int i=0;i<p;i++){tv.push_back(v++);tm.push_back(2);}
    for(int i=0;i<q;i++){hv.push_back(v++);hm.push_back(2);}
    for(int i=0;i<r;i++){tv.push_back(v);hv.push_back(v++);tm.push_back(1);hm.push_back(1);}
    for(int i=0;i<a;i++){tv.push_back(v++);tm.push_back(1);}
    for(int i=0;i<b;i++){hv.push_back(v++);hm.push_back(1);}
    vector<pair<int,int>> edges;
    for(int i=0;i<nt;i++)for(int j=0;j<nh;j++)if(tv[i]!=hv[j])edges.push_back({i,j});
    vector<array<int,4>> splits[3];
    for(int A=0;A<(1<<nt);A++)for(int B=0;B<(1<<nh);B++){
      int k=__builtin_popcount(A);
      if(k<1||k>2||k!=__builtin_popcount(B))continue;
      int C=0,D=0;bool ok=true;
      for(int i=0;i<nt;i++){int x=tm[i]-(A>>i&1);if(x>1)ok=false;else if(x)C|=1<<i;}
      for(int j=0;j<nh;j++){int x=hm[j]-(B>>j&1);if(x>1)ok=false;else if(x)D|=1<<j;}
      for(int i=0;i<nt;i++)for(int j=0;j<nh;j++)if(tv[i]==hv[j]&&(((A>>i&1)&&(B>>j&1))||((C>>i&1)&&(D>>j&1))))ok=false;
      if(ok)splits[k].push_back({A,B,C,D});
    }
    int mnN=100,mnD=1,witness=-1;long long cnt=0;
    for(int E=0;E<(1<<(int)edges.size());E++){
      ++total;
      int adj[4]={};
      for(int z=0;z<(int)edges.size();z++)if(E>>z&1)adj[edges[z].first]|=1<<edges[z].second;
      bool f[16][16]{};f[0][0]=true;
      for(int A=1;A<(1<<nt);A++){int i=__builtin_ctz(A);
        for(int B=1;B<(1<<nh);B++)if(__builtin_popcount(A)==__builtin_popcount(B)){
          int R=B&adj[i];
          while(R){int j=__builtin_ctz(R);R&=R-1;if(f[A^(1<<i)][B^(1<<j)]){f[A][B]=true;break;}}
        }
      }
      int s[3]={};for(int k:{1,2})for(auto w:splits[k])if(f[w[0]][w[1]]&&f[w[2]][w[3]])s[k]++;
      if(!s[1])continue;
      assert(p+q+r==0 ? 2*s[2]>=3*s[1] : s[2]>=2*s[1]);
      ++cnt;++positive;
      if(s[2]*mnD<mnN*s[1]){mnN=s[2];mnD=s[1];witness=E;}
    }
    cout<<p<<q<<r<<" "<<a<<" "<<b<<" "<<(1<<(int)edges.size())<<" "<<cnt<<" "<<mnN<<"/"<<mnD<<" "<<witness<<"\n";
  }
  assert(total==127488&&positive==64500);
  cout<<"PASS "<<total<<" graphs, "<<positive<<" positive cases\n";
}
