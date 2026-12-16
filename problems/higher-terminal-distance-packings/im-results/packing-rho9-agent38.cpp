// Exploratory exact upper-matrix verifier for rho<=8.
#include <bits/stdc++.h>
using namespace std; using Z=long long; using W=__int128_t;

#ifndef MAXRHO
#define MAXRHO 9
#endif
const int P=MAXRHO,RHO=P,M=P-1;int n,maskI,Q[P][P];
long long nodes=0,closed=0,openN=0,solves=0,boxsolves=0;unordered_set<string> seen;unordered_map<string,bool> scache,bcache;
Z narrow(W v){assert(v>=LLONG_MIN&&v<=LLONG_MAX);return (Z)v;}
bool solve(int n,Z A[P+1][P+2],Z x[P+1],Z&den){Z prev=1;for(int k=0;k<n-1;k++){int i=k;while(i<n&&!A[i][k])i++;if(i==n)return false;if(i!=k)for(int j=k;j<=n;j++)swap(A[k][j],A[i][j]);Z p=A[k][k];for(i=k+1;i<n;i++){for(int j=k+1;j<=n;j++){W v=W(A[i][j])*p-W(A[i][k])*A[k][j];assert(v%prev==0);A[i][j]=narrow(v/prev);}A[i][k]=0;}prev=p;}if(!A[n-1][n-1])return false;den=abs(A[n-1][n-1]);for(int i=n-1;i>=0;i--){W v=W(den)*A[i][n];for(int j=i+1;j<n;j++)v-=W(A[i][j])*x[j];assert(v%A[i][i]==0);x[i]=narrow(v/A[i][i]);}return true;}
vector<int> labels(int mask){vector<int>I;for(int i=0;i<n;i++)if(mask>>i&1)I.push_back(i);return I;}
string facekey(int mask){auto I=labels(mask);string s(1,char(I.size()));for(int i:I)for(int j:I)if(i<j)s+=char(Q[i][j]);return s;}
bool simplex(int mask){string key=facekey(mask);auto it=scache.find(key);if(it!=scache.end())return it->second;auto I=labels(mask);int h=I.size();Z A[P+1][P+2]={},x[P+1],den;for(int i=0;i<h;i++){for(int j=0;j<h;j++)A[i][j]=M-2*Q[I[i]][I[j]];A[i][h]=-1;A[h][i]=1;}A[h][h+1]=1;solves++;if(!solve(h+1,A,x,den))return scache[key]=true;for(int i=0;i<h;i++)if(x[i]<=0)return scache[key]=true;return scache[key]=x[h]>=0;}
bool box(int mask){string key=facekey(mask);auto it=bcache.find(key);if(it!=bcache.end())return it->second;auto I=labels(mask);int h=I.size(),C[P][P],c[P]={},f=0;bool pos=true;for(int i=0;i<h;i++){for(int j=0;j<h;j++){C[i][j]=M-2*Q[I[i]][I[j]];c[i]+=C[i][j];}f+=c[i];if(c[i]<0)pos=false;}if(f<=M-4)return bcache[key]=false;if(pos)return bcache[key]=true;for(int s=1;s<(1<<h);s++){vector<int> J;for(int j=0;j<h;j++)if(s>>j&1)J.push_back(j);int k=J.size();Z A[P+1][P+2]={},x[P+1],den;for(int i=0;i<k;i++){for(int j=0;j<k;j++)A[i][j]=C[J[i]][J[j]];A[i][k]=-c[J[i]];}boxsolves++;if(!solve(k,A,x,den))continue;bool good=true;for(int j=0;j<k;j++)if(x[j]<=0)good=false;if(!good)continue;W val=W(f)*den;for(int j=0;j<k;j++)val+=W(c[J[j]])*x[j];if(val<=(M-4)*W(den))return bcache[key]=false;}return bcache[key]=true;}
// Caller has established all <=5-support weighted bounds by triple and five-sum inequalities.
int badface(){for(int s=maskI;s;s=(s-1)&maskI)if(__builtin_popcount((unsigned)s)>=6&&!simplex(s))return s;for(int s=maskI;s;s=(s-1)&maskI)if(__builtin_popcount((unsigned)s)>=6&&!box(s))return s;return 0;}
struct Edge{int i,j,t;};using Pattern=vector<Edge>;
// Violation patterns: actual q cannot simultaneously reach all thresholds.
Pattern best;double bestcost;
void offer(Pattern b){Pattern a;double cost=0;for(auto e:b)if(e.t>1){if(e.t>Q[e.i][e.j])return;a.push_back(e);cost+=1.0/(Q[e.i][e.j]-e.t+1);}if(a.empty()){best=a;bestcost=0;return;}if(cost<bestcost){best=move(a);bestcost=cost;}}
void sum_pattern(const vector<pair<int,int>>& E,int bound){int s=0;for(auto[i,j]:E)s+=Q[i][j];if(s<=bound)return;Pattern b;for(auto[i,j]:E)b.push_back({i,j,Q[i][j]});int extra=s-bound-1;while(extra--){int k=-1;for(int j=0;j<(int)b.size();j++)if(b[j].t>1&&(k<0||b[j].t>b[k].t))k=j;if(k<0)break;b[k].t--;}offer(b);}
void sums(){auto I=labels(maskI);for(int a:I)for(int b:I)if(a<b)for(int c:I)if(b<c)sum_pattern({{a,b},{a,c},{b,c}},2*M);if(bestcost<1e50)return;for(int s=maskI;s;s=(s-1)&maskI){int h=__builtin_popcount((unsigned)s);if(h<5||h>8)continue;vector<pair<int,int>> E;auto J=labels(s);for(int i:J)for(int j:J)if(i<j)E.push_back({i,j});sum_pattern(E,M*(h*h/4)-(h==5?1:h==6?2:0));}}
// Rectangle necessary conditions from residue shifts. Threshold sums on disjoint pairings.
void rect_pattern(int a,int b,int c,int d,int X,int Y,int Z){
 // Pairings X=ab+cd, Y=ac+bd, Z=ad+bc.
 int t[3]={X,Y,Z};int u[3]={a,a,a},v[3]={b,c,d},w[3]={c,b,b},z[3]={d,d,c};Pattern p;
 for(int k=0;k<3;k++){int i=Q[u[k]][v[k]],j=Q[w[k]][z[k]];if(i+j<t[k])return;while(i+j>max(2,t[k])){if(i>j)i--;else j--;}p.push_back({u[k],v[k],i});p.push_back({w[k],z[k],j});}offer(p);
}
void rectangles(){auto I=labels(maskI);for(int a:I)for(int b:I)if(a<b)for(int c:I)if(b<c)for(int d:I)if(c<d){
 int v[4]={a,b,c,d}; for(int k=1;k<4;k++){int z[3],t=0;for(int j=1;j<4;j++)if(j!=k)z[t++]=v[j];int B=v[k],C=z[0],D=z[1];
 int X=Q[a][B]+Q[C][D],Y=Q[a][C]+Q[B][D],Z=Q[a][D]+Q[B][C];
 if(Y>=M&&X+Z>2*M+2){int x=X,y=Z;while(x+y>2*M+3){if(x>y)x--;else y--;}rect_pattern(a,B,C,D,x,M,y);}
 if(Z>=M&&X+Y>2*M+2){int x=X,y=Y;while(x+y>2*M+3){if(x>y)x--;else y--;}rect_pattern(a,B,C,D,x,y,M);}
 if(Y>=M&&Z>=M&&X+Y>=2*M+2&&X+Z>=2*M+2){int x=X;rect_pattern(a,B,C,D,x,max(M,2*M+2-x),max(M,2*M+2-x));}
 }}}
