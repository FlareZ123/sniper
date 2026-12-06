// Historical implementation: the original subtree recursion used break rather than continue.
// This corrected loop is not the basis of the old log. Use forest_weighted_centroid_agent32.cpp
// and its corrected weighted-centroid certificate for the complete three-case result.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <omp.h>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using I=int64_t;
#ifdef BIGFIELD
const I P=(1LL<<61)-45;
I mod(I a){if(a<0)a+=P;else if(a>=P)a-=P;return a;}
I mul(I a,I b){using U=unsigned __int128;const U mask=(U(1)<<61)-1;U x=U(a)*b;x=(x&mask)+45*(x>>61);x=(x&mask)+45*(x>>61);I y=(I)x;return y>=P?y-P:y;}
#else
const I P=1000000007;
I mod(I a){if(a<0)a+=P;else if(a>=P)a-=P;return a;}
I mul(I a,I b){return a*b%P;}
#endif
I pw(I a,I n){if(n<0){a=pw(a,P-2);n=-n;} I b=1;while(n){if(n&1)b=mul(b,a);a=mul(a,a);n>>=1;}return b;}
using Poly=vector<pair<int,I>>;
struct Eval{
 int m,r,lim;I t;vector<I> z,iv;vector<vector<Poly>> messages;vector<vector<int>> exponents;
 Eval(int m_,int r_,I t_):m(m_),r(r_),lim(m*(m+1)*(r+1)),t(t_),z(2*lim+1),iv(2*lim+1),messages(m/2+1),exponents(m/2+1){for(int e=-lim;e<=lim;e++){z[e+lim]=pw(t,e);if(e){assert(z[e+lim]!=1);iv[e+lim]=pw(mod(1-z[e+lim]),P-2);assert(mul(mod(1-z[e+lim]),iv[e+lim])==1);}}}
 Poly product(const Poly&a,const Poly&b){if(a.empty()||b.empty())return {};I tmp[4097];int lo=a.front().first+b.front().first,hi=a.back().first+b.back().first;assert(hi-lo+1<=4097&&abs(lo)<=lim&&abs(hi)<=lim);fill(tmp,tmp+hi-lo+1,0);for(auto [k,c]:a)for(auto [j,x]:b){int h=k+j;tmp[h-lo]=mod(tmp[h-lo]+mul(c,x));}Poly out;for(int e=lo;e<=hi;e++)if(tmp[e-lo])out.push_back({e,tmp[e-lo]});return out;}
 template<class F> void enumerate(int left,int size,int ix,int maxsize,const Poly& a,F& f){if(left==0){f(a);return;}for(int s=size;s<=min(left,maxsize);s++){if(left>s&&left-s<s)continue;for(int j=s==size?ix:0;j<(int)messages[s].size();j++)enumerate(left-s,s,j,maxsize,product(a,messages[s][j]),f);}}
 void make(int s){set<Poly> out;auto f=[&](const Poly& a){
  Poly pref,tail;I c0=0;for(auto [e,c]:a){assert(e&&e-m*r);I x=mul(c,iv[e+lim]);c0=mod(c0+x);I y=mod(-mul(x,z[e+lim]));if(y)pref.push_back({e-m*r,y});I w=mul(c,iv[e-m*r+lim]);if(w)tail.push_back({e-m*r,w});}if(c0)pref.push_back({-m*r,c0});sort(pref.begin(),pref.end());out.insert(pref);out.insert(tail);
 };enumerate(s-1,1,0,s-1,{{1+m*r,1}},f);messages[s].assign(out.begin(),out.end());set<int> es;for(auto& x:messages[s])for(auto[e,c]:x)es.insert(e);exponents[s].assign(es.begin(),es.end());cerr<<"subtree size "<<s<<" messages "<<messages[s].size()<<"\n";}
 I eval(const Poly&a){I res=0;for(auto[e,c]:a){assert(e&&abs(e)<=lim);res=mod(res+mul(c,iv[e+lim]));}return res;}
 struct Stats{uint64_t count=0,zeros=0;I checksum=0;};
 struct Job{int left,size,ix;Poly a;};
 vector<Job> jobs;
 void split(int left,int size,int ix,const Poly&a){if(left<=m/2+2){jobs.push_back({left,size,ix,a});return;}for(int s=size;s<=min(left/2,m/2);s++)for(int j=s==size?ix:0;j<(int)messages[s].size();j++)split(left-s,s,j,product(a,messages[s][j]));}
 void run(){split(m-1,1,0,{{1+m*r,1}});cerr<<"jobs "<<jobs.size()<<"\n";vector<Stats> out(jobs.size());
 #pragma omp parallel for schedule(dynamic,1)
 for(int j=0;j<(int)jobs.size();j++){auto& x=jobs[j];root(x.left,x.size,x.ix,x.a,out[j]);}
 for(auto& x:out){count+=x.count;zeros+=x.zeros;checksum=mod(checksum+x.checksum);}}
 uint64_t count=0,zeros=0;I checksum=0;
 void root(int left,int size,int ix,const Poly&a,Stats& st){if(left==0){I val=eval(a);st.count++;st.checksum=mod(st.checksum+val);if(!val)st.zeros++;return;}
 if(left<=m/2&&left>=size){int j0=left==size?ix:0;
  int lo=lim,hi=-lim;for(auto[e,c]:a){lo=min(lo,e);hi=max(hi,e);}int emin=-lim-lo,emax=lim-hi;
  vector<I> coeff(emax-emin+1);for(int e:exponents[left]){assert(e>=emin&&e<=emax);I v=0;for(auto[k,c]:a){assert(e+k!=0);v=mod(v+mul(c,iv[e+k+lim]));}coeff[e-emin]=v;}
  for(int j=j0;j<(int)messages[left].size();j++){I val=0;for(auto[e,c]:messages[left][j]){assert(e>=emin&&e<=emax);val=mod(val+mul(c,coeff[e-emin]));}st.count++;st.checksum=mod(st.checksum+val);if(!val)st.zeros++;}
 }
 for(int s=size;s<=min(left/2,m/2);s++)for(int j=s==size?ix:0;j<(int)messages[s].size();j++)root(left-s,s,j,product(a,messages[s][j]),st);
 }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):16;int q=argc>2?atoi(argv[2]):3;I t=argc>3?atoll(argv[3]):314855708;int r=argc>4?atoi(argv[4]):1;assert(m>=2&&mul(pw(t,m),q)==1&&mul(t,pw(t,P-2))==1);int p=2;while(q%p)p++;int f=0,qq=q;while(qq%p==0){qq/=p;f++;}assert(qq==1);int g=gcd(m,f);assert(mul(pw(p,f/g),pw(t,m/g))==1);Eval E(m,r,t);for(int s=1;s<=m/2;s++)E.make(s);E.run();cout<<"m="<<m<<" q="<<q<<" rank="<<r+1<<" t="<<t<<" tested_message_multisets="<<E.count<<" zeros="<<E.zeros<<" checksum="<<E.checksum<<"\n";return E.zeros?1:0;}
