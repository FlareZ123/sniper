#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Order=vector<int>;using System=vector<Order>;using Quad=array<int,4>;using Five=array<int,5>;
int C(int n,int k){int r=1;if(n<k||k<0)return 0;for(int i=1;i<=k;i++)r=r*(n-i+1)/i;return r;}
Order canonrow(Order o){rotate(o.begin(),min_element(o.begin(),o.end()),o.end());return o;}
System relabel(const System&s,const vector<int>&mp,bool rev){System q(s.size());for(int i=0;i<(int)s.size();i++){Order o;for(int j:s[i])o.push_back(mp[j]);if(rev)reverse(o.begin(),o.end());q[mp[i]]=canonrow(o);}return q;}
System erase(const System&s,int a){System q;for(int i=0;i<(int)s.size();i++)if(i!=a){Order o;for(int j:s[i])if(j!=a)o.push_back(j-(j>a));q.push_back(canonrow(o));}return q;}
vector<pair<vector<int>,bool>> isos(const System&first,const System&second){int n=first.size();vector<pair<vector<int>,bool>>res;assert(second.size()==first.size());
 for(int r=0;r<n;r++)for(int rev=0;rev<2;rev++){Order o=second[r];if(rev)reverse(o.begin(),o.end());for(int h=0;h<n-1;h++){vector<int>mp(n,-1);mp[r]=0;for(int k=0;k<n-1;k++)mp[o[(h+k)%(n-1)]]=first[0][k];if(relabel(second,mp,rev)==first)res.push_back({mp,rev});}}
 return res;}
int obit(const Order&o,const Quad&q,int v){int k=find(q.begin(),q.end(),v)-q.begin();assert(k<4);int p[24]={};for(int i=0;i<(int)o.size();i++)p[o[i]]=i;int t[3],j=0;for(int x:q)if(x!=v)t[j++]=x;int l=o.size();return ((((p[t[1]]-p[t[0]]+l)%l>(p[t[2]]-p[t[0]]+l)%l)?1:0)^(k&1))<<k;}
int mask(const System&s,const Quad&q){int m=0;for(int v:q)m|=obit(s[v],q,v);return m;}
int planar(int m){return m==0||m==15;}
int deficit(const array<int,5>& a){int p=0,t=0;for(int m:a)p+=planar(m);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){
 int x=a[i],y=a[j];if((__builtin_popcount((unsigned)x)&1)||(__builtin_popcount((unsigned)y)&1))continue;
 int sx=((x>>(j-1))&1)^((4-j)&1);int sy=((y>>i)&1)^((3-i)&1);t+=(sx==sy?2:-2);
 }return 20-6*p-t;}
array<int,5> masks5(const System&s,const Five& f){array<int,5>a{};for(int i=0;i<5;i++){Quad q{};int j=0;for(int k=0;k<5;k++)if(k!=i)q[j++]=f[k];a[i]=mask(s,q);}return a;}
int key(const array<int,5>& a){int k=0;for(int i=0;i<5;i++)k|=a[i]<<(4*i);return k;}
uint8_t dt[1<<20];
vector<Order> allorders(int n,int v){Order q;for(int i=0;i<n;i++)if(i!=v)q.push_back(i);vector<Order> r;do{r.push_back(q);}while(next_permutation(q.begin()+1,q.end()));return r;}
void init(){fill(dt,dt+(1<<20),127);int tight=0;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&aa:a)for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{aa,bb,cc,dd,ee};auto m=masks5(s,{0,1,2,3,4});int cost=deficit(m);assert(cost>=0&&cost%2==0&&dt[key(m)]==127);dt[key(m)]=cost/2;tight+=(cost==0);}assert(tight==174);}
pair<int,int> profile(const System&s){int p=0,c=0,n=s.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){p+=planar(mask(s,{i,j,k,l}));for(int m=l+1;m<n;m++){int d=dt[key(masks5(s,{i,j,k,l,m}))];assert(d!=127);c+=d;}}return {p,c};}
int slack(int n,int p,int c){return 84*C(n,7)+10*C(n-5,2)*c-4*C(n-4,3)*p;}
int pcount(const System&s){int p=0,n=s.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++)p+=planar(mask(s,{i,j,k,l}));return p;}
string canonical(const System&s){int n=s.size();string best;int pos[24][24]={};for(int v=0;v<n;v++)for(int i=0;i<n-1;i++)pos[v][s[v][i]]=i;
 for(int rev=0;rev<2;rev++)for(int r=0;r<n;r++)for(int h=0;h<n-1;h++){
  int mp[24],inv[24];mp[r]=0;inv[0]=r;for(int k=0;k<n-1;k++){int u=s[r][(h+(rev?-k:k)+n-1)%(n-1)];mp[u]=k+1;inv[k+1]=u;}
  string z;z.reserve(n*(n-1));for(int k=1;k<n;k++)z.push_back('0'+k);bool smaller=best.empty(),skip=false;
  for(int v=1;v<n&&!skip;v++){int u=inv[v],off=pos[u][r];for(int j=0;j<n-1;j++){char ch='0'+mp[s[u][(off+(rev?-j:j)+n-1)%(n-1)]];if(!smaller){if(ch>best[z.size()]){skip=true;break;}if(ch<best[z.size()])smaller=true;}z.push_back(ch);}}
  if(!skip&&(best.empty()||smaller))best=z;
 }return best;}
