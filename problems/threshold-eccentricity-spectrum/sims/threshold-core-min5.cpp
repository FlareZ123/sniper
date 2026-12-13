// Exact all-t exclusion for connected threshold cores through q=24.
// Signed 128-bit coefficient bounds proved in the report.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using I=__int128_t;constexpr int MAX=26;
struct Poly{std::array<I,MAX+1> p{},q{};uint32_t bits=0;};
Poly step(const Poly&a,int n,int w){Poly b;b.bits=a.bits|(uint32_t(w==2)<<(n-1));for(int i=0;i<=n;++i){b.p[i+1]+=a.p[i];b.q[i]+=a.p[i];}for(int i=0;i<n;++i){b.p[i]-=w*w*a.q[i];b.q[i]+=2*w*a.q[i];b.q[i+1]+=a.q[i];}return b;}
using Key=std::pair<int,int>;
struct Small{uint32_t bits;};
std::map<Key,std::vector<Small>> groups;int N;
void rec(int n,int e,int tr,int ones,uint32_t bits){if(n==N-1){e+=n;tr+=e-n;bits|=1u<<(n-1);groups[{e,tr}].push_back({bits});return;}rec(n+1,e,tr,ones,bits);rec(n+1,e+n,tr+e,ones+1,bits|(1u<<(n-1)));}
Poly calc(uint32_t bits){Poly a;a.p[1]=1;a.q[0]=1;for(int n=1;n<N;++n)a=step(a,n,((bits>>(n-1))&1u)?2:0);return a;}
void print(I a){if(a<0){std::cout<<'-';a=-a;}if(a>=10)print(a/10);std::cout<<char('0'+a%10);}
int main(int argc,char**argv){int maxn=argc>1?std::atoi(argv[1]):23;if(maxn<2||maxn>24)return 2;for(N=2;N<=maxn;++N){groups.clear();rec(1,0,0,0,0);uint64_t pairs=0,cand=0;for(auto& [key,vs]:groups){if(vs.size()<2)continue;std::vector<Poly> ps;ps.reserve(vs.size());for(auto v:vs)ps.push_back(calc(v.bits));for(size_t i=1;i<ps.size();++i)for(size_t j=0;j<i;++j){++pairs;auto&a=ps[i];auto&b=ps[j];I t=0;bool ok=true,determ=false;for(int k=N;k>=0;--k){I dp=a.p[k]-b.p[k];I dq=a.q[k]-b.q[k];I x=dp+(k?a.p[k-1]-b.p[k-1]:0),y=dp+dq;if(!y){if(x){ok=false;break;}continue;}if(!determ){if(!x||x%y||x/y<=0){ok=false;break;}t=x/y;determ=true;++cand;}else if(x%y||x/y!=t){ok=false;break;}}
if(ok){std::cout<<"COLLISION "<<N<<" "<<a.bits<<" "<<b.bits<<" t=";print(t);std::cout<<" determined="<<determ<<std::endl;return 1;}}}
std::cout<<N<<" groups="<<groups.size()<<" pairs="<<pairs<<" candidates="<<cand<<std::endl;}}
