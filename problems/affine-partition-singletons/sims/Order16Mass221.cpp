// Exact moment obstructions for 276-line packings of AG(3,17).
// C++17, no external libraries. Every search is over a necessary system.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int q=17;
int m(int x){ x%=q; return x<0?x+q:x; }
int pw(int x,int n){int a=1;while(n-- >0)a=m(a*x);return a;}
int inv(int x){assert(m(x));return pw(m(x),15);}
using V=vector<int>;
struct M{int i,j,e,w,l,d;};
uint64_t code(const V& v){uint64_t c=0;assert(v.size()<=15);for(int x:v){assert(0<=x&&x<17);c=17*c+x;}return c;}
int eval(const V &a,int x){int y=0;for(auto it=a.rbegin();it!=a.rend();++it)y=m(y*x+*it);return y;}
vector<V> four_orbits(){
 set<V> reps;
 for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
  V z={a,b,c,d},best=z;
  for(int s=1;s<17;s++)for(int t=0;t<17;t++){
   V w;for(int x:z)w.push_back(m(s*x+t));sort(w.begin(),w.end());best=min(best,w);
  }
  reps.insert(best);
 }
 return {reps.begin(),reps.end()};
}
void fixed_axis(){
 auto zs=four_orbits();cout<<"s=1 four-zero orbits "<<zs.size()<<"\n";
 for(int k:{3,5,7,9,15}){
  vector<pair<int,int>> tests;
  for(int e=1;e<=15;e++)for(int j=1;j<e;j++)if((e-j+k*j)%16==0)tests.emplace_back(e,j);
  assert(!tests.empty());auto [e,j]=tests[0];
  uint64_t monic=0,range=0,full=0;
  if(e>=4)for(auto z:zs){
   int t0=0;while(find(z.begin(),z.end(),t0)!=z.end())++t0;
   auto R=[&](int t){int r=1;for(int x:z)r=m(r*(t-x));return r;};
   for(int d=0;d<=e-4;d++){
    int n=1;for(int h=0;h<d;h++)n*=17;
    for(int u=0;u<n;u++){
     ++monic; V a(d+1,1);int v=u;for(int h=0;h<d;h++){a[h]=v%17;v/=17;}
     int lead=m(R(t0)*eval(a,t0));if(!lead)continue;lead=inv(lead);
     array<V,17> pre;bool ok=true;
     for(int t=0;t<17;t++){
      int f=m(lead*R(t)*eval(a,t));bool zero=find(z.begin(),z.end(),t)!=z.end();
      if((f==0)!=zero){ok=false;break;}
      if(zero)pre[t]={0};else if(t==t0)pre[t]={1};else for(int x=1;x<17;x++)if(pw(x,j)==f)pre[t].push_back(x);
      if(pre[t].empty()){ok=false;break;}
     }
     if(!ok)continue;
     ++range;V c(17);
     function<void(int)> visit=[&](int t){if(t<17){for(int x:pre[t]){c[t]=x;visit(t+1);}return;}
      for(auto [E,J]:tests)for(int a=0;a<=15-E;a++){int s=0;for(int t=0;t<17;t++)s=m(s+pw(t,a)*pw(c[t],J));if(s)return;}
      ++full;
     };visit(0);
    }
   }
  }
  cout<<"s=1 k="<<k<<" lowest="<<e<<","<<j<<" monic="<<monic<<" range="<<range<<" survivors="<<full<<"\n";assert(full==0);
 }
}
vector<V> profiles(int k,int h,const vector<M>& ms){
 bool seen[17][17]={};vector<pair<int,int>> reps;
 for(int x=0;x<17;x++)for(int y=0;y<17;y++)if((x||y)&&!seen[x][y]){
  reps.emplace_back(x,y);for(int a=0;a<h;a++)seen[m(x*pw(3,16/h*a))][m(y*pw(3,16/h*k*a))]=true;
 }
 assert((int)reps.size()==288/h);int s=16/h;
 vector<V> orbit;for(auto [x,y]:reps){V v;for(auto z:ms)v.push_back(m(pw(x,z.i)*pw(y,z.j)));orbit.push_back(v);}
 unordered_set<uint64_t> seen_profiles;vector<V> out;V acc(ms.size());vector<int> ids;
 uint64_t n=0,not_line=0,low=0;
 function<void(int)> rec=[&](int start){
  if((int)ids.size()==s){++n;
   auto [x,y]=reps[ids[0]];bool nonradial=false;
   for(int a:ids)for(int b=0;b<h;b++){
    auto [u,v]=reps[a];u=m(u*pw(3,16/h*b));v=m(v*pw(3,16/h*k*b));
    if(m(x*v-y*u))nonradial=true;
   }
   if(!nonradial)return;
   ++not_line;
   for(int j=0;j<(int)ms.size();j++)if(ms[j].d<0&&acc[j])return;
   ++low;
   if(seen_profiles.insert(code(acc)).second)out.push_back(acc);
   return;
  }
  for(int i=start;i<=(int)reps.size()-(s-(int)ids.size());i++){
   ids.push_back(i);for(int j=0;j<(int)ms.size();j++)acc[j]=m(acc[j]+orbit[i][j]);rec(i+1);
   for(int j=0;j<(int)ms.size();j++)acc[j]=m(acc[j]-orbit[i][j]);
   ids.pop_back();
  }
 };rec(0);
 cout<<"profiles k="<<k<<" s="<<s<<" orbits="<<reps.size()<<" combinations="<<n<<" nonline="<<not_line<<" low="<<low<<" unique="<<out.size()<<"\n";
 return out;
}
void varying_axis(int s,int k,int u){
 int h=16/s,mu=pw(3,u);vector<M> ms;
 for(int e=1;e<=8;e++)for(int j=0;j<=e;j++){
  int i=e-j,w=(i+k*j)%16;if(w%h)continue;
  int l=0;while(pw(mu,l)!=pw(3,w))++l;assert(l<s);
  int d=e-4-l<0?-1:(e-4-l)/s;
  ms.push_back({i,j,e,w,l,d});
 }
 // At t=0 the holes are a single nonradial order-16 orbit plus 0;
 // independently scale x,y so this orbit contains (1,1).
 for(auto z:ms)if(z.l==0&&z.d<0){cout<<"s="<<s<<" k="<<k<<" u="<<u<<" low-degree origin contradiction\n";return;}
 auto ps=profiles(k,h,ms);unordered_set<uint64_t> allowed;for(auto &v:ps)allowed.insert(code(v));
 vector<int> bs=s==2?V{2,3,4,5,6,7,8}:V{1};
 for(int b:bs){
  auto R=[&](int t){return s==2?m((t*t-1)*(t*t-b*b)):m(pw(t,4)-1);};
  V ts;bool seen[17]={};for(int t=1;t<17;t++)if(R(t)&&!seen[t]){ts.push_back(t);for(int a=0;a<s;a++)seen[m(t*pw(mu,a))]=true;}
  assert((int)ts.size()==12/s);
  int a0=ts[0],a1=ts[1];int x0=pw(a0,s),x1=pw(a1,s),base=m(s*inv(R(0)));
  vector<V> A,B;
  auto normalized=[&](const V& v,int t){V w;for(int i=0;i<(int)ms.size();i++)w.push_back(m(v[i]*inv(m(R(t)*pw(t,ms[i].l)))));return w;};
  auto good=[&](const V& v){for(int i=0;i<(int)ms.size();i++)if(ms[i].l==0&&ms[i].d==0&&v[i]!=base)return false;return true;};
  for(auto &v:ps){auto w=normalized(v,a0);if(good(w))A.push_back(w);if(s==2){auto z=normalized(v,a1);if(good(z))B.push_back(z);}}
  if(s==4)B.push_back(V{});
  uint64_t pairs=0,survivors=0;
  for(auto &a:A)for(auto &bvec:B){
   vector<array<int,3>> coef;bool ok=true;
   for(int i=0;i<(int)ms.size();i++){
    auto z=ms[i];int A0=0,A1=0,A2=0;
    if(z.d<0){if(a[i]||(s==2&&bvec[i]))ok=false;}
    else if(z.l==0){
     A0=base;
     if(z.d==0){if(a[i]!=A0||(s==2&&bvec[i]!=A0))ok=false;}
     else if(z.d==1){A1=m((a[i]-A0)*inv(x0));if(s==2&&m(A0+A1*x1)!=bvec[i])ok=false;}
     else {assert(s==2&&z.d==2);A2=m(((bvec[i]-A0)*inv(x1)-(a[i]-A0)*inv(x0))*inv(m(x1-x0)));A1=m((a[i]-A0)*inv(x0)-A2*x0);}
    }else{
     if(z.d==0){A0=a[i];if(s==2&&bvec[i]!=A0)ok=false;}
     else {assert(s==2&&z.d==1);A1=m((bvec[i]-a[i])*inv(m(x1-x0)));A0=m(a[i]-A1*x0);}
    }
    if(!ok)break;
    coef.push_back({A0,A1,A2});
   }
   if(!ok)continue;
   ++pairs;
   for(int t:ts){V v;int x=pw(t,s);for(int i=0;i<(int)ms.size();i++){auto c=coef[i];v.push_back(m(R(t)*pw(t,ms[i].l)*m(c[0]+c[1]*x+c[2]*x*x)));}if(!allowed.count(code(v))){ok=false;break;}}
   if(ok)++survivors;
  }
  cout<<"s="<<s<<" k="<<k<<" u="<<u<<" b="<<b<<" anchors="<<A.size()<<","<<B.size()<<" compatible="<<pairs<<" survivors="<<survivors<<"\n";assert(survivors==0);
 }
}
int main(){
 assert(pw(3,8)==16&&pw(3,16)==1);
 // k=1 is impossible at a hole slice (scalar orbit at t=0 for s>1).
 fixed_axis();
 for(int k:{3,5,7,9,15})varying_axis(2,k,8);
 for(int k:{3,5,7,9,15})for(int u:{4,12})varying_axis(4,k,u);
}
