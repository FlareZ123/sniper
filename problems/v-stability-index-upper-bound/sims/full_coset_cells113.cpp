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
ll inv(ll a,ll m){if(m==1)return 0; a=mod(a,m);for(ll b=1;b<m;b++)if(a*b%m==1)return b;abort();}
ll sum(V a){return accumulate(a.begin(),a.end(),0LL);}
V plusv(V a,V b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V minusv(V a,V b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
V maxv(V a,V b){for(int i=0;i<4;i++)a[i]=max(a[i],b[i]);return a;}
bool le(V a,V b){for(int i=0;i<4;i++)if(a[i]>b[i])return false;return true;}
void insert_min(vector<V>& a,V x){for(V y:a)if(le(y,x))return;a.erase(remove_if(a.begin(),a.end(),[&](V y){return le(x,y);}),a.end());a.push_back(x);}
struct Result {ll M=-1,onset=INF,persistent=INF,hits=0,env=0,firstalign=-1;V witness{};};
struct Family{
 ll P,Q,b,e,Bg,Eg,PP,QQ,L,LC,d,bi,ei,f,a,g,g0,g2,ai,fi; V u,v;
 vector<ll>T0,T1,T2,T3,threshold;
 Family(ll P_,ll Q_,ll b_,ll e_,ll a_=1,ll g_=1):P(P_),Q(Q_),b(b_),e(e_),Bg(gcd(b,P)),Eg(gcd(e,Q)),PP(P/Bg),QQ(Q/Eg),L(P*Q),LC(PP*QQ),d(2*L),bi(inv(b/Bg,PP)),ei(inv(e/Eg,QQ)),f(2*Q-2*e-g_),a(a_),g(g_),g0(2*P*Eg),g2(2*Q*Bg),ai(inv(Eg*a,Bg)),fi(inv(Bg*f,Eg)),u{0,Q*a,2*Q*b,Q*(2*P-2*b-a)},v{2*P*e,P*f,0,P*g},T0(LC,INF),T1(LC,INF),T2(LC,INF),T3(LC,INF),threshold(LC,INF){assert(P>=2&&Q>=2&&b>0&&b<P&&e>0&&e<Q&&a>0&&a%2==1&&g>0&&g%2==1&&u[3]>0&&v[1]>0);assert(sum(u)==d&&sum(v)==d);assert(gcd(Bg,Eg)==1&&gcd(Bg,a)==1&&gcd(Eg,f)==1);}
 V F(ll s,ll t){V a{};for(int j=0;j<4;j++)a[j]=s*u[j]+t*v[j];return a;}
 ll shift(ll A,ll B){return mod(B*bi,PP)*Q*a+mod(A*ei,QQ)*P*f;}
 ll posmod(ll n){return mod(n-1,LC)+1;}
 void build(){
   for(ll A=1;A<=QQ;A++)for(ll B=1;B<=PP;B++){
     ll g=shift(A,B),cost=g0*A+g2*B+1;
     ll h=mod(-g,LC),h3=mod(g+cost-1,LC);
     T1[h]=min(T1[h],cost);T3[h3]=min(T3[h3],cost);
   }
   // Quotient/remainder separation with reduced private periods PP,QQ.
   for(ll r=0;r<PP;r++){
     ll m=INF;for(ll B=1;B<=PP;B++)m=min(m,2*Bg*Eg*B+mod(r+mod(B*bi,PP)*Eg*a,PP));
     for(ll rho=1;rho<=QQ;rho++)T0[mod(QQ*r+rho,LC)]=QQ*m+rho+1;
   }
   for(ll r=0;r<QQ;r++){
     ll m=INF;for(ll A=1;A<=QQ;A++)m=min(m,2*Bg*Eg*A+mod(r+mod(A*ei,QQ)*Bg*f,QQ));
     for(ll rho=1;rho<=PP;rho++)T2[mod(PP*r+rho,LC)]=PP*m+rho+1;
   }
   for(ll h=0;h<LC;h++)threshold[h]=max({T0[h],T1[h],T2[h]});
 }
 // Enumerates all signed slack vectors at the given defect/coset. Label 4 means ordinary.
 array<vector<V>,5> slacks(ll M,ll h){
   array<vector<V>,5> out;
   for(ll A=0;g0*A<=M;A++)for(ll B=0;g0*A+g2*B<=M;B++){
     ll rem=M-g0*A-g2*B;
     for(ll C=mod(h+shift(A,B),LC);C<=rem;C+=LC){
       ll D=rem-C;
       V w{g0*A-1,C-1,g2*B-1,D-1};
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
   V dlt=minusv(w,ref);assert(dlt[0]%g0==0&&dlt[2]%g2==0);
   ll s=mod(dlt[2]/g2*bi,PP),t=mod(dlt[0]/g0*ei,QQ);
   V base=F(s,t);ll x=dlt[1]-base[1];assert(x%LC==0);x/=LC;
   ll as=mod(x*ai,Bg),at=mod(x*fi,Eg);
   s+=PP*as;t+=QQ*at;
   x-=Eg*a*as+Bg*f*at;assert(x%(Bg*Eg)==0);
   ll z=mod(x/(Bg*Eg),2);V c=F(s+z*P,t);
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
   vector<ll> I{0,P},J{0,Q};
   for(int l=0;l<5;l++)for(auto [w,h]:Ws[l]){I.push_back(h.s);J.push_back(h.t);}
   sort(I.begin(),I.end());I.erase(unique(I.begin(),I.end()),I.end());
   sort(J.begin(),J.end());J.erase(unique(J.begin(),J.end()),J.end());
   for(size_t ii=0;ii+1<I.size();ii++)for(size_t jj=0;jj+1<J.size();jj++)for(ll z=0;z<2;z++){
     ll i=I[ii],j=J[jj],area=(I[ii+1]-i)*(J[jj+1]-j);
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
       ll k=(sum(x)-(M-4))/d;assert(k>=1);
       res.env+=area;res.onset=min(res.onset,k);
       for(int l=0;l<4;l++){
         bool pers=true;for(V o:ord){bool blocked=false;for(int a=0;a<4;a++)if(a!=l&&o[a]>x[a])blocked=true;if(!blocked){pers=false;break;}}
         if(pers&&k<res.persistent){res.persistent=k;res.witness=x;}
       }
     }
   }
 }
 Result run(ll maxM){build();Result result;vector<pair<ll,ll>> todo;for(ll h=0;h<LC;h++)if(threshold[h]<INF)todo.push_back({threshold[h],h});sort(todo.begin(),todo.end());size_t end=0;
   ll first=-1;for(ll M=1;M<=maxM;M++){
     while(end<todo.size()&&todo[end].first<=M)end++;
     Result res;res.M=M;
     for(size_t p=0;p<end;p++){
       ll h=todo[p].second;
       if(T3[mod(M-h,LC)]>M)continue;
       if(first<0)first=M;
       res.hits++;evaluate(M,h,res);
     }
     if(res.env){res.firstalign=first;return res;}
   }
   result.firstalign=first;return result;
 }
};
int main(int argc,char**argv){
 if(argc==7){ll P=atoll(argv[1]),Q=atoll(argv[2]),b=atoll(argv[3]),e=atoll(argv[4]),a0=atoll(argv[5]),g0=atoll(argv[6]);Family a(P,Q,b,e,a0,g0);auto r=a.run(6*a.d);cout<<P<<","<<Q<<","<<b<<","<<e<<","<<a0<<","<<g0<<","<<r.M<<","<<r.onset<<","<<r.persistent<<","<<r.firstalign<<","<<r.hits<<","<<r.env;for(ll x:r.witness)cout<<","<<x;cout<<"\n";return 0;}
 int maxP=argc>1?atoi(argv[1]):40;int radi=argc>2?atoi(argv[2]):5;
 int minP=argc>3?atoi(argv[3]):5, maxag=argc>4?atoi(argv[4]):7, diff=argc>5?atoi(argv[5]):1;
 cout<<"P,Q,b,e,a,g,M,onset,persistent,firstalign,hits,env,x0,x1,x2,x3\n";
 for(int P=minP;P<=maxP;P++){int Q=P-diff;if(Q<2)continue;
 for(int a0=1;a0<=maxag;a0+=2)for(int g0=1;g0<=maxag;g0+=2){
 for(int b=max(1,P/2-radi);b<=min((2*P-a0-1)/2,P/2+radi);b++)if(gcd(gcd(P,b),a0)==1)
 for(int e=max(1,Q/2-radi);e<=min((2*Q-g0-1)/2,Q/2+radi);e++)if(gcd(gcd(Q,e),g0)==1&&gcd(gcd(P,b),gcd(Q,e))==1){Family a(P,Q,b,e,a0,g0);auto r=a.run(6*a.d);cout<<P<<","<<Q<<","<<b<<","<<e<<","<<a0<<","<<g0<<","<<r.M<<","<<r.onset<<","<<r.persistent<<","<<r.firstalign<<","<<r.hits<<","<<r.env;for(ll x:r.witness)cout<<","<<x;cout<<"\n";}
 }}
}
