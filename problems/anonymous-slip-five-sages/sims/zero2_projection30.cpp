// Exact projection for a chosen histogram omitting a color, with <=2 zero types.
#define main pack_main
#include "pack30.cpp"
#undef main
#include <tuple>
#include <sstream>
#include <numeric>
struct Case {int id,gi,k,z,d,c,j,q=-1;array<int,3>m;array<int,10>S,N;array<int,6>hist{},cum{};array<array<int,6>,3>cap{},mand{};array<int,3>totalCap{};uint64_t root=0,pass=0,nodes=0,spec=0,palette=0,survivors=0;};
vector<Case> cases;array<array<int,3>,21>T;array<array<int,6>,100>seats;array<int,100>vgmask;U ALL=(U(1)<<100)-1;ofstream out;
uint64_t cutoff=0;bool stopped=false;
void init(const char*path,int k,int z,int wanted){int a=0;for(int x=0;x<=5;x++)for(int y=0;y<=5-x;y++)T[a++]={x,y,5-x-y};for(int v=0;v<100;v++){int i=0;for(U x=rows[v];x;x&=x-1)seats[v][i++]=lo(x);assert(i==6);for(int g:vg[v])vgmask[v]|=1<<g;}
 ifstream f(path);while(true){Case p;f>>p.id>>p.gi>>p.k>>p.z>>p.d>>p.c>>p.j;if(!f)break;for(int&x:p.m)f>>x;for(int&x:p.S)f>>x;for(int&x:p.N)f>>x;assert(f);if(p.k!=k||p.z!=z||(wanted>=0&&p.id!=wanted))continue;int zz=0;for(int i=0;i<10;i++){int h=T[p.S[i]][p.c];if(!h){zz++;if(i!=p.j)p.q=i;}p.hist[h]+=p.N[i];for(int c=0;c<3;c++)if(T[p.S[i]][c]){p.cap[c][h]++;p.totalCap[c]++;if(T[p.S[i]][c]*p.N[i]==p.m[c])p.mand[c][h]++;}}
 assert(zz==p.z&&p.N[p.j]==p.k&&!T[p.S[p.j]][p.c]&&p.d==100-5*p.k-p.m[p.c]);for(int a=5;a>=0;a--)p.cum[a]=p.hist[a]+(a==5?0:p.cum[a+1]);cases.push_back(p);}}
// Exact scalar intervals after a tentative color of v. The selected zero type
// is known at exactly the covered views and must not be used by other seats.
// Local matching of six intervals to available type slots, with mandatory slots.
// Intervals over 0..5 with capacity and mandatory constraints. For six seats,
// Hall on interval upper capacity and mandatory demand; matching test below.
bool intervalok(int v,int c,U H,U A,const array<int,120>&h,int r,const Case&p,U sel){bool in=H>>v&1,free=A>>v&1;int adj=0;if(c==p.c){if(!in)return false;A&=~(U(1)<<v);}else if(in){if(!free||r==0)return false;A&=~(U(1)<<v);r--;adj=1;}int n=pc(A);if(n<r)return false;array<int,6>L{},R{},low{},high{};int ix=0;int fixedSeat=-1;for(int j=0;j<6;j++){int s=seats[v][j];if(sel>>s&1){fixedSeat=j;if(c==p.c||!T[p.S[p.j]][c])return false;}int a=pc(view[s]&A),hh=h[s]-adj;L[j]=hh-min(r,a);R[j]=hh-max(0,r-(n-a));assert(0<=L[j]&&L[j]<=R[j]&&R[j]<=5);low[R[j]]++;high[L[j]]++;}
 // The selected type has no place at uncovered views; at covered views it is fixed.
 auto cap=p.cap[c];auto mand=p.mand[c];if(T[p.S[p.j]][c]){cap[0]--;if(T[p.S[p.j]][c]*p.N[p.j]==p.m[c]){if(fixedSeat<0)return false;mand[0]--;}}
 if(fixedSeat>=0){assert(L[fixedSeat]==0&&R[fixedSeat]==0);low[0]--;high[0]--;}
 int cnt=0,cp=0;for(int i=0;i<6;i++){cnt+=low[i];cp+=cap[i];if(cnt>cp)return false;}cnt=cp=0;for(int i=5;i>=0;i--){cnt+=high[i];cp+=cap[i];if(cnt>cp)return false;}
 // All contiguous intervals: exact upper-capacity Hall for interval domains.
 for(int l=1;l<5;l++){int cc=0;for(int u=l;u<5;u++){cc+=cap[u];int x=0;for(int j=0;j<6;j++)if(j!=fixedSeat&&L[j]>=l&&R[j]<=u)x++;if(x>cc)return false;}}
 for(int i=0;i<6;i++)if(mand[i]){int x=0;for(int j=0;j<6;j++)if(j!=fixedSeat&&L[j]<=i&&i<=R[j])x++;if(x<mand[i])return false;}
 // Mandatory slots across several scalar counts: a bipartite matching on
 // mandatory slots vs seat intervals is necessary. For interval counts <=6,
 // test each subset of mandatory bins by Hall (actual slot neighborhoods).
 int mb=0;for(int i=0;i<6;i++)if(mand[i])mb|=1<<i;
 for(int sub=mb;sub;sub=(sub-1)&mb){int req=0,poss=0;for(int i=0;i<6;i++)if(sub>>i&1)req+=mand[i];for(int j=0;j<6;j++)if(j!=fixedSeat&&(sub&(((1<<(R[j]+1))-1)^((1<<L[j])-1))))poss++;if(req>poss)return false;}
 return true;}