int floor2(int x){return x>=0?x/2:-((1-x)/2);}
// Safe lower bound for N_a(U) with actual entries in [T,Q].
int rootlower(int a,int s,int T[P][P]){auto I=labels(s&~(1<<a));int ans=1,dist[P];bool used[P]={};for(int i:I){ans+=T[a][i];dist[i]=-100000;}dist[I[0]]=0;for(int k=0;k<(int)I.size();k++){int b=-1;for(int i:I)if(!used[i]&&(b<0||dist[i]>dist[b]))b=i;ans-=dist[b];used[b]=true;for(int i:I)if(!used[i])dist[i]=max(dist[i],floor2(Q[a][i]+Q[a][b]-T[i][b]));}return ans;}
void rootpatterns(){for(int s=1;s<(1<<n);s++){int h=__builtin_popcount((unsigned)s);if(h<3)continue;auto I=labels(s);for(int a:I){int T[P][P];memcpy(T,Q,sizeof Q);if(rootlower(a,s,T)<=RHO)continue;vector<pair<int,int>> E;for(int i:I)for(int j:I)if(i<j)E.push_back({i,j}); // shrink thresholds greedily while certified
 // Prefer dropping low/less useful thresholds first.
 sort(E.begin(),E.end(),[](auto p,auto q){return Q[p.first][p.second]<Q[q.first][q.second];});
 for(auto[i,j]:E)while(T[i][j]>1){T[i][j]--;T[j][i]--;if(rootlower(a,s,T)<=RHO){T[i][j]++;T[j][i]++;break;}}
 Pattern b;for(auto[i,j]:E)b.push_back({i,j,T[i][j]});offer(b);}}}
