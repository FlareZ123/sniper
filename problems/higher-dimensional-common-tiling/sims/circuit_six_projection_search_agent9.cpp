// Exact finite search for a connected common AP figure of prescribed mass.
// Compile: c++ -O3 -std=c++17 circuit_six_projection_search_agent9.cpp -o search
// Usage: search N m mass [first_anchor_a [single_anchor_b_or_minus_one [a_stride]]]
// See circuit-six-projection-agent9.md for necessary profile bounds and correctness.
#include <array>
#include <vector>
#include <deque>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <numeric>
using namespace std;
struct Line{vector<int> cells;int dir;array<int,3> layers;};
struct State{vector<int8_t> v;vector<int> mn;array<int,4> cost{};vector<int> lo;int ones=0,zeros=0;vector<int> ro,ru,lg,la,pl,pu;vector<vector<int>> pd;};
int N,m,goal,C,R,mask,S;vector<Line> lines;vector<array<int,4>> inc;vector<int> degree;vector<array<int,6>> layers;vector<vector<int>> lcells;vector<array<int,6>> groups;vector<vector<int>> gcells;vector<vector<vector<uint8_t>>> prof(2);uint64_t nodes=0;int residue(int p){int z=p%N,y=(p/N)%N,x=p/N/N;return ((x%m)*m+y%m)*m+z%m;}
int id(int x,int y,int z){return (x*N+y)*N+z;}
// six functionals x,y,z,x-y,x-z,y-z. line direction annihilates 3 of them.
const array<array<int,3>,4> kernels={{{1,2,5},{0,2,4},{0,1,3},{3,4,5}}};
int layer(int ell,int val){return ell*S+val+(ell>=3?N-1:0);}
int mod(int x){x%=m;return x<0?x+m:x;}
int group(int l,int a,int b){return l*m*m+mod(a)*m+mod(b);}
void generate_profiles(int r){
 for(int n=2*m-1;n<=N;n++){
  int L=n-m+1;vector<int> c(L),remain(m,r);
  auto go=[&](auto&&self,int j)->void{
   if(j==L){if(accumulate(remain.begin(),remain.end(),0))return;vector<uint8_t>a(n);for(int i=0;i<n;i++)for(int h=0;h<m;h++)if(i-h>=0&&i-h<L)a[i]+=c[i-h];for(int i=0;i<n;i++)if(!a[i])return;for(int t=1;t<m;t++)if(a[t]<max(3,(int)a[0]+1)||a[n-1-t]<max(3,(int)a[n-1]+1))return;vector<uint8_t> v(S);copy(a.begin(),a.end(),v.begin());prof[0].push_back(v);for(int q=0;q+n<=S;q++){fill(v.begin(),v.end(),0);copy(a.begin(),a.end(),v.begin()+q);prof[1].push_back(v);}return;}
   for(int v=0;v<=remain[j%m];v++){if((j==0||j==L-1)&&!v)continue;c[j]=v;int sum=0;for(int h=0;h<m&&h<=j;h++)sum+=c[j-h];if(j<m&&j>0&&sum<max(3,c[0]+1))continue;if(j>=m-1&&!sum)continue;remain[j%m]-=v;self(self,j+1);remain[j%m]+=v;}
  };go(go,0);
 }
 cerr<<"profiles "<<prof[0].size()<<" "<<prof[1].size()<<"\n";
}
void add(vector<int> a,int dir){int i=lines.size();array<int,3> ll;for(int j=0;j<3;j++)ll[j]=layers[a[0]][kernels[dir][j]];lines.push_back({a,dir,ll});for(int p:a)inc[p][degree[p]++]=i;}
int rotl(int b){return ((b<<1)&mask)|(b>>(m-1));}int rotr(int b){return (b>>1)|((b&1)<<(m-1));}
bool assign(State& s,deque<int>& q,vector<char>& dirty,int p,int v){if(s.v[p]>=0)return s.v[p]==v;s.v[p]=v;s.ones+=v;s.zeros+=1-v;int r=residue(p);s.ro[r]+=v;s.ru[r]--;for(int g:groups[p]){s.lg[g]+=v;s.la[g]-=1-v;}for(int li:inc[p])if(!dirty[li]){dirty[li]=1;q.push_back(li);}return true;}
bool prop(State& s,vector<pair<int,int>> seeds={},bool initial=false){deque<int> q;vector<char> dirty(lines.size());if(initial)for(int li=0;li<(int)lines.size();li++){dirty[li]=1;q.push_back(li);}for(auto[p,v]:seeds)if(!assign(s,q,dirty,p,v))return false;while(true){while(!q.empty()){int li=q.front();q.pop_front();dirty[li]=0;auto& L=lines[li];auto& l=L.cells;int n=l.size();int F[128],B[128],cost[32],nc[32];if(n>=128||m>=32)abort();F[0]=1;for(int j=0;j<m;j++)cost[j]=j?1000000:0;for(int j=0;j<n;j++){int v=s.v[l[j]];F[j+1]=(v!=1?(F[j]&1):0)|(v!=0?rotl(F[j]):0);if(!F[j+1])return false;fill(nc,nc+m,1000000);if(v!=1)nc[0]=cost[0];if(v!=0)for(int k=0;k<m;k++)nc[(k+1)%m]=min(nc[(k+1)%m],cost[k]+1);copy(nc,nc+m,cost);}if(!(F[n]&1))return false;int diff=cost[0]-s.mn[li];s.mn[li]=cost[0];s.cost[L.dir]+=diff;for(int x:L.layers)s.lo[x*4+L.dir]+=diff;B[n]=1;for(int j=n-1;j>=0;j--){int v=s.v[l[j]];B[j]=(v!=1?(B[j+1]&1):0)|(v!=0?rotr(B[j+1]):0);}for(int j=0;j<n;j++)if(s.v[l[j]]<0){bool a=F[j]&B[j+1]&1,b=rotl(F[j])&B[j+1];if(!a&&!b)return false;if(!a||!b)if(!assign(s,q,dirty,l[j],b?1:0))return false;}}
if(goal){if(s.ones>goal||s.zeros>C-goal||*max_element(s.cost.begin(),s.cost.end())>goal)return false;int targ=goal/(m*m*m);for(int r=0;r<R;r++)if(s.ro[r]>targ||s.ro[r]+s.ru[r]<targ)return false;
for(int ell=0;ell<6;ell++){
 int total=0;vector<int> changes;
 for(int j=0;j<S;j++){int lay=ell*S+j,u=lay*4;int v=*max_element(s.lo.begin()+u,s.lo.begin()+u+4);int lo=(v+m*m-1)/(m*m),hi=goal/(m*m);for(int h=0;h<m*m;h++){int g=lay*m*m+h;lo=max(lo,s.lg[g]);hi=min(hi,s.la[g]);}if(lo>hi)return false;total+=lo*m*m;if(lo!=s.pl[lay]||hi!=s.pu[lay]){s.pl[lay]=lo;s.pu[lay]=hi;changes.push_back(j);}}
 if(total>goal)return false;
 auto& P=prof[ell>=3];auto& D=s.pd[ell];if(!changes.empty()){size_t w=0;for(int q:D){bool ok=true;for(int j:changes){int lay=ell*S+j;if(P[q][j]<s.pl[lay]||P[q][j]>s.pu[lay]){ok=false;break;}}if(ok)D[w++]=q;}D.resize(w);if(D.empty())return false;}
 if(D.size()<200||!changes.empty()){
 for(int j=0;j<S;j++){int lo=1000000,hi=0;for(int q:D){lo=min(lo,(int)P[q][j]);hi=max(hi,(int)P[q][j]);}int lay=ell*S+j;for(int h=0;h<m*m;h++){int g=lay*m*m+h;if(s.lg[g]>hi||s.la[g]<lo)return false;if(s.lg[g]==hi||s.la[g]==lo){int v=s.lg[g]==hi?0:1;for(int p:gcells[g])if(s.v[p]<0&&!assign(s,q,dirty,p,v))return false;}}}
 }
}
for(int p=0;p<C;p++)if(s.v[p]<0){int r=residue(p);if(s.ro[r]==targ){if(!assign(s,q,dirty,p,0))return false;}else if(s.ro[r]+s.ru[r]==targ){if(!assign(s,q,dirty,p,1))return false;}}}if(q.empty())break;}
return true;}
// Select an unresolved occupied run. Any completion must extend at least one end.
int bestbranch(const State& s){int best=-1,bscore=-1000000;for(auto& L:lines){auto& l=L.cells;for(int a=0;a<(int)l.size();){if(s.v[l[a]]!=1){a++;continue;}int b=a+1;while(b<(int)l.size()&&s.v[l[b]]==1)b++;if((b-a)%m){vector<int> opts;if(a>0&&s.v[l[a-1]]<0)opts.push_back(l[a-1]);if(b<(int)l.size()&&s.v[l[b]]<0)opts.push_back(l[b]);if(opts.empty())return -2;int local=-1000000,which=-1;for(int p:opts){int adj=0,dead=0;for(int li:inc[p]){auto& z=lines[li].cells;auto j=find(z.begin(),z.end(),p)-z.begin();if(j>0){adj+=s.v[z[j-1]]==1;dead+=s.v[z[j-1]]==0;}else dead++;if(j+1<(int)z.size()){adj+=s.v[z[j+1]]==1;dead+=s.v[z[j+1]]==0;}else dead++;}int sc=20*dead-5*adj+2*s.ro[residue(p)];if(sc>local){local=sc;which=p;}}int score=1000*(2-(int)opts.size())+100*(m-(b-a)%m)+local;if(score>bscore){bscore=score;best=which;}}a=b;}}return best;}
bool dfs(State& s){nodes++;if(nodes%100000==0)cerr<<"nodes "<<nodes<<" ones "<<s.ones<<" unknown "<<C-s.ones-s.zeros<<"\n";int p=bestbranch(s);if(p==-2)return false;if(p==-1){if(!s.ones)return false;cout<<"WITNESS "<<s.ones<<"\n";for(int p=0;p<C;p++)if(s.v[p]==1)cout<<p/N/N<<","<<(p/N)%N<<","<<p%N<<"\n";return true;}for(int v:{1,0}){State t=s;if(prop(t,{{p,v}})&&dfs(t))return true;}return false;}
int main(int argc,char**argv){if(argc<4){cerr<<"Need N m mass\n";return 2;}N=atoi(argv[1]);m=atoi(argv[2]);goal=atoi(argv[3]);if(N<1||N>=128||m<2||m>=30||goal<=0||goal%(m*m*m*m)||goal/(m*m)>=256){cerr<<"Unsupported parameters\n";return 2;}C=N*N*N;R=m*m*m;mask=(1<<m)-1;S=2*N-1;inc.resize(C);degree.resize(C);layers.resize(C);groups.resize(C);gcells.resize(6*S*m*m);for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){int p=id(x,y,z);layers[p]={layer(0,x),layer(1,y),layer(2,z),layer(3,x-y),layer(4,x-z),layer(5,y-z)};auto l=layers[p];groups[p]={group(l[0],y,z),group(l[1],x,z),group(l[2],x,y),group(l[3],x,z-x),group(l[4],x,y-x),group(l[5],y,x-y)};for(int g:groups[p])gcells[g].push_back(p);}generate_profiles(goal/(m*m*m*m));
for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int d=0;d<3;d++){vector<int> l;for(int t=0;t<N;t++)l.push_back(d==0?id(t,a,b):d==1?id(a,t,b):id(a,b,t));add(l,d);}for(int a=0;a<N;a++)for(int b=0;b<N;b++)for(int c=0;c<N;c++)if(min({a,b,c})==0){vector<int> l;for(int t=0;t<N-max({a,b,c});t++)l.push_back(id(a+t,b+t,c+t));add(l,3);}for(int d:degree)if(d!=4)abort();State base;base.v.assign(C,-1);base.ro.assign(R,0);base.ru.assign(R,0);base.mn.assign(lines.size(),0);base.lo.assign(6*S*4,0);base.lg.assign(6*S*m*m,0);base.la.resize(6*S*m*m);for(int g=0;g<(int)gcells.size();g++)base.la[g]=gcells[g].size();base.pl.assign(6*S,-1);base.pu.assign(6*S,-1);base.pd.resize(6);for(int ell=0;ell<6;ell++){base.pd[ell].resize(prof[ell>=3].size());iota(base.pd[ell].begin(),base.pd[ell].end(),0);}for(int p=0;p<C;p++)base.ru[residue(p)]++;vector<pair<int,int>> seed;if(!prop(base,seed,true)){cout<<"BASE UNSAT\n";return 0;}cerr<<"base forced zeros "<<base.zeros<<" / "<<C<<"\n";int al=argc>4?atoi(argv[4]):0,bl=argc>5?atoi(argv[5]):-1,step=argc>6?atoi(argv[6]):1;if(al<0||al>N-m||step<=0||(bl>=0&&(bl<al||bl>N-m))){cerr<<"Invalid anchor parameters\n";return 2;}for(int a=al;a<=N-m;a+=step)for(int b=a;b<=N-m;b++){if(bl>=0&&(a!=al||b!=bl))continue;State s=base;seed.clear();for(int x=0;x<m;x++)for(int y=a;y<a+m;y++)for(int z=b;z<b+m;z++)seed.push_back({id(x,y,z),1});uint64_t old=nodes;if(prop(s,seed)&&dfs(s)){cout<<"SAT anchor "<<a<<","<<b<<"\n";return 0;}cerr<<"anchor "<<a<<","<<b<<" nodes "<<nodes-old<<" cumulative "<<nodes<<"\n";}cout<<"UNSAT selected anchors nodes="<<nodes<<"\n";}
