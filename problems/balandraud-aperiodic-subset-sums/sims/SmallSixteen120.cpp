#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
int F(int m){return (m+1)*(m+1)/4+1;}
struct Solver{
 vector<int> orders,strides,reps,invols;int M;U full;long long nodes=0;int maxm=0;bool bad=false;
 vector<vector<U>> tables;
 Solver(vector<int> a):orders(a){M=1;for(int q:orders){strides.push_back(M);M*=q;}assert(M<=64);full=M==64?~0ull:(1ull<<M)-1;
  for(int x=1;x<M;x++){int y=neg(x);if(x==y)invols.push_back(x);else if(x<y)reps.push_back(x);}
  // 8-byte lookup chunks for each translation, precomputed exactly.
  tables.resize(M);for(int x=0;x<M;x++){tables[x].resize((M+7)/8*256);for(int j=0;j<(M+7)/8;j++)for(int b=0;b<256;b++){U out=0;for(int k=0;k<8 && 8*j+k<M;k++)if(b>>k&1)out|=1ull<<add(8*j+k,x);tables[x][j*256+b]=out;}}
 }
 int add(int x,int y){int z=0;for(size_t i=0;i<orders.size();i++){int q=orders[i],s=strides[i];z+=(((x/s)%q+(y/s)%q)%q)*s;}return z;}
 int neg(int x){int z=0;for(size_t i=0;i<orders.size();i++){int q=orders[i],s=strides[i];z+=((q-(x/s)%q)%q)*s;}return z;}
 U shift(U v,int x){U out=0;for(int j=0;j<(M+7)/8;j++){out|=tables[x][j*256+(v&255)];v>>=8;}return out;}
 bool aperiodic(U v){if(v==full)return false;for(int x:invols)if(shift(v,x)==v)return false;return true;}
 // Every nonzero difference has some nonzero involution in its cyclic group;
 // testing all involutions detects every nontrivial period.
 void dfs(int i,int m,U v){++nodes;maxm=max(maxm,m);int z=__builtin_popcountll(v);if(z<F(m)){bad=true;return;}
  // Since aperiodicity propagates backwards, no need to test periodic children.
  for(int j=i;j<(int)reps.size()&&!bad;j++){int x=reps[j];U w=v|shift(v,x);if(!aperiodic(w))continue;dfs(j+1,m+1,w);w|=shift(w,x);if(aperiodic(w))dfs(j+1,m+2,w);}
 }
};
int main(){for(auto a:vector<vector<int>>{{16},{16,2},{16,4},{16,2,2}}){Solver s(a);s.dfs(0,0,1);cout<<"G";for(int q:a)cout<<" "<<q;cout<<" nodes "<<s.nodes<<" max_aperiodic "<<s.maxm<<" "<<(s.bad?"FAIL":"PASS")<<endl;if(s.bad)return 1;}}
