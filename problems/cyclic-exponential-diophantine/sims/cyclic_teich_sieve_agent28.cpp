#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using U=uint64_t; using W=__uint128_t; using I=__int128_t;
constexpr unsigned MAXB=44999;
constexpr U Q=U(1)<<60;
struct Interval { U lo,hi; };
U ceildiv(W x,U y){return (U)(x/y + (x%y!=0));}
// All arguments of mulmod are strictly less than m<=MAXB^2<2^31.
U powmod(U a,U e,U m){U r=1%m; a%=m;while(e){if(e&1)r=r*a%m; e>>=1; if(e)a=a*a%m;}return r;}
// Unsigned wraparound computes modulo 2^64 exactly.
U pow64(U a,U e){U r=1;while(e){if(e&1)r*=a;e>>=1;if(e)a*=a;}return r;}
Interval twiceAtanh(U a,U b){
  assert(b && 3*a<=b);
  U zlo=(W(Q)*a)/b,zhi=ceildiv(W(Q)*a,b);
  U slo=W(zlo)*zlo/Q,shi=ceildiv(W(zhi)*zhi,Q);
  U p=zlo,h=zhi,L=0,H=0;
  for(U i=0;i<20;i++){
    L+=p/(2*i+1); H+=ceildiv(h,2*i+1);
    p=W(p)*slo/Q;h=ceildiv(W(h)*shi,Q);
  }
  // 2Q*(1/3)^41/((41)*(1-1/9)) < 1 (checked analytically).
  return {2*L,2*H+1};
}
std::vector<Interval> logs;
void initLogs(unsigned n){
  logs.resize(n+1); const auto log2=twiceAtanh(1,3);
  for(unsigned x=1;x<=n;x++){
    unsigned k=31-__builtin_clz(x); U base=U(1)<<k;
    auto t=twiceAtanh(x-base,x+base);
    W l=W(k)*log2.lo+t.lo,h=W(k)*log2.hi+t.hi;
    assert(h<=UINT64_MAX); logs[x]={(U)l,(U)h};
  }
}
struct Gap{I lo,hi;};
Gap gap(unsigned a,unsigned b,unsigned c){
  return {I(a)*logs[c].lo-I(b)*logs[a].hi,I(a)*logs[c].hi-I(b)*logs[a].lo};
}
struct Rule { unsigned p,q; U m; std::vector<unsigned> roots; };
std::vector<unsigned> spf(MAXB+1);
std::vector<Rule> rules(MAXB+1);
void initRules(){
  for(unsigned p=2;p<=MAXB;p++) if(!spf[p]){
    for(unsigned n=p;n<=MAXB;n+=p) if(!spf[n]) spf[n]=p;
    for(U q=p;q<=MAXB;q*=p){
      Rule &rule=rules[q];rule.p=p;rule.q=q;
      if(p==2){rule.m=4*q;rule.roots={1};continue;}
      rule.m=p*q;
      for(unsigned r=1;r<p;r++){
        U z=powmod(r,q,rule.m);
        assert(z%p==r && z!=0);
        if(z<=MAXB)rule.roots.push_back(z);
      }
      std::sort(rule.roots.begin(),rule.roots.end());
      assert(std::adjacent_find(rule.roots.begin(),rule.roots.end())==rule.roots.end());
    }
  }
}
std::vector<unsigned> factors(unsigned x){
  std::vector<unsigned> f;
  while(x>1){unsigned p=spf[x],q=1;do{q*=p;x/=p;}while(x%p==0);f.push_back(q);}
  return f;
}
bool allowed(unsigned x,unsigned q){
  auto &r=rules[q];
  return r.p==2? x%r.m==1:powmod(x,r.p-1,r.m)==1;
}
U count(unsigned b,const Rule &r){
  U s=0;for(U z:r.roots){if(z>=b)break;U l=(z==1?1:0);s+=(b-1-z)/r.m+1-l;}return s;
}
int main(){
  initRules();
  std::cerr<<"root tables ready\n";
  initLogs(40*MAXB); std::cerr<<"log tables ready\n";
  U raw=0,passed=0,near=0,primitive=0,plus=0,minus=0,bzero=0;
  std::array<U,6> bypar{};
  for(unsigned b=3;b<=MAXB;b++){
    auto f=factors(b);
    auto q=*std::min_element(f.begin(),f.end(),[&](unsigned x,unsigned y){return count(b,rules[x])<count(b,rules[y]);});
    const auto &r=rules[q]; U ct=0;
    for(U z:r.roots){if(z>=b)break;
      for(U c=z==1?z+r.m:z;c<b;c+=r.m){
        raw++;
        bool pass=true;for(unsigned q2:f) if(q2!=q && !allowed(c,q2)){pass=false;break;}
        if(!pass)continue;
        assert(c>=2 && std::gcd(U(b),c)==1);passed++;ct++;
        if(b%2==0)bypar[0]++;else if(c%2==0)bypar[1]++;else bypar[2]++;
        unsigned e=b-c; U den=1; for(unsigned j=0;j<std::min(e,4U);j++)den*=b;
        U T=ceildiv(2*W(Q),den);
        unsigned lo=c==2?2*b+1:b+1,hi=40*b;
        while(lo<hi){unsigned mid=lo+(hi-lo)/2; if(gap(mid,b,c).hi<=-I(T))lo=mid+1;else hi=mid;}
        for(unsigned a=lo;a<40*b;a++){
          auto g=gap(a,b,c);if(g.lo>=I(T))break;
          if(g.hi<=-I(T))continue;
          near++;
          bool cop=std::gcd(a,b)==1 && std::gcd(U(a),c)==1;
          U X=pow64(c,a)-pow64(a,b),Y=pow64(b,c);
          bool pos=X==Y,neg=X==U(0)-Y;
          std::cout<<"near "<<a<<" "<<b<<" "<<c<<" cop="<<cop<<" plus="<<pos<<" minus="<<neg<<"\n";
          if(cop){primitive++;if(pos)plus++;if(neg)minus++;}
        }
      }
    }
    if(!ct)bzero++;
  }
  std::cout<<"bound="<<MAXB<<" raw="<<raw<<" passed="<<passed<<" middleEven="<<bypar[0]<<" smallerEven="<<bypar[1]<<" largerEven="<<bypar[2]<<" bzero="<<bzero<<" near="<<near<<" primitive="<<primitive<<" plus="<<plus<<" minus="<<minus<<"\n";
  return (plus||minus)?1:0;
}
