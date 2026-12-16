#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <chrono>
#include <cmath>
#include <cstdlib>
using U=uint64_t;
using I=__uint128_t;
using V=std::vector<int>;
int mod(int x){x%=3;return x<0?x+3:x;}
struct Field{
 int m,d;U q;
 Field(int m):m(m),d(m-1),q(1){for(int i=0;i<d;++i)q*=3;int x=1;for(int i=1;i<=d;++i){x=3*x%m;assert((x==1)==(i==d));}}
 V zero(){return V(m-1);}
 V one(){V a=zero();a[0]=1;return a;}
 V mul(const V&a,const V&b){std::vector<int> c(m);for(int i=0;i<d;++i)if(a[i])for(int j=0;j<d;++j)if(b[j])c[(i+j)%m]+=a[i]*b[j];V v(d);for(int i=0;i<d;++i)v[i]=mod(c[i]-c[d]);return v;}
 V power(V a,U n){V b=one();while(n){if(n&1)b=mul(a,b);n>>=1;if(n)a=mul(a,a);}return b;}
 V subst(const V&a,int s,int shift=0,int scale=1){V c(m);for(int i=0;i<d;++i)c[(s*i+shift+m)%m]=mod(c[(s*i+shift+m)%m]+scale*a[i]);V v(d);for(int i=0;i<d;++i)v[i]=mod(c[i]-c[d]);return v;}
 V from(U x){V a(d);for(int i=0;i<d;++i){a[i]=x%3;x/=3;}return a;}
 V primitive(){std::vector<U> div;U z=q-1;for(U p=2;p*p<=z;++p)if(z%p==0){div.push_back(p);while(z%p==0)z/=p;}if(z>1)div.push_back(z);for(U a=2;a<q;++a){V v=from(a);bool ok=true;for(U p:div)if(power(v,(q-1)/p)==one()){ok=false;break;}if(ok){assert(power(v,q-1)==one());return v;}}assert(false);return{};}
 V lift(V a,int at1){int s=std::accumulate(a.begin(),a.end(),0);int c=mod((at1-s)*(m%3));for(int &x:a)x=mod(x+c);a.push_back(c);return a;}
 V periods(const V&u,int ell){auto v=subst(mul(subst(u,2),subst(u,m-1)),1,(m-ell%m)%m,2);auto a=lift(u,2),b=lift(v,1);V p(2*m);for(int i=0;i<m;++i){int x=i%2?-b[i]:b[i];p[i]=mod(2*(a[i]+x));p[i+m]=mod(2*(a[i]-x));}int f=mod(2*m);assert(mod(std::accumulate(p.begin(),p.end(),0))==2);for(int j=0;j<2*m;++j){int x=0;for(int i=0;i<2*m;++i)x+=p[i]*p[(i+j)%(2*m)];assert(mod(x)==mod(2*(j==m)-f));}return p;}
};
struct Row { U a,b; };
struct Search {
 int r,f,goal; U all; V p;std::vector<Row> rows;std::unordered_set<U> seeds;std::vector<std::pair<U,U>> certificates;
 Search(const V&p,int goal):r(p.size()),f(mod(r)),goal(goal),all((1ULL<<r)-1),p(p),rows(r){for(int i=0;i<r;++i)for(int j=0;j<r;++j){int a=p[(i+j)%r];if(a==1)rows[i].a|=1ULL<<j;if(a==2)rows[i].b|=1ULL<<j;}}
 inline Row add(Row d,Row c){U d0=all^(d.a|d.b),c0=all^(c.a|c.b);return {(d0&c.a)|(d.a&c0)|(d.b&c.b),(d0&c.b)|(d.a&c.a)|(d.b&c0)};}
 inline U rot(U x){return ((x<<1)&all)|(x>>(r-1));}
 U canon(U x){U a=x;for(int j=1;j<r;++j){x=rot(x);a=std::min(a,x);}return a;}
 void record(U mask,U sign){U x=canon(mask);if(!seeds.insert(x).second)return; // direct literal witness check
 assert(mod(2+f*__builtin_popcountll(sign))==0);
 U literal=0;for(int j=0;j<r;++j){int d=0;for(int i=0;i<r;++i)if((sign>>i)&1)d+=p[(i+j)%r];if(mod(d))literal|=1ULL<<j;}assert(literal==mask);certificates.emplace_back(mask,sign);
 }
 Row d{0,0};U g=0,next=1;int sum=0;
 void scan(int bits){for(U t=next;t<(1ULL<<bits);++t){int i=__builtin_ctzll(t);U bit=1ULL<<i;Row a=rows[i];if(g&bit){std::swap(a.a,a.b);--sum;}else ++sum;g^=bit;d=add(d,a);if(mod(2+f*sum))continue;U mask=d.a|d.b;int w=__builtin_popcountll(mask);if(w<=goal)record(mask,g);}next=1ULL<<bits;}
 // Return certified lower bound on number of full-weight supports by layerwise Cauchy-Schwarz.
 U bound(bool verbose=false){std::vector<U> reps(seeds.begin(),seeds.end());std::sort(reps.begin(),reps.end(),[](U a,U b){int x=__builtin_popcountll(a),y=__builtin_popcountll(b);return x!=y?x<y:a<b;});
 // Eliminate orbits with witnessed proper subsets; cap large pools conservatively.
 std::vector<std::vector<U>> orbits;std::vector<U> kept;for(U a:reps){bool dominated=false;for(auto &o:orbits){for(U b:o)if((a&b)==b){dominated=true;break;}if(dominated)break;}if(dominated)continue;std::vector<U> o{a};for(U b=rot(a);b!=a;b=rot(b))o.push_back(b);kept.push_back(a);orbits.push_back(std::move(o));if(kept.size()>=700)break;}
 std::vector<U> h1(r+1),h2(r+1);for(int i=0;i<(int)kept.size();++i){U a=kept[i];U ni=orbits[i].size();h1[__builtin_popcountll(a)]+=ni;for(int j=0;j<=i;++j){for(U b:orbits[j])h2[__builtin_popcountll(a|b)]+=ni*(i==j?1:2);}}
 U C[40][40]{};for(int i=0;i<=r;++i){C[i][0]=C[i][i]=1;for(int j=1;j<i;++j)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 U res=0;for(int k=0;k<=r;++k){I x=0,y=0;for(int w=0;w<=k;++w){x+=I(h1[w])*C[r-w][k-w];y+=I(h2[w])*C[r-w][k-w];}if(y)res+=(U)((x*x+y-1)/y);}
 if(verbose)std::cerr<<"seeds="<<seeds.size()<<" kept="<<kept.size()<<" cover="<<(double)res/(1ULL<<r)<<"\n";return res;
 }
};
int main(int argc,char**argv){int m=argc>1?atoi(argv[1]):17,bits=argc>2?atoi(argv[2]):22,first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):10,goal=argc>5?atoi(argv[5]):12;Field F(m);auto g=F.primitive();U s=1;for(int i=0;i<(m-1)/2;++i)s*=3;U fiber=s+1;auto u=F.power(g,(s-1)/2),step=F.power(g,s-1);assert(fiber%m==0);double worst=1;int failed=0;U C[40][40]{};for(int i=0;i<=2*m;++i){C[i][0]=C[i][i]=1;for(int j=1;j<i;++j)C[i][j]=C[i-1][j-1]+C[i-1][j];}U target=0;for(int k=m+1;k<=2*m;++k)target+=C[2*m][k];auto t=std::chrono::steady_clock::now();for(int k=0;k<last;++k){if(k>=first)for(int ell:{0,2}){Search S(F.periods(u,ell),goal);U lb=0;int used=bits;for(;used<=bits+2;++used){S.scan(used);lb=S.bound();if(lb>target)break;}double p=(double)lb/(1ULL<<(2*m));worst=std::min(worst,p);if(lb<=target)++failed;std::cout<<m<<" "<<k<<" "<<ell<<" "<<S.seeds.size()<<" "<<used<<" "<<lb<<" "<<p<<" "<<(lb>target)<<std::endl;}u=F.mul(u,step);}std::cerr<<"worst="<<worst<<" failed="<<failed<<" target="<<(double)target/(1ULL<<(2*m))<<" time="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";}
