// Exact local torsion sieve for Mandal-Mohan Conjecture 1.9.
// Usage: ./fib_local B [first_odd_n|stats]. Assertions must be enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;using U=uint64_t;using W=__uint128_t;
U modmul(U a,U b,U m){return W(a)*b%m;}
U powmod(U a,U n,U p){U b=1;for(;n;n>>=1,a=modmul(a,a,p))if(n&1)b=modmul(a,b,p);return b;}
U tonelli(U a,U p){
 assert(powmod(a,(p-1)/2,p)==1);if(p%4==3)return powmod(a,(p+1)/4,p);
 U q=p-1,s=0;while(!(q&1))q>>=1,s++;
 U z=2;while(powmod(z,(p-1)/2,p)!=p-1)z++;
 U c=powmod(z,q,p),x=powmod(a,(q+1)/2,p),t=powmod(a,q,p),m=s;
 while(t!=1){U i=1,b=modmul(t,t,p);while(b!=1){b=modmul(b,b,p);i++;}assert(i<m);
  b=powmod(c,U(1)<<(m-i-1),p);x=modmul(x,b,p);c=modmul(b,b,p);t=modmul(t,c,p);m=i;}
 return x;
}
struct R{U a,b;bool operator==(const R&y)const{return a==y.a&&b==y.b;}}; // a+b alpha, alpha^2=alpha+1
R mul(R x,R y,U p){U ac=modmul(x.a,y.a,p),bd=modmul(x.b,y.b,p);return {(ac+bd)%p,(modmul(x.a,y.b,p)+modmul(x.b,y.a,p)+bd)%p};}
R powR(R a,U n,U p){R b{1,0};for(;n;n>>=1,a=mul(a,a,p))if(n&1)b=mul(a,b,p);return b;}
U key(R x,U p){return x.a*p+x.b;}
vector<int> primes,spf;
vector<int> factors(U n){vector<int>v;while(n>1){int q=spf[n];assert(q>1);v.push_back(q);while(n%q==0)n/=q;}return v;}
struct Local{U t=1;vector<U> r,r2;bool least=false;};
Local local(U p,const vector<Local>&L){
 Local out;if(p==2||p==5||p==17||powmod(17%p,(p-1)/2,p)!=1)return out;
 int chi=powmod(5%p,(p-1)/2,p)==1?1:-1;U t=p-chi;
 R alpha{0,1},g=powR(alpha,6,p);
 for(U q:factors(t))while(t%q==0&&powR(g,t/q,p)==R{1,0})t/=q;
 assert((powR(g,t,p)==R{1,0}));out.t=t;
 U root=tonelli(17%p,p),inv2=(p+1)/2;assert(modmul(root,root,p)==17%p);
 R targets[2];for(int i=0;i<2;i++){U s=i?p-root:root;R gamma{modmul((9+p-s)%p,inv2,p),s};targets[i]=mul(gamma,R{p-1,1},p);assert((mul(targets[i],alpha,p)==gamma));}
 U m=sqrt((long double)t)+1;unordered_map<U,U> baby;baby.reserve(2*m);
 R x{1,0};for(U i=0;i<m&&i<t;i++){baby.emplace(key(x,p),i);x=mul(x,g,p);}
 R step=powR(g,(t-m%t)%t,p);
 for(int branch=0;branch<2;branch++){
  auto h=targets[branch];
  for(U j=0;j<=t/m;j++){
   auto it=baby.find(key(h,p));if(it!=baby.end()){
    U r=(j*m+it->second)%t;assert(powR(g,r,p)==targets[branch]);
    R tr=powR(alpha,6*r+1,p);assert((2*tr.a+tr.b)%p==9%p);
    bool good=true;for(int q:factors(gcd(r,t)))if(L[q].r.empty()){good=false;break;}
    if(good){
     out.r.push_back(r);if(gcd(r,t)==1)out.least=true;
     U s=branch?p-root:root,M=p*p;int64_t z=(17-int64_t(s*s))/int64_t(p);z%=int64_t(p);if(z<0)z+=p;
     U u=modmul(z,powmod((2*s)%p,p-2,p),p),S=s+p*u;assert(modmul(S,S,M)==17%M);
     R gamma2{modmul((9+M-S)%M,(M+1)/2,M),S};
     R h2=mul(gamma2,R{M-1,1},M);
     if(powR(h2,t,M)==R{1,0}){out.r2.push_back(r);printf("lift2 p %llu t %llu r %llu\n",(unsigned long long)p,(unsigned long long)t,(unsigned long long)r);}
    }
    break;
   }
   h=mul(h,step,p);
  }
 }
 sort(out.r.begin(),out.r.end());out.r.erase(unique(out.r.begin(),out.r.end()),out.r.end());return out;
}
pair<U,U> fib(U n,U m){if(!n)return {0,1};auto[a,b]=fib(n>>1,m);U c=modmul(a,(W(2)*b+m-a)%m,m),d=(W(modmul(a,a,m))+modmul(b,b,m))%m;return n&1?pair<U,U>{d,(W(c)+d)%m}:pair<U,U>{c,d};}
U luc(U n,U m){auto[a,b]=fib(n,m);return (W(2)*b+m-a)%m;}
int main(int argc,char**argv){
 U B=argc>1?strtoull(argv[1],0,10):10000000000ULL;
 assert(B<=99999900000000ULL);
 int P=sqrt((long double)B)+2;assert(P<10000000&&U(P)*P>B);
 spf.resize(P+3);
 for(int i=2;i<(int)spf.size();i++){if(!spf[i])spf[i]=i,primes.push_back(i);for(int p:primes){if(p>spf[i]||1LL*p*i>=(int)spf.size())break;spf[p*i]=p;}}
 vector<Local>L(P+3);int raw=0,allow=0,least=0,lift=0,pc=0;
 for(int p:primes){
  if(p>P)break;pc++;
  raw+=p!=2&&p!=5&&p!=17&&powmod(17%p,(p-1)/2,p)==1;
  L[p]=local(p,L);allow+=!L[p].r.empty();least+=L[p].least;lift+=!L[p].r2.empty();
  if(L[p].least&&p<1000){printf("least p %d t %llu r",p,(unsigned long long)L[p].t);for(U r:L[p].r)if(gcd(r,L[p].t)==1)printf(" %llu",(unsigned long long)r);puts("");}
 }
 printf("P %d primes %d split17 %d allowed %d least %d lift2 %d\n",P,pc,raw,allow,least,lift);fflush(stdout);
 if(argc>2&&string(argv[2])=="stats")return 0;
 // Segmented smallest-prime-factor sieve; mark all odd composites, retaining the least prime.
 const U SZ=1ULL<<23;U first=argc>2?strtoull(argv[2],0,10):3;if(first%2==0)first++;assert(first>=3);
 vector<uint32_t>small(SZ);U tested=0,one=0,two=0;
 for(U start=first;start<=B;start+=2*SZ){
  U len=min(SZ,(B-start)/2+1),end=start+2*(len-1);fill(small.begin(),small.begin()+len,0);
  for(int p:primes){if(p==2)continue;if(U(p)*p>end)break;U k=max(U(p)*p,((start+p-1)/p)*p);if(!(k&1))k+=p;for(U i=(k-start)/2;i<len;i+=p){if(!small[i])small[i]=p;}}
  for(U i=0;i<len;i++){
   U p=small[i];if(!p||!L[p].least)continue;
   U n=start+2*i,t=L[p].t,r=n%t;if(gcd(r,t)!=1)continue;
   bool a=false,b=false;for(U v:L[p].r){a|=v==r;b|=(t-v)%t==r;}
   if(n%(p*p)==0){bool aa=false,bb=false;for(U v:L[p].r2){aa|=v==r;bb|=(t-v)%t==r;}a&=aa;b&=bb;}
   if(!a&&!b)continue;tested++;U m=20*n;
   if(a){one++;if(luc(6*n+1,m)==9){printf("S1 %llu least %llu\n",(unsigned long long)n,(unsigned long long)p);fflush(stdout);}}
   if(b){two++;if(luc(6*n-1,m)==m-9){printf("S2 %llu least %llu\n",(unsigned long long)n,(unsigned long long)p);fflush(stdout);}}
  }
  if((start-first)/(2*SZ)%64==0){printf("through %llu tested %llu S1tested %llu S2tested %llu\n",(unsigned long long)end,(unsigned long long)tested,(unsigned long long)one,(unsigned long long)two);fflush(stdout);}
 }
 printf("FINISHED B=%llu tested=%llu S1tested=%llu S2tested=%llu\n",(unsigned long long)B,(unsigned long long)tested,(unsigned long long)one,(unsigned long long)two);
}
