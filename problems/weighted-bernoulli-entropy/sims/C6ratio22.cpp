// Exact directed fixed-point certificate; C++17, GNU/Clang __uint128_t.
#include <array>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <cstdlib>
using U=uint64_t; using W=__uint128_t;
constexpr unsigned D=512;
constexpr U S=U(1)<<56;
using Vec=std::array<U,6>; using Counts=std::array<unsigned,5>;
struct Box { Vec l{},u{}; };
struct Check {
 unsigned lo,hi; Counts c{}; U proper=0,full=0,skipped=0,fail=0,tests=0; U nodes=0;
 Box step(const Box& b,unsigned a) const {
  Box r;
  for(unsigned z=0;z<6;++z){unsigned j=(z+6-a)%6;
   W lower=((W)(D-hi)*b.l[z]+(W)lo*b.l[j])/D;
   W upper=((W)(D-lo)*b.u[z]+(W)hi*b.u[j]+D-1)/D;
   if(lower>upper||upper>2*(W)S)std::abort();
   r.l[z]=(U)lower;r.u[z]=(U)upper;
  }return r;
 }
 void visit(const Box& b,unsigned k,unsigned last,unsigned g){
  ++nodes;
  if(k==31){
   if(g==1 && 31-c[2]<3){++skipped;return;}
   if(g==1)++full;else ++proper;
   bool bad=false;
   for(unsigned a=g;a<6;a+=g)for(unsigned z=0;z<6;++z){
    ++tests; unsigned j=(z+6-a)%6;
    bool ok=g==1 ? (W)(D-hi)*(D-hi)*b.l[z]>=(W)2*hi*hi*b.u[j] : (W)(D-hi)*b.l[z]>=(W)2*hi*b.u[j];
    if(!ok){bad=true;}
   }
   if(bad){++fail;if(fail<=10){printf("FAIL [%u,%u]/%u:",lo,hi,D);for(auto x:c)printf(" %u",x);puts("");}}
   return;
  }
  for(unsigned a=last;a<=5;++a){++c[a-1];visit(step(b,a),k+1,a,std::gcd(g,a));--c[a-1];}
 }
};
int main(){U f=0,h=0,s=0,tests=0,nodes=0;
 for(unsigned i=D/16;i<D/4;++i){Check C{i,i+1};Box b;b.l[0]=b.u[0]=S;C.visit(b,0,1,6);
  if(C.full+C.proper+C.skipped!=52360||C.nodes!=376992||C.skipped!=14||C.proper!=33||C.full!=52313||C.fail){printf("invalid box %u: full=%llu proper=%llu skipped=%llu fail=%llu nodes=%llu\n",i,(unsigned long long)C.full,(unsigned long long)C.proper,(unsigned long long)C.skipped,(unsigned long long)C.fail,(unsigned long long)C.nodes);return 1;}
  f+=C.full;h+=C.proper;s+=C.skipped;tests+=C.tests;nodes+=C.nodes;
 }
 printf("PASS intervals=%u full=%llu proper=%llu skipped=%llu inequalities=%llu nodes=%llu\n",D/4-D/16,(unsigned long long)f,(unsigned long long)h,(unsigned long long)s,(unsigned long long)tests,(unsigned long long)nodes);
}
