// Exact downward-rounded homogenization of normalized lifted-moment residuals.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t;
int64_t floordiv(I a,int64_t b){I q=a/b;if(a<0&&a%b)--q;assert(q>=INT64_MIN&&q<=INT64_MAX);return (int64_t)q;}
int main(int argc,char**argv){assert(argc==4||argc==5);ifstream f(argv[1],ios::binary),c(argv[2],ios::binary),r(argv[3],ios::binary);int32_t n,d,m;auto read=[&](auto&x){f.read((char*)&x,sizeof(x));};read(n);read(d);read(m);assert(n==d&&n<=11&&m==n*(n+1)/2);vector<int32_t>s(m),sz(n+1);f.read((char*)s.data(),m*4);f.read((char*)sz.data(),(n+1)*4);vector<int32_t> off(n+2);for(int k=0;k<=n;k++)off[k+1]=off[k]+sz[k];vector<uint64_t>w(off.back());vector<int64_t>low(off.back());c.read((char*)w.data(),w.size()*8);r.read((char*)low.data(),low.size()*8);assert(r&&c);
 vector<int64_t> prev(1,low[0]);
 for(int k=1;k<=n;k++){
  vector<I> sum(sz[k]);vector<int32_t> count(sz[k]);
  vector<pair<int32_t,int>> v(m);vector<int32_t> child(m);
  for(int i=0;i<sz[k-1];i++){
   c.read((char*)child.data(),m*4);assert(c);for(int j=0;j<m;j++)v[j]={child[j],__builtin_popcount(s[j])};sort(v.begin(),v.end());
   for(int a=0;a<m;){int b=a+1,tot=v[a].second,j=v[a].first;while(b<m&&v[b].first==j){tot+=v[b].second;b++;}assert(0<=j&&j<sz[k]);U numerator=(U)k*w[off[k-1]+i]*tot;uint64_t wj=w[off[k]+j];assert(numerator%wj==0);int64_t q=numerator/wj;assert(q>=1&&q<=k);sum[j]+=(I)q*prev[i];count[j]+=q;a=b;}
  }
  vector<int64_t> cur(sz[k]);for(int j=0;j<sz[k];j++){assert(count[j]==k);I a=(I)low[off[k]+j]+floordiv(sum[j],k);assert(a>=INT64_MIN&&a<=INT64_MAX);cur[j]=a;}prev.swap(cur);
  cerr<<"degree "<<k<<" minimum "<<*min_element(prev.begin(),prev.end())<<endl;
 }
 assert(c.peek()==EOF&&r.peek()==EOF);if(argc==5){ofstream out(argv[4],ios::binary);out.write((char*)prev.data(),prev.size()*8);}cout<<*min_element(prev.begin(),prev.end())<<endl;
}
