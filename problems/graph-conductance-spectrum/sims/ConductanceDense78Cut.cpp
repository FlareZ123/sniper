#include <algorithm>
#include <vector>
#include <numeric>
#include <cstdint>
using namespace std;
using ll=long long;
extern "C" int check(int n,int r,int q,const int* D,const int* A,const int* d,const int* a,const int* c,const int* mask){
 // Used for n<=17. de divides product_i c_i^2 max(1,c_i-1)
 // <=3^n, so all integer products below fit signed 64 bits.
 int m=n*(n-1)/2;int ds=0;for(int i=0;i<r;i++)ds+=D[i];for(int i=0;i<q;i++)ds+=d[i]*c[i];m-=ds/2;
 ll de=1;for(int i=0;i<q;i++){de=lcm(de,(ll)c[i]);if(c[i]>1)de=lcm(de,(ll)c[i]*(c[i]-1));for(int j=0;j<i;j++)de=lcm(de,(ll)c[i]*c[j]);}
 struct Root{int z,v,e;vector<int> nb;};vector<Root> roots;
 for(int s=0;s<(1<<r);s++){Root z{__builtin_popcount((unsigned)s),0,0,{}};for(int i=0;i<r;i++)if(s>>i&1){z.v+=n-1-D[i];z.e+=__builtin_popcount((unsigned)(A[i]&s));}for(int i=0;i<q;i++)z.nb.push_back(__builtin_popcount((unsigned)(mask[i]&s)));roots.push_back(z);}
 vector<int> t(q); vector<vector<ll>> p(q,vector<ll>(q));vector<pair<ll,int>> cand(q);
 vector<vector<int>> ts(q);for(int i=0;i<q;i++){for(int j=0;j<=c[i];j++)ts[i].push_back(j);stable_sort(ts[i].begin(),ts[i].end(),[&](int x,int y){return abs(2*x-c[i])<abs(2*y-c[i]);});}
 auto go=[&](auto&& self,int k,int size,int vol,int adeg,ll sq)->int{
  if(k<q){for(int x:ts[k]){t[k]=x;int ret=self(self,k+1,size+x,vol+x*(n-1-d[k]),adeg+x*a[k],sq+(de/c[k])*a[k]*x*x);if(ret)return ret;}return 0;}
  int b=0;for(auto& R:roots){int v=vol+R.v;if(v<=0||v>m)continue;int s=size+R.z;int z=s*(s-1)/2-(2*v-1)/9-R.e;for(int i=0;i<q;i++)z-=R.nb[i]*t[i];b=max(b,z);}if(!b)return 0;
  if(2*b>adeg)return 1;if(2*b*de>sq)return 2;
  ll capsum=0;for(int i=0;i<q;i++)for(int j=i;j<q;j++){
   ll pij=0;int cap=0;if(i!=j){pij=(de/(c[i]*c[j]))*t[i]*t[j];cap=min({c[i]*c[j],c[i]*a[i],c[j]*a[j]});}else if(c[i]>1){pij=(de/(c[i]*(c[i]-1)))*t[i]*(t[i]-1);cap=min(c[i]*(c[i]-1)/2,c[i]*a[i]/2);}p[i][j]=p[j][i]=pij;capsum+=pij*cap;}
  if(b*de>capsum)return 3;
  // Exact per-vertex weighted-neighborhood capacity bound.
  ll w=0;for(int i=0;i<q;i++)if(a[i]){for(int j=0;j<q;j++)cand[j]={p[i][j],a[j]?c[j]-(i==j):0};sort(cand.rbegin(),cand.rend());int rem=a[i];for(auto [v,k]:cand){int z=min(k,rem);w+=c[i]*z*v;rem-=z;}if(rem)return 4;}
  if(2*b*de>w)return 4;
  return 0;
 };
 return go(go,0,0,0,0,0);
}
