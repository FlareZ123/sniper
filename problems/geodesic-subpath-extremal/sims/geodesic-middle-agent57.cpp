// Independent bipartite middle-order exclusion, using all full-side Pareto profiles.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
#include <functional>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t;
using W=vector<int>;
I C2(int a){return I(a)*(a-1)/2;}
string dec(I x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s.push_back('-');reverse(s.begin(),s.end());return s;}
W canonical(int n){assert(n>=11);W w={1,2};if(n%3==1)w.push_back(2);int k=(n-(n%3==0?6:n%3==1?10:8))/3;w.insert(w.end(),k,3);if(n%3!=0)w.push_back(2);w.push_back(2);w.push_back(1);return w;}
I score(const W &w){I h=0,a=0;for(int i=0;i<(int)w.size();i++){a=w[i]*(1+a);h+=a;if(i)h+=C2(w[i])*w[i-1]+C2(w[i-1])*w[i];}return h;}
struct P{I A,H;W w;bool multi;};
struct Side{I A=0,J=0;vector<P> p;};
struct Form {I c,d;};
using Forms=vector<Form>;
struct Bound{
 int N;vector<I> F,P2,U,K;vector<vector<Side>> S;
 Bound(int N):N(N),F(N+1),P2(N+1),U(N+1),K(N+1),S(N+1){
  vector<int> small={0,1,3,6,12,20,33,49,74,105,151};for(int n=0;n<=N;n++)K[n]=n<=10?small[n]:score(canonical(n));
  F[0]=1;for(int n=1;n<=N;n++)for(int a=1;a<=n;a++)F[n]=max(F[n],1+a*F[n-a]);
  for(int n=0;n<=N;n++)for(int a=0;a<=n;a++)P2[n]=max(P2[n],F[a]*F[n-a]);
  for(int m=1;m<=N;m++){
   S[m].resize(m+1);
   for(int a=1;a<=m;a++){
    auto &s=S[m][a];if(a==m){s.A=a;s.p.push_back({a,a,{a},false});continue;}
    vector<P> cand;
    for(int b=1;b<=m-a;b++){
     const auto &t=S[m-a][b];s.A=max(s.A,a*(1+t.A));
     assert(t.A%b==0);if(a>=2)s.J=max(s.J,a+(I(a)*b-1)*(t.A/b));
     if(t.J)s.J=max(s.J,a*(1+t.J));
     for(auto q:t.p){q.A=a*(1+q.A);q.H+=q.A+C2(a)*b+C2(b)*a;q.w.insert(q.w.begin(),a);cand.push_back(move(q));}
    }
    assert(s.A==a*F[m-a]);
    sort(cand.begin(),cand.end(),[](auto &x,auto &y){if(x.A!=y.A)return x.A>y.A;if(x.H!=y.H)return x.H>y.H;return x.w<y.w;});
    I best=-1;
    for(size_t i=0;i<cand.size();){size_t j=i+1;while(j<cand.size()&&cand[j].A==cand[i].A&&cand[j].H==cand[i].H)j++;if(cand[i].H>best){best=cand[i].H;P p=cand[i];for(size_t k=i+1;k<j;k++)if(cand[k].multi||cand[k].w!=p.w)p.multi=true;s.p.push_back(move(p));}i=j;}
   }
  }
 }
 I deletion(int n){I v=0;for(int a=0;a<n;a++)v=max(v,1+a*F[n-1-a]+C2(a)*P2[n-1-a]);return v;}
 I sidecap(int m,int a,int b,I alpha){I e=C2(a)*P2[m-a],v=U[m]+b*e;for(int r=1;r<=b;r++)v=min(v,U[m+r]-r*(1+alpha)-a*C2(r)+(b-r)*e);return v;}
 I goodcap(int m,int a,int b){return min(U[m+b]-m-b,sidecap(m,a,b,m));}
};

