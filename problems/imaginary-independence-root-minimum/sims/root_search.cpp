#include <bits/stdc++.h>
using namespace std;using U=unsigned;using L=long long;
int C[32][32];
struct Hgraph{int m,e;vector<U> adj;vector<int> cl;};
vector<Hgraph> outside(int m){
 vector<Hgraph> v;vector<pair<int,int>> ep;for(int a=0;a<m;a++)for(int b=a+1;b<m;b++)ep.emplace_back(a,b);int E=ep.size();vector<int> p(m);iota(p.begin(),p.end(),0);vector<vector<int>> maps;do{vector<int> mp;for(auto[a,b]:ep){auto x=minmax(p[a],p[b]);mp.push_back(find(ep.begin(),ep.end(),pair<int,int>(x))-ep.begin());}maps.push_back(mp);}while(next_permutation(p.begin(),p.end()));vector<bool> seen(1<<E);
 for(int g=0;g<(1<<E);g++){if(seen[g])continue;for(auto&mp:maps){int h=0;for(int e=0;e<E;e++)if(g>>e&1)h|=1<<mp[e];seen[h]=true;}Hgraph h{m,__builtin_popcount(g),vector<U>(m),{}};for(int e=0;e<E;e++)if(g>>e&1){auto[a,b]=ep[e];h.adj[a]|=1u<<b;h.adj[b]|=1u<<a;}
  // Relabel high-degree vertices first to strengthen partial interval pruning.
  iota(p.begin(),p.end(),0);stable_sort(p.begin(),p.end(),[&](int a,int b){return __builtin_popcount(h.adj[a])>__builtin_popcount(h.adj[b]);});vector<U> a(m);for(int j=0;j<m;j++)for(int k=0;k<m;k++)if(h.adj[p[j]]>>p[k]&1)a[j]|=1u<<k;h.adj=a;
  vector<bool> cl(1<<m);cl[0]=true;for(int t=1;t<(1<<m);t++){int a=__builtin_ctz(t),s=t&(t-1);if((cl[t]=cl[s]&&((h.adj[a]&s)==(U)s)))h.cl.push_back(t);}v.push_back(h);
 }
 return v;
}
struct Interval{L l=0,h=0;Interval operator+(Interval a)const{return {l+a.l,h+a.h};}Interval operator-(Interval a)const{return {l-a.l,h-a.h};}};
constexpr int K=4;const pair<int,int> dirs[K]={{1,0},{0,1},{1,1},{1,-1}};
struct Bound{array<Interval,K> x;Bound operator+(const Bound&b)const{Bound z;for(int k=0;k<K;k++)z.x[k]=x[k]+b.x[k];return z;}Bound operator-(const Bound&b)const{Bound z;for(int k=0;k<K;k++)z.x[k]=x[k]-b.x[k];return z;}bool ok()const{for(auto a:x)if(a.l>0||a.h<0)return false;return true;}};
struct Search{
 int n,r,m,h,maxe;Hgraph *H;int d[16];U rows[16];L re[32][32]{},im[32][32]{};Bound B[16][32][32];vector<int> contain[16],size,mask;vector<int> sumd,mind;vector<Bound> last;Bound all;
 vector<vector<int>> min4,max4;vector<int> mint,maxt;vector<bool> allow;
 long long nodes=0,degfull=0,degreepass=0,rownodes=0,leaves=0,root=0;bool filter=false,first=false;
 Search(int n,int r,int h):n(n),r(r),m(n-r),h(h),maxe(C[n][2]-(n-1)),min4(maxe+1,vector<int>(C[n][3]+1,INT_MAX)),max4(maxe+1,vector<int>(C[n][3]+1,-1)),mint(maxe+1,C[n][3]+1),maxt(maxe+1,-1),allow(maxe+1,false){
  L pw[32]={1};for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*h;
  for(int s=0;s<=m;s++)for(int k=0;k<=r-s;k++)for(int j=0;j<=k;j++){int d=s+j;L a=C[k][j]*pw[r/2-d/2];if(d/2%2)a=-a;(d%2?im[s][k]:re[s][k])+=a;}
  for(int s=0;s<=m;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=0;k<K;k++){auto [a,b]=dirs[k];L lo=LLONG_MAX,hi=LLONG_MIN;for(int v=l;v<=u;v++){L z=a*re[s][v]+b*im[s][v];lo=min(lo,z);hi=max(hi,z);}B[s][l][u].x[k]={lo,hi};}
 }
 void add(int e,int t,int q){if(e>maxe)return;allow[e]=true;mint[e]=min(mint[e],t);maxt[e]=max(maxt[e],t);min4[e][t]=min(min4[e][t],q);max4[e][t]=max(max4[e][t],q);filter=true;}
 void nofilter(){for(int e=C[r][2];e<=maxe;e++){allow[e]=true;mint[e]=0;maxt[e]=C[n][3];}}
 int bound(int S,const vector<int>&lo,const vector<int>&hi){vector<int> dp(S+1,-1000000),tmp(S+1);dp[0]=0;int upto=0;for(int j=0;j<(int)lo.size();j++){fill(tmp.begin(),tmp.end(),-1000000);for(int a=0;a<=upto;a++)if(dp[a]>=0)for(int b=lo[j];b<=hi[j]&&a+b<=S;b++)tmp[a+b]=max(tmp[a+b],dp[a]+C[b][2]);upto=min(S,upto+hi[j]);swap(dp,tmp);}return dp[S];}
 bool checkdeg(int e){if(!filter)return true;int t0=C[r][3],q0=C[r][4];for(int j=0;j<m;j++)t0+=C[d[j]][2],q0+=C[d[j]][3];vector<int> lo,hi;int low=0,high=0,ub=0;for(int z:H->cl){int s=__builtin_popcount(z);if(s==2){int i=__builtin_ctz(z),j=__builtin_ctz(z&(z-1)),l=max(0,d[i]+d[j]-r),h=min({d[i],d[j],r-2});if(l>h)return false;lo.push_back(l);hi.push_back(h);low+=l;high+=h;ub+=C[h][2];}else if(s==3){++t0;int h=r-3;for(int j=0;j<m;j++)if(z>>j&1)h=min(h,d[j]);q0+=h;}else if(s==4)++q0;}
  for(int t=max(t0+low,mint[e]);t<=min(t0+high,maxt[e]);t++)if(max4[e][t]>=0&&q0+ub>=min4[e][t]&&q0+bound(t-t0,lo,hi)>=min4[e][t])return true;return false;}
 void init(Hgraph &g){H=&g;mask=g.cl;int z=mask.size();size.assign(z,0);sumd.assign(z,0);mind.assign(z,r);last.resize(z);for(int j=0;j<m;j++)contain[j].clear();all=B[0][r][r];for(int i=0;i<z;i++){size[i]=__builtin_popcount(mask[i]);last[i]=B[size[i]][0][r-size[i]];all=all+last[i];for(int j=0;j<m;j++)if(mask[i]>>j&1)contain[j].push_back(i);} }
 void deg(int j,int sum,Bound cur){++nodes;if(!cur.ok())return;if(j==m){int e=C[r][2]+H->e+sum;if(e>maxe||!allow[e])return;++degfull;if(!checkdeg(e))return;++degreepass;vector<pair<int,int>> g={{0,r}};row(0,g,e);return;}int lowe=C[r][2]+H->e+sum;
  for(int x=0;x<r;x++){int a=lowe+x,b=a+(m-j-1)*(r-1);bool go=false;for(int e=a;e<=min(b,maxe);e++)if(allow[e]){go=true;break;}if(!go)continue;d[j]=x;Bound next=cur;bool valid=true;vector<int> oldmin;oldmin.reserve(contain[j].size());for(int i:contain[j]){oldmin.push_back(mind[i]);next=next-last[i];sumd[i]+=x;mind[i]=min(mind[i],x);int l=max(0,sumd[i]-(size[i]-1)*r),u=min(mind[i],r-size[i]);if(l>u){valid=false;break;}last[i]=B[size[i]][l][u];next=next+last[i];}if(valid)deg(j+1,sum+x,next);
   for(int a=0;a<(int)oldmin.size();a++){int i=contain[j][a];sumd[i]-=x;mind[i]=oldmin[a];int l=max(0,sumd[i]-(size[i]-1)*r),u=min(mind[i],r-size[i]);last[i]=B[size[i]][l][u];}
  }
 }
 bool incidence_bound(int j,int e){Bound b=B[0][r][r];int tl=C[r][3],th=tl,ql=C[r][4],qh=ql;for(int z:mask){int s=__builtin_popcount(z),unknown=0,ss=0,u=r-s;U D=(1u<<r)-1;for(int k=0;k<m;k++)if(z>>k&1){if(k<=j)D&=rows[k];else{unknown++;ss+=d[k];u=min(u,d[k]);}}int d0=__builtin_popcount(D),l=max(0,d0+ss-unknown*r);u=min(u,d0);if(l>u)return false;b=b+B[s][l][u];if(s<=3){tl+=C[l][3-s];th+=C[u][3-s];}if(s<=4){ql+=C[l][4-s];qh+=C[u][4-s];}}if(!b.ok())return false;if(!filter)return true;for(int t=max(tl,mint[e]);t<=min(th,maxt[e]);t++)if(min4[e][t]<=qh&&max4[e][t]>=ql)return true;return false;}
 void row(int j,const vector<pair<int,int>>&g,int e){++rownodes;if(j==m){++leaves;L R=re[0][r],I=im[0][r];vector<int> p(r+1);for(int k=0;k<=r;k++)p[k]=C[r][k];for(int z:mask){U D=(1u<<r)-1;for(int k=0;k<m;k++)if(z>>k&1)D&=rows[k];int s=__builtin_popcount(z),d=__builtin_popcount(D);if(s+d>r)return;R+=re[s][d];I+=im[s][d];for(int k=0;k<=d;k++)p[s+k]+=C[d][k];}if(R||I)return;++root;cout<<"ROOT n="<<n<<" r="<<r<<" h="<<h<<" rows=";for(int k=0;k<m;k++)cout<<rows[k]<<",";cout<<" adj=";for(U a:H->adj)cout<<a<<",";cout<<" poly=";for(int a:p)cout<<a<<",";cout<<endl;if(first)exit(0);return;}vector<pair<int,int>> ng;alloc(j,g,0,d[j],0,ng,e);}
 void alloc(int j,const vector<pair<int,int>>&g,int i,int rem,U mask,vector<pair<int,int>>&ng,int e){if(i==(int)g.size()){if(rem)return;rows[j]=mask;if(incidence_bound(j,e))row(j+1,ng,e);return;}auto [start,k]=g[i];int left=0;for(int z=i+1;z<(int)g.size();z++)left+=g[z].second;for(int x=max(0,rem-left);x<=min(k,rem);x++){int old=ng.size();if(x)ng.push_back({start,x});if(k-x)ng.push_back({start+x,k-x});alloc(j,g,i+1,rem-x,mask|(((1u<<x)-1)<<start),ng,e);ng.resize(old);}}
 void run(int start=0,int end=INT_MAX){auto g=outside(m);cerr<<"outside types "<<g.size()<<endl;for(int i=start;i<(int)g.size()&&i<end;i++){init(g[i]);deg(0,0,all);if((i+1)%10==0)cerr<<"progress "<<i+1<<"/"<<g.size()<<" nodes="<<nodes<<" degfull="<<degfull<<" degreepass="<<degreepass<<" rownodes="<<rownodes<<" roots="<<root<<endl;}cout<<"RESULT "<<n<<" "<<r<<" "<<h<<" nodes="<<nodes<<" degfull="<<degfull<<" degreepass="<<degreepass<<" rownodes="<<rownodes<<" leaves="<<leaves<<" roots="<<root<<endl;}
};
int main(int argc,char**argv){for(int n=0;n<32;n++){C[n][0]=C[n][n]=1;for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}int n=atoi(argv[1]),r=atoi(argv[2]),h=atoi(argv[3]);if(n-r>7||n>25||r<4)abort();auto S=make_unique<Search>(n,r,h);if(argc>4&&string(argv[4])!="-"){ifstream f(argv[4]);if(!f)abort();string l;while(getline(f,l)){istringstream ss(l);int a,degree,m,b,c0,c1,e,t,q;if(!(ss>>a>>degree>>m>>b>>c0>>c1>>e>>t>>q)||a!=r||degree!=1||m!=h)continue;if(c0!=1||c1!=n)abort();S->add(e,t,q);}}else S->nofilter();S->first=argc>5&&string(argv[5])=="first";S->run(argc>6?atoi(argv[6]):0,argc>7?atoi(argv[7]):INT_MAX);}
