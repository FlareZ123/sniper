#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=__uint128_t;
cpp_int ipow(cpp_int x,int n){cpp_int r=1;while(n-- >0)r*=x;return r;}
bool prime(int x){if(x<2)return false;for(int d=2;1LL*d*d<=x;++d)if(x%d==0)return false;return true;}
int powmod(int x,int n,int p){int r=1;for(;n;n>>=1,x=1LL*x*x%p)if(n&1)r=1LL*r*x%p;return r;}
int generator(int t,int p){for(int g=2;g<p;++g){if(powmod(g,t,p)!=1)continue;bool ok=true;for(int d=1;d<t;++d)if(powmod(g,d,p)==1){ok=false;break;}if(ok)return g;}abort();}
struct Hash { size_t operator()(U k)const {uint64_t x=(uint64_t)k ^ ((uint64_t)(k>>64)*0x9e3779b97f4a7c15ULL);x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);} };
struct Entry {uint32_t mask; int last;};
bool primitive(uint64_t mask,int t){uint64_t all=(1ULL<<t)-1;for(int d=1;d<t;++d)if(t%d==0 && (((mask<<d)|(mask>>(t-d)))&all)==mask)return false;return true;}
struct Count{uint64_t any=0,prim=0,witness=0;};
Count check(int t,int h,int p){int g=generator(t,p),l=t/2,r=t-l;vector<vector<int>> w(t,vector<int>(h));for(int i=0;i<t;i++)for(int j=0;j<h;j++)w[i][j]=powmod(g,i*(j+1),p);
 U lim=1;for(int j=0;j<h-1;++j){assert(lim<=~U(0)/unsigned(p));lim*=p;}
 auto key=[&](const vector<int>&s,bool neg){U k=0;for(int j=0;j<h-1;j++)k=k*p+(neg&&s[j]?p-s[j]:s[j]);return k;};
 auto walk=[&](int offset,int n,auto visit){vector<int>s(h,0);uint32_t prev=0;for(uint32_t i=0;i<(1u<<n);++i){uint32_t z=i^(i>>1);if(i){int bit=__builtin_ctz(z^prev),sign=(z>>bit&1)?1:-1;for(int j=0;j<h;j++){int a=s[j]+sign*w[offset+bit][j];if(a<0)a+=p;if(a>=p)a-=p;s[j]=a;}}visit(z,s);prev=z;}};
 unordered_multimap<U,Entry,Hash> table;table.reserve(1u<<l);walk(0,l,[&](uint32_t mask,const vector<int>&s){table.emplace(key(s,false),Entry{mask,s[h-1]});});
 Count out;walk(l,r,[&](uint32_t mask,const vector<int>&s){auto [it,end]=table.equal_range(key(s,true));for(;it!=end;++it){if((it->second.last+s[h-1])%p==0)continue;out.any++;uint64_t M=(uint64_t(mask)<<l)|it->second.mask;if(primitive(M,t)){if(!out.prim)out.witness=M;out.prim++;}}});return out;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):6,hi=argc>2?atoi(argv[2]):34;bool a9=argc>3&&string(argv[3])=="a9";assert(lo>=6&&hi<=38);for(int t=lo;t<=hi;t++)for(int h=1;4*h<t;h++){if(5*h<=t)continue;if(a9&&9*h>2*t+1)continue;int d=gcd(t,h),q=t/d,a=h/d,ph=0,m=0;for(int j=1;j<q;j++)if(gcd(j,q)==1){ph++;if(j<a)m++;}assert(m>0);cpp_int rhs=ipow(t,2*ph),den=ipow(4*ph,ph);int P=1;while(ipow(P+1,2*m)*den<=rhs)++P;int primes=0,hits=0;uint64_t any=0,prim=0;for(int p=t+1;p<=P;p+=t){if(a9&&9*h>2*t&&p!=t+1)continue;if(!prime(p))continue;primes++;auto c=check(t,h,p);any+=c.any;prim+=c.prim;if(c.any){hits++;cout<<"HIT t="<<t<<" h="<<h<<" p="<<p<<" any="<<c.any<<" primitive="<<c.prim<<" mask="<<c.witness<<endl;}}
 cout<<"DONE t="<<t<<" h="<<h<<" q="<<q<<" m="<<m<<" phi="<<ph<<" P="<<P<<" primes="<<primes<<" hits="<<hits<<" any="<<any<<" primitive="<<prim<<endl;}}