struct Profile {int S,h,flag;I cap;};
struct LData{
 int n;Bound&B;vector<vector<vector<Profile>>> exact;vector<vector<vector<I>>> wide;
 static vector<I> conv(vector<I> p,int q){vector<I> d(1,0);for(int i=0;i<q;i++){vector<I> z(d.size()+p.size()-1,-1);for(size_t j=0;j<d.size();j++)if(d[j]>=0)for(size_t k=0;k<p.size();k++)if(p[k]>=0)z[j+k]=max(z[j+k],d[j]+p[k]);d=move(z);}return d;}
 LData(int n,Bound&B):n(n),B(B),exact(n),wide(n){
  for(int a=1;a<n;a++){exact[a].resize(n-a);wide[a].resize(n-a);for(int b=1;b<n-a;b++){
   if(a>8||b>12)continue;
   int m=n-1-a-b,q=a*(a-1)/2;
   vector<vector<I>> E(b+1,vector<I>(b+1));vector<I> C(b+1),H(2*b+1,-1),ee(b+1);
   for(int c=0;c<=b;c++)C[c]=B.P2[n-1-a-c];
   for(int u=0;u<=b;u++)for(int w=0;u+w<=b;w++)for(int i=0;i<=m;i++)E[u][w]=max(E[u][w],(1+u*B.F[i])*(1+w*B.F[m-i]));
   bool ex=(a<=3&&b<=10)||(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3)||(a<=8&&b<=2);
   if(ex){
    map<tuple<int,int,int>,I> tab;vector<int> masks;
    function<void(int,int,int,int,bool)> rec=[&](int left,int lo,int s,int h,bool cf){
     if(!left){I cap=0;bool rf=false;for(int x=0;x<a;x++)for(int y=x+1;y<a;y++){
      int u=0,w=0,c=0;for(int z:masks){int X=(z>>x)&1,Y=(z>>y)&1;u+=X&&!Y;w+=Y&&!X;c+=X&&Y;}rf|=(c==0);cap+=min(C[c],E[u][w]);
     }auto key=make_tuple(s,h,int(rf)+2*int(cf));tab[key]=max(tab[key],cap);return;}
     for(int z=lo;z<(1<<a);z++){bool cc=cf;for(int t:masks)cc|=((z&t)==0);int k=__builtin_popcount((unsigned)z);masks.push_back(z);rec(left-1,z,s+k,min(h,k),cc);masks.pop_back();}
    };rec(b,1,0,a,false);for(auto &[key,cap]:tab){auto [s,h,f]=key;exact[a][b].push_back({s,h,f,cap});}
   }else{
    for(int e=0;e<=b;e++){for(int u=0;u<=e;u++)ee[e]=max(ee[e],E[u][e-u]);for(int c=0;c+e<=b;c++)H[e+2*c]=max(H[e+2*c],min(C[c],ee[e]));}
    auto j=conv(H,q),c=conv(C,q),e=conv(ee,q);for(size_t i=1;i<e.size();i++)e[i]=max(e[i],e[i-1]);wide[a][b].resize(a*b+1);
    for(int s=b;s<=a*b;s++){int k=s/b,r=s%b,cm=b*k*(k-1)/2+r*k,em=b*k*(a-k)+r*(a-2*k-1),hm=(a-1)*s;assert(j[hm]>=0&&c[cm]>=0&&e[em]>=0);wide[a][b][s]=min({j[hm],c[cm],e[em]});}
   }
  }}
 }
};

