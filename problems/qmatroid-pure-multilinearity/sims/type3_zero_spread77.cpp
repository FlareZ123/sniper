#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <map>
#include <vector>
using namespace std;
using M=uint16_t;
using U=uint64_t;
constexpr M I=33825,A=4698,C=10141;
uint8_t ev[65536][16],rankm[65536],car[65536];
M inv[65536];
int planeIndex[65536];
vector<int> planes;
vector<M> GL;
M mul(M a,M b){M z=0; for(int j=0;j<4;j++)z|=M(ev[a][(b>>(4*j))&15])<<(4*j);return z;}
M tr(M a){M z=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(a>>(4*i+j)&1)z|=1<<(4*j+i);return z;}
M outer(int q,int p){M z=0;for(int j=0;j<4;j++)if(p>>j&1)z|=q<<(4*j);return z;}
vector<M> span(vector<M> const&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
bool orth(M a,M b){return !__builtin_parity(a&b);}
struct Space {array<M,16> b{};int d=0;M reduce(M a)const{for(int j=15;j>=0;j--)if(a>>j&1)a^=b[j];return a;}bool add(M a){a=reduce(a);if(!a)return false;int j=31-__builtin_clz(unsigned(a));b[j]=a;d++;return true;}};
struct Profile {U one=0,three=0; bool operator<(Profile const&o)const{return tie(one,three)<tie(o.one,o.three);}};
struct Count{array<uint8_t,35> n{};int rank1=0,rank2=0;};
Count add(Count const&a,Count const&b){Count c;for(int j=0;j<35;j++)c.n[j]=a.n[j]+b.n[j];c.rank1=a.rank1+b.rank1;c.rank2=a.rank2+b.rank2;return c;}
bool fits(Count const&a,Profile const&p){if(a.rank1||a.rank2>15)return false;for(int j=0;j<35;j++){int cap=(p.three>>j&1)?3:(p.one>>j&1);if(a.n[j]>cap)return false;}return true;}
struct Lin {array<uint32_t,28> p{};bool add(uint32_t m,int rhs){uint32_t z=m|(uint32_t(rhs)<<28);while(z&((1u<<28)-1)){int j=31-__builtin_clz(z&((1u<<28)-1));if(p[j])z^=p[j];else{p[j]=z;return true;}}return !z;}};
bool sat(Lin const&s,vector<pair<uint32_t,uint32_t>>const&d,int i){if(i==(int)d.size())return true;auto [a,b]=d[i];for(int t=1;t<4;t++){auto z=s;if(z.add(a,t&1)&&z.add(b,t>>1)&&sat(z,d,i+1))return true;}return false;}
int main(){
 set<int>ps;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)ps.insert((1<<a)|(1<<b)|(1<<(a^b)));planes.assign(ps.begin(),ps.end());assert(planes.size()==35);for(int j=0;j<35;j++)planeIndex[planes[j]]=j;
 for(int m=0;m<65536;m++){
  int im=1;for(int x=1;x<16;x++){int j=__builtin_ctz(x);ev[m][x]=ev[m][x^(1<<j)]^((m>>(4*j))&15);im|=1<<ev[m][x];}
  rankm[m]=__builtin_ctz(__builtin_popcount(im));if(rankm[m]==2)car[m]=planeIndex[im^1];
  if(rankm[m]==4){GL.push_back(m);for(int j=0;j<4;j++)for(int x=1;x<16;x++)if(ev[m][x]==1<<j)inv[m]|=x<<(4*j);}
 }
 assert(GL.size()==20160);
 auto R=span({I,A,C});Space rs;for(M r:R){rs.add(r);if(r)assert(rankm[r]==4);}assert(rs.d==3);
 vector<M>D;Space ds;for(int q=1;q<16;q++){int match=0;for(int a=1;a<16;a++){M m=outer(q,a);if(all_of(R.begin(),R.end(),[&](M r){return orth(m,r);})){D.push_back(m);ds.add(m);match++;}}assert(match==1);}assert(ds.d==10);
 // The two bases below express the rank-one graph as q -> q+e,
 // except for q=e where alpha=e. Each is ordered by binary coordinates.
 auto qb=span({1,4,8,3}),ab=span({13,11,7,3});
 for(int x=1;x<16;x++)assert(D[qb[x]-1]==outer(qb[x],ab[x==8?8:x^8]));
 set<M> zero;array<int,5> dcount{};for(int m=0;m<65536;m++)if(all_of(D.begin(),D.end(),[&](M d){return orth(m,d);})){zero.insert(rs.reduce(m));dcount[rankm[m]]++;}assert(zero.size()==8);assert((dcount==array<int,5>{1,0,35,0,28}));zero.erase(0);
 U unionPlanes=0;map<M,U> spreads;for(M z:zero){U p=0;int n2=0,n4=0;int im=0;for(M r:R){M m=z^r;if(rankm[m]==2){U bit=1ULL<<car[m];assert(!(p&bit));p|=bit;n2++;assert(!(im&planes[car[m]]));im|=planes[car[m]];}else{assert(rankm[m]==4);n4++;}}assert(n2==5&&n4==3&&im==65534);assert(!(unionPlanes&p));unionPlanes|=p;spreads[z]=p;}
 assert(unionPlanes==((1ULL<<35)-1));
 // The complete left-right stabilizer of R is tested, then its action on the seven nonzero cosets.
 set<M> orbit;M z0=*zero.begin();int aut=0;for(M r0:R)if(r0)for(M l:GL){M r=mul(inv[l],r0);if(rs.reduce(mul(l,mul(A,r)))||rs.reduce(mul(l,mul(C,r))))continue;aut++;M z=rs.reduce(mul(l,mul(z0,r)));assert(zero.count(z));orbit.insert(z);}
 assert(aut==168&&orbit==zero);cout<<"R stabilizer "<<aut<<" zero coset orbit "<<orbit.size()<<"\n";
 set<Profile> all;map<Profile,M> repA;map<Profile,set<M>> profileA;for(M m:GL)if(rankm[m^I]==4){array<int,35> c{};for(int x=1;x<16;x++){int y=ev[m][x];c[planeIndex[(1<<x)|(1<<y)|(1<<(x^y))]]++;}Profile p;for(int j=0;j<35;j++){assert(c[j]==0||c[j]==1||c[j]==3);if(c[j])p.one|=1ULL<<j;if(c[j]==3)p.three|=1ULL<<j;}all.insert(p);repA.try_emplace(p,m);profileA[p].insert(m);}assert(all.size()==1008);
 // Changing the ordered two-dimensional top basis gives precisely the
 // six fractional-linear transforms (duplicates in the quadratic case).
 for(auto const&[p,m]:repA){set<M> orb{m};bool more=true;while(more){size_t n=orb.size();auto copy=orb;for(M a:copy){orb.insert(a^I);orb.insert(inv[a]);}more=orb.size()!=n;}assert(orb==profileA[p]);}
 Space r4=rs;assert(r4.add(z0));auto R4=R;for(M r:R)R4.push_back(r^z0);
 Count base;for(M r:R4){if(rankm[r]==2){base.rank2++;base.n[car[r]]++;}if(rankm[r]==1)base.rank1++;}assert(base.rank2==5&&base.rank1==0);
 vector<M> reps;array<Count,65536> counts{};for(int m=1;m<65536;m++)if(r4.reduce(m)==m){reps.push_back(m);Count c;for(M r:R4){M t=m^r;if(rankm[t]==1)c.rank1++;if(rankm[t]==2){c.rank2++;c.n[car[t]]++;}}counts[m]=c;}assert(reps.size()==4095);
 int pn=0;long long totalAllowed=0,totalPairs=0,total3=0,totalLift=0;set<array<M,3>> unique3;map<int,int> tripleHistogram;
 for(auto p:all)if((p.one&spreads[z0])==spreads[z0]){
  pn++;vector<M> valid;array<bool,65536> okay{};for(M a:reps)if(fits(add(base,counts[a]),p)){valid.push_back(a);okay[a]=true;}
  long long pairs=0,threes=0,lifts=0;map<int,long long> byWeight;
  M aa=repA[p];array<array<int,2>,35> ann{};
  for(int j=0;j<35;j++)if(p.one>>j&1){vector<int> v;for(int lam=1;lam<16;lam++){bool ok=true;for(int x=1;x<16;x++)if(planes[j]>>x&1)if(__builtin_parity(lam&x)||__builtin_parity(lam&ev[aa][x]))ok=false;if(ok)v.push_back(lam);}assert(v.size()==((p.three>>j&1)?3:1));ann[j][0]=v[0];if(v.size()==3)ann[j][1]=v[1];}
  auto canlift=[&](M a,M b,M c){auto vs=span({I,A,C,z0,a,b,c});assert(vs.size()==128);Lin sys;vector<pair<uint32_t,uint32_t>> diseq;for(int i=1;i<128;i++)if(rankm[vs[i]]==2){auto z=ann[car[vs[i]]];assert(z[0]);uint32_t m=0,n=0;for(int j=0;j<7;j++)if(i>>j&1){m|=uint32_t(z[0])<<(4*j);n|=uint32_t(z[1])<<(4*j);}if(n)diseq.emplace_back(m,n);else if(!sys.add(m,1))return false;}return sat(sys,diseq,0);};
  // Each subspace has unique basis formed by its lexicographically least
  // nonzero vector, least outside its line, then least outside its plane.
  for(M a:valid)for(M b:valid){if(b<=a)continue;M ab=a^b;if(ab<b||!okay[ab])continue;Count c2=add(add(add(base,counts[a]),counts[b]),counts[ab]);if(!fits(c2,p))continue;pairs++;
   for(M c:valid){if(c<=ab)continue;M ac=a^c,bc=b^c,abc=ab^c;if(ac<c||bc<c||abc<c||!okay[ac]||!okay[bc]||!okay[abc])continue;
    Count c3=add(add(add(add(c2,counts[c]),counts[ac]),counts[bc]),counts[abc]);if(!fits(c3,p))continue;threes++;unique3.insert({a,b,c});byWeight[c3.rank2]++;if(canlift(a,b,c))lifts++;
   }
  }
  totalAllowed+=valid.size();totalPairs+=pairs;total3+=threes;totalLift+=lifts;
  cout<<"profile "<<pn<<" tripleplanes "<<__builtin_popcountll(p.three)<<" allowed "<<valid.size()<<" pairs "<<pairs<<" threes "<<threes<<" lifts "<<lifts;for(auto [k,v]:byWeight)cout<<" A2="<<k<<":"<<v;cout<<"\n";
 }
 cout<<"TOTAL profiles "<<pn<<" allowed "<<totalAllowed<<" pairs "<<totalPairs<<" threes "<<total3<<" distinct "<<unique3.size()<<" lifts "<<totalLift<<"\n";
}
