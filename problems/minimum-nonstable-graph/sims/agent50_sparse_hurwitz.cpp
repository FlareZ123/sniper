// Agent 50: exhaustive low-cycle-excess graph stability certificate.
// Compile -O3 -std=c++17 (no fast-math); includes the companion tree checker.
#define main tree_main
#include "agent50_tree_hurwitz.cpp"
#undef main
#include <functional>
#include <set>
using Mat=array<Poly,4>;
Poly zero(){return Poly{};} bool iszero(const Poly&a){return a.d==0&&a.c[0]==0;}
void trim(Poly&a){while(a.d&&a.c[a.d]==0)--a.d;}
Poly plusp(Poly a,const Poly&b){a.d=max(a.d,b.d);for(int j=0;j<=b.d;j++)a.c[j]+=b.c[j];trim(a);return a;}
Poly mulp(const Poly&a,const Poly&b){if(iszero(a)||iszero(b))return zero();return mult(a,b);}
vector<Poly> rb;
void initroots(int mx){for(int n=1;n<=mx;n++){start[n]=rt.size();genroot(n,n-1,0,one(),one(),"");endd[n]=rt.size();cerr<<"rooted "<<n<<" "<<endd[n]-start[n]<<"\n";}for(auto&r:rt){Poly p=r.I;for(int j=0;j<=r.A.d;j++)p.c[j]-=r.A.c[j];trim(p);rb.push_back(p);}}
int N,K;vector<int> cyc;
bool canonical_cycle(){int l=cyc.size();for(int i=0;i<l;i++)if(cyc[i]==cyc[0])for(int d:{-1,1})for(int j=1;j<l;j++){int t=cyc[(i+d*j+l)%l];if(t>cyc[j])return false;if(t<cyc[j])break;}return true;}
void testcycle(){if(!canonical_cycle())return;Poly result=zero();for(int f=0;f<=1;f++){Poly p0=f?zero():rt[cyc[0]].A,p1=f?rb[cyc[0]]:zero();for(size_t i=1;i<cyc.size();i++){int id=cyc[i];Poly q0=mulp(plusp(p0,p1),rt[id].A),q1=mulp(p0,rb[id]);p0=q0;p1=q1;}result=plusp(result,f?p0:plusp(p0,p1));}test(result,"");}
void cycrec(int rem,int slots,int cap){if(slots==0){if(rem==0)testcycle();return;}if(rem<slots)return;int lo=0;if(slots==1)lo=start[rem];int hi=min(cap,endd[rem-slots+1]);for(int i=lo;i<hi;i++){cyc.push_back(i);cycrec(rem-rt[i].n,slots-1,cap);cyc.pop_back();}}
void unicyclic(int n){for(int l=3;l<=n;l++){for(int i=0;i<endd[n-l+1];i++){if(l*rt[i].n<n)continue;cyc={i};cycrec(n-rt[i].n,l-1,i+1);}}}
struct Chain{int n,len;bool loopok;Mat m;};vector<Chain> chains;vector<int> cs(MAX),ce(MAX),seq;int ROOTMAX,CHAINMAX;
Mat direct(){return {one(),one(),one(),zero()};}
Mat append(const Mat&m,int i){Mat z;for(int a=0;a<2;a++){Poly p=mulp(m[a*2],rt[i].A);z[a*2+1]=p;z[a*2]=plusp(p,mulp(m[a*2+1],rb[i]));}return z;}
void chainrec(int n,int rem,Mat m){if(rem==0){bool ok=seq.size()>=2&&!lexicographical_compare(seq.rbegin(),seq.rend(),seq.begin(),seq.end());chains.push_back({n,(int)seq.size(),ok,m});return;}for(int i=0;i<endd[min(rem,ROOTMAX)];i++){seq.push_back(i);chainrec(n,rem-rt[i].n,append(m,i));seq.pop_back();}}
void initchains(int mx){CHAINMAX=mx;ROOTMAX=mx-1;for(int n=0;n<=mx;n++){cs[n]=chains.size();chainrec(n,n,direct());ce[n]=chains.size();cerr<<"chains "<<n<<" "<<ce[n]-cs[n]<<"\n";}}
struct Group{int u,v,m,minn;};vector<Group> groups;vector<Mat> gm;vector<int> rv;vector<vector<int>> ga;int V;array<array<int,10>,10> adj{};vector<int> deg,remd;long long kernels=0;
Poly evaluate(int i,int mask,const Poly&cur){if(i==V)return cur;Poly total=zero();for(int s=0;s<2;s++){Poly p=mulp(cur,s?rb[rv[i]]:rt[rv[i]].A);for(size_t j=0;j<groups.size()&&!iszero(p);j++){auto g=groups[j];if(g.v==i){int u=g.u==i?s:((mask>>g.u)&1);p=mulp(p,gm[j][2*u+s]);}}if(!iszero(p))total=plusp(total,evaluate(i+1,mask|(s<<i),p));}return total;}
void testkernel(){Poly p=evaluate(0,0,one());++tested;p=strip(p);if(interval_pass(p))return;++fallback;int r=exact(p);if(r!=1){if(r==0)++zeros;else ++negative;cout<<"FAIL "<<r<<" V "<<V<<" roots ";for(int i:rv)cout<<i<<":"<<rt[i].shape<<" ";cout<<" groups ";for(size_t j=0;j<groups.size();j++){cout<<"("<<groups[j].u<<","<<groups[j].v<<") ";for(int id:ga[j])cout<<id<<",";}cout<<" poly ";printpoly(p);cout<<"\n";}}
vector<int> suffix;
void choosegroup(int j,int rem);
void choosepaths(int j,int left,int rem,int lo,Mat m){auto g=groups[j];if(left==0){gm[j]=m;choosegroup(j+1,rem);return;}int minimum=g.u==g.v?2:((lo==0)?0:1);int future=suffix[j+1]+(left-1)*(g.u==g.v?2:1);int cap=rem-future;if(cap<minimum)return;if(lo==0&&g.u==g.v)lo=cs[2];if(left==1&&j+1==(int)groups.size()){if(rem>CHAINMAX)return;lo=max(lo,cs[rem]);}for(int i=lo;i<(int)chains.size();i++){auto&c=chains[i];if(c.n>cap)break;if(g.u==g.v&&!c.loopok)continue;Mat z;for(int h=0;h<4;h++)z[h]=mulp(m[h],c.m[h]);ga[j].push_back(i);choosepaths(j,left-1,rem-c.n,max(1,i),z);ga[j].pop_back();}}
void choosegroup(int j,int rem){if(j==(int)groups.size()){if(rem==0)testkernel();return;}if(rem<suffix[j])return;Mat m{one(),one(),one(),one()};choosepaths(j,groups[j].m,rem,0,m);}
void chooseroots(int i,int rem){if(i==V){choosegroup(0,rem);return;}int maxsize=rem-(V-i-1)-suffix[0];if(maxsize<1)return;for(int j=0;j<endd[maxsize];j++){rv[i]=j;chooseroots(i+1,rem-rt[j].n);}}
bool connected(){int seen=1;for(int z=0;z<V;z++)for(int i=0;i<V;i++)if((seen>>i)&1)for(int j=0;j<V;j++)if(adj[i][j])seen|=1<<j;return seen==(1<<V)-1;}
// Canonical degree-respecting row order by refining equal-prefix cells.
using Cells=vector<vector<int>>;
bool canonical_rows(int i,const Cells&cells){if(i==V)return true;for(int u:cells[0]){if(adj[u][u]<adj[i][i])return false;if(adj[u][u]>adj[i][i])continue;Cells next;int j=i+1,cmp=0;for(auto&cell:cells){vector<pair<int,int>> items;for(int v:cell)if(v!=u)items.push_back({adj[u][v],v});sort(items.begin(),items.end());int prev=-1;for(auto [x,v]:items){if(x!=prev){next.push_back({});prev=x;}next.back().push_back(v);if(cmp==0&&x!=adj[i][j])cmp=x<adj[i][j]?-1:1;++j;}}assert(j==V);if(cmp<0)return false;if(cmp==0&&!canonical_rows(i+1,next))return false;}return true;}
bool canonical_kernel(){Cells cells;for(int i=0;i<V;i++){if(i==0||deg[i]!=deg[i-1])cells.push_back({});cells.back().push_back(i);}return canonical_rows(0,cells);}
void kernel(){if(!connected()||!canonical_kernel())return;groups.clear();for(int i=0;i<V;i++)for(int j=i;j<V;j++)if(adj[i][j]){int m=adj[i][j];groups.push_back({i,j,m,i==j?2*m:m-1});}suffix.assign(groups.size()+1,0);for(int j=(int)groups.size()-1;j>=0;j--)suffix[j]=suffix[j+1]+groups[j].minn;if(V+suffix[0]>N)return;++kernels;gm.resize(groups.size());rv.resize(V);ga.assign(groups.size(),{});chooseroots(0,N);}
void genrow(int i);void rowentry(int i,int j,int left){if(j==V){if(left==0)genrow(i+1);return;}int lower=0;if(j>i+1&&deg[j]==deg[j-1]){bool equal=true;for(int k=0;k<i;k++)if(adj[k][j]!=adj[k][j-1]){equal=false;break;}if(equal)lower=adj[i][j-1];}for(int m=lower;m<=min(left,remd[j]);m++){adj[i][j]=adj[j][i]=m;remd[j]-=m;rowentry(i,j+1,left-m);remd[j]+=m;}adj[i][j]=adj[j][i]=0;}
void genrow(int i){if(i==V){kernel();return;}int d=remd[i];for(int l=0;l<=d/2;l++){adj[i][i]=l;rowentry(i,i+1,d-2*l);}adj[i][i]=0;}
void degrees(int i,int rem,int low){if(i==V){if(rem==0){remd=deg;genrow(0);}return;}for(int d=low;d*(V-i)<=rem;d++){deg[i]=d;degrees(i+1,rem-d,d);}}
int VMIN=1,VMAX=10;
void multicyclic(int n,int k){N=n;K=k;kernels=0;for(V=VMIN;V<=min(VMAX,min(n,2*(k-1)));V++){deg.assign(V,0);degrees(0,2*(V+k-1),3);} }
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559&&sizeof(double)==8);assert(fegetround()==FE_TONEAREST);assert(argc>=3);int n=atoi(argv[1]),k=atoi(argv[2]);assert(3<=n&&n<=18&&1<=k&&k<=6&&n+k-1<=18);if(argc>=4)VMIN=atoi(argv[3]);if(argc>=5)VMAX=atoi(argv[4]);assert(1<=VMIN&&VMIN<=VMAX&&VMAX<=10);if(k==1)initroots(n-2);else{
 // Minimum possible simple core order bounds root size and chain size.
 int c=3;while(c*(c-1)/2<c+k-1)++c;int mx=n-c+1;initroots(mx);initchains(mx+1);}
 tested=fallback=zeros=negative=0;auto t=chrono::steady_clock::now();if(k==1)unicyclic(n);else multicyclic(n,k);cerr<<"RESULT n="<<n<<" k="<<k<<" kernels="<<kernels<<" tested="<<tested<<" fallback="<<fallback<<" zeros="<<zeros<<" negative="<<negative<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";return (zeros||negative)?1:0;}
