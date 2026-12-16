// Independent root-local exclusion; uses only our own directional32.cpp.
#define main directional_main
#include "geodesic-directional-agent32.cpp"
#undef main
#include <map>
#include <tuple>
#include <functional>
struct Prof {int S,h,flags;Z I;};
using Table=vector<vector<vector<Prof>>>;
using Wide=vector<vector<vector<Z>>>;
Z getcap(int a,int b,int u,int w,int c,int n,const Bound&B){int m=n-1-a-b;assert(m>=0&&u+w+c<=b);Z v=0;for(int i=0;i<=m;i++)v=max(v,(1+u*B.f[i])*(1+w*B.f[m-i]));return min(v,B.p[n-1-a-c]);}
vector<Z> convolution(const vector<Z>&v,int q){int m=v.size()-1;vector<Z>dp(1,0);for(int i=0;i<q;i++){vector<Z>next(dp.size()+m,-1);for(int j=0;j<(int)dp.size();j++)if(dp[j]>=0)for(int k=0;k<=m;k++)if(v[k]>=0)next[j+k]=max(next[j+k],dp[j]+v[k]);dp.swap(next);}return dp;}
struct LocalData {
 int n;Bound&B;Table exact;Wide wide;
 LocalData(int n,Bound&B):n(n),B(B),exact(n),wide(n){
  for(int a=1;a<n;a++){exact[a].resize(n-a);wide[a].resize(n-a);for(int b=1;b<n-a;b++){
   bool ex=(a<=3&&b<=10)||(a==4&&b<=6)||(a==5&&b<=4)||(a==6&&b<=3)||(a<=8&&b<=2);
   int q=a*(a-1)/2;
   if(ex){
    vector<vector<vector<Z>>> J(b+1,vector<vector<Z>>(b+1,vector<Z>(b+1)));for(int u=0;u<=b;u++)for(int w=0;u+w<=b;w++)for(int c=0;c+u+w<=b;c++)J[u][w][c]=getcap(a,b,u,w,c,n,B);
    map<tuple<int,int,int>,Z> tab;vector<int> masks;function<void(int,int,int,int,bool)> go=[&](int left,int start,int S,int h,bool cf){if(!left){Z I=0;bool rf=false;for(int x=0;x<a;x++)for(int y=x+1;y<a;y++){int u=0,w=0,c=0;for(int z:masks){bool xx=z>>x&1,yy=z>>y&1;if(xx&&yy)c++;else if(xx)u++;else if(yy)w++;}if(!c)rf=true;I+=J[u][w][c];}auto key=make_tuple(S,h,(rf?1:0)|(cf?2:0));tab[key]=max(tab[key],I);return;}for(int z=start;z<(1<<a);z++){bool now=cf;for(int old:masks)if(!(old&z)){now=true;break;}masks.push_back(z);int k=__builtin_popcount((unsigned)z);go(left-1,z,S+k,min(h,k),now);masks.pop_back();}};go(b,1,0,a,false);for(auto &[key,I]:tab){auto [S,h,flags]=key;exact[a][b].push_back({S,h,flags,I});}
   }else if(a<=8&&b<=12){
    vector<Z> common(b+1),exclusive(b+1),joint(2*b+1,-1);for(int c=0;c<=b;c++)common[c]=B.p[n-1-a-c];
    for(int e=0;e<=b;e++){Z z=0;for(int u=0;u<=e;u++){int w=e-u,m=n-1-a-b;for(int i=0;i<=m;i++)z=max(z,(1+u*B.f[i])*(1+w*B.f[m-i]));}exclusive[e]=z;for(int c=0;c+e<=b;c++)joint[e+2*c]=max(joint[e+2*c],min(z,common[c]));}
    auto C=convolution(common,q),E=convolution(exclusive,q),H=convolution(joint,q);for(int i=1;i<(int)E.size();i++)E[i]=max(E[i],E[i-1]);wide[a][b].resize(a*b+1);for(int S=b;S<=a*b;S++){int k=S/b,r=S%b;int cm=b*k*(k-1)/2+r*k,em=b*k*(a-k)+r*(a-2*k-1),hm=(a-1)*S;assert(cm>=0&&cm<(int)C.size()&&em>=0&&em<(int)E.size()&&hm>=0&&hm<(int)H.size()&&H[hm]>=0);wide[a][b][S]=min({C[cm],E[em],H[hm]});}
   }
  }}
 }
};
Z eval(const Forms&v,Z S,Z T){Z r=-1;for(auto z:v)r=max(r,z.c*S+z.d*T);return r;}
struct LocalTrial:Trial {
 LocalData &L;
 LocalTrial(Bound&B,int n,Z K,bool canon,LocalData&L):Trial(B,n,K,canon),L(L){}
 Z calcLocal(Z D){vector<vector<Forms>>dp(n+1);for(int s=1;s<=n;s++)dp[s].resize(s+1);for(int a=1;a<=n;a++)dp[n][a]={{1,0}};
  auto flags=[&](int s,int a,int b){int t=n-s;bool rf=false,cf=false;if(D>=0){rf=t*D-c2(t)+B.goodside(s,a,b)<K;cf=s*D-c2(s)+B.goodside(t,b,a)<K;}return (rf?1:0)|(cf?2:0);};
  for(int s=n-1;s>=1;s--)for(int a=1;a<=s;a++){Forms v;Z best=0;int t=n-s;for(int b=1;b<=t;b++){int flag=flags(s,a,b);bool row=flag&1,col=flag&2;bool incomplete=mask[s][a][b];if(a==1&&(flag||incomplete))continue;if(b==1&&col)continue;for(auto z:dp[s+b][b]){Z c=z.c,d=z.d;if(row&&col)v.push_back({1+c,(b-2)*c+(b-1)*d});else if(row)v.push_back({1,b*c+(b-1)*d});else if(col)v.push_back({1+(b-1)*c+(b-2)*d,d});else if(incomplete)v.push_back({1+(b-1)*(c+d),c});else best=max(best,1+b*c+(b-1)*d);}}if(best)v.push_back({best,0});sort(v.begin(),v.end(),[](Form a,Form b){return a.c!=b.c?a.c>b.c:a.d>b.d;});Z mx=-1;for(auto z:v)if(z.c+z.d>mx){dp[s][a].push_back(z);mx=z.c+z.d;}}
  Z root=0,threshold=K-B.u[n-1];
  for(int a=1;a<n;a++){
   Z v=eval(dp[1+a][a],a,a-1);if(v<0)continue;Z cap=1+v,genI=c2(a)*B.p[n-1-a];if(cap+genI<threshold)continue;
   if(a==n-1){root=max(root,cap);continue;}
   for(int b=1;b<n-a;b++){
    const auto &fs=dp[1+a+b][b];if(fs.empty())continue;int flag=flags(1+a,a,b);bool row=flag&1,col=flag&2,incomp=mask[1+a][a][b];if(a==1&&(flag||incomp))continue;if(b==1&&col)continue;
    int hi=a*b;if(incomp)hi=min(hi,a*b-1);if(row)hi=min(hi,b*(a-1));if(col)hi=min(hi,(b-1)*a);if(row&&col)hi=min(hi,a+(b-2)*(a-1));
    auto test=[&](int S,int h,Z I){Z q=min(cap,1+a+eval(fs,S,S-h));if(q+min(genI,I)>=threshold)root=max(root,q);};
    if(!L.exact[a][b].empty()){for(const auto &z:L.exact[a][b])if((z.flags&flag)==flag&&z.S<=hi)test(z.S,z.h,z.I);}
    else if(!L.wide[a][b].empty()){for(int S=b;S<=hi;S++){int h=max(1,S-(b-1)*(row?a-1:a));if(col&&2*h>a)continue;test(S,h,L.wide[a][b][S]);}}
    else if(hi>=b){int h=max(1,hi-(b-1)*(row?a-1:a)); // cannot use h at hi as an absolute min bound unless S-h monotone, which it is.
     if(col&&2*h>a){ // keep a valid fallback rather than reject all S.
      h=1;
     }
     test(hi,h,genI);
    }
   }
  }
  Z direct=max(Z(0),eval(dp[1][1],1,0));return min(root,direct);
 }
 bool proveLocal(bool log){Z D=calcLocal(-1),target=2*K-n;if(log)cout<<" root="<<dec(D);for(int i=0;;i++){if(n*D<target){if(log)cout<<" PASS after "<<i<<" feedback";return true;}Z d=calcLocal(D);if(d>=D){if(log)cout<<" OPEN";return false;}D=d;if(log)cout<<","<<dec(D);}}
};
int main(int argc,char**argv){int last=argc>1?atoi(argv[1]):56;assert(last<=64);Bound B(last);for(int n=1;n<=last;n++){B.u[n]=B.u[n-1]+B.del(n);if(n<15)continue;LocalData L(n,B);Z K=score(canonical(n));assert(K<=B.u[n]);cout<<n<<" K="<<dec(K);bool ok=LocalTrial(B,n,K,true,L).proveLocal(true);if(ok)B.u[n]=K;else {Z lo=K,hi=B.u[n]+1;while(hi-lo>1){Z mid=(lo+hi)/2;if(LocalTrial(B,n,mid,false,L).proveLocal(false))hi=mid;else lo=mid;}B.u[n]=min(B.u[n],hi-1);if(B.u[n]==K)ok=LocalTrial(B,n,K,true,L).proveLocal(true);}cout<<" U="<<dec(B.u[n])<<" "<<(ok?"EXACT":"BOUND")<<endl;}}
