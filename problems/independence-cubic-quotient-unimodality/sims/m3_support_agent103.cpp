#include <bits/stdc++.h>
using namespace std;
// Standalone integer certificate for A103: strict-negative M=3 order >=51.
// Compile: g++ -O3 -std=c++20 m3_support_agent103.cpp -o /tmp/m3_support103
// Run without -DNDEBUG, since assertions are part of the proof.
using ll=long long;const int INF=100000000;
struct Shadow {
 vector<vector<int>> tab,iv;
 int r,k,cap;
 Shadow(){}
 Shadow(int r,int k,int cap):r(r),k(k),cap(cap){tab.resize(k);vector<unordered_set<ll>> seen(k);for(int j=1;j<k;j++)tab[j].push_back(0);vector<int> a(k);
  function<void(int,int,int)> go=[&](int pos,int hi,int mask){if((int)tab[1].size()>cap)return;if(pos<0){for(int m=1;m<(1<<k)-1;m++){int j=__builtin_popcount((unsigned)m);ll id=0;for(int i=0;i<k;i++)if(m>>i&1)id=id*128+a[i]+1;seen[j].insert(id);}for(int j=1;j<k;j++)tab[j].push_back(seen[j].size());return;}
   for(int x=pos;x<hi;x++)if(!(mask>>(x%r)&1)){a[pos]=x;go(pos-1,x,mask|(1<<(x%r)));if((int)tab[1].size()>cap)return;}};
  for(int n=k-1;(int)tab[1].size()<=cap;n++){assert(n<127);a[k-1]=n;go(k-2,n,1<<(n%r));}
  iv.resize(k);for(int j=1;j<k;j++){iv[j].resize(tab[j].back());int z=0;for(int x=0;x<(int)iv[j].size();x++){while(tab[j][z+1]<=x)z++;iv[j][x]=z;}}
 }
 int s(int n,int j)const{assert(0<=n&&n<=cap);return tab[j][n];}
 int inv(int x,int j)const{if(x<0)return -1;assert(x<tab[j].back());return iv[j][x];}
};
Shadow S[7][7];
int T(int r,int n,int k){if(n<0)return 0;int a[8]={1};for(int i=0;i<r;i++){int b=(n+i)/r;for(int j=min(i+1,k);j>=1;j--)a[j]+=b*a[j-1];}return a[k];}
int tri0(int r,int d,int l){if(!d)return 0;int a=2*l/d,w=2*l%d;int g=max(0,((d-w)*a*a+w*(a+1)*(a+1)-d*l+2)/3);if(l==T(r,d,2))return T(r,d,3);return g;}
int tri(int r,int d,int l){static int ar[7][128][8192];static bool ready=false;if(!ready){memset(ar,-1,sizeof(ar));ready=true;}assert(d<128&&l<8192);int &x=ar[r][d][l];return x<0?x=tri0(r,d,l):x;}
vector<vector<int>> F[7][7];
int get(int r,int k,int a,int b){
 if(b==0)return 0;if(a<0||b<0)return INF;
 int j=k-2;auto &s=S[r][k-1];if(b>s.inv(a,j))return INF;if(b<=S[k-1][k-1].inv(a,j))return 0;
 if(a>=(int)F[r][k].size())F[r][k].resize(a+1);if(b>=(int)F[r][k][a].size())F[r][k][a].resize(b+1,-1);
 int z=F[r][k][a][b];if(z>=0)return z;
 int v=max(s.s(b,1),k==4?2:S[r][k-2].s(a,1));if(k==4){while(T(r,v,2)<a)v++;}
 int ans=INF;
 for(int l=1;l<=(k-2)*a/v;l++){
  int lo=max(0,b-s.inv(a-l,j));int hi=min(b,k==4?T(r-1,l,2):S[r-1][k-2].inv(l,j-1));
  for(int x=hi;x>=lo;x--){
   int h=k==4?tri(r-1,l,x):get(r-1,k-1,l,x);if(h>=ans)continue;
   int rest=get(r,k,a-l,b-x);ans=min(ans,h+rest);
  }
 }
 F[r][k][a][b]=ans;return ans;
}

