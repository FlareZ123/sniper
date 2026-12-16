// Exact coefficient enumeration in a binary linear map space.
#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std;
using u64=uint64_t;
struct key{array<uint32_t,6>a;bool operator==(key const&o)const{return a==o.a;}};
struct Hash{size_t operator()(key const&k)const{size_t h=0;for(auto x:k.a)h=h*0x9e3779b185ebca87ULL+x;return h;}};
key rows(vector<uint8_t> const& image, vector<int>const& piv){
 array<uint32_t,6>b={};
 for(int j=0;j<(int)piv.size();j++)for(int i=0;i<6;i++)b[i]|=((image[piv[j]]>>i)&1u)<<j;
 int k=0;
 for(int j=(int)piv.size()-1;j>=0;j--){int i=k;while(i<6&&!(b[i]>>j&1))i++;if(i==6)continue;swap(b[k],b[i]);for(i=0;i<6;i++)if(i!=k&&(b[i]>>j&1))b[i]^=b[k];k++;}
 assert(k==6);return {b};
}
int main(){
 ios::sync_with_stdio(false);cin.tie(nullptr);
 int d,m;cin>>d>>m;assert(m<=30&&d<=32);
 vector<int>piv(d);for(int&x:piv)cin>>x;
 vector<array<uint8_t,64>>v(m);for(auto &a:v)for(auto &x:a){int y;cin>>y;x=y;}
 vector<uint8_t> image(64);
 __m256i a=_mm256_setzero_si256(),b=a;
 vector<array<__m256i,2>> V(m);
 for(int i=0;i<m;i++){V[i][0]=_mm256_loadu_si256((__m256i*)&v[i][0]);V[i][1]=_mm256_loadu_si256((__m256i*)&v[i][32]);}
 unordered_map<key,vector<uint32_t>,Hash> groups;u64 total=0;uint32_t N=1u<<m;
 for(uint32_t n=1;n<N;n++){
  int t=__builtin_ctz(n);a=_mm256_xor_si256(a,V[t][0]);b=_mm256_xor_si256(b,V[t][1]);
  _mm256_storeu_si256((__m256i*)&image[0],a);_mm256_storeu_si256((__m256i*)&image[32],b);
  u64 seen=1;bool ok=1;
  for(int j=1;j<64;j++){u64 mask=1ULL<<image[j];if(seen&mask){ok=0;break;}seen|=mask;}
  if(!ok)continue;total++;auto k=rows(image,piv);groups[k].push_back(n^(n>>1));
 }
 map<int,int> hist;for(auto const&[k,v]:groups)hist[v.size()]++;
 cout<<"d="<<d<<" S="<<m<<" total permutation maps="<<total<<" rowspaces="<<groups.size()<<"\n";
 for(auto [c,n]:hist)cout<<c<<":"<<n<<" ";cout<<"\n";
 int possible=0;
 for(auto const&[k,v]:groups)if(v.size()>=15){
  possible++;cout<<"possible R ";for(auto x:k.a)cout<<x<<" ";cout<<"maps="<<v.size()<<" ";
  for(auto x:v)cout<<x<<",";cout<<"\n";
 }
 cout<<"possible="<<possible<<"\n";
}
