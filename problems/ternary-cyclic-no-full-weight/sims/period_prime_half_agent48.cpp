#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using U=uint64_t;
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
 V primitive(){std::vector<U> div;U z=q-1;for(U p=2;p*p<=z;++p)if(z%p==0){div.push_back(p);while(z%p==0)z/=p;}if(z>1)div.push_back(z);for(U a=2;a<q;++a){V v=from(a);bool ok=true;for(U p:div)if(power(v,(q-1)/p)==one()){ok=false;break;}if(ok){assert(power(v,q-1)==one());std::cout<<"m="<<m<<" primitive encoding="<<a<<"\n";return v;}}assert(false);return{};}
 V lift(V a,int at1){int s=std::accumulate(a.begin(),a.end(),0);int c=mod((at1-s)*(m%3));for(int &x:a)x=mod(x+c);a.push_back(c);return a;}
 V periods(const V&u,int ell){auto v=subst(mul(subst(u,2),subst(u,m-1)),1,(m-ell%m)%m,2);auto a=lift(u,2),b=lift(v,1);V p(2*m);for(int i=0;i<m;++i){int x=i%2?-b[i]:b[i];p[i]=mod(2*(a[i]+x));p[i+m]=mod(2*(a[i]-x));}int f=mod(2*m);assert(mod(std::accumulate(p.begin(),p.end(),0))==2);for(int j=0;j<2*m;++j){int x=0;for(int i=0;i<2*m;++i)x+=p[i]*p[(i+j)%(2*m)];assert(mod(x)==mod(2*(j==m)-f));}return p;}
};
struct Search {int r,f,best;U bestmask,bestsign;std::vector<U> p1,p2;U all;
 Search(const V&p):r(p.size()),f(mod(r)),best(r+1),bestmask(0),bestsign(0),p1(r),p2(r),all((1ULL<<r)-1){for(int i=0;i<r;++i)for(int j=0;j<r;++j){int a=p[(i+j)%r];if(a==1)p1[i]|=1ULL<<j;if(a==2)p2[i]|=1ULL<<j;}}
 bool scan(int bits,int goal){U d1=0,d2=0,g=0;int sum=0;for(U t=1;t<(1ULL<<bits);++t){int i=__builtin_ctzll(t);U bit=1ULL<<i;U a=p1[i],b=p2[i];if(g&bit){std::swap(a,b);--sum;}else ++sum;g^=bit;U c=all^(a|b),d0=all^(d1|d2);U x=(d0&a)|(d1&c)|(d2&b),y=(d0&b)|(d1&a)|(d2&c);d1=x;d2=y;if(mod(2+f*sum))continue;int w=__builtin_popcountll(x|y);if(w<best){best=w;bestmask=x|y;bestsign=g;if(w<=goal)return true;}}return false;}
};
void test(int m,int goal,int bits){Field F(m);auto g=F.primitive();U s=1;for(int i=0;i<(m-1)/2;++i)s*=3;U fiber=s+1;assert(fiber%m==0);auto u=F.power(g,(s-1)/2),step=F.power(g,s-1);int worst=0,failed=0;std::vector<int> hist(2*m+2);for(U k=0;k<fiber/m;++k){for(int ell:{0,2}){auto p=F.periods(u,ell);Search S(p);S.scan(bits,goal);assert(S.best<=goal);assert(mod(2+mod(2*m)*__builtin_popcountll(S.bestsign))==0);U literal=0;for(int j=0;j<2*m;++j){int d=0;for(int i=0;i<2*m;++i)if((S.bestsign>>i)&1)d+=p[(i+j)%(2*m)];if(mod(d))literal|=1ULL<<j;}assert(literal==S.bestmask&&__builtin_popcountll(literal)==S.best);++hist[S.best];if(S.best>goal){++failed;if(failed<=10)std::cerr<<"failed m="<<m<<" k="<<k<<" ell="<<ell<<" min="<<S.best<<"\n";}if(S.best>worst){worst=S.best;std::cout<<"m="<<m<<" new worst="<<worst<<" k="<<k<<" ell="<<ell<<"\n";}}u=F.mul(u,step);}assert(failed==0&&worst==goal);std::cout<<"m="<<m<<" reps="<<2*fiber/m<<" worst="<<worst<<" failed="<<failed<<" histogram";for(int i=0;i<(int)hist.size();++i)if(hist[i])std::cout<<" "<<i<<":"<<hist[i];std::cout<<"\n";}
int main(){test(17,11,22);test(19,13,22);}
