// Exact branch search with rank-local excess and threshold cardinalities.
#include <bits/stdc++.h>
using namespace std;using H=array<int,7>;constexpr int n=17,m=7,a=10,R=8,INF=100000;
H g[m],B[m],e,cap,mask;vector<H>V;vector<pair<int,int>>hall;int F[m][a][n+1],T,S0,L;int low[m][n+1],high[m][n+1],C[m][n+1];int rowmin[200000];vector<int>chosen;long long nodes,limit=1000000;bool aborted;int maxdepth;double tstart;int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){int s=0;for(int z=0;z<m;z++)s+=min(x[z],y[z]);return s;}
void domain(int j,int r,H&h,H partial){if(j==m-1){h[j]=r;if(r>cap[j]||(!r&&!e[j]))return;for(int b=0;b<m;b++){int v=partial[b]+min(r,B[b][j]);if(v<1||v>R)return;}for(auto [S,k]:hall){int v=0;for(int z=0;z<m;z++)if(S>>z&1)v+=h[z];if(v<k)return;}V.push_back(h);return;}for(h[j]=e[j]?0:1;h[j]<=min(r,cap[j]);h[j]++){H q=partial;bool ok=true;for(int b=0;b<m;b++){q[b]+=min(h[j],B[b][j]);if(q[b]>R){ok=false;break;}}if(ok)domain(j+1,r-h[j],h,q);}}
int ranklb(){int k=chosen.size(),sum=0;for(int z=0;z<m;z++){int hh[a];for(int i=0;i<k;i++)hh[i]=V[chosen[i]][z];sort(hh,hh+k,greater<int>());int dp[a+1][a+1];for(int i=0;i<=k;i++)fill(dp[i],dp[i]+a+1,INF);for(int r=0;r<=a;r++)dp[0][r]=0;for(int i=1;i<=k;i++)for(int r=1;r<=a;r++)dp[i][r]=min(dp[i][r-1],dp[i-1][r-1]+F[z][r-1][hh[i-1]]);sum+=dp[k][a];if(sum>T)return sum;}return sum;}
// Each unused rank must receive a count occurring in some remaining row.
// Relax all multiplicities and cross-color couplings.
int fullranklb(const int *projection,int stop){int k=chosen.size(),sum=0;for(int z=0;z<m;z++){int hh[a];for(int i=0;i<k;i++)hh[i]=V[chosen[i]][z];sort(hh,hh+k,greater<int>());int freecost[a];for(int r=0;r<a;r++){int q=INF;for(int h=0;h<=n;h++)if(projection[z]>>h&1)q=min(q,F[z][r][h]);freecost[r]=q;}int dp[a+1][a+1];for(int i=0;i<=k;i++)fill(dp[i],dp[i]+a+1,INF);dp[0][0]=0;for(int r=1;r<=a;r++)for(int i=0;i<=min(r,k);i++){dp[i][r]=dp[i][r-1]+freecost[r-1];if(i)dp[i][r]=min(dp[i][r],dp[i-1][r-1]+F[z][r-1][hh[i-1]]);}sum+=dp[k][a];if(sum>stop)return sum;}return sum;}
struct Candidate{int id,def;};
bool dfs(vector<Candidate>&P0,int def,int rowsum){nodes++;maxdepth=max(maxdepth,(int)chosen.size());if(nodes>limit){aborted=true;return false;}int k=a-chosen.size();int lb=ranklb();if(2*def+max(lb,rowsum)>T)return false;if(!k){for(int z=0;z<m;z++)for(int h=1;h<=n;h++)if(C[z][h]<low[z][h]||C[z][h]>high[z][h])return false;return true;}if((int)P0.size()<k)return false;
 int rem=(T-max(lb,rowsum))/2-def;
 int minz[m],maxz[m];for(int z=0;z<m;z++){minz[z]=0;maxz[z]=n;for(int h=1;h<=n;h++){if(C[z][h]>high[z][h]||C[z][h]+k<low[z][h])return false;if(C[z][h]==high[z][h])maxz[z]=min(maxz[z],h-1);if(C[z][h]+k==low[z][h])minz[z]=max(minz[z],h);}}
 vector<Candidate>P;P.reserve(P0.size());int count[m][n+1]={},proj[m]={};for(auto p:P0){if(p.def>rem||2*(def+p.def)+rowsum+rowmin[p.id]>T)continue;const H&h=V[p.id];bool ok=true;for(int z=0;z<m;z++)if(h[z]<minz[z]||h[z]>maxz[z]){ok=false;break;}if(!ok)continue;P.push_back(p);for(int z=0;z<m;z++){count[z][h[z]]++;proj[z]|=1<<h[z];}}
 if((int)P.size()<k)return false;
 int flb=fullranklb(proj,T-2*def);if(2*def+flb>T)return false;
 // Sum of the k cheapest combined row-minimum and selected-pair-deficit costs.
 int cheap[200]={};for(auto p:P){int q=2*p.def+rowmin[p.id];if(q<200)cheap[q]++;}int left=k,cost=0;for(int j=0;j<200&&left;j++){int u=min(left,cheap[j]);cost+=u*j;left-=u;}if(left||2*def+rowsum+cost>T)return false;
 int bz=-1,bh=0,bc=P.size(),bn=1;
 for(int z=0;z<m;z++){for(int h=n-1;h>=0;h--)count[z][h]+=count[z][h+1];for(int h=1;h<=n;h++){int need=low[z][h]-C[z][h];if(need>0){if(count[z][h]<need)return false;if(1LL*count[z][h]*bn<1LL*bc*need){bz=z;bh=h;bc=count[z][h];bn=need;}}int needLow=k-(high[z][h]-C[z][h]);if(needLow>0){int v=P.size()-count[z][h];if(v<needLow)return false;if(1LL*v*bn<1LL*bc*needLow){bz=z;bh=-h;bc=v;bn=needLow;}}}}
 auto inClass=[&](int v){return bz<0||(bh>0?V[v][bz]>=bh:V[v][bz]<-bh);};
 vector<char>done(P.size());int tried=0;
 for(int i=0;i<(int)P.size();i++){auto p=P[i];if(!inClass(p.id))continue;done[i]=1;tried++;if(bc-tried+1<bn)break;const H&h=V[p.id];int nd=def+p.def,ns=rowsum+rowmin[p.id];if(2*nd+ns>T)continue;
  vector<Candidate>Q;Q.reserve(P.size()/2);for(int j=0;j<(int)P.size();j++)if(!done[j]){auto q=P[j];int o=ov(h,V[q.id]);if(o<1||o>R)continue;int d=q.def+R-o;if(2*(nd+d)+ns+rowmin[q.id]<=T)Q.push_back({q.id,d});}
  if((int)Q.size()<k-1)continue;
  chosen.push_back(p.id);for(int z=0;z<m;z++)for(int j=1;j<=h[z];j++)C[z][j]++;
  if(dfs(Q,nd,ns))return true;
  for(int z=0;z<m;z++)for(int j=1;j<=h[z];j++)C[z][j]--;chosen.pop_back();if(aborted)return false;
 }
 return false;
}
void prep(){int M=0;for(int b=0;b<m;b++){e[b]=__builtin_popcount((unsigned)mask[b])-1;for(int z=0;z<m;z++){g[b][z]=(b==z)?a-e[b]:((mask[b]>>z)&1);M+=C2(g[b][z]);}B[b]=g[b];B[b][0]+=m;}S0=223-M;hall.clear();for(int z=0;z<m;z++){cap[z]=a;for(int b=0;b<m;b++)cap[z]+=g[b][z]>0;}for(int S=1;S<(1<<m);S++){int k=0;for(int b=0;b<m;b++)if((mask[b]&S)==mask[b])k++;if(k)hall.push_back({S,k});}V.clear();H h{},p{};domain(0,n,h,p);int proj[m]={};for(auto&h:V)for(int z=0;z<m;z++)proj[z]|=1<<h[z];L=0;for(int z=0;z<m;z++)for(int r=0;r<a;r++){vector<int>w={2*(r-1)};for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-5);for(int b=0;b<m;b++)if(g[b][z])w.push_back(2*(r-g[b][z]));sort(w.begin(),w.end());int p=0;for(int v:w)p-=min(v,0);for(int h=0;h<=n;h++){F[z][r][h]=h>(int)w.size()||(!(proj[z]>>h&1))||(!h&&r<a-e[z])?INF:p;if(h<(int)w.size())p+=w[h];}int b=*min_element(F[z][r],F[z][r]+n+1);L+=b;for(int h=0;h<=n;h++)F[z][r][h]-=b;}T=2*S0-L;
 memset(low,0,sizeof low);memset(high,0,sizeof high);memset(C,0,sizeof C);if(T<0)return;for(int z=0;z<m;z++)for(int r=0;r<a;r++){int lo=n+1,hi=-1;for(int h=0;h<=n;h++)if(F[z][r][h]<=T){lo=min(lo,h);hi=max(hi,h);}assert(hi>=0);for(int h=1;h<=lo;h++)low[z][h]++;for(int h=1;h<=hi;h++)high[z][h]++;}
 for(int z=0;z<m;z++)low[z][1]=max(low[z][1],a-e[z]);
 for(int z=0;z<m;z++)for(int h=1;h<=n;h++){int hi[a],lo[a];for(int r=0;r<a;r++){hi[r]=*min_element(F[z][r]+h,F[z][r]+n+1);lo[r]=*min_element(F[z][r],F[z][r]+h);}int mn=a+1,mx=-1;for(int N=0;N<=a;N++){int c=0;for(int r=0;r<a;r++)c+=r<N?hi[r]:lo[r];if(c<=T){mn=min(mn,N);mx=max(mx,N);}}if(mx<0){T=-1;return;}low[z][h]=max(low[z][h],mn);high[z][h]=min(high[z][h],mx);}
 stable_sort(V.begin(),V.end(),[](auto&x,auto&y){int dx=count(x.begin(),x.end(),0),dy=count(y.begin(),y.end(),0);if(dx!=dy)return dx<dy;int sx=0,sy=0;for(int z=0;z<m;z++){sx+=x[z]*x[z];sy+=y[z]*y[z];}if(sx!=sy)return sx>sy;return x<y;});
 for(int i=0;i<(int)V.size();i++){int c=0;for(int z=0;z<m;z++){int q=INF;for(int r=0;r<a;r++)q=min(q,F[z][r][V[i][z]]);c+=q;}rowmin[i]=c;}
}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)limit=atoll(argv[1]);int maxS=argc>2?atoi(argv[2]):27;int i=0;string line;long long ex=0,ab=0,feas=0;while(getline(cin,line)){istringstream in(line);int id=-1;for(int z=0;z<m;z++)if(!(in>>mask[z]))return 0;int M=0;for(int z=0;z<m;z++)M+=C2(a-(__builtin_popcount((unsigned)mask[z])-1));if(223-M>maxS)continue;tstart=clock()/double(CLOCKS_PER_SEC);prep();if(T<0){ex++;continue;}nodes=0;aborted=false;maxdepth=0;chosen.clear();vector<Candidate>P;for(int j=0;j<(int)V.size();j++)if(rowmin[j]<=T)P.push_back({j,0});bool yes=dfs(P,0,0);if(yes){feas++;cout<<"FEASIBLE ";}else if(aborted){ab++;cout<<"LIMIT ";}else{ex++;cout<<"EXCLUDED ";}for(int x:mask)cout<<x<<' ';cout<<"S="<<S0<<" T="<<T<<" V="<<P.size()<<" nodes="<<nodes<<" depth="<<maxdepth<<" sec="<<clock()/double(CLOCKS_PER_SEC)-tstart<<'\n'<<flush;if(yes){for(int v:chosen){for(int z=0;z<m;z++)cout<<V[v][z]<<' ';cout<<'\n';}cout<<flush;}i++;if(i%10==0)cerr<<i<<" ex="<<ex<<" limit="<<ab<<" feasible="<<feas<<endl;}cerr<<"FINAL "<<i<<" ex="<<ex<<" limit="<<ab<<" feasible="<<feas<<endl;}