// Global spectrum/packing necessary constraints on possible final seat counts.
bool bounds(U H,U A,const array<int,120>&h,const array<int,6>&D,int r,const Case&p,U sel,U extra,U ecov){int n=pc(A),need=p.q<0?0:p.N[p.q]-pc(extra);if(n<r||need<0||need>r)return false;
 array<int,6>cnt{},lower{},upper{};U candQ=0,qcov=0;array<U,6>canviews{};
 for(int s=0;s<120;s++){int a=pc(view[s]&A);int l=h[s]-min(r,a),u=h[s]-max(0,r-(n-a));if(sel>>s&1){assert(l==0&&u==0);continue;}if(extra>>s&1){assert(l==0&&u==0);continue;}
 // Additional zero seats must be disjoint from all already forced extras.
 if(l==0&&p.q>=0&&!(view[s]&ecov)){candQ|=U(1)<<s;qcov|=view[s];cnt[h[s]]++;}else l=max(1,l);if(l>u)return false;
 for(int j=1;j<=5;j++)if(l<=j&&j<=u)canviews[j]|=view[s];
 }
 if(pc(candQ)<need)return false;int mincost=0,z=need;for(int j=1;j<=5;j++){int t=min(z,cnt[j]);mincost+=j*t;z-=t;}if(z||mincost>r)return false;
 for(U g:groups)if(pc(qcov&g)<need)return false;
 // Every type at positive scalar count is itself a packing, requiring N_t
 // distinct views of each of the seven size-20 groups among eligible seats.
 for(int i=0;i<10;i++){int a=T[p.S[i]][p.c];if(!a)continue;for(U g:groups)if(pc(canviews[a]&g)<p.N[i])return false;}
 return true;}
