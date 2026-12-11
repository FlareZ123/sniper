// Unrestricted necessary conditions for a large nonmonochromatic histogram class.
#define main pack_main
#include "pack30.cpp"
#undef main
#include <sstream>
#include <numeric>
struct Stat{uint64_t total=0,local=0,arith=0,dp=0;};
array<array<Stat,26>,3> stats;array<int,120>h;array<array<int,6>,100>freq;array<int,6>spec;array<array<int,6>,6> lower,upper;array<U,6> canC,canN,canAll;array<array<U,6>,6> mustC,mustN,mustAll;U C,sel,H;int k,a,d,m,orbit;ofstream out;
// A scalar class j permits other-color coordinate x=0..5-j. If v is
// color c, all are possible. If v is color b then x>=1; otherwise x<=4-j.
// The selected zero type x=a cannot occur outside C. At v in C it is fixed.
int palette(int v,int j,int b){int maxx=5-j,mask=(1<<(maxx+1))-1;if(b==1)mask&=~1;if(b==2)mask&=~(1<<maxx);if(j==0&&!(C>>v&1))mask&=~(1<<a);return mask;}
int ceildiv(int x,int y){return (x+y-1)/y;}
// All integer hist multiplicities must obey scalar totals, lower bounds from
// mandatory local type coverage, packing-group upper bounds and color moments.
bool arithmetic(int mb){int md=100-m-mb;array<array<int,6>,6>L=lower,R=upper;for(int j=0;j<=5;j++)for(int x=0;x<=5-j;x++){int y=5-j-x,cap=20;if(j)cap=min(cap,m/j);if(x)cap=min(cap,mb/x);if(y)cap=min(cap,md/y);if(j==5||x==5||y==5)cap=min(cap,12);R[j][x]=min(R[j][x],cap);if(L[j][x]>R[j][x])return false;}
 int mn=0,mx=0;for(int j=0;j<=5;j++){int rem=spec[j];for(int x=0;x<=5-j;x++){rem-=L[j][x];mn+=x*L[j][x];mx+=x*L[j][x];}if(rem<0)return false;int r=rem;for(int x=0;x<=5-j;x++){int n=min(r,R[j][x]-L[j][x]);r-=n;mn+=n*x;}if(r)return false;r=rem;for(int x=5-j;x>=0;x--){int n=min(r,R[j][x]-L[j][x]);r-=n;mx+=n*x;}assert(!r);}if(6*mb<mn||6*mb>mx)return false;
 // Exact reachability of the second color moment, bounded by 600.
 // Each scalar group uses independently a bounded vector with fixed total.
 array<bool,601>dp{};dp[0]=true;for(int j=0;j<=5;j++){array<array<bool,601>,121> q{},next{};q[0][0]=true;int old=0;for(int x=0;x<=5-j;x++){for(auto&z:next)z.fill(false);for(int n=0;n<=min(old,spec[j]);n++)for(int v=0;v<=n*5;v++)if(q[n][v])for(int z=L[j][x];z<=R[j][x]&&n+z<=spec[j];z++)next[n+z][v+x*z]=true;q.swap(next);old+=R[j][x];}array<bool,601> dd{};for(int v=0;v<=600;v++)if(dp[v])for(int w=0;w<=spec[j]*5&&v+w<=600;w++)if(q[spec[j]][w])dd[v+w]=true;dp=dd;}return dp[6*mb];}