struct Cut{I all=-1,noncan=-1,gx=0,gy=0;};
using Cuts=vector<vector<vector<Cut>>>;
struct Trial{
 Bound &B;int n;I K;W can,rev;Cuts C;LData* L=nullptr;
 Trial(Bound&B,int n):B(B),n(n),K(B.K[n]),can(canonical(n)),rev(can),C(n){reverse(rev.begin(),rev.end());
  for(int s=1;s<n;s++){int t=n-s;C[s].resize(s+1);for(int a=1;a<=s;a++){C[s][a].resize(t+1);for(int b=1;b<=t;b++){
   auto &X=B.S[s][a],&Y=B.S[t][b];auto &c=C[s][a][b];
   c.gx=B.goodcap(s,a,b);c.gy=B.goodcap(t,b,a);
   auto add=[&](I z,bool canonical=false){c.all=max(c.all,z);if(!canonical)c.noncan=max(c.noncan,z);};
   if(X.J&&Y.J)add(X.J*Y.J+B.sidecap(s,a,b,X.J)+B.sidecap(t,b,a,Y.J));
   if(X.J){I u=B.sidecap(s,a,b,X.J);for(auto &y:Y.p)add(X.J*y.A+u+y.H+a*C2(b));}
   if(Y.J){I v=B.sidecap(t,b,a,Y.J);for(auto &x:X.p)add(x.A*Y.J+x.H+b*C2(a)+v);}
   for(auto &x:X.p)for(auto &y:Y.p){I z=x.A*y.A+x.H+y.H+b*C2(a)+a*C2(b);bool match=false;if(z==K&&!x.multi&&!y.multi){W w=x.w;reverse(w.begin(),w.end());w.insert(w.end(),y.w.begin(),y.w.end());match=(w==can||w==rev);}add(z,match);}
  }}}
 }
 static Forms prune(Forms v){sort(v.begin(),v.end(),[](Form x,Form y){if(x.c!=y.c)return x.c>y.c;return x.c+x.d>y.c+y.d;});Forms z;I best=-1;for(auto f:v)if(f.c+f.d>best){z.push_back(f);best=f.c+f.d;}return z;}
 static I eval(const Forms &v,I s,I t){I z=-1;for(auto f:v)z=max(z,f.c*s+f.d*t);return z;}
 int flags(int s,int a,int b,I D){auto &c=C[s][a][b];int t=n-s;int ret=0;if(D>=0){if(t*D-C2(t)+c.gx<K)ret|=1;if(s*D-C2(s)+c.gy<K)ret|=2;}if(c.noncan<K)ret|=4;return ret;}
 I rootbound(I D){vector<vector<Forms>> dp(n+1);for(int s=1;s<=n;s++)dp[s].resize(s+1);for(int a=1;a<=n;a++)dp[n][a]={{1,0}};
  for(int s=n-1;s>=1;s--)for(int a=1;a<=s;a++){
   Forms v;I free=0;
   for(int b=1;b<=n-s;b++){
    int f=flags(s,a,b,D);bool row=f&1,col=f&2,inc=f&4;if(a==1&&f)continue;if(b==1&&col)continue;
    for(auto g:dp[s+b][b]){I c=g.c,d=g.d;if(row&&col)v.push_back({1+c,(b-2)*c+(b-1)*d});else if(row)v.push_back({1,b*c+(b-1)*d});else if(col)v.push_back({1+(b-1)*c+(b-2)*d,d});else if(inc)v.push_back({1+(b-1)*(c+d),c});else free=max(free,1+b*c+(b-1)*d);}
   }
   if(free){v.push_back({free,0});}dp[s][a]=prune(move(v));
  }
  I res=0,th=K-B.U[n-1];for(int a=1;a<n;a++){
   I r=eval(dp[1+a][a],a,a-1),g=C2(a)*B.P2[n-1-a];if(r<0||1+r+g<th)continue;
   if(!L||a==n-1){res=max(res,1+r);continue;}
   for(int b=1;b<n-a;b++){
    int f=flags(1+a,a,b,D);bool row=f&1,col=f&2,inc=f&4;if(a==1&&f)continue;if(b==1&&col)continue;const auto &v=dp[1+a+b][b];if(v.empty())continue;
    int hi=a*b;if(inc)hi=min(hi,a*b-1);if(row)hi=min(hi,b*(a-1));if(col)hi=min(hi,(b-1)*a);if(row&&col)hi=min(hi,a+(b-2)*(a-1));
    auto test=[&](int s,int h,I i){I z=min(1+r,1+a+eval(v,s,s-h));if(z+min(i,g)>=th)res=max(res,z);};
    if(!L->exact[a][b].empty()){for(auto &z:L->exact[a][b])if((z.flag&(f&3))==(f&3)&&z.S<=hi)test(z.S,z.h,z.cap);}
    else if(!L->wide[a][b].empty()){for(int s=b;s<=hi;s++){int h=max(1,s-(b-1)*(row?a-1:a));if(col&&2*h>a)continue;test(s,h,L->wide[a][b][s]);}}
    else if(hi>=b){int h=max(1,hi-(b-1)*(row?a-1:a));test(hi,h,g);}
   }
  }
  return res;
 }
 bool prove(){I d=rootbound(-1);cout<<" root="<<dec(d);while(n*d>=2*K-n){I v=rootbound(d);if(v>=d){if(L)return false;L=new LData(n,B);v=rootbound(d);cout<<" local="<<dec(v);if(v>=d){delete L;L=nullptr;return false;}}d=v;cout<<","<<dec(d);}delete L;L=nullptr;return true;}
};
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):114,first=argc>2?stoi(argv[2]):43;assert(N<=114&&first>=11);Bound B(N);for(int n=1;n<first;n++)B.U[n]=B.K[n];for(int n=first;n<=N;n++){B.U[n]=B.U[n-1]+B.deletion(n);Trial T(B,n);cout<<n<<" K="<<dec(B.K[n]);bool ok=T.prove();cout<<(ok?" PASS":" OPEN")<<endl;if(!ok)return 1;B.U[n]=B.K[n];}}
