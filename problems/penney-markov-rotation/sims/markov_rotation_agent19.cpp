// Exact fixed-point sign certificate for the Markov permutation Penney rotation.
// C++17; scale 2^50, floor rounding. Error/tail checked by Python master.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;using I=int64_t;
constexpr U S=U(1)<<50;
using Pat=vector<int>;
Pat st(Pat const&a,int lo,int len){Pat b(len);for(int i=0;i<len;i++)for(int j=0;j<len;j++)b[i]+=a[lo+j]<a[lo+i];return b;}
vector<Pat> perms(int k){Pat a(k);iota(a.begin(),a.end(),0);vector<Pat>p;do{p.push_back(a);}while(next_permutation(a.begin(),a.end()));return p;}
int id(vector<Pat> const&p,Pat const&a){auto it=lower_bound(p.begin(),p.end(),a);assert(it!=p.end()&&*it==a);return it-p.begin();}
struct Race{int u,v,x;Pat a;I sum=0;};
int main(int argc,char**argv){
 int k=stoi(argv[1]),T=stoi(argv[2]),m=k-1;assert(k>=4&&k<=9);assert(T>0&&T<=1000);
 bool alt_only=k==9;
 auto p=perms(m);auto edges=perms(k);int n=p.size();
 vector<vector<int>> inc(n);vector<Race>races;
 for(auto const&a:edges){int u=id(p,st(a,0,m)),v=id(p,st(a,1,m));inc[v].push_back(u);
  if(alt_only){Pat A;for(int i=0;i<k/2;i++){A.push_back(i);A.push_back(k/2+1+i);}A.push_back(k/2);if(a!=A)continue;}
  else { // actual complement representative: lexicographic compare
    Pat comp=a;for(int &x:comp)x=k-1-x;if(comp<a)continue;
  }
  Pat b=a;rotate(b.begin(),b.end()-1,b.end());int x=id(p,st(b,0,m));races.push_back({u,v,x,a,0});
 }
 for(auto const&v:inc)assert((int)v.size()==k);
 vector<int> rows;if(alt_only){rows={races[0].u,races[0].v};sort(rows.begin(),rows.end());rows.erase(unique(rows.begin(),rows.end()),rows.end());}
 else {rows.resize(n);iota(rows.begin(),rows.end(),0);}
 vector<int> idx(n,-1);for(int i=0;i<(int)rows.size();i++)idx[rows[i]]=i;
 vector<U> M(size_t(rows.size())*n),next(M.size());for(int i=0;i<(int)rows.size();i++)M[size_t(i)*n+rows[i]]=S;
 for(int t=0;t<=T;t++){
   for(auto &r:races){size_t u=size_t(idx[r.u])*n,v=size_t(idx[r.v])*n;assert(idx[r.u]>=0&&idx[r.v]>=0);
      r.sum+=I(M[v+r.u])+I(M[u+r.u])-I(M[v+r.x])-I(M[u+r.x]);}
   if(t==T)break;
   for(int i=0;i<(int)rows.size();i++){auto *src=&M[size_t(i)*n],*dst=&next[size_t(i)*n];
     for(int j=0;j<n;j++){U sum=0;for(int z:inc[j])sum+=src[z];dst[j]=sum/k;}}
   M.swap(next);
 }
 I smallest=INT64_MAX;int ties=0,positive=0;Pat witness;
 for(auto const&r:races){if(r.x==r.u){assert(r.sum==0);ties++;continue;}if(r.sum<smallest){smallest=r.sum;witness=r.a;}positive++;}
 cout<<k<<" "<<T<<" "<<n<<" "<<races.size()<<" "<<ties<<" "<<positive<<" "<<smallest<<" "<<S<<" ";for(int a:witness)cout<<a+1;cout<<"\n";
}
