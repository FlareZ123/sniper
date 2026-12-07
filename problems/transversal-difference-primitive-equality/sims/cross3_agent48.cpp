#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using V=array<int,2>;
int mod(int x,int n){x%=n;return x<0?x+n:x;}
V addv(V a,V b,int n=9){return {mod(a[0]+b[0],n),mod(a[1]+b[1],n)};}
V sub(V a,V b,int n=9){return {mod(a[0]-b[0],n),mod(a[1]-b[1],n)};}
V mul(int k,V a,int n=9){return {mod(k*a[0],n),mod(k*a[1],n)};}
int id(V x,int n=9){return x[0]*n+x[1];}
int bit(int e,int i){return (e>>i)&1;}
using P=array<int,2>;
struct Line{array<V,3>A,B;int e,t;};
int main(){
 V h={1,0};
 long long total=0,valid=0;
 int global=100;
 for(int kind=0;kind<2;kind++){
  V u=kind?V{0,1}:V{1,0},w=kind?V{1,0}:V{0,1};
  for(int kx=0;kx<3;kx++)for(int ky=0;ky<3;ky++){
   V k={kx,ky};if(k==V{0,0})continue;
   vector<P> pat;
   for(int e=0;e<8;e++)for(int t=0;t<8;t++){
    V cycle=addv(u,sub(mul(__builtin_popcount(t),k,3),mul(__builtin_popcount(e),h,3),3),3);
    if(cycle==V{0,0})pat.push_back({e,t});
   }
   if(pat.empty())continue;
   auto build=[&](P p,int j,V high){Line L;L.e=p[0];L.t=p[1];L.B[0]=addv(mul(j,w),mul(3,high));
    for(int i=0;i<3;i++){
      L.A[i]=addv(L.B[i],mul(3*bit(L.e,i),h));
      V next=addv(L.B[i],addv(u,sub(mul(3*bit(L.t,i),k),mul(3*bit(L.e,(i+1)%3),h))));
      if(i<2)L.B[i+1]=next;else assert(next==L.B[0]);
    }return L;
   };
   vector<Line> a,b,c;
   for(auto p:pat){a.push_back(build(p,0,{0,0}));b.push_back(build(p,1,{0,0}));for(int x=0;x<3;x++)for(int y=0;y<3;y++)c.push_back(build(p,2,{x,y}));}
   long long n=0,v=0;int best=100;map<int,long long> hist;
   for(const auto&A:a)for(const auto&B:b)for(const auto&C:c){
    n++;
    if((A.e|B.e|C.e)==0||(A.e&B.e&C.e)==7||(A.t|B.t|C.t)==0||(A.t&B.t&C.t)==7)continue;
    // Literal computation, no use of low-fibre assumptions in final count.
    const Line*ls[]={&A,&B,&C};
    array<bool,81> used{};array<int,9> sizes{};int cnt=0;
    for(const Line*X:ls)for(const Line*Y:ls)for(auto x:X->A)for(auto y:Y->B){V d=sub(x,y);int z=id(d);if(!used[z]){used[z]=true;cnt++;sizes[id({d[0]%3,d[1]%3},3)]++;}}
    assert(sizes[0]==2&&sizes[id(u,3)]==2);
    v++;hist[cnt]++;best=min(best,cnt);
    if(cnt<25){cerr<<"COUNTEREXAMPLE kind="<<kind<<" k="<<kx<<","<<ky<<" cnt="<<cnt<<"\n";for(auto L:ls){for(int i=0;i<3;i++)cerr<<L->A[i][0]<<","<<L->A[i][1]<<":"<<L->B[i][0]<<","<<L->B[i][1]<<" ";cerr<<"\n";}return 1;}
   }
   total+=n;valid+=v;global=min(global,best);
   cout<<"kind="<<kind<<" k="<<kx<<","<<ky<<" patterns="<<pat.size()<<" tested="<<n<<" valid="<<v<<" min="<<best<<" hist=";for(auto [d,f]:hist)cout<<d<<":"<<f<<",";cout<<"\n";
  }
 }
 cout<<"PASS tested="<<total<<" valid="<<valid<<" min="<<global<<"\n";
}
