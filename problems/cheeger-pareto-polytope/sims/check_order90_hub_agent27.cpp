// Exact finite hub-port classification for n=90, h=3/2, H10, all Q4.
// C++17, integer operations only. The manuscript proves the reduction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using A=array<int,6>; using Row=array<int,13>;
vector<A> all(int cap){
 vector<A> v;int lim=1;for(int i=0;i<6;i++)lim*=cap+1;
 for(int i=0;i<lim;i++){A a;int x=i;for(int j=0;j<6;j++){a[j]=x%(cap+1);x/=cap+1;}v.push_back(a);}return v;
}
vector<Row> profiles(){
 auto as=all(2),bs=all(4);vector<Row> ps;
 for(auto a:as){
  int sa=accumulate(a.begin(),a.end(),0);int al[6],ah[6],atl[6],ath[6];
  for(int k=0;k<6;k++){
   int sum=0;al[k]=9;ah[k]=0;
   for(int j=0;j<6;j++)if(j!=k&&j!=5-k){sum+=a[j];al[k]=min(al[k],a[j]);ah[k]=max(ah[k],a[j]);}
   atl[k]=sum-ah[k];ath[k]=sum-al[k];
  }
  for(auto b:bs){int sb=accumulate(b.begin(),b.end(),0),r=sa+sb;
   for(int d=2;d<=5;d++){
    // Averaging the type-A and type-B selections gives these necessary bounds.
    if(sa>3*(d-2)||sb-sa>3*(d-2))continue;
    bool ok=true;
    for(int k=0;k<6;k++){
     int x[4],n=0;for(int j=0;j<6;j++)if(j!=k&&j!=5-k)x[n++]=b[j];sort(x,x+4);
     int base=d-r-2+2*(a[k]+b[k]);
     // Exact extrema of delta over all 40 size-ten cross selections.
     if(base+2*(al[k]+x[0]+x[1])<0||base+2*(ah[k]+x[2]+x[3])>2||base+2*(atl[k]+x[0])<0||base+2*(ath[k]+x[3])>2){ok=false;break;}
    }
    if(ok){Row p{};p[0]=d;copy(a.begin(),a.end(),p.begin()+1);copy(b.begin(),b.end(),p.begin()+7);ps.push_back(p);}
   }
  }
 }
 sort(ps.begin(),ps.end());assert(adjacent_find(ps.begin(),ps.end())==ps.end());return ps;
}
set<A> valid_degrees(){
 vector<pair<int,int>> E;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)E.push_back({i,j});set<A> out;int valid=0;
 for(int m=0;m<(1<<15);m++)if(__builtin_popcount((unsigned)m)==10){
  A d{};vector<pair<int,int>> edges;for(int j=0;j<15;j++)if(m>>j&1){auto [u,v]=E[j];edges.push_back({u,v});++d[u];++d[v];}
  bool ok=true;for(int s=1;s<64;s++){int n=__builtin_popcount((unsigned)s);if(n>3)continue;int c=0;for(auto [u,v]:edges)c+=((s>>u)^(s>>v))&1;if(2*c<3*n){ok=false;break;}}
  if(ok){++valid;sort(d.begin(),d.end());out.insert(d);}
 }
 cout<<"valid labeled H graphs="<<valid<<" degree multisets="<<out.size()<<"\n";return out;
}
Row uniform(int d,int a,int b){Row p{};p[0]=d;fill(p.begin()+1,p.begin()+7,a);fill(p.begin()+7,p.end(),b);return p;}
using Multi=array<Row,6>;
set<Multi> expected(){
 set<Multi> out;
 auto add=[&](Multi a){sort(a.begin(),a.end());out.insert(a);};
 Row z2=uniform(2,0,0),z3=uniform(3,0,0),p4=uniform(4,1,2),p5=uniform(5,1,2);
 add({z2,z2,z3,p4,p4,p5});add({z2,z3,z3,p4,p4,p4});
 for(int j=1;j<=12;j++){Row l=z3,h=p5;++l[j];--h[j];add({z2,z2,l,p4,p4,h});}
 return out;
}
int main(){
 auto ps=profiles();cout<<"scalar profiles="<<ps.size()<<"\n";assert(ps.size()==49);
 auto ds=valid_degrees();
 Row target{};target[0]=20;fill(target.begin()+1,target.begin()+7,3);fill(target.begin()+7,target.end(),6);
 Multi picked{};long long allm=0;set<Multi> retained;
 auto go=[&](auto&& self,int start,int k,Row rem)->void{
  int left=6-k;if(rem[0]<2*left||rem[0]>5*left)return;
  for(int j=1;j<=12;j++)if(rem[j]<0||rem[j]>(j<=6?2:4)*left)return;
  if(!left){assert(all_of(rem.begin(),rem.end(),[](int x){return x==0;}));++allm;A d{};for(int i=0;i<6;i++)d[i]=picked[i][0];sort(d.begin(),d.end());if(ds.count(d))retained.insert(picked);return;}
  for(int i=start;i<(int)ps.size();i++){
   Row r=rem;bool ok=true;for(int j=0;j<13;j++){r[j]-=ps[i][j];if(r[j]<0){ok=false;break;}}
   if(ok){picked[k]=ps[i];self(self,i,k+1,r);}
  }
 };go(go,0,0,target);
 cout<<"assembled port multisets="<<allm<<" retained after internal H cuts="<<retained.size()<<"\n";
 assert(allm==32);assert(retained==expected());
 cout<<"PASS: two uniform classes and twelve one-port transfers, no other classes\n";
}
