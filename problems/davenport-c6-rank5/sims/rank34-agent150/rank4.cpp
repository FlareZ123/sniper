#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <fstream>
#include <chrono>
#include <cstdint>
using namespace std;
using Mask=__uint128_t;
constexpr int N=15;using Row=array<int,N>;
struct Basis{
 vector<Row> r,coef,orig;
 Row reduce(Row x)const{for(auto b:r){int p=0;while(!b[p])p++;int v=x[p];if(v)for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;}return x;}
 Row coords(Row x)const{Row c{};for(int i=0;i<(int)r.size();i++){auto& b=r[i];int p=0;while(!b[p])p++;int v=x[p];if(v){for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;for(int j=0;j<N;j++)c[j]=(c[j]+v*coef[i][j])%3;}}for(int v:x)assert(!v);return c;}
 void add(Row x){orig.push_back(x);Row c{};c[r.size()]=1;for(int i=0;i<(int)r.size();i++){auto& b=r[i];int p=0;while(!b[p])p++;int v=x[p];if(v){for(int j=p;j<N;j++)x[j]=(x[j]+(3-v)*b[j])%3;for(int j=0;j<N;j++)c[j]=(c[j]+(3-v)*coef[i][j])%3;}}int p=0;while(p<N&&!x[p])p++;assert(p<N);int v=x[p];for(int j=0;j<N;j++)x[j]=x[j]*v%3,c[j]=c[j]*v%3;r.push_back(x);coef.push_back(c);}
};
int add[81][81],neg[81];int order,zero,tot;int val[N],solval[N];uint64_t nodes[N+1],leaves,limit;bool stop;
struct Constraint{Row x;int kind;};
struct Test{vector<pair<int,int>> prev;int mult,kind;};
vector<Test> tests[N];Mask allowed[2],choices[2][3][81];
Row labels[N];int typ[N],beta[N];Mask full[6];uint64_t survive,arcSurvive,firstSurvive;int projB[6];
Mask shift[81][9][512],shiftFull[6][81];
int first(Mask x);
Mask trans(Mask m,int a){Mask out=0;for(int j=0;j<(order+8)/9;j++){if(!m)break;out|=shift[a][j][unsigned(m&511)];m>>=9;}return out;}
void initshift(){for(int a=0;a<order;a++)for(int k=0;k<(order+8)/9;k++)for(int m=0;m<512;m++){Mask out=0;for(int j=0;j<9&&9*k+j<order;j++)if(m>>j&1)out|=Mask(1)<<add[a][9*k+j];shift[a][k][m]=out;}for(int i=0;i<6;i++)for(int x=0;x<order;x++)shiftFull[i][x]=trans(full[i],x);}
Mask readmask(istream& f){string s;f>>s;Mask m=0;for(char c:s){assert(c>='0'&&c<='9');m=m*10+c-'0';}return m;}
struct Opt{int g,b,x;};
Mask pairFull[6][6];
Mask dp[32][3],tmp[32][3];
bool compatible(Opt a,Opt b,int i,int j){for(int u=0;u<2;u++)for(int v=0;v<2;v++){int x=u?add[projB[i]][neg[a.x]]:a.x,y=v?add[projB[j]][neg[b.x]]:b.x,bb=((u?3-a.b:a.b)+(v?3-b.b:b.b))%3;int z=neg[add[x][y]];if(dp[a.g^b.g][(3-bb)%3]&trans(pairFull[i][j],z))return false;}return true;}
void split(){Mask f=(Mask(1)<<order)-1;int C[N];for(int i=0;i<N;i++){int x=0;for(int j=0;j<N;j++)if(labels[i][j])x=add[x][labels[i][j]==1?val[j]:neg[val[j]]];C[i]=x;}for(auto& a:dp)for(auto& b:a)b=0;dp[0][0]=1;for(int i=0;i<N;i++){for(int g=0;g<32;g++)for(int b=0;b<3;b++)tmp[g][b]=dp[g][b]|trans(dp[g^typ[i]][(b+3-beta[i])%3],C[i]);for(int g=0;g<32;g++)for(int b=0;b<3;b++)dp[g][b]=tmp[g][b];}vector<Opt> D[6];for(int i=0;i<6;i++){
 if(!full[i])continue;
 bool any=false;for(int g=1;g<32;g++)if(!(0xaa55u>>g&1))for(int b=0;b<2;b++){
 Mask bad=0;Mask m=dp[g][(3-b)%3];while(m){int z=first(m);m&=m-1;bad|=shiftFull[i][z];if(bad==f)break;}if(bad!=f){any=true;Mask ok=f^bad;while(ok){int z=first(ok);ok&=ok-1;D[i].push_back({g,b,neg[z]});}}}
 if(!any)return;
 }survive++;
 bool changed=true;while(changed){changed=false;for(int i=0;i<6;i++)if(full[i])for(int j=0;j<6;j++)if(i!=j&&full[j]&&pairFull[i][j]){auto& a=D[i];auto& b=D[j];auto end=remove_if(a.begin(),a.end(),[&](Opt x){return none_of(b.begin(),b.end(),[&](Opt y){return compatible(x,y,i,j);});});if(end!=a.end()){a.erase(end,a.end());changed=true;}if(a.empty())return;}}arcSurvive++;cout<<"ARC C";for(int x:C)cout<<' '<<x;cout<<" domains";for(auto& ds:D)cout<<' '<<ds.size();cout<<endl;
}
using Perm=array<int,N>;
struct CanonRow{vector<pair<int,int>> terms;bool operator<(CanonRow const& v)const{return terms<v.terms;}};
using Canon=vector<CanonRow>;vector<Canon> ctests[N+1];
struct Trie{map<CanonRow,int> edge;};vector<Trie> tries[N+1];vector<array<int,81>> ksym;uint64_t cprune[N+1];
vector<Perm> perms(){
 int W[8]={0,2,4,6,9,11,13,15};set<Perm> out;
 for(int a=1;a<8;a++)for(int b=1;b<8;b++)for(int c=1;c<8;c++){int p[8]={0,a,b,a^b,c,a^c,b^c,a^b^c};set<int>S(p,p+8);if(S.size()!=8)continue;for(int e=0;e<2;e++){int f[32];for(int w=0;w<8;w++)for(int h=0;h<2;h++)for(int u=0;u<2;u++)f[W[w]^h^(16*u)]=W[p[w]]^h^(16*u)^(e*u);
 Perm P;bool ok=true;for(int i=0;i<9;i++){int j=find(typ,typ+9,f[typ[i]])-typ;if(j==9||beta[j]!=beta[i]){ok=false;break;}P[i]=j;}if(!ok)continue;
 for(int ex=0;ex<2;ex++){int mate[3]={ex,1-ex,2};for(int m=0;m<8;m++){bool ok=true;for(int i=0;i<3;i++)for(int j=0;j<2;j++){int u=9+2*i+j,v=9+2*mate[i]+(j^(m>>i&1));if(typ[v]!=f[typ[u]]||beta[v]!=beta[u])ok=false;P[u]=v;}if(ok)out.insert(P);}}
 }}return vector<Perm>(out.begin(),out.end());}