// Monotone arm patterns of total rho+1; find all feasible positive compositions.
void armdfs(int i,int rem,int rr[P]){if(rem==0){vector<int>I;for(int j=0;j<n;j++)if(rr[j])I.push_back(j);if(I.size()<2)return;Pattern b;for(int a:I)for(int c:I)if(a<c)b.push_back({a,c,rr[a]+rr[c]-1});offer(b);return;}if(i==n)return;rr[i]=0;armdfs(i+1,rem,rr);int cap=min(rem,M);for(int j=0;j<i;j++)if(rr[j])cap=min(cap,Q[i][j]+1-rr[j]);for(int k=1;k<=cap;k++){rr[i]=k;armdfs(i+1,rem-k,rr);}rr[i]=0;}
void arms(){int rr[P]={};armdfs(0,RHO+1,rr);}
// Sample one full geodesic a-b and terminal arms. Fix lower threshold on q_ab at its upper value.
void geodfs(int a,int b,int j,int i,int rem,int rr[P]){if(rem==0){Pattern p={{a,b,j}};vector<int>I;for(int v=0;v<n;v++)if(rr[v]){I.push_back(v);int t=j+2*rr[v],s=Q[a][v]+Q[b][v];assert(s>=t);int u=Q[a][v],w=Q[b][v];while(u+w>t){if(u>w)u--;else w--;}p.push_back({a,v,u});p.push_back({b,v,w});}for(int v:I)for(int w:I)if(v<w)p.push_back({v,w,rr[v]+rr[w]-1});offer(p);return;}if(i==n)return;if(i==a||i==b){geodfs(a,b,j,i+1,rem,rr);return;}rr[i]=0;geodfs(a,b,j,i+1,rem,rr);int cap=min(rem,(Q[a][i]+Q[b][i]-j)/2);for(int v=0;v<i;v++)if(rr[v])cap=min(cap,Q[i][v]+1-rr[v]);for(int k=1;k<=cap;k++){rr[i]=k;geodfs(a,b,j,i+1,rem-k,rr);}rr[i]=0;}
void geodesic(){for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){int rr[P]={};geodfs(a,b,Q[a][b],0,RHO-Q[a][b],rr);}}
string keyq(){string s;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)s+=char('0'+Q[i][j]);return s;}
void closure(){for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j&&i!=k&&j!=k)Q[i][j]=min(Q[i][j],Q[i][k]+Q[k][j]+1);}
// We only seek a minimum-total-weight counterexample, so each pair of supported
// labels must have deletion cost at least M(r-1)+1. Test the resulting linear system.
bool safepeel(){auto I=labels(maskI);struct Row{int a[P],b;};vector<Row> R;
 for(int i:I)for(int j:I)if(i<j){Row r{};int base=0;bool allnonpos=true;for(int v:I){r.a[v]=Q[i][v]+Q[j][v]-M;base+=r.a[v];if(r.a[v]>0)allnonpos=false;}r.b=Q[i][j]-M+1-base;if(allnonpos&&r.b>0)return true;R.push_back(r);}
 // Nonnegative combinations of two row inequalities. If every coefficient
 // is nonpositive but the right side is positive, no y=x-1>=0 exists.
 for(int u=0;u<(int)R.size();u++)for(int v=u+1;v<(int)R.size();v++){auto&a=R[u];auto&b=R[v];if(a.b+b.b<=0)continue;bool ok=true;for(int i:I)if(a.a[i]+b.a[i]>0){ok=false;break;}if(ok)return true;}
 return false;
}
void recurse(){closure();string key=keyq();if(!seen.insert(key).second)return;nodes++;if(nodes%100000==0)cerr<<"progress "<<n<<" "<<maskI<<" nodes "<<nodes<<" closed "<<closed<<" open "<<openN<<"\n";
 if(safepeel()){closed++;return;}best.clear();bestcost=1e100;sums();if(bestcost>=1e50){int f=badface();if(!f){closed++;return;} // Q dominates weighted support and passes all small sum bounds but cannot be certified
 rectangles();if(bestcost>=1e50){rootpatterns();arms();geodesic();}}
 if(bestcost>=1e50){openN++;if(openN<=100)cerr<<"OPEN n="<<n<<" I="<<maskI<<" "<<key<<"\n";return;}
 if(best.empty()){closed++;return;}
 auto branch=best;int old[P][P];memcpy(old,Q,sizeof Q);for(auto e:branch){memcpy(Q,old,sizeof Q);Q[e.i][e.j]=Q[e.j][e.i]=e.t-1;recurse();}memcpy(Q,old,sizeof Q);
}
using Tree=vector<pair<int,int>>;string rooted(const Tree&t,int i,int p){vector<string>s;for(auto[a,b]:t){if(b==i)swap(a,b);if(a==i&&b!=p)s.push_back(rooted(t,b,i));}sort(s.begin(),s.end());string r="(";for(auto&a:s)r+=a;return r+")";}
string canon(const Tree&t,int n){string s=rooted(t,0,-1);for(int i=1;i<n;i++)s=min(s,rooted(t,i,-1));return s;}
vector<Tree> trees(int N){vector<Tree> ts(1);for(int k=2;k<=N;k++){map<string,Tree>m;for(auto t:ts)for(int i=0;i<k-1;i++){t.push_back({i,k-1});m.emplace(canon(t,k),t);t.pop_back();}ts.clear();for(auto&[c,t]:m)ts.push_back(t);}return ts;}
int main(int argc,char**argv){int nstart=argc>1?atoi(argv[1]):6,nend=argc>2?atoi(argv[2]):RHO,tidstart=argc>3?atoi(argv[3]):0,tidend=argc>4?atoi(argv[4]):1000;for(n=nstart;n<=nend;n++){auto ts=trees(n);assert(ts.size()==(n==6?6:n==7?11:n==8?23:n==9?47:106));int tid=0;for(auto&t:ts){if(tid<tidstart||tid>=tidend){tid++;continue;}int d[P][P];for(int i=0;i<n;i++)for(int j=0;j<n;j++)d[i][j]=i==j?0:100;for(auto[i,j]:t)d[i][j]=d[j][i]=1;for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int j=0;j<n;j++)d[i][j]=min(d[i][j],d[i][k]+d[k][j]);
 set<string> colored; for(maskI=argc>5?atoi(argv[5]):1;maskI<(argc>6?atoi(argv[6]):(1<<n));maskI++)if(__builtin_popcount((unsigned)maskI)>=6){
 function<string(int,int)> col=[&](int i,int p){vector<string> s;for(auto[a,b]:t){if(b==i)swap(a,b);if(a==i&&b!=p)s.push_back(col(b,i));}sort(s.begin(),s.end());string r=maskI>>i&1?"[":"(";for(auto&c:s)r+=c;return r+(maskI>>i&1?"]":")");};string c=col(0,-1);for(int i=1;i<n;i++)c=min(c,col(i,-1));if(!colored.insert(c).second)continue;seen.clear();for(int i=0;i<n;i++)for(int j=0;j<n;j++)Q[i][j]=i==j?0:min(((maskI>>i&1)&&(maskI>>j&1))?M-1:M,2*d[i][j]-1);recurse();}
 cout<<"n "<<n<<" tree "<<tid++<<" nodes "<<nodes<<" closed "<<closed<<" open "<<openN<<" solves "<<solves<<" box "<<boxsolves<<endl;}}
 return openN?1:0;}
