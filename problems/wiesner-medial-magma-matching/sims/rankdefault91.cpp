#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Row=array<int,8>;
const int INF=1000;
int pc(int x){return __builtin_popcount((unsigned)x);}
int C2(int x){return x*(x-1)/2;}
struct Bound{int lo=INF,hi=-1;void add(int a,int b){lo=min(lo,a);hi=max(hi,b);}};
struct RB{array<Bound,8> pos;array<bool,8> zero{};int mf=INF;};
struct T{int u,l,h;bool operator<(const T&b)const{return array<int,3>{u,l,h}<array<int,3>{b.u,b.l,b.h};}bool operator==(const T&b)const{return u==b.u&&l==b.l&&h==b.h;}};
struct Neg{array<int,5>d;int cost;};
vector<Neg> ng[7776];
int poscost[5][12];
unordered_map<uint64_t,int> ncache;
void init(){
 const int a[7]={0,0,0,0,0,1,1},b[7]={0,1,2,3,4,2,3},w[7]={1,4,3,2,1,2,1};
 for(int code=0;code<7776;code++){
  int x=code,cap[5];for(int&r:cap){r=x%6;x/=6;}
  for(int m=0;m<128;m++){
   Neg n{};int v=0;for(int j=0;j<7;j++)if(m>>j&1){n.d[a[j]]++;if(a[j]!=b[j])n.d[b[j]]++;v+=w[j];}
   bool ok=true;for(int j=0;j<5;j++)if(n.d[j]>cap[j])ok=false;if(ok){n.cost=14-v;ng[code].push_back(n);}
  }
  sort(ng[code].begin(),ng[code].end(),[](Neg a,Neg b){return a.cost<b.cost;});
 }
 for(int r=0;r<5;r++){
  vector<int>w;for(int t=0;t<11;t++){int v=r==t?r-1:r+t-5;if(v>0)w.push_back(v-max(0,t-5));}
  sort(w.begin(),w.end());for(int k=1;k<=11;k++)poscost[r][k]=k>(int)w.size()?INF:poscost[r][k-1]+w[k-1];
 }
}
int negbound(int code,const array<int,5>&dem){
 uint64_t key=code;for(int d:dem)key=key*12+d;
 auto it=ncache.find(key);if(it!=ncache.end())return it->second;
 int best=INF;const int zero[5]={1,2,1,1,1};
 for(auto&n:ng[code]){if(n.cost>=best)break;int r=0;for(int j=0;j<5;j++)r+=poscost[j][max(0,dem[j]-n.d[j]-zero[j])];best=min(best,n.cost+(r+1)/2);}
 ncache.emplace(key,best);return best;
}
struct Solver{
 Row s,h;unordered_map<int,RB> rowcache;unordered_map<string,int> localcache;
 long long count[6]{},excluded[6]{},rowex[6]{},costsum[6]{},byD[6][4]{},exD[6][4]{};int loCost[6][32]{};int maxc;long long agex=0,dfex=0;set<vector<Row>> seen;
 Solver(Row ss,int c):s(ss),maxc(c){for(int z=0;z<8;z++)h[z]=12-pc(s[z]);}
 RB bounds(const Row& u){
  int key=0,zero=0;for(int z=0;z<8;z++){key=key*6+u[z];if(!u[z])zero|=1<<z;}
  auto it=rowcache.find(key);if(it!=rowcache.end())return it->second;
  RB rb;
  for(int m=zero;;m=(m-1)&zero){
   int f=pc(m);if(f<=2){int p=(255^zero)|m;for(int star=0;star<=6;star++){
    if(star<u[0]||bool(star)!=bool(p&1))continue;
    int l[8],v[8];bool ok=true;l[0]=v[0]=star;
    if(star+pc(s[0]&p&254)>9)continue;
    for(int z=1;z<8;z++){
     int cap=9-star-pc(s[z]&p&254&~(1<<z));
     if(cap<0){ok=false;break;}
     if(!(p>>z&1)){l[z]=v[z]=0;continue;}
     l[z]=max(1,u[z]);v[z]=min(u[z]+11,cap<h[z]?cap:19);
     if(l[z]>v[z]){ok=false;break;}
    }
    if(!ok)continue;
    int sl=accumulate(l,l+8,0),sv=accumulate(v,v+8,0);if(sl>19||sv<19)continue;
    rb.mf=min(rb.mf,f);
    for(int z=0;z<8;z++)if(p>>z&1)rb.pos[z].add(max(l[z],19-(sv-v[z])),min(v[z],19-(sl-l[z])));else rb.zero[z]=true;
   }}
   if(!m)break;
  }
  rowcache.emplace(key,rb);return rb;
 }
 using Caps=array<int,11>;
 array<Caps,8> rankcaps(const vector<Row>&u){
  array<Caps,8> out;for(int z=0;z<8;z++)out[z].fill(z?19:6);
  // Min mixed overlap outside each colour over all k-row subsets.
  array<array<int,8>,2048> v{};array<array<int,8>,12> low;for(auto&r:low)r.fill(INF);
  array<array<array<int,8>,11>,11> pr{};
  for(int x=0;x<11;x++)for(int y=0;y<x;y++){int q=0;for(int z=0;z<8;z++)q+=min(u[x][z],u[y][z]);for(int z=0;z<8;z++)pr[x][y][z]=pr[y][x][z]=q-min(u[x][z],u[y][z]);}
  for(int m=1;m<2048;m++){int x=__builtin_ctz((unsigned)m),p=m&(m-1);v[m]=v[p];for(int t=p;t;t&=t-1){int y=__builtin_ctz((unsigned)t);for(int z=0;z<8;z++)v[m][z]+=pr[x][y][z];}int k=pc(m);for(int z=0;z<8;z++)low[k][z]=min(low[k][z],v[m][z]);}
  for(int z=0;z<8;z++)for(int k=2;k<=11;k++)out[z][k-1]=min(out[z][k-1],9-(low[k][z]+C2(k)-1)/C2(k));
  for(int b=0;b<8;b++){
   vector<int> star,other;for(int x=0;x<11;x++){int q=0;for(int z=1;z<8;z++)if(s[b]>>z&1)q+=z==b?min(h[b],u[x][z]):int(u[x][z]>0);star.push_back(q);if(b){int t=u[x][0];for(int z=1;z<8;z++)if(z!=b&&s[b]>>z&1)t+=u[x][z]>0;other.push_back(t);}}
   sort(star.begin(),star.end());sort(other.begin(),other.end());int st=0,ot=0;for(int k=1;k<=11;k++){st+=star[k-1];out[0][k-1]=min(out[0][k-1],9-(st+k-1)/k);if(b){ot+=other[k-1];int q=9-(ot+k-1)/k;if(q<h[b])out[b][k-1]=min(out[b][k-1],q);}}
  }
  for(auto&a:out)for(int r=1;r<11;r++)a[r]=min(a[r],a[r-1]);return out;
 }
 int local(vector<T> ts,const Caps&rc){
  sort(ts.begin(),ts.end());string key;for(int c:rc)key+=char(c+32);for(T t:ts){key+=char(t.u);key+=char(t.l);key+=char(t.h);}
  auto it=localcache.find(key);if(it!=localcache.end())return it->second;
  int K=0;for(int i=0;i<(int)ts.size();i++)for(int j=0;j<i;j++)K+=min(ts[i].u,ts[j].u);
  vector<T> a;vector<int> n;for(T t:ts){if(a.empty()||!(t==a.back())){a.push_back(t);n.push_back(1);}else n.back()++;}
  int N=a.size(),best=INF;vector<int> ord(N);iota(ord.begin(),ord.end(),0);sort(ord.begin(),ord.end(),[&](int i,int j){return a[i].l>a[j].l;});
  const int deg[5]={5,3,2,2,1},pow6[5]={1,6,36,216,1296};array<int,5> demand{};
  auto dfs=[&](auto&&self,int r,int cap,int code,int val)->void{
   if(r==5){int t=5,v=val;
    for(int j:ord)if(n[j]){if(a[j].l>cap)return;for(int k=0;k<n[j];k++,t++){if(a[j].l>rc[t])return;v+=5*a[j].u+(t-5)*a[j].l;}}
    best=min(best,v-K+negbound(code,demand));return;
   }
   for(int j=0;j<N;j++)if(n[j]){
    T q=a[j];int c=min({cap,q.h,rc[r]});if(q.l>c)continue;
    demand[r]=q.l-q.u;n[j]--;self(self,r+1,c,code+pow6[r]*min(deg[r],c-q.u),val+r*q.u);n[j]++;
   }
  };
  dfs(dfs,0,19,0,0);localcache.emplace(key,best);return best;
 }
 struct Opt{int a,b,f,c;};
 vector<Opt> localopts(int z,const vector<Row>&u,const vector<RB>&rb,int d,const Caps&rc,int budget){
  vector<Opt> out;int sigma=0;for(auto&r:u)sigma=max(sigma,r[z]-1);
  for(int a=0;a<=(z?7-(11-h[z]):4);a++)for(int b=0;b<=int(a>0&&d>1);b++){
   vector<T> base;vector<pair<int,T>> opt;int forced=0;bool ok=true;
   for(int x=0;x<11-d;x++){
    int v=u[x][z],q=count_if(u[x].begin(),u[x].end(),[](int t){return !t;});auto p=rb[x].pos[z];
    if(a>q+int(v>0))p.hi=min(p.hi,1+q+int(v>0));
    if(v||!rb[x].zero[z]){if(p.lo>p.hi){ok=false;break;}base.push_back({v,p.lo,p.hi});if(!v)forced++;}
    else if(p.lo<=p.hi)opt.push_back({x,{0,p.lo,p.hi}});
   }
   if(!ok||forced>2)continue;
   for(int j=0;j<d;j++){int t=1+(j==0?a:j==1?b:0);auto p=rb[11-d+j].pos[z];if(t<p.lo||t>p.hi){ok=false;break;}base.push_back({1,t,t});}
   if(!ok)continue;
   int best[3]={INF,INF,INF};for(int m=0;m<(1<<(int)opt.size());m++){
    int f=forced+pc(m);if(f>2)continue;int lb=f*(h[z]-5)+C2(f)+(z==0?f+sigma:0);if(lb>budget)continue;
    auto ts=base;for(int j=0;j<(int)opt.size();j++)if(m>>j&1)ts.push_back(opt[j].second);
    int v=max(lb,local(ts,rc));best[f]=min(best[f],v);
   }
   for(int f=0;f<=2;f++)if(best[f]<=budget)out.push_back({a,b,f,best[f]});
  }
  return out;
 }
 bool aggregate(const vector<Opt> (&opt)[8],int d,int budget){
  int target=11*d-C2(d),sh=C2(d);int dp[3][4][34],nd[3][4][34];
  for(auto&a:dp)for(auto&b:a)fill(b,b+34,INF);dp[0][0][0]=0;
  for(int z=0;z<8;z++){
   for(auto&a:nd)for(auto&b:a)fill(b,b+34,INF);
   for(auto q:opt[z])for(int f=0;f+q.f<=2;f++)for(int b=0;b+q.b<=sh;b++)for(int a=0;a+q.a<=target;a++)if(dp[f][b][a]+q.c<=budget)nd[f+q.f][b+q.b][a+q.a]=min(nd[f+q.f][b+q.b][a+q.a],dp[f][b][a]+q.c);
   for(int f=0;f<3;f++)for(int b=0;b<4;b++)copy(nd[f][b],nd[f][b]+34,dp[f][b]);
  }
  for(int f=0;f<=2;f++)if(dp[f][sh][target]<=budget)return true;return false;
 }
 struct DO{array<int,3> a;int m,f,c;};
 bool defaults(const vector<Opt> (&opt)[8],int d,int budget){
  int full=(1<<C2(d))-1;
  auto pairbit=[&](int x,int y){if(x>y)swap(x,y);return 1<<(y*(y-1)/2+x);};
  for(auto star:opt[0]){
   array<int,3> sd{star.a,star.b,0};int sm=star.b?1:0;vector<vector<DO>> all;
   for(int z=1;z<8;z++){
    vector<DO> oo;
    for(auto q:opt[z])if(q.c+star.c<=budget&&q.f+star.f<=2){
     for(int x=0;x<d;x++)for(int y=0;y<(q.b?d:1);y++)if(!q.b||x!=y){
      DO t{{0,0,0},q.b?pairbit(x,y):0,q.f,q.c};t.a[x]=q.a;if(q.b)t.a[y]=1;
      bool ok=!(t.m&sm);for(int j=0;j<d;j++)if(t.a[j]>7-sd[j]-(11-h[z])||t.a[j]+sd[j]>11)ok=false;
      if(ok)oo.push_back(t);if(!q.a)break;
     }
    }
    if(oo.empty()){all.clear();break;}sort(oo.begin(),oo.end(),[](DO a,DO b){return a.c<b.c;});all.push_back(move(oo));
   }
   if(all.size()!=7)continue;sort(all.begin(),all.end(),[](auto&a,auto&b){return a.size()<b.size();});
   int rem[8][3],maxadd[8][3]{};for(int f=0;f<=2;f++)rem[7][f]=0;
   for(int z=6;z>=0;z--){for(int f=0;f<=2;f++){int c=INF;for(auto t:all[z])if(t.f<=f)c=min(c,t.c+rem[z+1][f-t.f]);rem[z][f]=c;}for(int j=0;j<d;j++){int a=0;for(auto t:all[z])a=max(a,t.a[j]);maxadd[z][j]=a+maxadd[z+1][j];}}
   if(star.c+rem[0][2-star.f]>budget)continue;
   // Sparse memoization: a state remembers the lowest spent cost.
   unordered_map<int,int> memo[7];
   auto dfs=[&](auto&&self,int z,array<int,3> a,int m,int f,int c)->bool{
    if(c+rem[z][2-f]>budget)return false;for(int j=0;j<d;j++)if(a[j]+maxadd[z][j]<11)return false;
    if(z==7)return m==full&&a[0]==11&&a[1]==(d>=2?11:0)&&a[2]==(d==3?11:0);
    int key=((((a[0]*12+a[1])*12+a[2])*8+m)*3+f);auto it=memo[z].find(key);if(it!=memo[z].end()&&it->second<=c)return false;memo[z][key]=c;
    for(auto q:all[z])if(!(m&q.m)&&f+q.f<=2){auto aa=a;bool ok=true;for(int j=0;j<d;j++){aa[j]+=q.a[j];if(aa[j]>11)ok=false;}if(ok&&self(self,z+1,aa,m|q.m,f+q.f,c+q.c))return true;}
    return false;
   };
   if(dfs(dfs,0,sd,sm,star.f,star.c))return true;
  }
  return false;
 }
 void test(int c,vector<Row> u){
  int d=11-u.size();for(int i=0;i<d;i++){Row x;x.fill(1);u.push_back(x);}count[c]++;byD[c][d]++;
  assert(d==2||d==3);
  vector<Row> canon=u;sort(canon.begin(),canon.end());assert(seen.insert(canon).second);
  for(auto&r:u)assert(accumulate(r.begin(),r.end(),0)==8);
  int mixed=0;for(int z=0;z<8;z++){int mass=0,positive=0,L=-1;for(int b:s)L+=bool(b>>z&1);for(int x=0;x<11;x++){mass+=u[x][z];positive+=u[x][z]>0;for(int y=0;y<x;y++)mixed+=min(u[x][z],u[y][z]);}assert(mass==h[z]+L&&positive==h[z]);}assert(mixed==311);
  vector<RB> rb;int mf=0;for(auto&r:u){rb.push_back(bounds(r));mf+=rb.back().mf;}
  if(mf>2){rowex[c]++;excluded[c]++;exD[c][d]++;return;}
  auto rc=rankcaps(u);vector<Opt> opt[8];for(int z=0;z<8;z++)opt[z]=localopts(z,u,rb,d,rc[z],12-c);
  if(!aggregate(opt,d,12-c)){agex++;excluded[c]++;exD[c][d]++;return;}
  if(!defaults(opt,d,12-c)){dfex++;excluded[c]++;exD[c][d]++;return;}
  if(d==3){sort(u.begin(),u.end());cerr<<"SURVIVOR";for(int x:s)cerr<<' '<<x;for(auto&r:u)for(int x:r)cerr<<' '<<x;cerr<<"\n";}
 }
 // Distinct groups of incoming arcs, represented by source bitset and target bit.
 struct G{int a,b;};struct O{int c;vector<G> g;};struct R{int a,b;Row u;};
 vector<O> opts[8];vector<G> groups;vector<R> rows;
 void layer(int z,vector<int>&parts,const vector<int>&inc,int i){
  if(i==(int)inc.size()){
   O o{0,{}};for(int a:parts)o.g.push_back({a,1<<z});for(int j=0;j<(int)parts.size();j++)for(int k=0;k<j;k++)o.c+=min(pc(parts[j]),pc(parts[k]));opts[z].push_back(o);return;
  }
  int b=1<<inc[i];for(int j=0;j<(int)parts.size();j++){parts[j]|=b;layer(z,parts,inc,i+1);parts[j]^=b;}
  parts.push_back(b);layer(z,parts,inc,i+1);parts.pop_back();
 }
 void merge(int i,int c,const vector<G>& gs){
  if((int)rows.size()+(int)gs.size()-i<8)return;
  if(i==(int)gs.size()){
   vector<Row> u;for(const R&r:rows){Row x=r.u;for(int z=0;z<8;z++)x[z]+=1-int(r.a>>z&1);u.push_back(x);}test(c,u);return;
  }
  G g=gs[i];int z=__builtin_ctz((unsigned)g.b);int n=rows.size();
  for(int j=0;j<n;j++){R r=rows[j];if(g.a&r.a||g.b&r.b||g.a&r.b||g.b&r.a)continue;rows[j].a|=g.a;rows[j].b|=g.b;rows[j].u[z]=pc(g.a);merge(i+1,c,gs);rows[j]=r;}
  if(n<11){R r{};r.a=g.a;r.b=g.b;r.u[z]=pc(g.a);rows.push_back(r);merge(i+1,c,gs);rows.pop_back();}
 }
 void choose(int z,int c){
  if(c>maxc)return;
  if(z==8){if(c<2||groups.size()<8)return;vector<G> gs=groups;sort(gs.begin(),gs.end(),[](G a,G b){return array<int,3>{-pc(a.a),a.a,a.b}<array<int,3>{-pc(b.a),b.a,b.b};});merge(0,c,gs);return;}
  for(O&o:opts[z]){int n=groups.size();groups.insert(groups.end(),o.g.begin(),o.g.end());choose(z+1,c+o.c);groups.resize(n);}
 }
 void run(){for(int z=0;z<8;z++){vector<int> inc,p;for(int b=0;b<8;b++)if(b!=z&&s[b]>>z&1)inc.push_back(b);layer(z,p,inc,0);}choose(0,0);}
 void print(int i){for(int c=2;c<=maxc;c++)if(count[c]){cout<<i<<' '<<c<<' '<<count[c]<<' '<<excluded[c]<<' '<<rowex[c]<<' '<<rowcache.size()<<' '<<localcache.size();for(int d=0;d<=3;d++)cout<<' '<<byD[c][d]<<':'<<exD[c][d];cout<<" aggregate "<<agex<<" defaults "<<dfex;for(int v=0;v<=31;v++)if(loCost[c][v])cout<<' '<<v<<':'<<loCost[c][v];cout<<endl;}}
};
int main(int argc,char**argv){if(argc!=5){cerr<<"census lo hi maxC\n";return 2;}init();ifstream in(argv[1]);int lo=stoi(argv[2]),hi=stoi(argv[3]),maxc=stoi(argv[4]);assert(maxc==2);Row s;for(int i=0;in>>s[0];i++){for(int z=1;z<8;z++)in>>s[z];if(i<lo||i>=hi)continue;int L0=-1;for(int b:s)L0+=b&1;if(L0)continue;assert(i>=640&&pc(s[0])==5);Solver so(s,maxc);so.run();so.print(i);}}