void prepCanon(Basis const& b){auto ps=perms();set<Canon> cs[N+1];for(auto& p:ps){array<Row,N> tr;for(int i=3;i<N;i++){Row y{};int k=0;for(int j=0;j<N;j++)y[p[j]]=b.orig[i][j],k+=b.orig[i][j]*beta[j];y[p[0]]=(y[p[0]]+3-k%3)%3;tr[i]=b.coords(y);tr[i][0]=tr[i][2]=0;}
 for(int d:{4,6,8,10,12,14,15}){Canon a;bool changed=false;for(int i=3;i<d;i++){Row x=tr[i];bool known=true;for(int j=d;j<N;j++)if(x[j])known=false;if(!known)break;CanonRow r;for(int j=0;j<d;j++)if(x[j])r.terms.emplace_back(j,x[j]);if(x[i]!=1||r.terms.size()!=1)changed=true;a.push_back(move(r));}if(changed)cs[d].insert(move(a));}}
 cerr<<"perms "<<ps.size()<<" checks";for(int d=0;d<=N;d++){ctests[d].assign(cs[d].begin(),cs[d].end());tries[d].clear();tries[d].push_back({});for(auto& c:ctests[d]){int k=0;for(auto& row:c){auto it=tries[d][k].edge.find(row);if(it==tries[d][k].edge.end()){int j=tries[d].size();tries[d][k].edge[row]=j;tries[d].push_back({});k=j;}else k=it->second;}}if(!cs[d].empty())cerr<<' '<<d<<':'<<cs[d].size();}cerr<<'\n';}
