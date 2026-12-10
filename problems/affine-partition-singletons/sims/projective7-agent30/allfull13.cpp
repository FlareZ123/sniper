#define main orig_main
#include "projective7.cpp"
#undef main
using U64=uint64_t;using V=vector<int>;using Mat=vector<V>;using Seven=array<int,7>;
struct Result{int rank;Mat ker;};
Result nullspace(Mat M,int n){int r=0;V pivot;for(int j=0;j<n;j++){int t=r;while(t<(int)M.size()&&M[t][j]==0)t++;if(t==(int)M.size())continue;swap(M[r],M[t]);int v=inv[M[r][j]];for(int k=j;k<n;k++)M[r][k]=md(M[r][k]*v);for(int i=0;i<(int)M.size();i++)if(i!=r&&M[i][j]){int z=M[i][j];for(int k=j;k<n;k++)M[i][k]=md(M[i][k]-z*M[r][k]);}pivot.push_back(j);r++;}Mat K;for(int j=0;j<n;j++)if(find(pivot.begin(),pivot.end(),j)==pivot.end()){V a(n);a[j]=1;for(int k=0;k<r;k++)a[pivot[k]]=md(-M[k][j]);K.push_back(a);}return {r,K};}
struct Mob{int a,b,c,d;array<int,18> p;};
vector<Mob> grp;
struct Loc{U64 key;int mask;vector<Vec> z;};
vector<Loc>L;unordered_map<U64,pair<int,int>> maps;
U64 bit(int t){return U64(1)<<(3*t);}
int pop(int m){return __builtin_popcount((unsigned)m);}
int root(int a,int b){int da=md(a/17-b/17),db=md(a%17-b%17);return da?md(-db*inv[da]):17;}
Seven canon(Seven p){Seven best;best.fill(290);for(int i=0;i<7;i++)for(int j=0;j<7;j++)if(i!=j){int a=md(p[j]/17-p[i]/17),b=md(p[j]%17-p[i]%17),c=inv[a?a:b];Seven x;for(int k=0;k<7;k++)x[k]=17*md((p[k]/17-p[i]/17)*c)+md((p[k]%17-p[i]%17)*c);sort(x.begin(),x.end());best=min(best,x);}return best;}
Seven canon_stab(Seven p,int K){Seven best;best.fill(290);for(auto&m:grp){int kp=0;for(int t=0;t<18;t++)if(K>>t&1)kp|=1<<m.p[t];if(kp!=K)continue;Seven s;for(int i=0;i<7;i++){int x=p[i]/17,y=p[i]%17;s[i]=17*md(m.d*x+m.c*y)+md(m.b*x+m.a*y);}best=min(best,canon(s));}return best;}
vector<Vec> get_profiles(U64 key,V E){auto [li,gi]=maps.at(key);auto &l=L[li];auto &m=grp[gi];set<Vec> seen;vector<Vec> out;for(auto&zz:l.z){Vec z{};for(int x=0;x<17;x++)if(!(l.mask>>x&1)){int y=m.p[x],den=md(m.c*x+m.d);assert(y<17&&den);z[y]=zz[x]*inv[den]%17;}int a=md((z[E[1]]-z[E[0]])*inv[md(E[1]-E[0])]),b=md(z[E[0]]-a*E[0]);int sc=0;for(int x:E){z[x]=md(z[x]-a*x-b);if(z[x]&&!sc)sc=inv[z[x]];}assert(sc);for(int x:E)z[x]=z[x]*sc%17;if(seen.insert(z).second)out.push_back(z);}return out;}
using P3=array<int,3>;
struct Full{int id,K;Seven p;};
P3 cross(P3 a,P3 b){return {md(a[1]*b[2]-a[2]*b[1]),md(a[2]*b[0]-a[0]*b[2]),md(a[0]*b[1]-a[1]*b[0])};}
int dot(P3 a,P3 b){return md(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);}
int norm(P3 a){int v=a[0]?a[0]:a[1]?a[1]:a[2];assert(v);return v;}
P3 normp(P3 a){int v=inv[norm(a)];for(int&x:a)x=x*v%17;return a;}
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(i*j%17==1)inv[i]=j;
for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){if(!md(a*d-b*c))continue;int f=a?a:b?b:c?c:d;if(f!=1)continue;Mob m{a,b,c,d,{}};for(int x=0;x<17;x++){int n=md(a*x+b),den=md(c*x+d);m.p[x]=den?md(n*inv[den]):17;}m.p[17]=c?md(a*inv[c]):17;grp.push_back(m);}assert(grp.size()==4896);
 ifstream f(argv[1]);U64 key;int A,n;string g;maps.reserve(2000000);while(f>>key>>A>>n){Loc l{key,A,{}};while(n--){f>>g;Vec z{};int j=0;for(int x=0;x<17;x++)if(!(A>>x&1))z[x]=g[j++]-'a';assert(j==(int)g.size());l.z.push_back(z);}int li=L.size();L.push_back(l);for(int gi=0;gi<(int)grp.size();gi++){auto&m=grp[gi];U64 v=0;for(int t=0;t<18;t++)if((key>>(3*t))&7)v+=((key>>(3*t))&7)*bit(m.p[t]);if((v>>(3*17))&7)maps.emplace(v,make_pair(li,gi));}}
 vector<P3> pts;map<P3,int> ids;for(int a=0;a<17;a++)for(int b=0;b<17;b++)pts.push_back({1,a,b});for(int a=0;a<17;a++)pts.push_back({0,1,a});pts.push_back({0,0,1});for(int i=0;i<307;i++)ids[pts[i]]=i;
 vector<P3> tests;for(int a=0;a<=15;a++)for(int b=0;b<=15-a;b++)tests.push_back({a,b,15-a-b});int M=tests.size();vector<V> ev(307,V(M));for(int i=0;i<307;i++)for(int j=0;j<M;j++){int z=1;for(int k=0;k<3;k++)z=z*ipow(pts[i][k],tests[j][k])%17;ev[i][j]=z;}
 ifstream geo(argv[2]);set<pair<int,Seven>> seen;long long nGeo=0,nTuples=0,nSurv=0;map<pair<int,int>,long long> dist;int id,K,N0,cross0;
 string line;while(getline(geo,line)){istringstream ss(line);ss>>id>>K>>N0>>cross0;Seven p;for(int&x:p)ss>>x;if(!seen.insert({K,p}).second)continue;nGeo++;
 vector<P3> ls;for(int t=0;t<18;t++)if(K>>t&1)ls.push_back(t==17?P3{0,1,0}:P3{1,t,0});for(int a:p)ls.push_back({a/17,a%17,16});assert(ls.size()==13);
 vector<V> on(307);for(int i=0;i<307;i++)for(int j=0;j<13;j++)if(!dot(pts[i],ls[j]))on[i].push_back(j);V crosses;for(int i=0;i<307;i++)if(on[i].size()>1)crosses.push_back(i);
 vector<Mat> cols(13);vector<Mat> prof(13);array<int,13> cs{};vector<pair<int,int>> groups;int N=0;bool ok=true;
 for(int i=0;i<13;i++){P3 u{},v{};for(int k=0;k<307;k++)if(find(on[k].begin(),on[k].end(),i)!=on[k].end()){if(on[k].size()==1&&u==P3{})u=pts[k];if(on[k].size()>1&&v==P3{})v=pts[k];}assert(u!=P3{}&&v!=P3{});U64 key=0;array<int,18> ix{},sc{};V E;for(int t=0;t<18;t++){P3 y;if(t==17)y=v;else for(int h=0;h<3;h++)y[h]=md(u[h]+t*v[h]);sc[t]=inv[norm(y)];ix[t]=ids[normp(y)];int e=on[ix[t]].size()-1;assert(e>=0&&e<=5);key+=e*bit(t);if(!e)E.push_back(t);}assert(E.back()!=17);int c=18-E.size();cs[i]=c;
 vector<Vec> basis;
 if(c!=12){assert(c>=4&&c<=8);auto gs=get_profiles(key,E);if(gs.empty()){ok=false;break;}
 Mat L1;for(int u=0;u<4;u++){V row;for(int j=2;j<(int)E.size();j++){int x=E[j],v=ipow(x,u);for(int t=0;t<17;t++)if((key>>(3*t))&7)v=v*ipow(md(x-t),(key>>(3*t))&7)%17;row.push_back(v);}L1.push_back(row);}auto res=nullspace(L1,E.size()-2);for(auto&v:res.ker){Vec z{};for(int j=2;j<(int)E.size();j++)z[E[j]]=v[j-2];basis.push_back(z);}assert(basis.size()==12-c);for(auto&z:gs){V co;for(int j=6;j<(int)E.size();j++)co.push_back(z[E[j]]);assert(any_of(co.begin(),co.end(),[](int x){return x;}));for(int x:E){int v=0;for(int j=0;j<(int)co.size();j++)v+=co[j]*basis[j][x];assert(md(v)==z[x]);}prof[i].push_back(co);}}
 int ni=basis.size();groups.push_back({N,N+ni});N+=ni;for(auto&g:basis){V col(M);for(int t:E){int z=g[t]*sc[t]%17;for(int row=0;row<M;row++)col[row]=md(col[row]+z*ev[ix[t]][row]);}cols[i].push_back(col);}}
 if(!ok)continue;int off=N;N+=crosses.size();Mat mat(M,V(N));for(int j=0;j<(int)crosses.size();j++)for(int row=0;row<M;row++)mat[row][off+j]=ev[crosses[j]][row];for(int i=0;i<13;i++)for(int j=groups[i].first;j<groups[i].second;j++)for(int row=0;row<M;row++)mat[row][j]=cols[i][j-groups[i].first][row];
 auto K0=nullspace(mat,N).ker;array<int,13> choice;choice.fill(-1);long long nodes=0;
 auto rec=[&](auto&&self,Mat Ker,int done)->void{nodes++;if(Ker.empty())return;int D=Ker.size(),best=-1;V bestcan;int bestR=0;
 for(int i=0;i<13;i++){auto [a,b]=groups[i];if(a==b)continue;if(done>>i&1){bool nz=false;for(auto&v:Ker)for(int j=a;j<b;j++)if(v[j])nz=true;if(!nz)return;continue;}Mat P(D,V(b-a));for(int j=0;j<D;j++)for(int h=a;h<b;h++)P[j][h-a]=Ker[j][h];auto H=nullspace(P,b-a);if(!H.rank)return;V can;for(int j=0;j<(int)prof[i].size();j++){bool ok=true;for(auto&h:H.ker){int v=0;for(int k=0;k<b-a;k++)v+=h[k]*prof[i][j][k];if(v%17){ok=false;break;}}if(ok)can.push_back(j);}if(can.empty())return;if(best<0||can.size()<bestcan.size()||(can.size()==bestcan.size()&&H.rank>bestR)){best=i;bestcan=can;bestR=H.rank;}}
 if(best<0){nSurv++;dist[{count_if(cs.begin(),cs.end(),[](int c){return c<=6;}),(int)Ker.size()}]++;cout<<id<<" "<<K<<" "<<N<<" "<<crosses.size();for(int x:p)cout<<" "<<x;for(int c:cs)cout<<" "<<c;cout<<" "<<Ker.size();for(auto&v:Ker){cout<<" ";for(int a:v)cout<<char('a'+a);}cout<<"\n";
 return;}
 auto[a,b]=groups[best];for(int j:bestcan){choice[best]=j;if(bestR==1){self(self,Ker,done|(1<<best));continue;}auto&p=prof[best][j];int t=0;while(!p[t])t++;Mat Q;for(int h=0;h<b-a;h++)if(h!=t){V row(D);for(int k=0;k<D;k++)row[k]=md(p[t]*Ker[k][a+h]-p[h]*Ker[k][a+t]);Q.push_back(row);}auto H=nullspace(Q,D).ker;Mat K1;for(auto&h:H){V v(N);for(int k=0;k<D;k++)if(h[k])for(int j=0;j<N;j++)v[j]=md(v[j]+h[k]*Ker[k][j]);K1.push_back(v);}self(self,K1,done|(1<<best));}choice[best]=-1;
 };rec(rec,K0,0);nTuples+=nodes;
 }
 cerr<<"geo "<<nGeo<<" nodes "<<nTuples<<" survivors "<<nSurv<<"\n";for(auto [t,n]:dist)cerr<<"dist c<=6 "<<t.first<<" dim "<<t.second<<" count "<<n<<"\n";
}