struct GlueResult{map<int,uint64_t>hist;map<int,set<string>> low;map<int,set<pair<int,int>>>prof;map<int,int> spechist;uint64_t cases=0, checked=0;int best=100000000;};

// Agent136: exact integer tilted score F_m = ta*c-tb*(m-4)*p.
// Joint five-factor lower bounds and special-gap rectangle accumulation.
// Canonicalization and mask helpers are from the pinned A24 engine.
bool minOnly=false;int shard=0, nshards=1;
int jointN=-1, jointAll[256],jointCommon[1<<14];
int ta=4,tb=1;
int obj(int m,int p,int c){return ta*c-tb*(m-4)*p;}
void jointInit(int N,bool costMode){
 int id=2*N+costMode;if(jointN==id)return;jointN=id;
 int A=N-2,cf=costMode?1:ta,pf=costMode?0:tb*(N-4);
 fill(jointAll,jointAll+256,100000000);fill(jointCommon,jointCommon+(1<<14),100000000);
 for(int k=0;k<(1<<20);k++)if(dt[k]!=127){int q=k>>12,p=planar(k&15)+planar((k>>4)&15)+planar((k>>8)&15);int v=(A-2)*cf*dt[k]-pf*p;
  int i=(q<<6)|(k&3)|(((k>>4)&3)<<2)|(((k>>8)&3)<<4);jointAll[q]=min(jointAll[q],v);jointCommon[i]=min(jointCommon[i],v);}
}
void aligned(const System&sa,const System&sb,int limit,GlueResult&res,int maxc=-1){
 int n=sa.size(),A=n-1,B=n,N=n+1;assert(sb.size()==sa.size()&&N<=22);
 System common=erase(sa,A);assert(erase(sb,A)==common);
 auto [ps,cs]=profile(sa);auto [pt,ct]=profile(sb);auto [pc,cc]=profile(common);
 const int bp=ps+pt-pc,bc=cs+ct-cc;
 if(maxc>=0&&bc>maxc)return;
 const int cf=ta,pf=tb*(N-4),sf=0;
 if(sf+cf*bc-pf*(bp+C(A,2))>(minOnly?min(limit,res.best):limit))return;
 vector<vector<Order>>opts(N);vector<int>flex(A,-1);int f=0;
 for(int v=0;v<A;v++){auto&o=common[v];int pa=find(sa[v].begin(),sa[v].end(),A)-sa[v].begin(),pb=find(sb[v].begin(),sb[v].end(),A)-sb[v].begin();assert(pa>=1&&pb>=1&&pa<=(int)o.size()&&pb<=(int)o.size());
  if(pa==pb){flex[v]=f++;Order q=o;q.insert(q.begin()+pa,A);q.insert(q.begin()+pa+1,B);opts[v].push_back(q);swap(q[pa],q[pa+1]);opts[v].push_back(q);}
  else{Order q=o;if(pa>pb){q.insert(q.begin()+pa,A);q.insert(q.begin()+pb,B);}else{q.insert(q.begin()+pb,B);q.insert(q.begin()+pa,A);}opts[v].push_back(q);}}
 for(int i=1;i<n;i++){Order q=sa[A];q.insert(q.begin()+i,B);opts[A].push_back(q);q=sb[A];q.insert(q.begin()+i,A);opts[B].push_back(q);}
 int fixed[22][22][22]={};bool costMode=maxc>=0&&limit==100000000;int scale=A-2;
 jointInit(N,costMode);int rawBound=scale*(costMode?bc:sf+cf*bc-pf*bp);int cap=scale*(costMode?maxc:(minOnly?min(limit,res.best):limit));
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){fixed[i][j][k]=(mask(sb,{i,j,k,A})<<12)|(mask(sa,{i,j,k,A})<<16);rawBound+=jointAll[fixed[i][j][k]>>12];}
 res.spechist[f]++;int wgt[22]={};for(int i=0;i<A;i++)if(flex[i]>=0)wgt[i]=1<<flex[i];const int count=1<<f;res.cases+=(uint64_t)count*(n-1)*(n-1);if(rawBound>cap)return;vector<int>V(count);
 uint8_t ubit[22][22][2]={}, vbit[22][22][2]={}, abit[22][22][22]={},bbit[22][22][22]={};
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){Quad q{i,j,A,B};for(int z=0;z<(int)opts[i].size();z++)ubit[i][j][z]=obit(opts[i][z],q,i);for(int z=0;z<(int)opts[j].size();z++)vbit[i][j][z]=obit(opts[j][z],q,j);for(int z=0;z<n-1;z++){abit[i][j][z]=obit(opts[A][z],q,A);bbit[i][j][z]=obit(opts[B][z],q,B);}}
 int commonBound=scale*(costMode?bc:sf+cf*bc-pf*bp);
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){
  int best=100000000;
  for(int x=0;x<(int)opts[i].size();x++)for(int y=0;y<(int)opts[j].size();y++)for(int z=0;z<(int)opts[k].size();z++){
   int key=(fixed[i][j][k]>>6)|(ubit[j][k][y]|vbit[j][k][z])|((ubit[i][k][x]|vbit[i][k][z])<<2)|((ubit[i][j][x]|vbit[i][j][y])<<4);
   best=min(best,jointCommon[key]);}
  assert(best!=100000000);commonBound+=best;
 }
 if(commonBound>cap)return;
 struct Run{int l,r,pat;};struct Runs{Run a[22];int n;};
 auto runs=[&](auto fn){Runs out{};for(int g=0;g<n-1;g++){int p=fn(g);if(out.n&&out.a[out.n-1].pat==p)out.a[out.n-1].r=g;else out.a[out.n++]={g,g,p};}return out;};
 int D[24][24]={};
 auto rectangle=[&](const Run&a,const Run&b,int c){D[a.l][b.l]+=c;D[a.r+1][b.l]-=c;D[a.l][b.r+1]-=c;D[a.r+1][b.r+1]+=c;};
 for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){
  auto ra=runs([&](int g){return abit[j][k][g]|(abit[i][k][g]<<4)|(abit[i][j][g]<<8);});
  auto rb=runs([&](int g){return bbit[j][k][g]|(bbit[i][k][g]<<4)|(bbit[i][j][g]<<8);});
  int bases[8],nb=0;for(int x=0;x<(int)opts[i].size();x++)for(int y=0;y<(int)opts[j].size();y++)for(int z=0;z<(int)opts[k].size();z++)bases[nb++]=fixed[i][j][k]|(ubit[j][k][y]|vbit[j][k][z])|((ubit[i][k][x]|vbit[i][k][z])<<4)|((ubit[i][j][x]|vbit[i][j][y])<<8);
  for(int a=0;a<ra.n;a++)for(int b=0;b<rb.n;b++){int best=100000000;int pat=ra.a[a].pat|rb.a[b].pat;for(int q=0;q<nb;q++){int key=bases[q]|pat,c=dt[key];assert(c!=127);int p=planar(key&15)+planar((key>>4)&15)+planar((key>>8)&15);best=min(best,scale*(costMode?1:cf)*c-(costMode?0:pf*p));}rectangle(ra.a[a],rb.a[b],best);}
 }
 for(int a=0;a<n-1;a++)for(int b=0;b<n-1;b++){if(a)D[a][b]+=D[a-1][b];if(b)D[a][b]+=D[a][b-1];if(a&&b)D[a][b]-=D[a-1][b-1];}
 auto add=[&](int k,int* vals,const int* weights){for(int b=1;b<(1<<k);b<<=1)for(int j=0;j<(1<<k);j++)if(j&b)vals[j]-=vals[j^b];for(int j=0;j<(1<<k);j++){int q=0;for(int u=0;u<k;u++)if(j&(1<<u))q|=weights[u];V[q]+=vals[j];}};
 for(int ia=0;ia<n-1;ia++)for(int ib=0;ib<n-1;ib++){
  int bound=minOnly?min(limit,res.best):limit;
  int bestBound=scale*(costMode?bc:sf+cf*bc-pf*bp)+D[ia][ib];
  if(bestBound>scale*(costMode?maxc:bound))continue;
  int qm[22][22][2][2]={};for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int u=0;u<(int)opts[i].size();u++)for(int v=0;v<(int)opts[j].size();v++)qm[i][j][u][v]=ubit[i][j][u]|vbit[i][j][v]|abit[i][j][ia]|bbit[i][j][ib];
  fill(V.begin(),V.end(),0);V[0]=costMode?bc:sf+cf*bc-pf*bp;
  if(!costMode)for(int i=0;i<A;i++)for(int j=i+1;j<A;j++){int vals[4],w[]={wgt[i],wgt[j]};for(int b=0;b<4;b++)vals[b]=planar(qm[i][j][wgt[i]?(b&1):0][wgt[j]?((b>>1)&1):0])*(-pf);add(2,vals,w);}
  for(int i=0;i<A;i++)for(int j=i+1;j<A;j++)for(int k=j+1;k<A;k++){int vals[8],w[]={wgt[i],wgt[j],wgt[k]};for(int b=0;b<8;b++){int x=wgt[i]?(b&1):0,y=wgt[j]?((b>>1)&1):0,z=wgt[k]?((b>>2)&1):0;int key5=fixed[i][j][k]|qm[j][k][y][z]|(qm[i][k][x][z]<<4)|(qm[i][j][x][y]<<8);assert(dt[key5]!=127);vals[b]=dt[key5]*(costMode?1:cf);}add(3,vals,w);}
  for(int step=1;step<count;step<<=1)for(int j=0;j<count;j+=2*step)for(int h=0;h<step;h++)V[j+step+h]+=V[j+h];
  for(int bits=0;bits<count;bits++){
   int v=V[bits];if(costMode?v>maxc:v>(minOnly?min(limit,res.best):limit))continue;
   if(minOnly&&v>=res.best)continue;
   System full(N);for(int i=0;i<A;i++)full[i]=opts[i][wgt[i]&&((bits&wgt[i])!=0)];full[A]=opts[A][ia];full[B]=opts[B][ib];assert(erase(full,B)==sa);assert(erase(full,A)==sb);auto [p,c]=profile(full);int S=obj(N,p,c);
   assert(v==(costMode?c:S));res.best=min(res.best,S);if(S>limit||(maxc>=0&&c>maxc))continue;
   if(minOnly){res.low.clear();res.prof.clear();res.hist.clear();cerr<<"NEW MIN "<<S<<" p="<<p<<" c="<<c<<"\n";}
   res.checked++;res.hist[S]++;res.low[S].insert(canonical(full));res.prof[S].insert({p,c});
  }
 }
}
void report(int n,const GlueResult&r){cout<<"N="<<n<<" specifications=";uint64_t nsp=0;for(auto[f,k]:r.spechist)nsp+=k;cout<<nsp<<" cases="<<r.cases<<" retained_min="<<r.best<<" low checked="<<r.checked<<"\n";for(auto[f,k]:r.spechist)cout<<"flex "<<f<<" specs "<<k<<"\n";for(auto&[s,classes]:r.low){cout<<"slack "<<s<<" classes="<<classes.size()<<" profiles=";for(auto [p,c]:r.prof.at(s))cout<<" ("<<p<<","<<c<<")";cout<<" reps="<<r.hist.at(s)<<"\n";for(auto&z:classes)cout<<"class "<<z<<"\n";}}
System flat(const string& z,int n){System s(n);assert((int)z.size()==n*(n-1));for(int i=0;i<n;i++)for(int j=0;j<n-1;j++)s[i].push_back(z[i*(n-1)+j]-'0');return s;}
vector<System> fromkeys(const set<string>&k,int n){vector<System>r;for(auto&z:k)r.push_back(flat(z,n));return r;}
vector<System> tight5(){set<string>k;auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{a[0],bb,cc,dd,ee};if(profile(s).second==0)k.insert(canonical(s));}return fromkeys(k,5);}
string literal(const System&s){string z;for(auto&o:s)for(int j:o)z.push_back('0'+j);return z;}
GlueResult allglue(const vector<System>&a,int limit,int maxc=-1){
 GlueResult res;if(a.empty())return res;int n=a[0].size(),A=n-1;map<string,set<string>>groups;
 for(const auto&s:a)for(int del=0;del<n;del++){auto d=erase(s,del);string key=canonical(d);auto common=flat(key,A);string best;for(auto [m,rev]:isos(common,d)){vector<int>mp(n);for(int i=0;i<n;i++)mp[i]=i==del?A:m[i-(i>del)];string z=literal(relabel(s,mp,rev));if(best.empty()||z<best)best=z;}assert(!best.empty());groups[key].insert(best);}
 size_t rooted=0;for(auto&[key,roots]:groups)rooted+=roots.size();cout<<"groups="<<groups.size()<<" rooted="<<rooted<<endl;uint64_t pairs=0;size_t groupNo=0;
 for(auto&[key,roots]:groups){auto common=flat(key,A);auto autos=isos(common,common);vector<System>rs=fromkeys(roots,n);vector<vector<System>> images(rs.size());
  for(int j=0;j<(int)rs.size();j++){set<string>keys;for(auto [m,rev]:autos){m.push_back(A);keys.insert(literal(relabel(rs[j],m,rev)));}for(auto&z:keys)images[j].push_back(flat(z,n));}
  for(int i=0;i<(int)rs.size();i++)for(int j=i;j<(int)rs.size();j++)for(auto&t:images[j]){uint64_t rank=pairs++;if(rank%nshards==shard)aligned(rs[i],t,limit,res,maxc);}
  if(++groupNo%100==0)cerr<<"group progress "<<groupNo<<"/"<<groups.size()<<" pairs="<<pairs<<" retained="<<res.checked<<endl;
 }return res;}
