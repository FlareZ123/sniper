#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long; using V=array<ll,4>;
const ll INF=1LL<<60;
ll mod(ll a,ll b){ll r=a%b;return r<0?r+b:r;}
ll inv(ll a,ll m){for(ll b=1;b<m;b++)if(a*b%m==1)return b;abort();}
ll sum(V a){return accumulate(a.begin(),a.end(),0LL);}
V plusv(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V minusv(V a,V b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
V maxv(V a,V b){for(int i=0;i<4;i++)a[i]=max(a[i],b[i]);return a;}
bool le(V a,V b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
void insert_min(vector<V>& a,V x){for(V y:a)if(le(y,x))return;a.erase(remove_if(a.begin(),a.end(),[&](V y){return le(x,y);}),a.end());a.push_back(x);}
struct Result {ll M=-1,onset=INF,persistent=INF,hits=0,env=0,firstalign=-1;V witness{};};
struct Family{
 ll P,Q,b,e,L,d,bi,ei,f; V u,v;
 vector<ll>T0,T1,T2,T3,threshold;
 Family(ll P_,ll Q_,ll b_,ll e_):P(P_),Q(Q_),b(b_),e(e_),L(P*Q),d(2*L),bi(inv(b,P)),ei(inv(e,Q)),f(2*Q-2*e-1),u{0,Q,2*Q*b,Q*(2*P-2*b-1)},v{2*P*e,P*f,0,P},T0(L,INF),T1(L,INF),T2(L,INF),T3(L,INF),threshold(L,INF){assert(P>=2&&Q>=2&&b>0&&b<P&&e>0&&e<Q);assert(sum(u)==d&&sum(v)==d);}
 V F(ll s,ll t){V a{};for(int j=0;j<4;j++)a[j]=s*u[j]+t*v[j];return a;}
 ll shift(ll A,ll B){return mod(B*bi,P)*Q+mod(A*ei,Q)*P*f;}
 ll posmod(ll n){return mod(n-1,L)+1;}
 void build(){
   for(ll A=1;A<=Q;A++)for(ll B=1;B<=P;B++){
     ll g=shift(A,B),cost=2*P*A+2*Q*B+1;
     ll h=mod(-g,L),h3=mod(g+cost-1,L);
     T1[h]=min(T1[h],cost);T3[h3]=min(T3[h3],cost);
   }
   // Quotient/remainder separation: represent h=Q*r+rho with 1<=rho<=Q
   // and similarly h=P*r+rho.  Exact cyclic min-plus transform.
   for(ll r=0;r<P;r++){
     ll m=INF;for(ll B=1;B<=P;B++)m=min(m,2*B+mod(r+mod(B*bi,P),P));
     for(ll rho=1;rho<=Q;rho++)T0[mod(Q*r+rho,L)]=Q*m+rho+1;
   }
   for(ll r=0;r<Q;r++){
     ll m=INF;for(ll A=1;A<=Q;A++)m=min(m,2*A+mod(r+mod(A*ei,Q)*f,Q));
     for(ll rho=1;rho<=P;rho++)T2[mod(P*r+rho,L)]=P*m+rho+1;
   }
   for(ll h=0;h<L;h++)threshold[h]=max({T0[h],T1[h],T2[h]});
 }
 // Enumerates all signed slack vectors at the given defect/coset. Label 4 means ordinary.
 array<vector<V>,5> slacks(ll M,ll h){
   array<vector<V>,5> out;
   for(ll A=0;2*P*A<=M;A++)for(ll B=0;2*P*A+2*Q*B<=M;B++){
     ll rem=M-2*P*A-2*Q*B;
     for(ll C=mod(h+shift(A,B),L);C<=rem;C+=L){
       ll D=rem-C;
       V w{2*P*A-1,C-1,2*Q*B-1,D-1};
       int zeros=(A==0)+(B==0)+(C==0)+(D==0);if(zeros>1)continue;
       int lab=A==0?0:C==0?1:B==0?2:D==0?3:4;
       assert(sum(w)==M-4);
       out[lab].push_back(w);
     }
   }
   return out;
 }
 struct Shift{ll s,t,z;};
 Shift delta(V w,V ref){
   V dlt=minusv(w,ref);assert(dlt[0]%(2*P)==0&&dlt[2]%(2*Q)==0);
   ll s=mod(dlt[2]/(2*Q)*bi,P),t=mod(dlt[0]/(2*P)*ei,Q);
   V b=F(s,t);ll x=dlt[1]-b[1];assert(x%L==0);ll z=mod(x/L,2);V c=F(s+z*P,t);
   for(int a=0;a<4;a++)assert((dlt[a]-c[a])%d==0);
   return {s,t,z};
 }
 vector<V> req(ll i,ll j,ll z,const vector<pair<V,Shift>>& W){
   vector<V> out;
   for(auto [w,h]:W){
     ll S=i+z*P-h.s-h.z*P,T=j-h.t;
     ll s=mod(S,P),t=mod(T,Q),Z=mod((S-s)/P+(T-t)/Q,2);
     if(Z==0)insert_min(out,plusv(F(s,t),w));else{
       insert_min(out,plusv(F(s+P,t),w));insert_min(out,plusv(F(s,t+Q),w));
     }
   }return out;
 }
 void evaluate(ll M,ll h,Result& res){
   auto W=slacks(M,h);for(int lab=0;lab<4;lab++)assert(!W[lab].empty());
   V ref=W[1][0];array<vector<pair<V,Shift>>,5> Ws;
   for(int l=0;l<5;l++)for(V w:W[l])Ws[l].push_back({w,delta(w,ref)});
   for(ll i=0;i<P;i++)for(ll j=0;j<Q;j++)for(ll z=0;z<2;z++){
     vector<V> ord=req(i,j,z,Ws[4]);
     vector<V> env=req(i,j,z,Ws[0]);
     for(int l=1;l<4;l++){
       auto nxt=req(i,j,z,Ws[l]); vector<V> tmp;
       for(V a:env)for(V b:nxt){V x=maxv(a,b);bool bad=false;for(V o:ord)if(le(o,x)){bad=true;break;}if(!bad)insert_min(tmp,x);}
       env.swap(tmp);if(env.empty())break;
     }
     for(V x:env){
       assert(*min_element(x.begin(),x.end())>=0);
       assert((sum(x)-(M-4))%d==0);
       ll k=(sum(x)-(M-4))/d;if(k<1)continue;
       res.env++;res.onset=min(res.onset,k);
       for(int l=0;l<4;l++){
         bool pers=true;for(V o:ord){bool blocked=false;for(int a=0;a<4;a++)if(a!=l&&o[a]>x[a])blocked=true;if(!blocked){pers=false;break;}}
         if(pers&&k<res.persistent){res.persistent=k;res.witness=x;}
       }
     }
   }
 }
 Result run(ll maxM){build();Result result;vector<pair<ll,ll>> todo;for(ll h=0;h<L;h++)if(threshold[h]<INF)todo.push_back({threshold[h],h});sort(todo.begin(),todo.end());size_t end=0;
   ll first=-1;for(ll M=1;M<=maxM;M++){
     while(end<todo.size()&&todo[end].first<=M)end++;
     Result res;res.M=M;
     for(size_t p=0;p<end;p++){
       ll h=todo[p].second;
       if(T3[mod(M-h,L)]>M)continue;
       if(first<0)first=M;
       res.hits++;evaluate(M,h,res);
     }
     if(res.env){res.firstalign=first;return res;}
   }
   result.firstalign=first;return result;
 }
};
int main(int argc,char**argv){
 if(argc==5){ll P=atoll(argv[1]),Q=atoll(argv[2]),b=atoll(argv[3]),e=atoll(argv[4]);Family a(P,Q,b,e);auto r=a.run(6*a.d);cout<<P<<","<<Q<<","<<b<<","<<e<<","<<r.M<<","<<r.onset<<","<<r.persistent<<","<<r.firstalign<<","<<r.hits<<","<<r.env;for(ll x:r.witness)cout<<","<<x;cout<<"\n";return 0;}
 int maxP=argc>1?atoi(argv[1]):40;int radi=argc>2?atoi(argv[2]):5;
 cout<<"P,Q,b,e,M,onset,persistent,firstalign,hits,env,x0,x1,x2,x3\n";
 for(int P=argc>3?atoi(argv[3]):5;P<=maxP;P++){int Q=P-1;
 for(int b=max(1,P/2-radi);b<=min(P-1,P/2+radi);b++)if(gcd(P,b)==1)
 for(int e=max(1,Q/2-radi);e<=min(Q-1,Q/2+radi);e++)if(gcd(Q,e)==1){Family a(P,Q,b,e);auto r=a.run(6*a.d);cout<<P<<","<<Q<<","<<b<<","<<e<<","<<r.M<<","<<r.onset<<","<<r.persistent<<","<<r.firstalign<<","<<r.hits<<","<<r.env;for(ll x:r.witness)cout<<","<<x;cout<<"\n";}
 }
}
