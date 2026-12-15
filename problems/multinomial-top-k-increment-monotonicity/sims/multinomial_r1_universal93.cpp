#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <boost/rational.hpp>
using I=__int128_t;
using Z=boost::multiprecision::cpp_int;
using R=boost::rational<Z>;
const int N=120;
I C[N][N]; Z fact[N];
std::string str(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;std::string r;while(x){r.push_back('0'+x%10);x/=10;}if(neg)r.push_back('-');std::reverse(r.begin(),r.end());return r;}
void req(bool p,const char *s){if(!p)throw std::runtime_error(s);}
using Part=std::vector<int>;
struct Eval {
  std::array<int,N> h{};
  std::vector<std::pair<int,int>> g;
  std::vector<int> suffix;
  int degree, high;
  Eval(const Part &p){degree=std::accumulate(p.begin(),p.end(),0);high=p.front();for(int e:p)h[e]++;for(int e=high;e>=1;--e)if(h[e])g.emplace_back(e,h[e]);suffix.resize(g.size()+1);}
  int amark() const {
    int a=high;while(a>0 && !h[a])--a;
    if(a<3||h[a]>=3)return 0;
    if(h[a]==2)return 2*a;
    int b=a-1;while(b>0 && !h[b])--b;
    if(b<2)return 0;
    return a+(b>=3&&h[b]==1?b:0);
  }
  I chooseones(size_t j,int need){
    if(need<0||need>suffix[j])return 0;
    if(j==g.size())return need==0?amark():0;
    auto [e,m]=g[j];
    int lo=std::max(0,need-suffix[j+1]),hi=std::min(m,need);
    I power=1,total=0;for(int k=0;k<lo;k++)power*=e;
    for(int k=lo;k<=hi;++k){h[e]-=k;h[e-1]+=k;I v=chooseones(j+1,need-k);h[e]+=k;h[e-1]-=k;total+=C[m][k]*power*v;power*=e;}
    return total;
  }
  void setsuffix(){suffix.back()=0;for(int i=(int)g.size()-1;i>=0;--i)suffix[i]=suffix[i+1]+g[i].second;}
  I low(int q,bool B){
    setsuffix();I ans=chooseones(0,q)*(B?q:1);
    for(size_t j=0;j<g.size();++j){auto [e,m]=g[j];if(e<2)continue;
      --g[j].second;--h[e];setsuffix();
      for(int r=2;r<=std::min(e,q);++r){if(q-r>suffix[0]||(B&&q==r))continue;h[e-r]++;ans+=I(m)*C[e][r]*(B?q-r:1)*chooseones(0,q-r);h[e-r]--;}
      ++h[e];++g[j].second;
    }
    return ans;
  }
};
I coeff(const Part &p,int t,bool B){Eval e(p);int q=t+int(B);return e.low(q,B)-e.low(q+1,B);}
Z denom(const Part &p){Z z=1;for(int x:p)z*=fact[x];for(size_t i=0;i<p.size();){size_t j=i+1;while(j<p.size()&&p[j]==p[i])++j;z*=fact[j-i];i=j;}return z;}
R mass(I x,const Part &p){return R(Z(str(x)),denom(p));}
void printp(const Part&p){for(int x:p)std::cerr<<x<<",";}
struct Stats {uint64_t total=0,pos=0,neg=0,zero=0,bad=0;int maxsupp=0,negmax=0;std::map<Part,R> used;};
void visit(const Part &p,int t,bool B,Stats &s){
  ++s.total;I f=coeff(p,t,B);
  if(!f){++s.zero;return;}
  s.maxsupp=std::max(s.maxsupp,(int)p.size());
  if(f>0){++s.pos;return;}
  ++s.neg;s.negmax=std::max(s.negmax,(int)p.size());
  if(p.size()<3||p[1]!=p[2]||p[2]<2){++s.bad;if(s.bad<=8){std::cerr<<"PATTERN ";printp(p);std::cerr<<" "<<str(f)<<"\n";}return;}
  Part m=p;++m[1];--m[2];std::sort(m.begin(),m.end(),std::greater<int>());req(m.size()==p.size()&&m.back()>0,"support");
  R a=mass(-f,p);auto it=s.used.find(m);if(it==s.used.end())s.used.emplace(m,a);else it->second+=a;
}
void parts(int rem,int cap,Part&p,int t,bool B,Stats&s,int maxsupp){if(rem==0){visit(p,t,B,s);return;}int left=maxsupp-int(p.size());if(left<=0||rem>left*cap)return;int lo=(rem+left-1)/left;if(p.empty())lo=std::max(lo,t+int(B)-maxsupp+1);for(int k=std::min(rem,cap);k>=lo;--k){p.push_back(k);parts(rem-k,k,p,t,B,s,maxsupp);p.pop_back();}}
int main(int argc,char**argv){
  for(int n=0;n<N;++n){C[n][0]=C[n][n]=1;for(int k=1;k<n;++k)C[n][k]=C[n-1][k-1]+C[n-1][k];fact[n]=n?fact[n-1]*n:Z(1);}
  if(argc<2||argc>4)return 2;
  int lo=std::stoi(argv[1]),hi=argc>=3?std::stoi(argv[2]):lo;req(lo>=4&&hi>=lo&&hi<=57,"range");int maxsupp=argc>=4?std::stoi(argv[3]):N;req(maxsupp>=2&&maxsupp<=N,"support limit");
  bool all=true;
  for(int t=lo;t<=hi;++t)for(bool B:{false,true}){auto start=std::chrono::steady_clock::now();int d=2*t+2+int(B);Part p;Stats s;req(Z(str(C[d][t+int(B)]))*Z(t+1)*Z(t+2)<(Z(1)<<126),"signed bound");parts(d,d,p,t,B,s,maxsupp);uint64_t failures=s.bad;for(auto &[m,a]:s.used){I f=coeff(m,t,B);if(f<=0||mass(f,m)<a){++failures;if(failures<=8){std::cerr<<"BUDGET ";printp(m);std::cerr<<" f="<<str(f)<<"\n";}}}all&=failures==0;std::cout<<t<<","<<(B?"AB":"AD")<<","<<maxsupp<<","<<s.total<<","<<s.pos<<","<<s.neg<<","<<s.zero<<","<<s.used.size()<<","<<s.negmax<<","<<failures<<","<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;}
  return all?0:1;
}
