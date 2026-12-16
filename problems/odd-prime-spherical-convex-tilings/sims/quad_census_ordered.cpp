// Exact all-rank angle census for odd p congruent convex spherical quadrilaterals.
// Rank-deficient systems are grouped by primitive exterior products, so each
// independent T-row pair contributes to exactly one affine row space.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=long long;
using Row=array<I,4>;
using Wedge=array<I,6>;
using Quad=array<I,5>;
struct Pat{array<int,4> c; int q;};
vector<Pat> pats;
vector<Row> rows;
int p,L;
vector<Quad> poly;
void makepoly(){
 for(int k=0;k<=4;++k)for(int j=k+1;j<=4;++j){int sk=4-k,sj=4-j;if(sk<2||sj>2)continue;
  Quad a{};int d=sk-sj;for(int i=0;i<4;++i)a[i]=2*d+(p-2)*((i>=k)*(2-sj)+(i>=j)*(sk-2));a[4]=d;poly.push_back(a);
 }
}
bool plausible(Pat const&r){bool lo=false,hi=false;for(auto const&a:poly){I v=0;for(int i=0;i<4;++i)v+=a[i]*r.c[i];lo|=v<=a[4]*p*r.q;hi|=v>=a[4]*p*r.q;}return lo&&hi;}

void comps(int i,int rem,array<int,4> &a,int q){
 if(i==3){a[i]=rem;Pat r{a,q};if(plausible(r))pats.push_back(r);return;}
 for(int x=0;x<=rem;++x){a[i]=x;comps(i+1,rem-x,a,q);}
}
Row reduced(Pat const &a){return {a.c[0]-a.c[3],a.c[1]-a.c[3],a.c[2]-a.c[3],p*a.q-L*a.c[3]};}
template<size_t N> array<I,N> primitive(array<I,N> a){I g=0;for(auto x:a)g=gcd(g,x);if(!g)return a;for(auto x:a)if(x){if(x<0)g=-g;break;}for(auto &x:a)x/=g;return a;}
Wedge wedge(Row const&a,Row const&b){Wedge w{};int k=0;for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)w[k++]=a[i]*b[j]-a[j]*b[i];return w;}
array<I,3> cross(Row const&a,Row const&b){return{a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]};}
I dot(Row const&a,array<I,3> const&b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
// Count all admissible T values by enumerating each row multiplicity.
// Label balance ensures qsum=L automatically for a consistent affine space.
using State=array<int,5>;
uint64_t tcounts_rec(vector<int>const&allow,vector<int>const&cover,int i,array<int,4> rem,map<State,uint64_t>&memo){
 if(rem==array<int,4>{})return 1;
 if(i==(int)allow.size())return 0;
 for(int j=0;j<4;++j)if(rem[j]&&!(cover[i]&(1<<j)))return 0;
 State key={i,rem[0],rem[1],rem[2],rem[3]};
 auto it=memo.find(key);if(it!=memo.end())return it->second;
 auto const&r=pats[allow[i]];int m=p;
 for(int j=0;j<4;++j)if(r.c[j])m=min(m,rem[j]/r.c[j]);
 uint64_t out=0;
 for(int k=0;k<=m;++k){out|=tcounts_rec(allow,cover,i+1,rem,memo)<<(r.q==1?k:0);for(int j=0;j<4;++j)rem[j]-=r.c[j];}
 return memo[key]=out;
}
uint64_t tcounts(vector<int> allow){
 int mask=0;for(auto i:allow)for(int j=0;j<4;++j)if(pats[i].c[j])mask|=1<<j;if(mask!=15)return 0;
 sort(allow.begin(),allow.end(),[](int a,int b){int x=0,y=0;for(int k=0;k<4;++k){x+=(pats[a].c[k]>0);y+=(pats[b].c[k]>0);}return tuple(x,-accumulate(pats[a].c.begin(),pats[a].c.end(),0),a)<tuple(y,-accumulate(pats[b].c.begin(),pats[b].c.end(),0),b);});
 vector<int> cover(allow.size()+1);for(int i=(int)allow.size()-1;i>=0;--i){cover[i]=cover[i+1];for(int j=0;j<4;++j)if(pats[allow[i]].c[j])cover[i]|=1<<j;}
 map<State,uint64_t>memo;uint64_t r=tcounts_rec(allow,cover,0,{p,p,p,p},memo),good=0;
 for(int T=2;T<=2*p-12;T+=2)if(r>>T&1)good|=uint64_t(1)<<T;
 return good;
}
void printallow(vector<int>const&a){for(int i:a){auto r=pats[i];cout<<" ("<<r.c[0]<<","<<r.c[1]<<","<<r.c[2]<<","<<r.c[3]<<";"<<r.q<<")";}cout<<"\n";}
void printT(uint64_t a){for(int i=0;i<64;++i)if(a>>i&1)cout<<" "<<i;cout<<"\n";}
int main(int argc,char**argv){
 p=argc>1?stoi(argv[1]):13;assert(p>=7&&p<=31&&p%2);L=2*p+4;makepoly(); // 4p corners => <=2p<64 T
 array<int,4> c{};for(int q:{1,2})for(int n=q+1;n<=min((q*p-1)/2,q+1+p-7);++n)comps(0,n,c,q);
 for(auto const&r:pats)rows.push_back(reduced(r));
 map<Row,vector<int>> tgroups;
 for(int i=0;i<(int)pats.size();++i)if(pats[i].q==1&&(rows[i][0]||rows[i][1]||rows[i][2]))tgroups[primitive(rows[i])].push_back(i);
 cout<<"p="<<p<<" patterns="<<pats.size()<<" Tlines="<<tgroups.size()<<endl;
 set<Wedge> planes;set<Quad> candidates;I rank2=0,rank3=0,full=0,admissible=0;
 // A T equation has nonzero coefficient vector; constant rows cannot occur.
 for(auto const&[t,ti]:tgroups){
  vector<int> proportional;
  map<Wedge,vector<int>> groups;
  for(int j=0;j<(int)rows.size();++j){
   auto w=primitive(wedge(t,rows[j]));
   if(w==Wedge{})proportional.push_back(j);else if(cross(t,rows[j])!=array<I,3>{})groups[w].push_back(j);
  }
  auto T2=tcounts(proportional);if(T2){++rank2;cout<<"RANK2 ";printT(T2);printallow(proportional);}
  vector<Row> reps;reps.reserve(groups.size());
  for(auto const&[w,inds]:groups){
   if(planes.insert(w).second){auto allowed=inds;allowed.insert(allowed.end(),proportional.begin(),proportional.end());auto T=tcounts(allowed);if(T){++rank3;cout<<"RANK3 ";for(auto x:w)cout<<x<<",";cout<<" T";printT(T);printallow(allowed);}}
   reps.push_back(rows[inds[0]]);
  }
  // Every full-rank system has a T row and two further independent
  // equations. Replacing either extra row by a representative of its
  // plane with the T row preserves the affine span.
  for(int i=0;i<(int)reps.size();++i){auto r=reps[i];auto tr=cross(t,r);
   for(int j=i+1;j<(int)reps.size();++j){auto s=reps[j];I d=dot(s,tr);if(!d)continue;++full;
    auto rs=cross(r,s),st=cross(s,t);Quad a{};
    for(int k=0;k<3;++k)a[k]=t[3]*rs[k]+r[3]*st[k]+s[3]*tr[k];
    a[3]=L*d-a[0]-a[1]-a[2];a[4]=d;
    if(d<0){for(auto &x:a)x=-x;d=-d;}
    if(!(2*d<a[0]&&a[0]<=a[1]&&a[1]<=a[2]&&a[2]<=a[3]&&a[3]<p*d))continue;
    ++admissible;I g=0;for(auto x:a)g=gcd(g,x);for(auto &x:a)x/=g;candidates.insert(a);
   }
  }
 }
 cout<<"rank2 survivors="<<rank2<<" rank3 planes="<<planes.size()<<" rank3 survivors="<<rank3<<" full representative pairs="<<full<<" admissible="<<admissible<<" unique="<<candidates.size()<<endl;
 I survivors=0;
 for(auto const&a:candidates){vector<int> allow;for(int i=0;i<(int)pats.size();++i){I n=0;for(int j=0;j<4;++j)n+=a[j]*pats[i].c[j];if(n==p*a[4]*pats[i].q)allow.push_back(i);}
  auto T=tcounts(allow);if(!T)continue;++survivors;cout<<"ANGLES ";for(int j=0;j<4;++j)cout<<a[j]<<",";cout<<" / "<<p*a[4]<<" T";printT(T);printallow(allow);
 }
 cout<<"rank4 survivors="<<survivors<<endl;
}
