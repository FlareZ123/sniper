#include <cstdio>
#include <vector>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cassert>
#include <cstdlib>
using namespace std;
using U=uint64_t;
const unsigned R=43, H=610, UMAX=5767168;
vector<unsigned> lpf,primes;
struct Counts {U moduli=0,pairs=0,nonunit=0,small=0,smooth=0,extra=0,full=0,fail=0;};
bool eliminate(unsigned u,unsigned p,Counts &C){
 if(u%p==0){++C.nonunit;return true;}
 unsigned x=p;
 do{
  if(x<p){++C.small;return true;}
  for(unsigned k=0;k<4;k++)if(lpf[x+k*u]<p){++C.smooth;return true;}
  x+=x;if(x>=u)x-=u;
 }while(x!=p);
 for(unsigned m=3;U(m)*p<=U(4)*u;m+=2){
  if(gcd(m,u)!=1)continue;
  x=U(m)*p%u;unsigned start=x;
  do{
   if(x<p){++C.extra;return true;}
   for(unsigned k=0;k<4;k++)if(lpf[x+k*u]<p){++C.extra;return true;}
   x+=x;if(x>=u)x-=u;
  }while(x!=start);
 }
 for(unsigned r=1;r<p;r+=2){
  if(gcd(r,u)!=1)continue;
  x=r;
  do{
   for(unsigned k=0;k<4;k++)if((x+k*u)%p==0){++C.full;return true;}
   x+=x;if(x>=u)x-=u;
  }while(x!=r);
 }
 ++C.fail;if(C.fail<=20)printf("FAIL u=%u p=%u\n",u,p),fflush(stdout);return false;
}
unsigned log2floor(unsigned n){assert(n);return 31-__builtin_clz(n);}
int main(int argc,char**argv){
 unsigned jlo=argc>1?atoi(argv[1]):5,jhi=argc>2?atoi(argv[2]):18;
 lpf.resize(4*UMAX+1);lpf[1]=1;
 for(unsigned p=2;p<lpf.size();p++)if(!lpf[p]){
  if(p<=(1u<<21))primes.push_back(p);
  for(unsigned n=p;n<lpf.size();n+=p)lpf[n]=p;
 }
 U total=0,fail=0;
 for(unsigned J=jlo;J<=jhi;J++){
  unsigned A=1u<<J,plo=4*A+1,phi=8*A-1,base=4+2*J;
  if(base+3>R)continue;
  vector<unsigned>P;for(unsigned a:primes)if(a>=3&&a<=A&&3*a<=2*H)P.push_back(a);
  Counts C;
  for(unsigned m=3;m<=P.size()&&base+m<=R;m++){
   unsigned E=R-base-m,low=P[m-1],high=(m<P.size()?P[m]:0);
   vector<unsigned>ex;U F=1;
   U uhi=(U(H)*phi-1)/6;
   if(high)uhi=min(uhi,(U(high)*phi-1)/4);
   U ulo=max(U(2)*plo+1,(U(low)*plo+3)/4);
   assert(uhi<=UMAX);
   for(unsigned i=0;i<m;i++){
    unsigned a=P[i],v=(a==3?2:3)+log2floor(A/a)-1;
    ex.push_back(v);
    if(a==3||v>E){if(F>uhi/a){F=uhi+1;break;}F*=a;}
   }
   if(F>uhi)continue;
   U start=(ulo+F-1)/F;if(!(start&1))++start;
   for(U uu=start*F;uu<=uhi;uu+=2*F){
    unsigned u=uu;if(u<=49999)continue;
    unsigned exsum=0;for(unsigned i=0;i<m;i++)if(u%P[i])exsum+=ex[i];if(exsum>E)continue;
    unsigned l=max(plo,unsigned(U(6)*u/H+1)),h=min(phi,(u-1)/2);
    h=min(h,unsigned(U(4)*u/low));if(high)l=max(l,unsigned(U(4)*u/high+1));
    if(l>h)continue;
    ++C.moduli;
    auto it=lower_bound(primes.begin(),primes.end(),l),end=upper_bound(it,primes.end(),h);
    for(;it!=end;++it){++C.pairs;eliminate(u,*it,C);}
   }
  }
  printf("J=%u moduli=%llu pairs=%llu nonunit=%llu small=%llu smooth=%llu extra=%llu full=%llu fail=%llu\n",J,(unsigned long long)C.moduli,(unsigned long long)C.pairs,(unsigned long long)C.nonunit,(unsigned long long)C.small,(unsigned long long)C.smooth,(unsigned long long)C.extra,(unsigned long long)C.full,(unsigned long long)C.fail);fflush(stdout);
  total+=C.pairs;fail+=C.fail;
 }
 printf("TOTAL %llu FAIL %llu\n",(unsigned long long)total,(unsigned long long)fail);return fail!=0;
}