map<array<int,4>,int> minmemo;
int min_a(int r,int k,int b,int c,int cap){
 // The smallest preceding count a among all shadow and recurrence feasible states.
 // cap is common 560 in this experiment; return INF if none.
 auto key=array<int,4>{r,k,b,c};auto it=minmemo.find(key);if(it!=minmemo.end())return it->second;
 int lo=max(S[r][k-1].s(b,k-2),S[r][k].s(c,k-2));
 if(c&&S[r][k].s(c,k-1)>b)return minmemo[key]=INF;
 for(int a=lo;a<=cap;a++)if(get(r,k,a,b)<=c)return minmemo[key]=a;
 return minmemo[key]=INF;
}

struct Prof{int x,y,a,l,d;};
vector<Prof> profs(int v,int e,int t,int R,int q,int p,int xmax=INT_MAX){
 vector<Prof> out;
 for(int x=max(1,q-T(6,v-1,5));x<=min({q,T(5,v-1,4),xmax});x++){
  if(S[5][4].s(x,3)+S[6][5].s(q-x,4)>R)continue;
  if(S[5][4].s(x,2)+S[6][5].s(q-x,3)>t)continue;
  int lo=max({0,p-S[6][6].inv(q-x,5),p-T(6,v-1,6)});
  int hi=min({p,S[5][5].inv(x,4),T(5,v-1,5)});
  for(int y=lo;y<=hi;y++){
   if(S[5][5].s(y,3)+S[6][6].s(p-y,4)>R)continue;
   int a=min_a(5,5,x,y,560),b=min_a(6,6,q-x,p-y,560);
   if(a+b>R)continue;
   int l=max({S[5][3].s(a,2),S[5][4].s(x,2),S[5][5].s(y,2)});
   int L=max({S[6][4].s(b,3),S[6][5].s(q-x,3),S[6][6].s(p-y,3)});
   if(l+L>t)continue;
   int d=max({S[5][2].s(l,1),S[5][3].s(a,1),S[5][4].s(x,1),S[5][5].s(y,1)});
   int E=max({S[6][3].s(L,2),S[6][4].s(b,2),S[6][5].s(q-x,2),S[6][6].s(p-y,2)});
   if(d+E>e||d>v-1)continue;
   if(q-x>T(6,v-1,5)||p-y>T(6,v-1,6))continue;
   out.push_back({x,y,a,l,d});
  }
 }
 return out;
}
int maxsum(const vector<Prof>& pp,int m,int B,int which){
 if(pp.empty())return -1;int ml=INF;for(auto u:pp)ml=min(ml,u.l);B-=m*ml;if(B<0)return -1;
 vector<int> cost(B+1,-INF);for(auto u:pp)if(u.l-ml<=B)cost[u.l-ml]=max(cost[u.l-ml],which==0?u.x:u.y);
 vector<int> dp(B+1,-INF);dp[0]=0;for(int z=0;z<m;z++){vector<int> nxt(B+1,-INF);for(int c=0;c<=B;c++)if(cost[c]>=0)for(int b=c;b<=B;b++)nxt[b]=max(nxt[b],dp[b-c]+cost[c]);dp.swap(nxt);}return *max_element(dp.begin(),dp.end());
}
map<array<int,6>,bool> memo;
bool poss(int v,int e,int t,int R,int q,int p){
 auto key=array<int,6>{v,e,t,R,q,p};if(memo.count(key))return memo[key];
 if(v<0||q<0||p<0||min({e,t,R})<0||q>T(6,v,5)||p>T(6,v,6)||S[6][5].s(q,1)>v||S[6][6].s(p,1)>v)return memo[key]=false;
 auto pp=profs(v,e,t,R,q,p);if(pp.empty())return memo[key]=false;
 if(maxsum(pp,v,3*t,0)<5*q||maxsum(pp,v,3*t,1)<6*p)return memo[key]=false;
 return memo[key]=true;
}

