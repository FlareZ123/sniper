#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#include <map>
#include <algorithm>
using namespace std;
using A=array<int,12>;using Pol=array<uint8_t,625>;using Vec=vector<int>;using K=array<int,4>;
const int N=625,top=624;int v[N][4],deg[N],pw[4]={1,5,25,125},step[N][4],sumv[N][N],neg[N],twice[N];
vector<int> mons[17];vector<vector<array<int,3>>> classes;
void init(){for(int x=0;x<N;++x)for(int j=0;j<4;++j){v[x][j]=x/pw[j]%5;deg[x]+=v[x][j];step[x][j]=v[x][j]<4?x+pw[j]:-1;neg[x]+=(5-v[x][j])%5*pw[j];twice[x]+=2*v[x][j]%5*pw[j];}for(int x=0;x<N;++x){mons[deg[x]].push_back(x);for(int y=0;y<N;++y)for(int j=0;j<4;++j)sumv[x][y]+=(v[x][j]+v[y][j])%5*pw[j];}
 vector<int> words;for(int u=0;u<16;++u){int w=0;for(int g=0;g<12;++g)if(__builtin_popcount(u&(g+4))%2)w|=1<<g;words.push_back(w);}map<int,vector<array<int,3>>> cs;
 for(int i=0;i<12;++i)for(int j=i+1;j<12;++j)for(int k=j+1;k<12;++k){int m=(1<<i)|(1<<j)|(1<<k),c=m;for(int w:words)c=min(c,m^w);cs[c].push_back({i,j,k});}
 for(auto&[m,ts]:cs)classes.push_back(ts);assert(classes.size()==116);}
