#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <chrono>
#include <algorithm>
using namespace std;
constexpr uint32_t P=998244353;
uint32_t powmod(uint32_t x, uint32_t e){uint32_t y=1;for(;e;e>>=1,x=uint64_t(x)*x%P)if(e&1)y=uint64_t(y)*x%P;return y;}
struct Pair {int i,j,k,shift;};
vector<Pair> pairs;vector<int> heights={1,1,2,2,3,3};int totalbits=0;
void transform(vector<uint32_t>& a,bool inv){
 size_t n=a.size();
 for(auto pp:pairs){
  int r=1<<pp.k;size_t stride=1<<pp.shift,block=stride*r;
  uint32_t w=powmod(3,(P-1)/r);if(inv)w=powmod(w,P-2);
  uint32_t coeff[8][8];for(int i=0;i<r;i++)for(int j=0;j<r;j++)coeff[i][j]=powmod(w,i*j);
  for(size_t base=0;base<n;base+=block)for(size_t off=0;off<stride;off++){
   uint32_t in[8],out[8];for(int j=0;j<r;j++)in[j]=a[base+off+j*stride];
   for(int i=0;i<r;i++){uint64_t s=0;for(int j=0;j<r;j++)s+=uint64_t(in[j])*coeff[i][j];out[i]=s%P;}
   for(int j=0;j<r;j++)a[base+off+j*stride]=out[j];
  }
 }
 if(inv){uint32_t q=powmod(n,P-2);for(auto& x:a)x=uint64_t(x)*q%P;}
}
vector<uint32_t> onepair(int h){
 int q=1<<h;vector<vector<pair<int,int>>> vv(6);
 for(int i=0;i<6;i++) {int step=1<<max(h-heights[i],0);for(int x=0;x<q;x+=step)for(int y=0;y<q;y+=step)vv[i].push_back({x,y});}
 vector<uint32_t> a(size_t(1)<<totalbits);array<pair<int,int>,6> x;uint64_t all=0;
 auto dfs=[&](auto&& dfs,int i,size_t idx)->void {
  if(i==6){a[idx]=1;all++;return;}
  for(auto u:vv[i]){
   x[i]=u;size_t z=idx;
   for(auto pp:pairs)if(pp.j==i){int det=(x[pp.i].first*u.second-x[pp.i].second*u.first)&(q-1);if(pp.k>=h)det<<=pp.k-h;else det>>=h-pp.k;z|=size_t(det)<<pp.shift;}
   dfs(dfs,i+1,z);
  }
 };
 dfs(dfs,0,0);
 cerr<<"height "<<h<<": "<<all<<" assignments, "<<count(a.begin(),a.end(),1)<<" distinct rows\n";
 return a;
}
int main(){for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){int k=min(heights[i],heights[j]);pairs.push_back({i,j,k,totalbits});totalbits+=k;}
 cerr<<"total forms "<<(1<<totalbits)<<"\n";
 auto a=onepair(1);transform(a,false);
 for(int h=2;h<=3;h++){auto b=onepair(h);transform(b,false);for(size_t i=0;i<a.size();i++)a[i]=uint64_t(a[i])*b[i]%P;}
 transform(a,true);size_t zero=0;uint32_t minval=P,maxval=0;
 for(size_t i=0;i<a.size();i++)if(!a[i]){if(zero<10){cout<<"zero "<<i<<": ";for(auto pp:pairs)cout<<((i>>pp.shift)&((1<<pp.k)-1))<<",";cout<<"\n";}zero++;}else{minval=min(minval,a[i]);maxval=max(maxval,a[i]);}
 cout<<"zero "<<zero<<" of "<<a.size()<<"; nonzero residue min,max "<<minval<<","<<maxval<<"\n";
}