// Add a deletion exactly, checking the tail budget and induced extra packing.
bool removeone(int v,U& H,U& A,array<int,120>&h,array<int,6>&D,U& extra,U& ecov,const Case&p){U b=U(1)<<v;assert((H&A)&b);H^=b;A^=b;for(int s:seats[v]){assert(h[s]>0);if(--D[h[s]--]<0)return false;if(!h[s]){if(p.q<0||pc(extra)>=p.N[p.q]||(view[s]&ecov))return false;extra|=U(1)<<s;ecov|=view[s];}}return true;}
// Exact local type matching using all known scalar counts, plus class-size and
// per-type view coverage. Only called for completed scalar spectra.
bool finalcheck(U H,const array<int,120>&h,const Case&p,U sel,U extra){array<int,100>vm{};array<int,120>sm{};array<int,3>fixed{},poss{};for(int s=0;s<120;s++){if(sel>>s&1)sm[s]=1<<p.j;else if(extra>>s&1){assert(p.q>=0);sm[s]=1<<p.q;}else for(int i=0;i<10;i++)if(i!=p.j&&i!=p.q&&T[p.S[i]][p.c]==h[s])sm[s]|=1<<i;if(!sm[s])return false;}
 for(int v=0;v<100;v++){if(H>>v&1)vm[v]=1<<p.c;else vm[v]=7^(1<<p.c);}
 bool change=true;while(change){change=false;
 for(int s=0;s<120;s++){array<int,3>l{},u{};for(U x=view[s];x;x&=x-1){int m=vm[lo(x)];for(int c=0;c<3;c++){l[c]+=m==(1<<c);u[c]+=bool(m&(1<<c));}}int old=sm[s],newm=old;for(int i=0;i<10;i++)if(old>>i&1){auto t=T[p.S[i]];for(int c=0;c<3;c++)if(t[c]<l[c]||t[c]>u[c]){newm^=1<<i;break;}}if(!newm)return false;if(newm!=old)change=true,sm[s]=newm;}
 for(int v=0;v<100;v++){int newm=0;array<int,6>support{};for(int c=0;c<3;c++)if(vm[v]>>c&1){int allowed=0,mandatory=0;for(int i=0;i<10;i++)if(T[p.S[i]][c]){allowed|=1<<i;if(T[p.S[i]][c]*p.N[i]==p.m[c])mandatory|=1<<i;}array<int,6>d{};bool ok=true;for(int j=0;j<6;j++){d[j]=sm[seats[v][j]]&allowed;if(!d[j])ok=false;}if(!ok)continue;
 // Enumerate all injective assignments of six incident types. At most 10P6.
 // Use a subset DP for feasibility, and union all extendable domain values.
 array<int,6>order{0,1,2,3,4,5};sort(order.begin(),order.end(),[&](int a,int b){return pc(d[a])<pc(d[b]);});array<int,6>as{};array<int,6>sup{};bool any=false;auto dfs=[&](auto&&self,int j,int used)->void{if(pc(mandatory&~used)>6-j)return;if(j==6){if((used&mandatory)!=mandatory)return;any=true;for(int k=0;k<6;k++)sup[order[k]]|=as[k];return;}for(int x=d[order[j]]&~used;x;x&=x-1){int b=x&-x;as[j]=b;self(self,j+1,used|b);}};dfs(dfs,0,0);if(any){newm|=1<<c;for(int j=0;j<6;j++)support[j]|=sup[j];}}
 if(!newm)return false;if(newm!=vm[v])change=true,vm[v]=newm;for(int j=0;j<6;j++){int s=seats[v][j],nm=sm[s]&support[j];if(!nm)return false;if(nm!=sm[s])change=true,sm[s]=nm;}}
 fixed.fill(0);poss.fill(0);for(int v=0;v<100;v++)for(int c=0;c<3;c++){fixed[c]+=vm[v]==(1<<c);poss[c]+=bool(vm[v]&(1<<c));}for(int c=0;c<3;c++){if(fixed[c]>p.m[c]||poss[c]<p.m[c])return false;for(int v=0;v<100;v++)if((vm[v]>>c&1)&&vm[v]!=(1<<c)){int m=vm[v];if(fixed[c]==p.m[c])vm[v]&=~(1<<c);else if(poss[c]==p.m[c])vm[v]=1<<c;if(vm[v]!=m)change=true;}}
 for(int i=0;i<10;i++){int fixed=0,poss=0;U cov=0;for(int s=0;s<120;s++)if(sm[s]>>i&1){poss++;cov|=view[s];fixed+=sm[s]==(1<<i);}if(fixed>p.N[i]||poss<p.N[i])return false;for(U g:groups)if(pc(cov&g)<p.N[i])return false;for(int s=0;s<120;s++)if((sm[s]>>i&1)&&sm[s]!=(1<<i)){int m=sm[s];if(fixed==p.N[i])sm[s]&=~(1<<i);else if(poss==p.N[i])sm[s]=1<<i;if(sm[s]!=m)change=true;}}
 }
 return true;}
