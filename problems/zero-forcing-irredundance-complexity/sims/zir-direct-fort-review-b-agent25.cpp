// Independent direct-fort oracle, not closure or compressed stopping states.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std; using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int bit(U x){return __builtin_ctz(x);}
using Graph=vector<U>;
struct Z{int low,high;long long maximal,forts;};
Z exact(const Graph&a){int n=a.size();assert(n<=20);U N=1U<<n,all=N-1;
 vector<vector<uint8_t>> can(n,vector<uint8_t>(N));long long forts=0;
 for(U F=1;F<N;F++){bool ok=true;for(U r=all^F;r;r&=r-1)if(pc(a[bit(r)]&F)==1){ok=false;break;}if(!ok)continue;forts++;
  for(U x=F;x;x&=x-1)can[bit(x)][all^F]=1;}
 // can[x][S] iff some fort containing x is disjoint from S.
 for(int x=0;x<n;x++)for(U b=1;b<N;b<<=1)for(U s=0;s<N;s++)if(!(s&b))can[x][s]|=can[x][s|b];
 vector<uint8_t> good(N,1);Z z{n,0,0,forts};for(U s=0;s<N;s++){for(U x=s;x;x&=x-1)if(!can[bit(x)][s^(x&-x)]){good[s]=0;break;}if(good[s])z.high=max(z.high,pc(s));}
 for(U s=0;s<N;s++)if(good[s]){bool maximal=true;for(U x=all^s;x;x&=x-1)if(good[s|(x&-x)]){maximal=false;break;}if(maximal){z.maximal++;z.low=min(z.low,pc(s));}}
 return z;}
int alpha(const Graph&a){int n=a.size(),v=0;for(U s=0;s<(1U<<n);s++){bool ok=true;for(U q=s;q;q&=q-1)if(a[bit(q)]&s){ok=false;break;}if(ok)v=max(v,pc(s));}return v;}
int gamma(const Graph&a){int n=a.size(),v=n;for(U s=0;s<(1U<<n);s++){U d=s;for(U q=s;q;q&=q-1)d|=a[bit(q)];if(d==(1U<<n)-1)v=min(v,pc(s));}return v;}
Graph cone(const Graph&a,int copies){int n=a.size();Graph r(copies*n+1);for(int c=0;c<copies;c++)for(int x=0;x<n;x++)r[c*n+x]=(a[x]<<(c*n))|(1U<<(copies*n));r.back()=(1U<<(copies*n))-1;return r;}
Graph blowup(const Graph&a,int t){int n=a.size();Graph r(t*n);for(int x=0;x<n;x++){U nb=0;for(U q=a[x];q;q&=q-1)nb|=((1U<<t)-1)<<(t*bit(q));for(int j=0;j<t;j++)r[t*x+j]=nb;}return r;}
int main(){int n;long long cones=0,blows=0,tests=0,maximal=0,forts=0,two=0,large=0;while(cin>>n){Graph a(n);for(U&x:a)cin>>x;int g=gamma(a),tau=n-alpha(a);if(n<=6){Z z=exact(cone(a,1));assert(n-g<=z.high&&z.high<=n-g+1);cones++;maximal+=z.maximal;forts+=z.forts;}
 if(n<=5){Z z=exact(cone(a,2));assert(2*(n-g)<=z.high&&z.high<=2*(n-g)+1);for(int k=0;k<=n;k++){assert((g<=k)==(z.high>=2*(n-k)));tests++;}cones++;maximal+=z.maximal;forts+=z.forts;}
 if(n<=5){Z z=exact(blowup(a,2));assert(z.low<=2*tau);two++;maximal+=z.maximal;forts+=z.forts;}
 if(n<=4)for(int t=3;t<=4;t++){Z z=exact(blowup(a,t));assert((t-2)*tau<=z.low&&z.low<=t*tau);if(t>=2*(tau+1))assert(z.low==t*tau);blows++;maximal+=z.maximal;forts+=z.forts;}
 if(n<=3){int t=2*(tau+1);Z z=exact(blowup(a,t));assert(z.low==t*tau);for(int k=0;k<=n;k++){assert((tau<=k)==(z.low<=t*k));tests++;}large++;maximal+=z.maximal;forts+=z.forts;}}
 Graph a(7);for(auto [x,y]:vector<pair<int,int>>{{0,2},{0,4},{0,5},{1,4},{2,3},{3,6},{5,6}}){a[x]|=1U<<y;a[y]|=1U<<x;}assert(alpha(a)==3);Z z=exact(blowup(a,2));assert(z.low==7);
 cout<<"PASS direct fort oracle: "<<cones<<" cones, "<<tests<<" threshold tests, "<<blows<<" small t>=3 blowups, "<<large<<" large-t blowups, "<<two<<" t=2 blowups, "<<maximal<<" maximal sets, "<<forts<<" forts; triangle-free witness zir="<<z.low<<"\n";}
