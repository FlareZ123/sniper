// Independent exact integer review of middle-order complete-cut and feedback arguments.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Z=__int128_t; using W=vector<int>;
string dec(Z x){if(!x)return "0";assert(x>0);string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
Z c2(int a){return Z(a)*(a-1)/2;}
Z pref(const W&w,int j=0){Z f=1;for(int i=(int)w.size()-1;i>=j;i--)f=1+w[i]*f;return f;}
Z score(const W&w){Z s=0;for(int i=0;i<(int)w.size();i++){Z p=1;for(int j=i;j<(int)w.size();j++){p*=w[j];s+=p;}if(i)s+=Z(w[i-1])*w[i]*(w[i-1]+w[i]-2)/2;}return s;}
W canonical(int n){W w={1,2};if(n%3==1)w.push_back(2);int k=(n-(n%3==0?6:n%3==1?10:8))/3;assert(k>=0);w.insert(w.end(),k,3);if(n%3!=0)w.push_back(2);w.push_back(2);w.push_back(1);return w;}
struct Form {Z c,d;};
using Forms=vector<Form>;
using Mask=vector<vector<vector<unsigned char>>>;
struct Bound {
 int N;vector<Z> f,j,p,u,nd,hs,loss;vector<W>w;vector<vector<Z>> arm,alt,exc;
 Bound(int N):N(N),f(N+1),j(N+1),p(N+1),u(N+1),nd(N+1),hs(N+1),loss(N+1),w(N+1),arm(N+1),alt(N+1),exc(N+1){assert(N<=114);f[0]=nd[0]=1;
  for(int m=1;m<=N;m++){
   vector<Z>v;for(int a=1;a<=m;a++){v.push_back(1+a*f[m-a]);if(j[m-a])v.push_back(1+a*j[m-a]);}sort(v.begin(),v.end(),greater<Z>());f[m]=v[0];for(Z z:v)if(z<f[m]){j[m]=z;break;}
   for(int a=1;a<=m;a++)if(1+a*f[m-a]==f[m]){nd[m]+=nd[m-a];w[m]=w[m-a];w[m].insert(w[m].begin(),a);}
   if(m>=5){assert(nd[m]==1);for(int i=0;i<(int)w[m].size();i++){assert(w[m][i]<=3);if(w[m][i]>1)assert((i?w[m][i-1]:0)+(i+1<(int)w[m].size()?w[m][i+1]:0)>=2);}}
   hs[m]=score(w[m]);Z pre=1;for(int i=0;i+1<(int)w[m].size();i++){Z x=pre*pref(w[m],i+2);if(!loss[m]||x<loss[m])loss[m]=x;pre*=w[m][i];}
  }
  for(int m=0;m<=N;m++)for(int x=0;x<=m;x++)p[m]=max(p[m],f[x]*f[m-x]);
  for(int m=1;m<=N;m++){arm[m].resize(m+1);alt[m].resize(m+1);exc[m].resize(m+1);for(int a=1;a<=m;a++){arm[m][a]=alt[m][a]=a*f[m-a];exc[m][a]=c2(a)*p[m-a];if(m>=5&&w[m][0]==a)alt[m][a]=max(a*j[m-a],arm[m][a]-loss[m]);}}
 }
 Z del(int n){Z res=0;for(int a=0;a<n;a++)res=max(res,1+a*f[n-1-a]+c2(a)*p[n-1-a]);return res;}
 Z side(int m,int a,int b,Z x,int n){Z res=u[m]+b*exc[m][a];for(int r=1;r<=b&&m+r<=n;r++)res=min(res,u[m+r]-r*(1+x)-a*c2(r)+(b-r)*exc[m][a]);return res;}
 bool cut(int n,int m,int a,int b,Z K){int l=n-m;if(m<5||l<5)return false;Z x=alt[m][a],y=alt[l][b],X=side(m,a,b,x,n),Y=side(l,b,a,y,n);if(x*y+X+Y>=K)return false;
  if(w[m][0]==a&&arm[m][a]*y+hs[m]+b*c2(a)+Y>=K)return false;
  if(w[l][0]==b&&x*arm[l][b]+X+hs[l]+a*c2(b)>=K)return false;return true;
 }
 Z goodside(int m,int a,int b){return min(u[m+b]-m-b,u[m]+b*exc[m][a]);}
 void ideals(int n,Z K,bool canon){W can=canonical(n),rev=can;reverse(rev.begin(),rev.end());for(int m=5;m<=n-5;m++){W a=w[m];reverse(a.begin(),a.end());a.insert(a.end(),w[n-m].begin(),w[n-m].end());Z s=score(a);assert(s<=K);if(s==K)assert(canon&&(a==can||a==rev));}}
};
struct Trial {
 Bound &B; int n;Z K;Mask mask;
 Trial(Bound&B,int n,Z K,bool canon):B(B),n(n),K(K),mask(n){B.ideals(n,K,canon);for(int s=1;s<n;s++){mask[s].resize(s+1);for(int a=1;a<=s;a++){mask[s][a].resize(n-s+1);for(int b=1;b<=n-s;b++)if(B.cut(n,s,a,b,K))mask[s][a][b]=1;}}}
 Z calc(Z D){vector<vector<Forms>>dp(n+1);for(int s=1;s<=n;s++)dp[s].resize(s+1);for(int a=1;a<=n;a++)dp[n][a]={{1,0}};
  for(int s=n-1;s>=1;s--)for(int a=1;a<=s;a++){
   Forms v;Z best=0;int t=n-s;
   for(int b=1;b<=t;b++){
    bool row=false,col=false;if(D>=0){row=t*D-c2(t)+B.goodside(s,a,b)<K;col=s*D-c2(s)+B.goodside(t,b,a)<K;}
    if(a==1&&(row||col||mask[s][a][b]))continue;if(b==1&&col)continue;
    for(auto z:dp[s+b][b]){Z c=z.c,d=z.d;
     // Column min is >= input min, hence tighter disjoint-column T bound.
     if(row&&col)v.push_back({1+c,(b-2)*c+(b-1)*d});
     else if(row)v.push_back({1,b*c+(b-1)*d});
     else if(col)v.push_back({1+(b-1)*c+(b-2)*d,d});
     else if(mask[s][a][b])v.push_back({1+(b-1)*(c+d),c});
     else best=max(best,1+b*c+(b-1)*d);
    }
   }
   if(best)v.push_back({best,0});sort(v.begin(),v.end(),[](Form a,Form b){return a.c!=b.c?a.c>b.c:a.d>b.d;});Z mx=-1;for(auto z:v)if(z.c+z.d>mx){dp[s][a].push_back(z);mx=z.c+z.d;}
  }
  Z res=0;for(auto z:dp[1][1])res=max(res,z.c);return res;
 }
 bool prove(bool log){Z D=calc(-1),target=2*K-n;if(log)cout<<" root="<<dec(D);for(int i=0;;i++){if(n*D<target){if(log)cout<<" PASS after "<<i<<" feedback";return true;}Z d=calc(D);if(d>=D){if(log)cout<<" OPEN";return false;}D=d;if(log)cout<<","<<dec(D);}}
};
int main(int argc,char**argv){int last=argc>1?atoi(argv[1]):114;Bound B(last);for(int n=1;n<=last;n++){B.u[n]=B.u[n-1]+B.del(n);if(n<15)continue;Z K=score(canonical(n));assert(K<=B.u[n]);cout<<n<<" K="<<dec(K);bool ok=Trial(B,n,K,true).prove(true);if(ok)B.u[n]=K;else { // Find a certified upper bound; PASS decisions only, no assumed monotonicity needed.
 Z lo=K,hi=B.u[n]+1;while(hi-lo>1){Z mid=(lo+hi)/2;if(Trial(B,n,mid,false).prove(false))hi=mid;else lo=mid;}B.u[n]=min(B.u[n],hi-1);if(B.u[n]==K)ok=Trial(B,n,K,true).prove(true);}
 cout<<" U="<<dec(B.u[n])<<" "<<(ok?"EXACT":"BOUND")<<endl;
 }}
