// Exact k=5 short-cycle residual catalogue, with planar/scalar representatives.
// g++ -O3 -std=c++17 exclusive_m4_catalogue_agent31.cpp -o catalogue
// ./catalogue 5 m4 writes m4_planar_k5.txt and m4_scalar_k5.txt.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std; using R=array<int,4>; using W=array<int,6>; using Pt=array<int,2>; using Q=array<Pt,5>;
W wedge(const R&a,const R&b){W w{};int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)w[k++]=a[i]*b[j]-a[j]*b[i];return w;}
uint64_t key(W w){int g=0;for(int x:w)g=gcd(g,x);if(!g)return 0;for(int x:w)if(x){if(x<0)g=-g;break;}uint64_t u=0;for(int x:w){x/=g;assert(abs(x)<=50);u=(u<<7)|(x+64);}return u;}
Q project(const R&a,const R&b){int i=-1,j=-1,d=0;for(int p=0;p<4&&!d;p++)for(int q=p+1;q<4&&!d;q++){d=a[p]*b[q]-a[q]*b[p];if(d)i=p,j=q;}assert(d);Q out{};for(int t=0;t<4;t++){int z=0;for(int k=0;k<4;k++)if(k!=i&&k!=j)out[t+1][z++]=d*(k==t)-(a[k]*b[j]-a[j]*b[k])*(i==t)-(a[i]*b[k]-a[k]*b[i])*(j==t);}return out;}
vector<R> residuals(int k){vector<R> out;for(int a=-k;a<=k;a++)for(int b=-k;b<=k;b++)for(int c=-k;c<=k;c++)for(int d=-k;d<=k;d++){
 R r={a,b,c,d};int e=-a-b-c-d,m=max(0,e),g=abs(e),sgn=0;for(int x:r){m+=max(0,x);g=gcd(g,x);if(!sgn&&x)sgn=x;}
 if(m<=k&&g==1&&sgn>0)out.push_back(r);
 }return out;}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):5;assert(k>=3&&k<=5);string prefix=argc>2?argv[2]:"m4";auto Rv=residuals(k);unordered_map<uint64_t,pair<int,int>> M;for(int i=0;i<(int)Rv.size();i++)for(int j=i+1;j<(int)Rv.size();j++)if(auto w=key(wedge(Rv[i],Rv[j])))M.emplace(w,make_pair(i,j));
 cerr<<"k="<<k<<" directions="<<Rv.size()<<" planes="<<M.size()<<endl;vector<Q> Qs;int invalid=0;map<int,int> sizes;
 while(!M.empty()){
  auto it=M.begin();auto [i,j]=it->second;auto a=Rv[i],b=Rv[j];array<int,5>A{-accumulate(a.begin(),a.end(),0),a[0],a[1],a[2],a[3]},B{-accumulate(b.begin(),b.end(),0),b[0],b[1],b[2],b[3]};array<int,5> p{0,1,2,3,4};int sz=0;do{R u{},v{};for(int t=0;t<4;t++)u[t]=A[p[t+1]],v[t]=B[p[t+1]];sz+=M.erase(key(wedge(u,v)));}while(next_permutation(p.begin(),p.end()));
  Q q=project(a,b);set<Pt>S(q.begin(),q.end());if(S.size()==5){Qs.push_back(q);sizes[sz]++;}else invalid+=sz;
 }
 cerr<<"planar types="<<Qs.size()<<" invalid raw="<<invalid<<" orbit sizes ";for(auto [s,c]:sizes)cerr<<s<<":"<<c<<" ";cerr<<endl;
 ofstream pf(prefix+"_planar_k"+to_string(k)+".txt");for(auto q:Qs){for(auto x:q)pf<<x[0]<<" "<<x[1]<<" ";pf<<"\n";}
 unordered_set<uint32_t> scal;int maxspan=0;
 for(auto q:Qs)for(auto r:Rv){int a=0,b=0;for(int i=0;i<4;i++)a+=r[i]*q[i+1][0],b+=r[i]*q[i+1][1];if(!a&&!b)continue;array<int,5> p{};for(int i=0;i<5;i++)p[i]=a*q[i][1]-b*q[i][0];sort(p.begin(),p.end());if(unique(p.begin(),p.end())!=p.end())continue;int z=p[0],g=0;for(int &x:p){x-=z;g=gcd(g,x);}for(int&x:p)x/=g;array<int,5>rev{};for(int i=0;i<5;i++)rev[i]=p[4]-p[4-i];p=min(p,rev);assert(p[4]<=k*k*k&&p[4]<128);maxspan=max(maxspan,p[4]);uint32_t code=0;for(int i=1;i<5;i++)code=(code<<7)|p[i];scal.insert(code);}
 cerr<<"scalar types="<<scal.size()<<" maxspan="<<maxspan<<endl;ofstream sf(prefix+"_scalar_k"+to_string(k)+".txt");vector<uint32_t> sc(scal.begin(),scal.end());sort(sc.begin(),sc.end());for(auto u:sc){sf<<"0 ";for(int t=3;t>=0;t--)sf<<((u>>(7*t))&127)<<" ";sf<<"\n";}
 if(k==5){assert(Rv.size()==1290&&Qs.size()==3436&&invalid==2375&&scal.size()==207012&&maxspan==125);}
}