vector<System> load(const string&file,int n){ifstream f(file);assert(f);string l;int cur=0;set<string>k;while(getline(f,l)){if(l.rfind("N=",0)==0)cur=stoi(l.substr(2));if(cur==n&&l.rfind("class ",0)==0)k.insert(l.substr(6));}assert(!k.empty());return fromkeys(k,n);}

int main(int argc,char**argv){init();assert(argc>=5);string mode=argv[1];ta=atoi(argv[2]);tb=atoi(argv[3]);assert(0<ta&&ta<=32&&0<tb&&tb<=32);if(mode=="seed"){
 int cap=atoi(argv[4]);auto a=allorders(5,0),b=allorders(5,1),c=allorders(5,2),d=allorders(5,3),e=allorders(5,4);GlueResult g;for(auto&bb:b)for(auto&cc:c)for(auto&dd:d)for(auto&ee:e){System s{a[0],bb,cc,dd,ee};auto [p,c]=profile(s);int F=obj(5,p,c);g.best=min(g.best,F);if(F<=cap){g.low[F].insert(canonical(s));g.prof[F].insert({p,c});g.hist[F]++;g.checked++;}}report(5,g);
 }else if(mode=="stage"||mode=="min"){
 assert(argc>=7);int n=atoi(argv[4]);assert(6<=n&&n<=22);auto a=load(argv[5],n-1);assert(!a.empty());minOnly=mode=="min";if(argc>7){assert(argc==9);shard=atoi(argv[7]);nshards=atoi(argv[8]);assert(0<=shard&&shard<nshards);}auto g=allglue(a,atoi(argv[6]));report(n,g);
 }else return 2;}