Pol one(){Pol p{};p[0]=1;return p;}
Pol mulLin(const Pol&p,int d,int y){Pol q{};for(int a:mons[d])if(p[a])for(int j=0;j<4;++j)if(step[a][j]>=0&&v[y][j]){int z=step[a][j];q[z]=(q[z]+p[a]*v[y][j])%5;}return q;}
Pol product(const Pol&a,int da,const Pol&b,int db){Pol c{};for(int x:mons[da])if(a[x])for(int y:mons[db])if(b[y]){bool ok=true;for(int j=0;j<4;++j)if(v[x][j]+v[y][j]>4){ok=false;break;}if(ok)c[x+y]=(c[x+y]+a[x]*b[y])%5;}return c;}
vector<Pol> classPols(const A&y){vector<Pol> out;for(auto&cs:classes){Pol r{};for(auto t:cs){Pol p=one();int d=0;for(int g:t)p=mulLin(p,d++,y[g]);for(int x:mons[3])r[x]=(r[x]+p[x])%5;}out.push_back(r);}return out;}
struct Row{int marked_g=-1,marked_x=-1;A y;array<Vec,12> ds;int S;Vec forbidden;array<int,N> masks{};};
vector<Row> read(const char*path,const char*pairpath){ifstream f(path),p(pairpath);assert(f&&p);string line;vector<Row>r;while(getline(f,line)){istringstream s(line);string h;s>>h;assert(h=="Y");Row a;int total=0;for(int&x:a.y){s>>x;assert(x>0&&x<N);total=sumv[total][x];}for(int g=0;g<12;++g){int n;s>>n;assert(n>0&&n<=N);a.ds[g].resize(n);for(int&x:a.ds[g]){s>>x;assert(x>=0&&x<N);}assert(find(a.ds[g].begin(),a.ds[g].end(),a.y[g])!=a.ds[g].end());}assert(s);int id,n,m;p>>id>>a.S>>n;assert(id==int(r.size())&&a.S==neg[total]);a.forbidden.resize(n);for(int&x:a.forbidden)p>>x;p>>m;for(int j=0;j<m;++j){int x,t;p>>x>>t;assert(x>0&&x<N&&t>0&&t<4096);a.masks[x]=t;}assert(p);r.push_back(move(a));}assert(r.size()==522);return r;}
Row orient(const Row&r,int which){Row t=r;array<int,3>p;int k=0;for(int i=0;i<3;++i)if(i!=which)p[k++]=i;p[2]=which;for(int i=0;i<3;++i)for(int j=0;j<4;++j){t.y[4*i+j]=r.y[4*p[i]+j];t.ds[4*i+j]=r.ds[4*p[i]+j];}for(int x=0;x<N;++x){int m=0;for(int i=0;i<3;++i)m|=((r.masks[x]>>(4*p[i]))&15)<<(4*i);t.masks[x]=m;}return t;}
// Linear constraints on arbitrary exterior degree-(13-M) product.
// Store independent equations on B*W; inconsistent zero row with RHS !=0 excludes.
struct Lin{vector<Pol> piv;vector<int> rhs,first;int d;Lin(int d):d(d){};bool add(Pol r,int h){for(size_t i=0;i<piv.size();++i){int u=r[first[i]];if(!u)continue;for(int x:mons[d])r[x]=(r[x]+25-u*piv[i][x])%5;h=(h+25-u*rhs[i])%5;}int c=-1;for(int x:mons[d])if(r[x]){c=x;break;}if(c<0)return !h;int u=1;while(u*r[c]%5!=1)++u;for(int x:mons[d])r[x]=r[x]*u%5;piv.push_back(r);rhs.push_back(h*u%5);first.push_back(c);return true;}};
int scale[5][N],project[N];
void initGeom(){for(int x=0;x<N;++x){for(int k=0;k<5;++k)for(int j=0;j<4;++j)scale[k][x]+=k*v[x][j]%5*pw[j];if(x){int j=0;while(!v[x][j])++j;int k=1;while(k*v[x][j]%5!=1)++k;project[x]=scale[k][x];}}}
using Pairs=vector<int>;
struct Candidate{int m,sum;bool planar;Pairs pairs;Pol poly;};
// Matching chosen deterministically: pair first/last remaining positions, then move inward.
// A valid original sequence must survive this particular matching.
struct LocalGen{
 const Row&r;int g,y;Vec domain,chosen,supp;array<int,N> count{};array<map<Pairs,bool>,6> seen;long long calls=0,emit=0;bool planeKnown=false;array<uint8_t,N> plane{};
 LocalGen(const Row&r,int g):r(r),g(g),y(r.y[g]){for(int x:r.ds[g])if(x){bool edge=false;for(int z:r.ds[g])if(z&&(r.masks[sumv[x][z]]&(1<<g))){edge=true;break;}if(edge)domain.push_back(x);}sort(domain.begin(),domain.end());domain.erase(unique(domain.begin(),domain.end()),domain.end());supp={y};count[y]=1;}
 bool compatible(int x,int z)const{return r.masks[sumv[x][z]]&(1<<g);}
 bool collinear(int a,int b,int x)const{for(int t=0;t<5;++t)if(sumv[scale[t][a]][scale[(6-t)%5][b]]==x)return true;return false;}
 bool newLabel(int x)const{for(int a:supp)if(project[x]==project[a])return false;if(supp.size()==2){for(int a=0;a<5;++a)for(int b=0;b<5;++b)if(sumv[scale[a][supp[0]]][scale[b][supp[1]]]==x)return false;}if(supp.size()>=2){for(size_t i=0;i<supp.size();++i)for(size_t j=i+1;j<supp.size();++j){if(collinear(supp[i],supp[j],x))return false;}if(planeKnown&&!plane[x])return false;}return true;}
 void buildPlane(){assert(supp.size()==3);plane.fill(0);for(int a=0;a<5;++a)for(int b=0;b<5;++b){int c=(11-a-b)%5;int x=sumv[sumv[scale[a][supp[0]]][scale[b][supp[1]]]][scale[c][supp[2]]];plane[x]=1;}planeKnown=true;}
 void record(){if(g==r.marked_g&&!count[r.marked_x])return;int m=int(chosen.size())/2;for(int x:supp)if(count[x]>count[y]||(m>=4&&count[x]>4))return;if(m==5){if(supp.size()!=3)return;Vec counts;for(int x:supp)counts.push_back(count[x]);sort(counts.begin(),counts.end());if(counts!=Vec{3,4,4})return;}Pairs p;for(int i=0;i<m;++i)p.push_back(sumv[chosen[i]][chosen[2*m-1-i]]);sort(p.begin(),p.end());for(int x:p)assert(r.masks[x]&(1<<g));
 bool pl=supp.size()>=3;auto it=seen[m].find(p);if(it==seen[m].end())seen[m][p]=pl;else it->second|=pl;++emit;}
 void dfs(const Vec&cand){++calls;int d=chosen.size();if(d%2==0)record();if(d==10)return;if(d>=8){if(supp.size()>3)return;for(int a:supp)if(count[a]>4)return;}for(size_t i=0;i<cand.size();++i){int x=cand[i];bool fresh=!count[x];if(d>=8&&(count[x]>=4||(fresh&&supp.size()>=3)))continue;if(fresh&&!newLabel(x))continue;bool make=fresh&&supp.size()==2;if(fresh)supp.push_back(x);++count[x];chosen.push_back(x);if(make)buildPlane();Vec next;for(size_t j=i;j<cand.size();++j){int z=cand[j];if(compatible(x,z)&&(!planeKnown||plane[z]))next.push_back(z);}dfs(next);if(make)planeKnown=false;chosen.pop_back();--count[x];if(fresh)supp.pop_back();}}
 vector<Candidate> run(){dfs(domain);vector<Candidate> out;for(int m=0;m<=5;++m)for(auto&[ps,pl]:seen[m]){Candidate a{m,0,pl,ps,one()};int d=0;for(int p:ps){a.sum=sumv[a.sum][p];a.poly=mulLin(a.poly,d++,p);}out.push_back(move(a));}return out;}
};
struct Half{int m,sum;bool planar;int i,j;Pol poly;};
vector<Half> halves(const vector<Candidate>&a,const vector<Candidate>&b){vector<Half> out;out.reserve(a.size()*b.size());for(int i=0;i<int(a.size());++i)for(int j=0;j<int(b.size());++j){auto&x=a[i];auto&y=b[j];Half t{x.m+y.m,sumv[x.sum][y.sum],x.planar||y.planar,i,j,product(x.poly,x.m,y.poly,y.m)};bool nz=false;for(int z:mons[t.m])nz|=bool(t.poly[z]);if(nz)out.push_back(move(t));}return out;}
int dotSocle(const Pol&a,const Pol&b,int bd){int s=0;for(int z:mons[bd])s+=a[top-z]*b[z];return s%5;}
struct Stats{long long orient=0,localcalls=0,emits=0,localunique=0,planar=0,halfsize=0,profiles=0,active=0,consistent=0,joins=0,firstpass=0,fullpass=0;};
void solve(const Row&r,int i,int o,Stats&st){++st.orient;array<vector<Candidate>,4> cand;bool planar=false;for(int g=8;g<12;++g){LocalGen gen(r,g);cand[g-8]=gen.run();st.localcalls+=gen.calls;st.emits+=gen.emit;st.localunique+=cand[g-8].size();for(auto&x:cand[g-8])planar|=x.planar;}if(!planar)return;++st.planar;
 array<int,4> order={0,1,2,3};sort(order.begin(),order.end(),[&](int a,int b){return cand[a].size()<cand[b].size();});
 auto L=halves(cand[order[1]],cand[order[2]]),R=halves(cand[order[0]],cand[order[3]]);if(L.size()>R.size())swap(L,R);
 st.halfsize+=L.size()+R.size();array<vector<int>,11*N> buckets;for(int j=0;j<int(R.size());++j){auto&h=R[j];buckets[h.m*N+h.sum].push_back(j);}
 auto W=classPols(r.y);K a={r.y[0],r.y[2],r.y[4],r.y[6]};for(int j=0;j<8;j+=2)assert(r.y[j]==r.y[j+1]);long long myjoins=0,myfull=0;
 for(int p=0;p<81;++p){++st.profiles;Pol B=one();int M=0,BS=0,code=p;bool ok=true;for(int j=0;j<4;++j){int m=code%3;code/=3;int y=twice[a[j]];if(m&&!(r.masks[y]&(3<<(2*j)))){ok=false;break;}for(int k=0;k<m;++k){B=mulLin(B,M++,y);BS=sumv[BS][y];}}if(!ok)continue;++st.active;
 Lin lin(M+3);for(auto&w:W){auto Q=product(B,M,w,3);if(!lin.add(Q,1)){ok=false;break;}}if(!ok)continue;++st.consistent;int need=13-M,cs=sumv[r.S][neg[BS]];
 for(auto&l:L){int m=need-l.m;if(m<0||m>10)continue;int s=sumv[cs][neg[l.sum]];auto&bi=buckets[m*N+s];if(bi.empty())continue;
  vector<Pol> qs;qs.push_back(product(lin.piv[0],M+3,l.poly,l.m));
  for(int j:bi){auto&rr=R[j];if(!l.planar&&!rr.planar)continue;++st.joins;++myjoins;if(dotSocle(qs[0],rr.poly,m)!=lin.rhs[0])continue;++st.firstpass;bool fine=true;for(size_t k=1;k<lin.piv.size();++k){if(k==qs.size())qs.push_back(product(lin.piv[k],M+3,l.poly,l.m));if(dotSocle(qs[k],rr.poly,m)!=lin.rhs[k]){fine=false;break;}}if(!fine)continue;++st.fullpass;++myfull;cout<<"SURV "<<i<<' '<<o<<' '<<p<<' '<<M<<' '<<l.m<<' '<<l.sum<<' '<<rr.m<<' '<<rr.sum<<'\n';}
 }
 }
 cerr<<"case "<<i<<' '<<o<<" half "<<L.size()<<' '<<R.size()<<" joins "<<myjoins<<" full "<<myfull<<'\n';
}
int main(int argc,char**argv){assert(argc>=3);init();initGeom();auto rows=read(argv[1],argv[2]);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):522;assert(0<=lo&&lo<=hi&&hi<=522);Stats st;for(int i=lo;i<hi;++i)for(int o=i<31?0:2;o<3;++o)solve(orient(rows[i],o),i,o,st);cerr<<"TOTAL orientations "<<st.orient<<" localcalls "<<st.localcalls<<" emits "<<st.emits<<" localunique "<<st.localunique<<" planar "<<st.planar<<" halfsize "<<st.halfsize<<" profiles "<<st.profiles<<" active "<<st.active<<" consistent "<<st.consistent<<" joins "<<st.joins<<" firstpass "<<st.firstpass<<" fullpass "<<st.fullpass<<'\n';return st.fullpass!=0;}