void test(U support){H=support;m=pc(H);d=100-5*k-m;for(auto&r:freq)r.fill(0);spec.fill(0);for(int s=0;s<120;s++){h[s]=pc(view[s]&H);spec[h[s]]++;for(U x=view[s];x;x&=x-1)freq[lo(x)][h[s]]++;}for(a=1;a<=2;a++){auto&st=stats[a][m];st.total++;bool ok=true;for(int j=0;j<6;j++){canC[j]=canN[j]=canAll[j]=0;for(int x=0;x<6;x++)mustC[j][x]=mustN[j][x]=mustAll[j][x]=0;}
 for(int v=0;v<100&&ok;v++){int poss=H>>v&1?1:6;for(int b=0;b<3;b++)if(poss>>b&1)for(int j=0;j<6;j++)if(freq[v][j]>pc(palette(v,j,b))){poss&=~(1<<b);break;}if(!poss){ok=false;break;}U bit=U(1)<<v;for(int j=0;j<6;j++)if(freq[v][j]){canAll[j]|=bit;if(H>>v&1)canC[j]|=bit;else canN[j]|=bit;int must=63;for(int b=0;b<3;b++)if(poss>>b&1){int mask=palette(v,j,b);must&=freq[v][j]==pc(mask)?mask:0;}for(int x=0;x<=5-j;x++)if(must>>x&1){mustAll[j][x]|=bit;if(H>>v&1)mustC[j][x]|=bit;else mustN[j][x]|=bit;}}}if(!ok)continue;st.local++;
 // For every type, mandatory views give multiplicity lower bounds; possible
 // views give upper bounds, including exactly one view in each of 7 groups.
 for(int j=0;j<=5;j++)for(int x=0;x<=5-j;x++){int l=ceildiv(pc(mustAll[j][x]),5),u=min(20,pc(canAll[j])/5);if(j){l=max(l,ceildiv(pc(mustC[j][x]),j));u=min(u,pc(canC[j])/j);}if(j<5){l=max(l,ceildiv(pc(mustN[j][x]),5-j));u=min(u,pc(canN[j])/(5-j));}for(U g:groups){l=max(l,pc(mustAll[j][x]&g));u=min(u,pc(canAll[j]&g));}lower[j][x]=l;upper[j][x]=u;}
 lower[0][a]=upper[0][a]=k;
 // No other zero type may use a seat in the selected packing. Recompute
 // their possible union from zero seats outside P.
 U other=0;for(int s=0;s<120;s++)if(!h[s]&&!(sel>>s&1))other|=view[s];for(int x=0;x<=5;x++)if(x!=a){upper[0][x]=min(upper[0][x],pc(other)/5);for(U g:groups)upper[0][x]=min(upper[0][x],pc(other&g));}
 for(int mb=a*k;mb<=a*k+d;mb++){if(!arithmetic(mb))continue;st.arith++;out<<orbit<<' '<<k<<' '<<a<<' '<<m<<' '<<mb<<' ';for(int s:chosen)out<<s<<',';out<<' ';for(U x=H;x;x&=x-1)out<<lo(x)<<',';out<<'\n';}
 }}
void subs(U left,U sup,int minm,int maxm){int n=pc(sup),r=pc(left);if(n>maxm||n+r<minm)return;if(!left){test(sup);return;}U b=left&-left;subs(left^b,sup|b,minm,maxm);subs(left^b,sup,minm,maxm);}
int main(int argc,char**argv){setup();if(argc<7)return 2;k=atoi(argv[1]);ifstream f(argv[2]);int minm=atoi(argv[3]),maxm=100-5*k,loi=atoi(argv[4]),hii=atoi(argv[5]);out.open(argv[6]);string line;orbit=0;while(getline(f,line)){int i=orbit++;if(i<loi||i>=hii)continue;istringstream ss(line);chosen.clear();sel=C=0;int s;while(ss>>s){assert(!(C&view[s]));C|=view[s];sel|=U(1)<<s;chosen.push_back(s);}assert(pc(sel)==k);subs(((U(1)<<100)-1)^C,0,minm,maxm);if(i%100==0){cerr<<"orbit "<<i<<"\n";cerr.flush();}}
 cout<<"k="<<k<<" lines="<<orbit<<" range="<<loi<<","<<hii<<"\n";for(int a=1;a<=2;a++)for(int m=minm;m<=maxm;m++){auto&s=stats[a][m];cout<<a<<' '<<m<<" total="<<s.total<<" local="<<s.local<<" arithmetic="<<s.arith<<"\n";}}