using Poly=array<int,17>;
Poly plusp(Poly a,const Poly&b,int shift=0){for(int i=shift;i<=16;i++)a[i]+=b[i-shift];return a;}
Poly timesp(const Poly&a,const Poly&b){Poly c{};for(int i=0;i<=16;i++)if(a[i])for(int j=0;i+j<=16;j++)c[i+j]+=a[i]*b[j];return c;}
vector<Poly> max2(int n){vector<pair<int,Poly>> types;vector<Poly>P(n+1);P[0][0]=1;P[1][0]=P[1][1]=1;for(int i=2;i<=n;i++)P[i]=plusp(P[i-1],P[i-2],1);for(int i=1;i<=n;i++){types.push_back({i,P[i]});if(i>=3)types.push_back({i,plusp(P[i-1],P[i-3],1)});}Poly one{};one[0]=1;vector<Poly>out;function<void(int,int,Poly)> rec=[&](int left,int start,Poly p){if(!left){out.push_back(p);return;}for(int i=start;i<(int)types.size();i++){auto [v,q]=types[i];if(v>left)break;rec(left-v,i,timesp(p,q));}};rec(n,0,one);return out;}
vector<Poly> P15=max2(15);
bool hit(const Poly& c,int e,int t,int R,int qlo,int qhi,int p){return c[6]==p&&qlo<=c[5]&&c[5]<=qhi&&c[4]<=R&&c[3]<=t&&c[2]<=e&&c[7]==0;}
void check15(int e,int t,int R,int qlo,int qhi,int p){assert(P15.size()==686);for(auto c:P15)assert(!hit(c,e,t,R,qlo,qhi,p));}
bool weighted_exclude(const vector<Prof>& pp,int v,int e,int t,int R,int q,int p){
 // Exact integer separating inequalities discovered by a linear-programming heuristic.
 // The certificate directly checks every profile; no LP library or solver trusted.
 for(auto w:vector<array<int,4>>{{87,-33,100,100},{171,-64,0,1000}}){
  ll mx=LLONG_MIN;for(auto u:pp)mx=max(mx,1LL*w[0]*u.x+1LL*w[1]*u.y-1LL*w[2]*u.a-1LL*w[3]*u.l);
  ll required=1LL*w[0]*5*q+1LL*w[1]*6*p-1LL*w[2]*4*R-1LL*w[3]*3*t;
  if(required>v*mx)return true;
 }
 return false;
}
void profile(int n,int e,int t,int R,int q,int p){
 assert(R<=560);int D=3*p-q;
 auto pp=profs(n,e,t,R,q,p);assert(!pp.empty());
 int ml=INF,md=INF;for(auto u:pp){ml=min(ml,u.l);md=min(md,u.d);}
 if(n==50&&D==1&&(p==155||p==163)){
  // Every light vertex belongs to exactly one K5 and no K6. All K6s are heavy.
  int hx=INF,hl=INF,ll=INF;for(auto u:pp){if(u.y==0){assert(u.x==1);ll=min(ll,u.l);}else{hx=min(hx,u.x);hl=min(hl,u.l);}}
  assert(ll>=6&&T(6,14,6)<p&&16*hl>3*t);int ell=(3*t-15*hl)/ll;
  assert(ell==(p==155?7:8));assert(S[5][4].s(hx-ell,1)>=12);
  check15(e,t,R,q-ell,q,p);cout<<"heavy support "<<n<<" "<<p<<" D="<<D<<" ell<="<<ell<<endl;return;
 }
 int vmin=6;while(T(6,vmin,6)<p||T(6,vmin,5)<q)vmin++;
 int vmax=min({n,3*t/ml,2*e/md});
 vector<int> supports;
 for(int v=vmin;v<=vmax;v++){
  auto ps=profs(v,e,t,R,q,p);if(ps.empty()||maxsum(ps,v,3*t,0)<5*q||maxsum(ps,v,3*t,1)<6*p){if(p==162&&n==50&&D==1)cerr<<"initial DP excludes "<<v<<endl;continue;}
  if(weighted_exclude(ps,v,e,t,R,q,p)){if(p==162&&n==50&&D==1)cerr<<"weighted excludes "<<v<<endl;continue;}
  if(n==50&&p==162&&D==1){
   // Every vertex has positive K6 incidence; after deleting any vertex all
   // others are still K5-supported (a K6 through it leaves a K5).
   for(auto u:pp)assert(u.y>0);
   int minx=INF,mind=INF;int cnt=0;
   for(auto u:ps)if(u.x<=5*q/v&&poss(v-1,e-u.d,t-u.l,R-u.a,q-u.x,p-u.y)){
    minx=min(minx,u.x);mind=min(mind,u.d);cnt++;
   }
   if(!cnt)continue;
   // Actual minimum-incidence vertex is among these survivors. Every vertex
   // has x>=minx. A degree<=11 vertex has x<=112<=floor(5q/v) and must
   // also pass the same residual test, so mind>=12 rules it out.
   assert(mind>=12&&112<=5*q/v);
   vector<Prof> rest;for(auto u:ps)if(u.x>=minx)rest.push_back(u);
   if(maxsum(rest,v,3*t,0)<5*q||maxsum(rest,v,3*t,1)<6*p){cerr<<"residual DP excludes "<<v<<" minx="<<minx<<" maxx="<<maxsum(rest,v,3*t,0)<<" maxy="<<maxsum(rest,v,3*t,1)<<endl;continue;}

   assert(v==15);check15(e,t,R,q,q,p);supports.push_back(v);continue;
  }
  assert(v==15);for(auto u:ps)assert(u.d>=12);check15(e,t,R,q,q,p);supports.push_back(v);
 }
 cout<<"support "<<n<<" "<<p<<" D="<<D<<" v:";for(int v:supports)cout<<" "<<v;cout<<endl;
}
int main(){const int N=50;
 // cap each table enough for inverse queries; limit r=3,4 triangle tables to 20000; higher shadows similarly.
 for(int r=3;r<=6;r++)for(int k=2;k<=r;k++){
   int cap=k==2?500:k==3?6000:k==4?9000:k==5?10000:5000;
   S[r][k]=Shadow(r,k,cap);
 }
 cerr<<"built shadows"<<endl;
 int P=S[6][6].inv(3*N-7,2);assert(P==737);for(int p=1;p<86;p++)assert(S[6][6].s(p,5)>=3*p);cerr<<"Pcap="<<P<<endl;
 for(int n=6;n<=N;n++){
  int checked=0,passed=0,gap=INF;vector<array<int,6>>hits;
  for(int p=86;p<=P;p++){
   if(S[6][6].s(p,2)>3*n-7)continue;
   for(int D=1;D<=min(3*n-6,3*p-S[6][6].s(p,5));D++){
    int c[7]={1,n,3*n-6-D,3*n-8-3*D+p,n-3-3*D+3*p,3*p-D,p};bool valid=true;
    for(int k=2;k<=6&&valid;k++)for(int j=1;j<k;j++){if(c[k]<0||c[j]<S[6][k].s(c[k],j)){valid=false;break;}}
    if(!valid)continue;checked++;
    int l4=get(6,4,c[2],c[3]);if(l4>c[4])continue;
    int l5=get(6,5,c[3],c[4]);if(l5>c[5])continue;
    int lower=get(6,6,c[4],c[5]);gap=min(gap,lower-p);if(lower<=p){passed++;hits.push_back({p,D,c[2],c[3],c[4],c[5]});profile(n,c[2],c[3],c[4],c[5],p);}
   }
  }
  if(n<=48)assert(!passed);else assert(passed==(n==49?9:35));if(checked)cout<<n<<" initial="<<checked<<" passed="<<passed<<" mingap="<<gap<<" first="<<(hits.empty()?0:hits[0][0])<<endl;
 }
 cout<<"PASS all n<=50 excluded without anchored census"<<endl;
}
