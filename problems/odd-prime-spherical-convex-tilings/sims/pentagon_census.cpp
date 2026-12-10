// Exact degree-budget and affine exterior-product census for odd p pentagons.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <vector>
using namespace std;using I=long long;
using Vec=array<I,5>;using W=array<I,32>;using Sol=array<I,6>;
struct Pat{array<int,5> c;int q;};
vector<Pat> pats;vector<Vec> rows;int p,L,U;
// Ordered deficit polytope 0<=a0<=...<=a4<=U, sum=2U.
// Intersect the order simplex's six vertices (k zeros, then U) with
// the sum hyperplane. Each point below represents coordinates / denominator.
vector<Sol> poly;
void makepoly(){
 for(int k=0;k<=5;++k)for(int j=k+1;j<=5;++j){int sk=5-k,sj=5-j;if(sk<2||sj>2)continue;
  Sol a{};int d=sk-sj;for(int i=0;i<5;++i)a[i]=U*((i>=k)*(2-sj)+(i>=j)*(sk-2));a[5]=d;poly.push_back(a);
 }
}
bool plausible(Pat const&r){I target=p*(accumulate(r.c.begin(),r.c.end(),0)-r.q);bool lo=false,hi=false;for(auto const&a:poly){I v=0;for(int i=0;i<5;++i)v+=a[i]*r.c[i];lo|=v<=a[5]*target;hi|=v>=a[5]*target;}return lo&&hi;}
void comps(int i,int rem,array<int,5>&a,int q){if(i==4){a[i]=rem;Pat r{a,q};if(plausible(r))pats.push_back(r);return;}for(int x=0;x<=rem;++x){a[i]=x;comps(i+1,rem-x,a,q);}}
Vec reduced(Pat const&r){Vec v{};for(int i=0;i<4;++i)v[i]=r.c[i]-r.c[4];v[4]=p*(accumulate(r.c.begin(),r.c.end(),0)-r.q)-L*r.c[4];return v;}
W primitive(W a){I g=0;for(auto x:a)g=gcd(g,x);if(!g)return a;for(auto x:a)if(x){if(x<0)g=-g;break;}for(auto&x:a)x/=g;return a;}
W extend(W const&w,Vec const&r,int rank){W v{};for(int m=1;m<32;++m)if(__builtin_popcount((unsigned)m)==rank+1){int pos=0;for(int i=0;i<5;++i)if(m>>i&1){I a=w[m^(1<<i)]*r[i];v[m]+=(rank-pos)%2?-a:a;++pos;}}return primitive(v);}
bool independent(W const&w){for(int m=1;m<16;++m)if(w[m])return true;return false;}
using State=array<int,6>;
uint64_t rec(vector<int>const&a,vector<int>const&cover,int i,array<int,5>rem,map<State,uint64_t>&memo){
 if(rem==array<int,5>{})return 1;
 if(i==(int)a.size())return 0;
 for(int j=0;j<5;++j)if(rem[j]&&!(cover[i]&(1<<j)))return 0;
 State k={i,rem[0],rem[1],rem[2],rem[3],rem[4]};auto it=memo.find(k);if(it!=memo.end())return it->second;
 auto const&r=pats[a[i]];int m=p;for(int j=0;j<5;++j)if(r.c[j])m=min(m,rem[j]/r.c[j]);uint64_t out=0;
 for(int v=0;v<=m;++v){out|=rec(a,cover,i+1,rem,memo)<<(r.q==1?v:0);for(int j=0;j<5;++j)rem[j]-=r.c[j];}return memo[k]=out;
}
uint64_t tcounts(vector<int>a){int mask=0;for(auto i:a)for(int j=0;j<5;++j)if(pats[i].c[j])mask|=1<<j;if(mask!=31)return 0;
 sort(a.begin(),a.end(),[](int a,int b){int x=0,y=0;for(int j=0;j<5;++j){x+=pats[a].c[j]>0;y+=pats[b].c[j]>0;}return x==y?a<b:x<y;});
 vector<int> cover(a.size()+1);for(int i=(int)a.size()-1;i>=0;--i){cover[i]=cover[i+1];for(int j=0;j<5;++j)if(pats[a[i]].c[j])cover[i]|=1<<j;}
 map<State,uint64_t>memo;auto out=rec(a,cover,0,{p,p,p,p,p},memo);uint64_t good=0;for(int t=1;t<=p-12;t+=2)if(out>>t&1)good|=uint64_t(1)<<t;return good;
}
void printT(uint64_t a){for(int i=0;i<64;++i)if(a>>i&1)cout<<" "<<i;cout<<"\n";}
void printrows(vector<int>const&a){for(auto i:a){cout<<" (";for(int x:pats[i].c)cout<<x<<",";cout<<pats[i].q<<")";}cout<<"\n";}
set<W> seen[4];set<Sol> candidates;I survivors[4]={};I fullpairs=0;
void full(W const&w){++fullpairs;I d=w[15];assert(d);Sol a{};for(int j=0;j<4;++j){a[j]=w[31^(1<<j)]*(j%2?1:-1);}a[4]=L*d-a[0]-a[1]-a[2]-a[3];a[5]=d;if(d<0){for(auto&x:a)x=-x;d=-d;}
 if(!(0<a[0]&&a[0]<=a[1]&&a[1]<=a[2]&&a[2]<=a[3]&&a[3]<=a[4]&&a[4]<U*d))return;
 I g=0;for(auto x:a)g=gcd(g,x);for(auto&x:a)x/=g;candidates.insert(a);
}
void explore(W const&w,int rank){
 if(rank==4){full(w);return;}
 if(!seen[rank].insert(w).second)return;
 vector<int>a;set<W> next;
 for(int j=0;j<(int)rows.size();++j){W z=extend(w,rows[j],rank);if(z==W{})a.push_back(j);else if(independent(z))next.insert(z);}
 auto T=tcounts(a);if(T){++survivors[rank];cout<<"DEFICIENT rank="<<rank+1<<" W=";for(auto x:w)cout<<x<<",";cout<<" T";printT(T);printrows(a);}
 for(auto const&z:next)explore(z,rank+1);
}
int main(int argc,char**argv){p=argc>1?stoi(argv[1]):17;assert(p>=13&&p<=21&&p%2);U=p-2;L=2*U;makepoly();array<int,5>a{};int excess=(p-13)/2;
 for(int q:{1,2})for(int n=q+1;n<=q+1+excess;++n)comps(0,n,a,q);
 for(auto const&r:pats){rows.push_back(reduced(r));}cout<<"p="<<p<<" patterns="<<pats.size()<<"\n";W one{};one[0]=1;
 for(int i=0;i<(int)pats.size();++i)if(pats[i].q==1){auto z=extend(one,rows[i],0);if(independent(z))explore(z,1);}
 cout<<"rank2 spaces="<<seen[1].size()<<" survivors="<<survivors[1]<<" rank3 spaces="<<seen[2].size()<<" survivors="<<survivors[2]<<" rank4 spaces="<<seen[3].size()<<" survivors="<<survivors[3]<<" full extensions="<<fullpairs<<" unique sorted candidates="<<candidates.size()<<endl;
 int count=0;for(auto const&x:candidates){vector<int> allow;for(int j=0;j<(int)pats.size();++j){auto&r=pats[j];I n=0;for(int i=0;i<5;++i)n+=x[i]*r.c[i];if(n==p*x[5]*(accumulate(r.c.begin(),r.c.end(),0)-r.q))allow.push_back(j);}auto T=tcounts(allow);if(T){++count;cout<<"DEFICITS ";for(int i=0;i<5;++i)cout<<x[i]<<",";cout<<" / "<<p*x[5]<<" T";printT(T);printrows(allow);}}cout<<"full rank survivors="<<count<<endl;
}
