// Agent7 exact macro direction / anchored fluctuation extreme-slope filter.
#include <array>
#include <vector>
#include <map>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <numeric>
#include <cassert>
#include <limits>
using namespace std;using I=int64_t;using B=__int128_t;const int N=15;using Y=array<I,N>;using Row=array<I,N+1>;
I denom,weights[N],T[N][N],G[N][N],a[N],b[N][N],d[N][N][N],cc[2],cl[2][N];vector<Row> slopes[2][4];struct Supp{I a,b,lo,hi;Row off;};vector<Supp> supp;Y y{};I qmin,qmax;struct Count{I all=0,mod=0,support=0,slope=0,pairs=0,maxpairs=0;};map<I,Count> counts;ofstream out;
I fl(I x,I d){assert(d>0);return x>=0?x/d:-((-x+d-1)/d);}I ce(I x,I d){return -fl(-x,d);}I root(B n){I r=sqrtl((long double)n);while(B(r+1)*(r+1)<=n)++r;while(B(r)*r>n)--r;return r;}I dot(Row const&r){I s=r[0];for(int i=0;i<N;i++)s+=r[i+1]*y[i];return s;}
void handle(I q){auto &C=counts[q];C.all++;I ca=cc[0],cb=cc[1],u=0;for(int i=0;i<N;i++){ca+=cl[0][i]*y[i];cb+=cl[1][i]*y[i];u+=a[i]*y[i];for(int j=0;j<N;j++)u+=b[i][j]*y[i]*y[j];}for(int i=0;i<N;i++)if(y[i])for(int j=0;j<N;j++)if(y[j])for(int k=0;k<N;k++)u+=d[i][j][k]*y[i]*y[j]*y[k];if(u%gcd(gcd(abs(ca),abs(cb)),I(5184)))return;C.mod++;
I lo[2]={numeric_limits<I>::min(),numeric_limits<I>::min()},hi[2]={numeric_limits<I>::max(),numeric_limits<I>::max()};vector<pair<I,I>> lim;lim.reserve(supp.size());for(auto&s:supp){I v=dot(s.off),l=s.lo-v,h=s.hi-v;lim.push_back({l,h});if(!s.b){lo[0]=max(lo[0],ce(l,s.a));hi[0]=min(hi[0],fl(h,s.a));}if(!s.a){lo[1]=max(lo[1],ce(l,s.b));hi[1]=min(hi[1],fl(h,s.b));}}for(int i=0;i<2;i++)assert(lo[i]>-100000&&hi[i]<100000);if(lo[0]>hi[0]||lo[1]>hi[1])return;C.support++;
I m[2][4];for(int o=0;o<2;o++)for(int g=0;g<4;g++){m[o][g]=1e9;for(auto&r:slopes[o][g])m[o][g]=min(m[o][g],dot(r));}
vector<array<I,4>> pairs;
// Enumerate every integer pair in the support intersection.
for(I al=lo[0];al<=hi[0];al++){
 I bl=lo[1],bh=hi[1];for(size_t i=0;i<supp.size();i++){auto&s=supp[i];auto[l,h]=lim[i];l-=s.a*al;h-=s.a*al;if(s.b>0){bl=max(bl,ce(l,s.b));bh=min(bh,fl(h,s.b));}else if(s.b<0){bl=max(bl,ce(-h,-s.b));bh=min(bh,fl(-l,-s.b));}else if(l>0||h<0){bl=1;bh=0;break;}}if(bl>bh)continue;
 for(I be=bl;be<=bh;be++){
  I t=1e9,s=1e9;for(int g=0;g<4;g++){I k=(g/2)*al-(g%2)*be;t=min(t,m[0][g]+k);s=min(s,m[1][g]+k);}if(u+ca*al+cb*be+5184*(s-t)==0)pairs.push_back({al,be,-t,s});
 }
}
if(pairs.empty())return;C.slope++;C.pairs+=pairs.size();C.maxpairs=max(C.maxpairs,(I)pairs.size());if(out){out<<q<<' '<<u<<' '<<ca<<' '<<cb;for(I v:y)out<<' '<<v;out<<' '<<pairs.size();for(auto p:pairs)for(I v:p)out<<' '<<v;out<<'\n';}
}
void rec(int k,B rem){if(k<0){B v=B(qmax)*denom-rem;if(v%denom)return;I q=v/denom;if(q>=qmin&&q%24==0)handle(q);return;}I c=0;for(int j=k+1;j<N;j++)c+=T[k][j]*y[j];I r=root(rem/weights[k]);I lo=ce(-r-c,T[k][k]),hi=fl(r-c,T[k][k]);for(I v=lo;v<=hi;v++){y[k]=v;I a=T[k][k]*v+c;B cost=B(weights[k])*a*a;assert(cost<=rem);rec(k-1,rem-cost);}y[k]=0;}
int main(int argc,char**argv){assert(argc>=4);ifstream in(argv[1]);qmin=stoll(argv[2]);qmax=stoll(argv[3]);assert(qmin>=0&&qmax<=2184&&qmin<=qmax);if(argc>=5){out.open(argv[4]);assert(out);}in>>denom;for(auto&v:weights)in>>v;for(auto&r:T)for(auto&v:r)in>>v;for(auto&r:G)for(auto&v:r)in>>v;for(auto&v:a)in>>v;for(auto&r:b)for(auto&v:r)in>>v;for(auto&m:d)for(auto&r:m)for(auto&v:r)in>>v;for(auto&v:cc)in>>v;for(auto&r:cl)for(auto&v:r)in>>v;for(auto&o:slopes)for(auto&g:o){int k;in>>k;g.resize(k);for(auto&r:g)for(auto&v:r)in>>v;}int n;in>>n;supp.resize(n);for(auto&s:supp){in>>s.a>>s.b>>s.lo>>s.hi;for(auto&v:s.off)in>>v;}assert(in);rec(14,B(qmax)*denom);for(auto[q,c]:counts)cout<<q<<" all "<<c.all<<" mod "<<c.mod<<" support "<<c.support<<" extreme "<<c.slope<<" pairs "<<c.pairs<<" max "<<c.maxpairs<<'\n';}
