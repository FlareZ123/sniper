#include <bits/stdc++.h>
using namespace std;
using ll=long long;
struct Root {vector<int> b; vector<pair<int,int>> ch;};
vector<vector<Root>> roots(int t,int m){
 vector<vector<Root>> R(t+1);
 for(int q=1;q<=t;q++){
  vector<int> x(m);function<void(int,int)> rec=[&](int i,int rem){
   if(i==m-1){x[i]=rem;Root r;int p=0;for(int j=0;j<m;j++){r.b.push_back(p++);if(x[j])r.ch.push_back({p,x[j]});p+=m*x[j];}assert(p==q*m);R[q].push_back(move(r));return;}
   for(int z=0;z<=rem;z++){x[i]=z;rec(i+1,rem-z);}
  };rec(0,q-1);
 }
 return R;
}
struct Interval{ll L,H;};
Interval extremal(const vector<ll>&a,int t,int m,const vector<vector<Root>>&R){
 int n=a.size();vector<vector<Interval>> d(t+1,vector<Interval>(n));
 for(int q=1;q<=t;q++)for(int l=0;l+q*m<=n;l++){
  ll L=LLONG_MAX,H=LLONG_MIN;
  for(auto &r:R[q]){ll s=0,M=0;for(int i:r.b){s+=a[l+i];M=max(M,a[l+i]);}ll u=s-M,v=s;for(auto [i,z]:r.ch){u=max(u,d[z][l+i].L);v=min(v,d[z][l+i].H);}L=min(L,u);H=max(H,v);}
  d[q][l]={L,H};
 }
 return d[t][0];
}
// All values doubled, so test integer threshold s, including half-integers.
bool feasible(const vector<ll>&a,int t,int m,const vector<vector<Root>>&R,ll s){
 int n=a.size();vector<vector<bool>> d(t+1,vector<bool>(n));
 for(int q=1;q<=t;q++)for(int l=0;l+q*m<=n;l++){
  for(auto &r:R[q]){
   bool ok=true;for(auto [i,z]:r.ch)if(!d[z][l+i]){ok=false;break;}if(!ok)continue;
   ll v=0,M=0;for(int i:r.b){v+=a[l+i];M=max(M,a[l+i]);}if(v-M<=s&&s<=v){d[q][l]=true;break;}
  }
 }
 return d[t][0];
}
int main(int argc,char**argv){
 int t=argc>1?atoi(argv[1]):5,m=argc>2?atoi(argv[2]):4,N=argc>3?atoi(argv[3]):10000;
 uint64_t seed=1313979ULL+t*1009+m;mt19937_64 g(seed);auto R=roots(t,m);long long checks=0;
 vector<ll>a(t*m);ll wide=0;
 for(int it=0;it<N;it++){
  for(auto &x:a){int mode=it%6;switch(mode){case 0:x=2*(g()%11);break;case 1:x=2*(1LL<<(g()%10));break;case 2:x=2*(g()%101);break;case 3:x=2*(g()%5?g()%4:g()%1000);break;case 4:x=2*(g()%2);break;case 5:x=2*(g()%10?g()%100:g()%100000);break;}}
  auto [L,H]=extremal(a,t,m,R);
  if(L>H){cerr<<"L>H! "<<t<<","<<m<<" "<<L<<","<<H<<"\n";return 1;}
  wide=max(wide,H-L);
  // endpoints and 3 intermediate levels; additional integer/half-integer exhaustive small widths
  vector<ll> ss{L,H,(L+H)/2,L+(ll)(g()%(H-L+1)),L+(ll)(g()%(H-L+1))};if(H-L<=30)for(ll s=L;s<=H;s++)ss.push_back(s);
  for(ll s:ss){checks++;if(!feasible(a,t,m,R,s)){
    cout<<"GAP t="<<t<<" m="<<m<<" case="<<it<<" L="<<L<<" H="<<H<<" s="<<s<<" values=";for(ll x:a)cout<<x<<",";cout<<"\n";return 2;
  }}
  if((it+1)%10000==0)cerr<<"cases "<<it+1<<" checks "<<checks<<"\n";
 }
 cout<<"PASS t="<<t<<" m="<<m<<" N="<<N<<" threshold checks="<<checks<<" max width="<<wide<<" seed="<<seed<<"\n";
}
