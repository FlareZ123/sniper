// Exhaustive retained-coordinate basis CSP, followed by literal full-fiber split tests.
#include <array>
#include <vector>
#include <map>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <fstream>
#include <cstdint>
#include <cstring>
using namespace std;
using Mask=__uint128_t;
constexpr int N=15;using Row=array<int,N>;
struct Basis{
 vector<Row> r,coef;
 Row reduce(Row x)const{for(auto b:r){int p=0;while(!b[p])p++;int v=x[p];if(v)for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;}return x;}
 Row coords(Row x)const{Row c{};for(int i=0;i<(int)r.size();i++){auto& b=r[i];int p=0;while(!b[p])p++;int v=x[p];if(v){for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;for(int j=0;j<N;j++)c[j]=(c[j]+v*coef[i][j])%3;}}for(int v:x)assert(!v);return c;}
 void add(Row x){Row c{};c[r.size()]=1;for(int i=0;i<(int)r.size();i++){auto& b=r[i];int p=0;while(!b[p])p++;int v=x[p];if(v){for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;for(int j=0;j<N;j++)c[j]=(c[j]+(3-v)*coef[i][j])%3;}}int p=0;while(p<N&&!x[p])p++;assert(p<N);int v=x[p];for(int j=0;j<N;j++)x[j]=x[j]*v%3,c[j]=c[j]*v%3;r.push_back(x);coef.push_back(c);}
};
int add[81][81],neg[81],order,val[N],typ[N],beta[N],projB[3];
Row labels[N];uint64_t nodes[N+1],leaves,single,arc;
Mask full[3],pairFull[3][3],allowed[2],choices[2][3][81];
struct Constraint{Row x;int kind;};
struct Test{vector<pair<int,int>> prev;int mult,kind;};
vector<Test> tests[N];
uint32_t shift27[27][3][512];
int scale(int c,int x){return c==0?0:c==1?x:neg[x];}
int first(Mask x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll(uint64_t(x>>64));}
void prep(int dim){order=1;for(int i=0;i<dim;i++)order*=3;for(int x=0;x<order;x++)for(int y=0;y<order;y++){int a=x,b=y,z=0,p=1;for(int j=0;j<dim;j++,p*=3){z+=((a%3+b%3)%3)*p;a/=3;b/=3;}add[x][y]=z;}for(int x=0;x<order;x++)neg[x]=add[x][x];if(order==27)for(int a=0;a<27;a++)for(int k=0;k<3;k++)for(int m=0;m<512;m++){uint32_t out=0;for(int j=0;j<9;j++)if(m>>j&1)out|=1u<<add[a][9*k+j];shift27[a][k][m]=out;}}
Mask trans(Mask m,int a){if(order==27){uint32_t v=m;return shift27[a][0][v&511]|shift27[a][1][(v>>9)&511]|shift27[a][2][v>>18];}Mask out=0;while(m){int j=first(m);m&=m-1;out|=Mask(1)<<add[a][j];}return out;}
void setupChoices(){for(int k=0;k<2;k++)for(int c=1;c<3;c++)for(int s=0;s<order;s++){choices[k][c][s]=0;for(int x=0;x<order;x++)if(allowed[k]>>add[s][scale(c,x)]&1)choices[k][c][s]|=Mask(1)<<x;}}
struct Opt{int g,b,x;};
Mask dp[32][3],tmp[32][3];
bool compatible(Opt a,Opt b,int i,int j){for(int u=0;u<2;u++)for(int v=0;v<2;v++){int x=u?add[projB[i]][neg[a.x]]:a.x,y=v?add[projB[j]][neg[b.x]]:b.x,bb=((u?3-a.b:a.b)+(v?3-b.b:b.b))%3;if(dp[a.g^b.g][(3-bb)%3]&trans(pairFull[i][j],neg[add[x][y]]))return false;}return true;}
void split(){
 Mask f=(Mask(1)<<order)-1;int C[N];
 for(int i=0;i<N;i++){int x=0;for(int j=0;j<N;j++)if(labels[i][j])x=add[x][scale(labels[i][j],val[j])];C[i]=x;}
 memset(dp,0,sizeof dp);dp[0][0]=1;
 for(int i=0;i<N;i++){for(int g=0;g<32;g++)for(int b=0;b<3;b++)tmp[g][b]=dp[g][b]|trans(dp[g^typ[i]][(b+3-beta[i])%3],C[i]);memcpy(dp,tmp,sizeof dp);}
 vector<Opt> D[3];
 for(int i=0;i<3;i++){
  assert(full[i]);bool any=false;
  for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int b=0;b<3;b++){
   Mask bad=0,m=dp[g][(3-b)%3];
   while(m){int z=first(m);m&=m-1;bad|=trans(full[i],z);if(bad==f)break;}
   if(bad!=f){any=true;Mask ok=f^bad;while(ok){int z=first(ok);ok&=ok-1;D[i].push_back({g,b,neg[z]});}}
  }
  if(!any)return;
 }
 single++;
 bool changed=true;while(changed){changed=false;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j&&pairFull[i][j]){auto& a=D[i];auto& b=D[j];auto end=remove_if(a.begin(),a.end(),[&](Opt x){return none_of(b.begin(),b.end(),[&](Opt y){return compatible(x,y,i,j);});});if(end!=a.end()){a.erase(end,a.end());changed=true;}if(a.empty())return;}}
 arc++;
}
void dfs(int d){nodes[d]++;if(d==N){leaves++;split();return;}Mask m=(Mask(1)<<order)-1;for(auto& t:tests[d]){int s=0;for(auto [j,k]:t.prev)s=add[s][scale(k,val[j])];m&=choices[t.kind][t.mult][s];if(!m)return;}while(m){int x=first(m);m&=m-1;val[d]=x;dfs(d+1);}}
const int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};
struct Profile{int g,h,j,u,p,q,r;};
vector<Constraint> constraints(Profile p){
 int t[N]={3,5,7,8,10,12,14,16,17,p.g,p.g,p.h,p.h,p.j,p.j},b[N]={1,1,1,1,1,1,1,p.u,(4-p.u)%3,bp[p.p][0],bp[p.p][1],bp[p.q][0],bp[p.q][1],bp[p.r][0],bp[p.r][1]};
 copy(t,t+N,typ);copy(b,b+N,beta);
 vector<Constraint> cs;for(int m=1;m<(1<<(N-1));m++){int x=0,z=0;Row r{};for(int i=0;i<N;i++)if(m>>i&1)x^=typ[i],z+=beta[i],r[i]=1;if(!x&&!(z%3))cs.push_back({r,0});}
 Row s{};s[9]=s[10]=s[13]=s[14]=1;cs.push_back({s,1});return cs;
}
Basis makebasis(const vector<Constraint>& cs){Basis b;Row a{},t{},r{};a[0]=1;t.fill(1);r[9]=r[10]=r[11]=r[12]=1;r[13]=r[14]=2;b.add(a);b.add(t);b.add(r);while(b.r.size()<N){map<Row,pair<int,int>> hist;for(int i=0;i<(int)cs.size();i++){Row w=b.reduce(cs[i].x);int p=0;while(p<N&&!w[p])p++;if(p==N)continue;int v=w[p];for(int& x:w)x=x*v%3;auto& h=hist[w];h.first++;h.second=i;}if(hist.empty()){for(int i=0;i<N;i++){Row x{};x[i]=1;if(b.reduce(x)!=Row{}){b.add(x);break;}}continue;}auto it=max_element(hist.begin(),hist.end(),[](auto& a,auto& b){return a.second.first<b.second.first;});b.add(cs[it->second.second].x);}return b;}
Mask readmask(istream& f){string s;f>>s;Mask v=0;for(char c:s){assert(c>='0'&&c<='9');v=10*v+(c-'0');}return v;}
int main(int argc,char** argv){
 assert(argc==6);ifstream pf(argv[1]),kf(argv[2]);int ki=atoi(argv[3]),lo=atoi(argv[4]),hi=atoi(argv[5]);assert(pf&&kf&&lo>=1&&hi<=31&&lo<=hi);
 vector<Profile> ps;Profile p;string line;while(pf>>p.g>>p.h>>p.j>>p.u>>p.p>>p.q>>p.r){getline(pf,line);ps.push_back(p);}assert(ps.size()==31);
 int kid,dim,z,n,m;bool found=false;uint64_t total=0,st=0,at=0;
 while(kf>>kid>>dim>>z>>n){
  prep(dim);allowed[0]=0;for(int i=0,v;i<n;i++){kf>>v;allowed[0]|=Mask(1)<<v;}kf>>m;allowed[1]=0;for(int i=0,v;i<m;i++){kf>>v;allowed[1]|=Mask(1)<<v;}
  for(int i=0;i<3;i++)kf>>projB[i];for(auto& v:full)v=readmask(kf);for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)pairFull[j][i]=pairFull[i][j]=readmask(kf);
  if(kid!=ki)continue;found=true;setupChoices();
  for(int pi=lo;pi<=hi;pi++){
   auto cs=constraints(ps[pi-1]);auto b=makebasis(cs);
   for(int i=0;i<N;i++){Row x{};x[i]=1;labels[i]=b.coords(x);}
   for(auto& x:tests)x.clear();for(auto& c:cs){Row x=b.coords(c.x);int j=N-1;while(j>=0&&!x[j])j--;assert(j>=0);Test t;t.kind=c.kind;t.mult=x[j];for(int i=0;i<j;i++)if(x[i])t.prev.push_back({i,x[i]});tests[j].push_back(t);}
   val[0]=0;val[1]=z;val[2]=0;bool ok=true;for(int d=0;d<3;d++)for(auto& t:tests[d]){int s=scale(t.mult,val[d]);for(auto [j,k]:t.prev)s=add[s][scale(k,val[j])];if(!(allowed[t.kind]>>s&1))ok=false;}
   fill(nodes,nodes+N+1,0);leaves=single=arc=0;if(ok)dfs(3);
   cout<<"class "<<kid<<" profile "<<pi<<" leaves "<<leaves<<" single "<<single<<" arc "<<arc<<" nodes";for(int j=3;j<=N;j++)cout<<' '<<nodes[j];cout<<endl;total+=leaves;st+=single;at+=arc;
  }
 }
 assert(found);cout<<"TOTAL class "<<ki<<" profiles "<<lo<<".."<<hi<<" leaves "<<total<<" single "<<st<<" arc "<<at<<endl;
 // This is a decision search: a nonzero survivor count is a real residual, not a proof failure.
}