bool compareTrie(vector<Trie>const&t,int k,int i){for(auto& [r,j]:t[k].edge){int x=0;for(auto [u,v]:r.terms)x=add[x][v==1?val[u]:neg[val[u]]];if(x<val[i])return true;if(x==val[i]&&compareTrie(t,j,i+1))return true;}return false;}
bool noncanonical(int d){for(auto& p:ksym)for(int i=3;i<d;i++){int x=p[val[i]];if(x<val[i])return true;if(x>val[i])break;}return !tries[d].empty()&&compareTrie(tries[d],0,3);}
struct Bilin{Row a,b;int ka,kb;};vector<Bilin> bilins[N];int pol[81][81];uint64_t bprune[N];
Row normal(Row a){for(int x:a)if(x){if(x==2)for(auto& y:a)y=2*y%3;break;}return a;}
void prepBilin(Basis const& b){for(auto& x:bilins)x.clear();if(order!=81)return;
 map<pair<int,int>,vector<int>> groups;for(int i=0;i<N;i++)groups[{typ[i],beta[i]}].push_back(i);
 vector<vector<int>> gs;for(auto& [key,v]:groups)if(v.size()>1)gs.push_back(v);
 set<pair<Row,Row>> eqs;Perm p;for(int i=0;i<N;i++)p[i]=i;
 auto visit=[&](){Row r{};for(int i=9;i<N;i++){int k=i<13?1:2;r[p[i]]=(r[p[i]]+k)%3;r[i]=(r[i]+3-k)%3;}if(r==Row{})return;
  Row x=b.coords(r);x[0]=x[2]=0;x=normal(x);if(x==Row{})return;
  for(int j=1;j<=7;j++){Row q{};q[p[0]]=2;if(j<7)q[p[j]]=(q[p[j]]+1)%3;else{q[p[7]]=(q[p[7]]+1)%3;q[p[8]]=(q[p[8]]+1)%3;}Row y=b.coords(q);y[0]=y[2]=0;y=normal(y);if(y==Row{})continue;eqs.insert(minmax(x,y));}
 };
 auto rec=[&](auto&& self,int k)->void{if(k==(int)gs.size()){visit();return;}auto& v=gs[k];vector<int> w=v;do{for(int j=0;j<(int)v.size();j++)p[v[j]]=w[j];self(self,k+1);}while(next_permutation(w.begin(),w.end()));};rec(rec,0);
 for(auto& [x,y]:eqs){int d=N-1;while(d>=0&&!x[d]&&!y[d])--d;assert(d>=0);bilins[d].push_back({x,y,x[d],y[d]});}
 cerr<<"bilinear constraints "<<eqs.size()<<" depths";for(int d=0;d<N;d++)if(!bilins[d].empty())cerr<<' '<<d<<':'<<bilins[d].size();cerr<<endl;
}
Mask bfilter(Mask m,int d){for(auto& t:bilins[d]){int a=0,b=0;for(int j=0;j<d;j++){if(t.a[j])a=add[a][t.a[j]==1?val[j]:neg[val[j]]];if(t.b[j])b=add[b][t.b[j]==1?val[j]:neg[val[j]]];}Mask mm=m;while(mm){int x=first(mm);mm&=mm-1;int aa=t.ka?add[a][t.ka==1?x:neg[x]]:a,bb=t.kb?add[b][t.kb==1?x:neg[x]]:b;if(pol[aa][bb])m&=~(Mask(1)<<x);}if(!m){bprune[d]++;break;}}return m;}
int scale(int c,int x){return c==0?0:c==1?x:neg[x];}
int first(Mask x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll(uint64_t(x>>64));}
void dfs(int d){if(stop)return;nodes[d]++;if(noncanonical(d)){cprune[d]++;return;}if(d==N){leaves++;split();copy(val,val+N,solval);if(limit&&leaves>=limit)stop=true;return;}Mask m=(Mask(1)<<order)-1;for(auto& t:tests[d]){int s=0;for(auto [j,k]:t.prev)s=add[s][scale(k,val[j])];m&=choices[t.kind][t.mult][s];if(!m)return;}m=bfilter(m,d);while(m){int x=first(m);m&=m-1;val[d]=x;dfs(d+1);if(stop)return;}}
void prep(int dim){order=1;for(int i=0;i<dim;i++)order*=3;for(int x=0;x<order;x++)for(int y=0;y<order;y++){int a=x,b=y,z=0,p=1;for(int j=0;j<dim;j++,p*=3){z+=((a%3+b%3)%3)*p;a/=3;b/=3;}add[x][y]=z;}for(int x=0;x<order;x++)neg[x]=add[x][x];}
void setupChoices(){for(int k=0;k<2;k++)for(int c=1;c<3;c++)for(int s=0;s<order;s++){choices[k][c][s]=0;for(int x=0;x<order;x++)if(allowed[k]>>add[s][scale(c,x)]&1)choices[k][c][s]|=Mask(1)<<x;}}
const int bp[4][2]={{0,1},{2,2},{0,2},{1,1}};
struct Profile{int g,h,j,u,p,q,r;};
vector<Constraint> constraints(Profile p){int typ[N]={3,5,7,8,10,12,14,16,17,p.g,p.g,p.h,p.h,p.j,p.j};int beta[N]={1,1,1,1,1,1,1,p.u,(4-p.u)%3,bp[p.p][0],bp[p.p][1],bp[p.q][0],bp[p.q][1],bp[p.r][0],bp[p.r][1]};vector<Constraint> cs;for(int m=1;m<(1<<(N-1));m++){int x=0,b=0;Row r{};for(int i=0;i<N;i++)if(m>>i&1)x^=typ[i],b+=beta[i],r[i]=1;if(!x&&!(b%3))cs.push_back({r,0});}Row s{};s[9]=s[10]=s[13]=s[14]=1;cs.push_back({s,1});return cs;}
Basis makebasis(const vector<Constraint>& cs){Basis b;Row a{},t{},r{};a[0]=1;t.fill(1);r[9]=r[10]=r[11]=r[12]=1;r[13]=r[14]=2;b.add(a);b.add(t);b.add(r);while(b.r.size()<N){map<Row,pair<int,int>> hist;for(int i=0;i<(int)cs.size();i++){Row w=b.reduce(cs[i].x);int p=0;while(p<N&&!w[p])p++;if(p==N)continue;int v=w[p];for(int& x:w)x=x*v%3;auto& h=hist[w];h.first++;h.second=i;}if(hist.empty()){for(int i=0;i<N;i++){Row x{};x[i]=1;Row w=b.reduce(x);if(w!=Row{}){b.add(x);break;}}continue;}auto it=max_element(hist.begin(),hist.end(),[](auto& a,auto& b){return a.second.first<b.second.first;});b.add(cs[it->second.second].x);}return b;}
int main(int argc,char** argv){assert(argc>=3);ifstream pf(argv[1]),kf(argv[2]);int profidx=argc>3?atoi(argv[3]):0,ki=argc>4?atoi(argv[4]):0;limit=argc>5?strtoull(argv[5],nullptr,10):0;vector<Profile> ps;Profile p;string line;while(pf>>p.g>>p.h>>p.j>>p.u>>p.p>>p.q>>p.r){getline(pf,line);ps.push_back(p);}assert(ps.size()==31);int kid,dim,z,n,m;while(kf>>kid>>dim>>z>>n){prep(dim);allowed[0]=0;for(int i=0,v;i<n;i++){kf>>v;allowed[0]|=Mask(1)<<v;}kf>>m;allowed[1]=0;for(int i=0,v;i<m;i++){kf>>v;allowed[1]|=Mask(1)<<v;}for(int i=0;i<6;i++){kf>>projB[i];full[i]=readmask(kf);}for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){pairFull[i][j]=readmask(kf);pairFull[j][i]=pairFull[i][j];}if(ki&&kid!=ki)continue;ksym.clear();if(dim==4){ifstream isof("iso"+to_string(kid)+".txt");array<int,81> perm;while(isof>>perm[0]){for(int j=1;j<81;j++)isof>>perm[j];assert(isof&&perm[z]==z);ksym.push_back(perm);}assert(!ksym.empty());ifstream pfile("polar"+to_string(kid)+".txt");for(int a=0;a<81;a++)for(int b=0;b<81;b++)pfile>>pol[a][b];assert(pfile);}initshift();setupChoices();for(int pi=1;pi<=(int)ps.size();pi++){if(profidx&&pi!=profidx)continue;auto cs=constraints(ps[pi-1]);auto b=makebasis(cs);auto p=ps[pi-1];int t[N]={3,5,7,8,10,12,14,16,17,p.g,p.g,p.h,p.h,p.j,p.j},bb[N]={1,1,1,1,1,1,1,p.u,(4-p.u)%3,bp[p.p][0],bp[p.p][1],bp[p.q][0],bp[p.q][1],bp[p.r][0],bp[p.r][1]};copy(t,t+N,typ);copy(bb,bb+N,beta);for(int i=0;i<N;i++){Row x{};x[i]=1;labels[i]=b.coords(x);}for(auto& x:tests)x.clear();for(auto& c:cs){Row x=b.coords(c.x);int j=N-1;while(j>=0&&!x[j])j--;assert(j>=0);Test t; t.kind=c.kind;t.mult=x[j];for(int i=0;i<j;i++)if(x[i])t.prev.push_back({i,x[i]});tests[j].push_back(t);}prepCanon(b);prepBilin(b);val[0]=0;val[1]=z;val[2]=0;bool ok=true;for(int d=0;d<3;d++)for(auto& t:tests[d]){int s=scale(t.mult,val[d]);for(auto [j,k]:t.prev)s=add[s][scale(k,val[j])];if(!(allowed[t.kind]>>s&1))ok=false;}fill(nodes,nodes+N+1,0);fill(cprune,cprune+N+1,0);fill(bprune,bprune+N,0);leaves=survive=arcSurvive=0;stop=false;if(ok)dfs(3);cout<<"class "<<kid<<" profile "<<pi<<" leaves "<<leaves<<" single "<<survive<<" arc "<<arcSurvive<<" nodes";for(int j=3;j<=N;j++)cout<<' '<<nodes[j];cout<<" canonical-prunes";for(int d:{4,6,8,10,12,14,15})cout<<' '<<cprune[d];cout<<" bilinear-prunes";for(int d=0;d<N;d++)cout<<' '<<bprune[d];cout<<endl;if(leaves){cerr<<"witness basis vals";for(int x:solval)cerr<<' '<<x;cerr<<"\n";}}}}