void search(U H,U A,array<int,120>h,array<int,6>D,int r,Case&p,U sel,U extra,U ecov){if(stopped)return;if(cutoff&&p.nodes>=cutoff){stopped=true;return;}p.nodes++;if(!r){for(int j=1;j<6;j++)assert(D[j]==0);assert(pc(extra)==(p.q<0?0:p.N[p.q]));p.spec++;for(int v=0;v<100;v++){int mask=(H>>v&1)?1<<p.c:7^(1<<p.c);bool ok=false;for(int c=0;c<3;c++)if((mask>>c&1)&&intervalok(v,c,H,0,h,0,p,sel)){ok=true;break;}if(!ok)return;}p.palette++;if(finalcheck(H,h,p,sel,extra)){p.survivors++;out<<p.id<<" "<<p.c<<" "<<p.j<<" ";for(int s:chosen)out<<s<<",";out<<" ";for(U x=H;x;x&=x-1)out<<lo(x)<<",";out<<"\n";out.flush();}return;}
 if(pc(A)<r)return;
 // Monotone exclusions: immediate tail budget or new extra conflict.
 for(U x=A;x;x&=x-1){int v=lo(x);array<int,6>cnt{};bool ok=true;U newcov=ecov;int nz=pc(extra);for(int s:seats[v]){if(++cnt[h[s]]>D[h[s]]){ok=false;break;}if(h[s]==1){if(p.q<0||++nz>p.N[p.q]||(newcov&view[s])){ok=false;break;}newcov|=view[s];}}if(!ok)A&=~(U(1)<<v);}if(!bounds(H,A,h,D,r,p,sel,extra,ecov))return;
 // Full two-way palette test for each view: tentative c retention or deletion.
 // If no non-c color possible then retain; if no c possible then delete.
 for(int v=0;v<100;v++){
   bool in=H>>v&1,free=A>>v&1;bool keep=in&&intervalok(v,p.c,H,A,h,r,p,sel);bool del=false;if(!in||free)for(int c=0;c<3;c++)if(c!=p.c&&intervalok(v,c,H,A,h,r,p,sel)){del=true;break;}
   if(!keep&&!del)return;if(in&&free){if(!keep){if(!removeone(v,H,A,h,D,extra,ecov,p))return;search(H,A,h,D,r-1,p,sel,extra,ecov);return;}if(!del)A&=~(U(1)<<v);}
 }
 if(!bounds(H,A,h,D,r,p,sel,extra,ecov))return;
 // Each tail threshold must have sufficient seats that can cross it; choose
 // a union of their possible deletions, or a single seat if all must cross.
 U best=A;int bn=pc(A);for(int j=1;j<6;j++)if(D[j]){int cnt=0;U u=0,small=0;int sz=101;for(int s=0;s<120;s++)if(h[s]>=j){U x=view[s]&A;int n=pc(x);if(min(r,n)>=h[s]-j+1){if(j==1&&(p.q<0||(view[s]&ecov)))continue;cnt++;u|=x;if(n<sz)sz=n,small=x;}}if(cnt<D[j])return;if(cnt==D[j])u=small;int n=pc(u);if(n<bn){best=u;bn=n;}}
 // Q packing covers need new views in each own-label/endpoint group. When
 // the union of possible such views is tight, every one must be covered.
 int need=p.q<0?0:p.N[p.q]-pc(extra);if(need){U cand=0,cv=0;for(int s=0;s<120;s++)if(h[s]&&h[s]<=r&&!(view[s]&ecov)&&!(view[s]&H&~A)){cand|=U(1)<<s;cv|=view[s];}for(U g:groups)if(pc(cv&g)==need)for(U x=cv&g;x;x&=x-1){U u=0;for(U y=rows[lo(x)]&cand;y;y&=y-1)u|=view[lo(y)]&A;int n=pc(u);if(n<bn)best=u,bn=n;}}
 for(U x=best;x;x&=x-1){int v=lo(x);U HH=H,AA=A,ee=extra,cc=ecov;auto hh=h;auto DD=D;bool ok=removeone(v,HH,AA,hh,DD,ee,cc,p);A&=~(U(1)<<v);if(ok)search(HH,AA,hh,DD,r-1,p,sel,ee,cc);if(stopped)return;}
}
int main(int argc,char**argv){if(argc<8){cerr<<"usage: zero2 selected.txt k z orbit-file lo hi survivors [profile=-1] [nodecap=0]\n";return 2;}setup();int k=atoi(argv[2]),z=atoi(argv[3]),wanted=argc>8?atoi(argv[8]):-1;if(argc>9)cutoff=atoll(argv[9]);init(argv[1],k,z,wanted);ifstream f(argv[4]);out.open(argv[7]);int l=atoi(argv[5]),rr=atoi(argv[6]),i=0;string line;while(getline(f,line)){int ii=i++;if(ii<l||ii>=rr)continue;if(stopped)break;istringstream ss(line);chosen.clear();U sel=0,cov=0;int s;while(ss>>s){assert(0<=s&&s<120&&!(cov&view[s]));chosen.push_back(s);sel|=U(1)<<s;cov|=view[s];}assert((int)chosen.size()==k);U H=ALL^cov,extra=0,ecov=0;array<int,120>h{};array<int,6>C{};for(int s=0;s<120;s++){h[s]=pc(view[s]&H);if(!h[s]&&!(sel>>s&1)){assert(z==2&&!(view[s]&ecov));extra|=U(1)<<s;ecov|=view[s];}for(int j=1;j<=h[s];j++)C[j]++;}
 for(auto&p:cases){p.root++;array<int,6>D{};bool ok=true;for(int j=1;j<6;j++)if((D[j]=C[j]-p.cum[j])<0)ok=false;if(!ok)continue;if(pc(extra)>(p.q<0?0:p.N[p.q])||D[1]>p.d)continue;p.pass++;search(H,H,h,D,p.d,p,sel,extra,ecov);if(stopped)break;}}
 cout<<"k="<<k<<" z="<<z<<" file_lines="<<i<<" range="<<l<<","<<rr<<" cases="<<cases.size()<<" complete="<<(!stopped)<<"\n";for(auto&p:cases)cout<<"profile="<<p.id<<" c="<<p.c<<" d="<<p.d<<" roots="<<p.root<<" pass="<<p.pass<<" nodes="<<p.nodes<<" spectrum="<<p.spec<<" palette="<<p.palette<<" survivors="<<p.survivors<<"\n";
 return stopped?3:0;}
