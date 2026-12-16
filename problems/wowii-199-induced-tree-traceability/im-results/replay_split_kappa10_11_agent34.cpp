// Exact arithmetic replay of the k=10,11 split-graph proof (C++17).
// g++ -O3 -std=c++17 replay_split_kappa10_11_agent34.cpp -o replay && ./replay
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
#include <vector>
using namespace std;
using Key=array<int,5>;
const vector<array<int,3>> weights={
 {0,4,1},{1,7,1},{1,7,2},{1,8,1},{1,8,2},{2,6,1},{2,7,2},
 {3,6,1},{4,4,1},{4,5,1},{4,13,3},{5,4,1},{6,3,1},{7,2,1},
 {8,1,1},{9,0,1},{45,52,3},{50,47,3},{52,45,3},{53,43,3},
 {56,41,4},{56,42,3},{58,39,3}
};
// Aggregate certificate: total n, outside-minus-base s, cross-pair distance.
bool obstruction(int k,Key z){
 auto [m,R,c,x,a]=z;int q=m-R,b=c-a;
 for(auto [u,v,w]:weights){
  int64_t rhs=int64_t(u)*a*R-int64_t(v)*b*(R-k)+int64_t(w)*k*a*b,lhs=0;
  int count[3]={x,R-x,q};
  for(int g=0;g<3;g++)if(count[g]){
   int64_t best=INT64_MAX;
   for(int n=0;n<=a;n++)for(int s=0;s<=b;s++){
    if(n+s<k||(g==0&&s)||(g==1&&n==0)||(g==2&&n==a))continue;
    int64_t val=int64_t(u)*n+int64_t(v)*s*(g==2?1:-1)+int64_t(w)*(b*n+a*s-2*n*s);
    best=min(best,val);
   }
   if(best==INT64_MAX)return true; // no allowable column of a required group
   lhs+=count[g]*best;
  }
  if(lhs>rhs)return true;
 }
 return false;
}
struct Row{int n,p,b,s;bool f;};
struct Tail{vector<int> o,b,t;};
int ceildiv(int a,int b){assert(b>0);return a<=0?0:(a+b-1)/b;}
vector<int> tails(int q,int F,int total){vector<int>L(F+1,q);for(int j=1;j<=F;j++)L[j]=ceildiv(total-(j-1)*q,F-j+1);return L;}
Tail make_tails(int q,int R,int F,int out,int bas,bool Afull){auto o=tails(q,F,out);if(Afull && F)o[1]=q;return {o,tails(R,F,bas),tails(q+R,F,F*q)};}
int grow(int k,int m,int p,int b,int s,const Tail& L,int maxs){
 while(s<m-k && s<=maxs){int j=m-k-s;if(j>=int(L.o.size()))break;
  int ns=max({s,max(p,L.o[j])+max(b,L.b[j]),L.t[j]});if(ns==s)break;s=ns;
 }
 return s;
}
// Returns true only if a noncomplete saturated closure is impossible.
bool closure(int k,int m,int R,int c,const vector<int>& co){
 int h=k/2,q=m-R;vector<Row>rows{{1,0,R,R,false}};int required=k*R;
 for(int p=0;p<=h;p++){int n=co[p]-(p==0);required+=p*co[p];if(n){int b=max({0,R-k+p,1-p});rows.push_back({n,p,b,p+b,false});}}
 while(true){
  auto old=rows;int F=0;for(auto&r:rows)if(r.f)F+=r.n;
  for(auto&r:rows)if(!r.f&&(r.s>=m-k||r.s>m-F-2)){r.f=true;r.s=m;}
  F=0;int out=0,bas=0;for(auto&r:rows)if(r.f){F+=r.n;out+=r.n*(q-r.p);bas+=r.n*r.p;}
  if(F>=m-2)return true;
  Tail L=make_tails(q,R,F,out,bas,rows[0].f);
  for(auto&r:rows)if(!r.f){r.s=grow(k,m,r.p,r.b,r.s,L,m-F-2);if(r.s>=m-k||r.s>m-F-2){r.f=true;r.s=m;}}
  F=out=bas=0;for(auto&r:rows)if(r.f){F+=r.n;out+=r.n*(q-r.p);bas+=r.n*r.p;}
  if(F>=m-2)return true;
  // Minimize separately the extra full rows' missing outside and base incidences.
  vector<int> ps;for(auto&r:rows)if(!r.f)for(int z=0;z<r.n;z++)ps.push_back(r.p);sort(ps.begin(),ps.end());
  vector<int> pref(ps.size()+1);partial_sum(ps.begin(),ps.end(),pref.begin()+1);
  bool possible=false;
  for(int G=F;G<=m-3;G++){
   int extra=G-F;if(extra>int(ps.size()))break;
   int lo=out+q*extra-(pref.back()-pref[ps.size()-extra]),lb=bas+pref[extra];
   Tail Lg=make_tails(q,R,G,lo,lb,rows[0].f);
   int maxsum=F*R;vector<int>gains;int left=extra;
   for(auto&r:rows)if(!r.f){
    int cap=min({R,m-G-2,m-k-1});
    // At a hypothesized original size cap, check all possible final nonfull sizes.
    while(cap>=r.p+r.b){
     int ss=grow(k,m,r.p,cap-r.p,max(cap,r.s),Lg,m-G-2),smax=min(m-k-1,m-G-2);bool ok=false;
     for(int s=ss;s<=smax;s++){
      int t=m-s,delta=t-1-k,upper=min({R,k,(k+R-cap)/2});
      if(t*max(0,G-delta)<=G*upper){ok=true;break;}
     }
     if(ok)break;cap--;
    }
    if(cap<r.p+r.b || r.s>m-G-2){left-=r.n;maxsum+=r.n*R;}
    else{maxsum+=r.n*cap;for(int z=0;z<r.n;z++)gains.push_back(R-cap);}
   }
   if(left>=0&&left<=int(gains.size())){
    sort(gains.rbegin(),gains.rend());maxsum+=accumulate(gains.begin(),gains.begin()+left,0);
    if(maxsum>=required){possible=true;break;}
   }
  }
  if(!possible)return true;
  bool change=false;for(int i=0;i<int(rows.size());i++)if(rows[i].s!=old[i].s||rows[i].f!=old[i].f)change=true;
  if(!change)return false;
 }
}
int lower(int k,int m,int R,int c,int x){int h=k/2,D=h*(c-1)-k*(m-R);if(x>k||(x==R&&x==k))return c;return x>k-h?max(k,c-D/(x-k+h)):k;}
void run(int k){
 int h=k/2;long long good=0,bad=0,cert=0;vector<Key> large;map<tuple<int,int,int>,long long>bd;
 for(int R=1;R<=k+1;R++)if(3*R>2*k)for(int m=(4*k+2)/3+1;m<=(2*k*R-5*h)/(2*k-3*h);m++){
  int q=m-R;if(q<0)continue;
  for(int c=m+1;c<=(3*m-3)/2;c++){
   if(c*R<k*m||h*(c-1)<k*q)continue;
   if(q>=k){
    for(int x=1;x<=R;x++)for(int a=lower(k,m,R,c,x);a<=min(c,max(2*x,3*x-9)-1);a++){
     Key z{m,R,c,x,a};if(obstruction(k,z))cert++;else large.push_back(z);
    }
    continue;
   }
   bool pass5=true,pass9=true;for(int x=1;x<=R;x++){int a=lower(k,m,R,c,x);pass5&=a>=3*x-5;pass9&=a>=max(2*x,3*x-9);}if(pass5||pass9)continue;
   vector<int>co(h+1);int H=min(h,q);
   auto rec=[&](auto&&self,int p,int rem,int inc)->void{
    if(p==H){
     co[p]=rem;if(inc+p*rem<k*q)return;co[0]++;
     if(closure(k,m,R,c,co))good++;
     else{
      bad++;bd[{m,R,c}]++;
      if(k==10){assert(m==19&&R==11&&c==27&&co==vector<int>({1,0,0,25,0,1}));}
      else{assert(q==10&&R>=11&&R<=12&&m==R+10&&c>=29&&c<=31&&co[5]==0&&co[4]>=20&&co[0]<=3);}
     }
     co[0]--;return;
    }
    for(int n=0;n<=rem;n++){if(inc+p*n+H*(rem-n)<k*q)break;co[p]=n;self(self,p+1,rem-n,inc+p*n);}
   };rec(rec,0,c-1,0);
  }
 }
 if(k==10){assert(cert==138&&good==855113&&bad==1);assert((large==vector<Key>{{21,11,22,11,22},{21,11,23,11,23},{22,11,23,11,23}}));assert((bd==map<tuple<int,int,int>,long long>{{{19,11,27},1}}));}
 else{assert(cert==185&&good==1022659&&bad==156);assert((large==vector<Key>{{23,12,26,12,26}}));assert((bd==map<tuple<int,int,int>,long long>{{{21,11,29},4},{{21,11,30},27},{{22,12,29},4},{{22,12,30},27},{{22,12,31},94}}));}
 cout<<"k="<<k<<" strict integer certificates="<<cert<<" large exceptions="<<large.size()<<" small profiles eliminated="<<good<<" analytic residual="<<bad<<" PASS\n";
}
int main(){run(10);run(11);}
