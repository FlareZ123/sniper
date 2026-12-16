// Exhaustive one-zero-type projection, using induced packings.
#define main pack_main
#include "pack30.cpp"
#undef main
#include <sstream>
#include <tuple>
struct Profile{int id,c,t,k,d;array<int,3>m;array<int,10>S,N;array<int,6>hist{},cum{};array<array<int,6>,3>cap{};uint64_t spectrum=0,local=0,count=0,full=0;};
vector<Profile>profiles;array<array<int,3>,21>T;array<array<int,6>,100>seats;array<int64_t,6>B;array<array<vector<int>,100>,100>joint;ofstream survivors;uint64_t checked=0,candpacks=0,canonicalpacks=0;

bool check(U cov,Profile&p,const array<int,120>&h){array<int,3>fixed{},possible{};array<int,100>dom{};for(int v=0;v<100;v++){array<int,6>freq{};for(int s:seats[v])freq[h[s]]++;int d=(cov>>v&1)?7^(1<<p.c):1<<p.c;for(int c=0;c<3;c++)if(d&(1<<c)){for(int a=0;a<6;a++)if(freq[a]>p.cap[c][a]){d^=1<<c;break;}}if(!d)return false;dom[v]=d;for(int c=0;c<3;c++){fixed[c]+=d==(1<<c);possible[c]+=bool(d&(1<<c));}}p.local++;for(int c=0;c<3;c++)if(fixed[c]>p.m[c]||possible[c]<p.m[c])return false;p.count++;
 for(int s=0;s<120;s++){array<int,3>l{},u{};for(U x=view[s];x;x&=x-1){int d=dom[lo(x)];for(int c=0;c<3;c++){l[c]+=d==(1<<c);u[c]+=bool(d&(1<<c));}}bool ok=false;for(int t:p.S)if(T[t][p.c]==h[s]){bool a=true;for(int c=0;c<3;c++)a&=l[c]<=T[t][c]&&T[t][c]<=u[c];if(a){ok=true;break;}}if(!ok)return false;}p.full++;return true;}

#include <tuple>
struct Case {Profile p; array<array<int,6>,3> mand{}; uint64_t roots=0,search=0,spec=0,palette=0;};
vector<Case> cases;
uint64_t nodesD=0;
void init_cases(const char*path,int k){int a=0;for(int x=0;x<=5;x++)for(int y=0;y<=5-x;y++)T[a++]={x,y,5-x-y};ifstream f(path);int id=0;while(true){array<int,3>m;array<int,10>S,N;for(int&x:m)f>>x;if(!f)break;for(int&x:S)f>>x;for(int&x:N)f>>x;assert(f);tuple<int,int,int,int>best{999,999,0,0};for(int c=0;c<3;c++){int n=0,j=-1;for(int i=0;i<10;i++)if(!T[S[i]][c])n++,j=i;if(n==1){int d=100-5*N[j]-m[c];assert(d>=0);best=min(best,tuple{-N[j],d,c,j});}}auto[nn,d,c,j]=best;if(-nn==k){Case z;auto&p=z.p;p.id=id;p.c=c;p.t=j;p.k=k;p.d=d;p.m=m;p.S=S;p.N=N;for(int i=0;i<10;i++){int h=T[S[i]][c];p.hist[h]+=N[i];for(int u=0;u<3;u++)if(T[S[i]][u]){p.cap[u][h]++;if(T[S[i]][u]*N[i]==m[u])z.mand[u][h]++;}}for(int a=5;a>=0;a--)p.cum[a]=p.hist[a]+(a==5?0:p.cum[a+1]);cases.push_back(z);}id++;}for(int v=0;v<100;v++){int i=0;for(U x=rows[v];x;x&=x-1)seats[v][i++]=lo(x);assert(i==6);}}
// Exact local palette condition at completed scalar support.
bool finalcheck(U H,Case&z,const array<int,120>&h){auto&p=z.p;for(int v=0;v<100;v++){array<int,6>f{};for(int s:seats[v])f[h[s]]++;int d=(H>>v&1)?1<<p.c:7^(1<<p.c);bool ok=false;for(int c=0;c<3;c++)if(d>>c&1){bool b=true;for(int a=0;a<6;a++)if(f[a]>p.cap[c][a]||f[a]<z.mand[c][a])b=false;if(b)ok=true;}if(!ok)return false;}z.palette++;return check(((U(1)<<100)-1)^H,p,h);}
// Check necessary interval Hall constraints for each possible color of one view.
// A count interval is determined by remaining removable holes and deletion budget.
bool intervalok(int v,int c,U A,const array<int,120>&h,int r,const Case&z){if(c==z.p.c)A&=~(U(1)<<v);int n=pc(A);if(n<r)return false;array<int,6>L{},R{},low{},high{};for(int j=0;j<6;j++){int s=seats[v][j],a=pc(view[s]&A);L[j]=h[s]-min(r,a);R[j]=h[s]-max(0,r-(n-a));if(c!=z.p.c&&(A>>v&1))L[j]=min(L[j],h[s]-1),R[j]=min(R[j],h[s]-1);low[R[j]]++;high[L[j]]++;}int cnt=0,cap=0;for(int i=0;i<6;i++){cnt+=low[i];cap+=z.p.cap[c][i];if(cnt>cap)return false;}cnt=cap=0;for(int i=5;i>=0;i--){cnt+=high[i];cap+=z.p.cap[c][i];if(cnt>cap)return false;}for(int i=0;i<6;i++)if(z.mand[c][i]){int n=0;for(int j=0;j<6;j++)if(L[j]<=i&&i<=R[j])n++;if(n<z.mand[c][i])return false;}return true;}
void delsearch(U H,U A,array<int,120>h,array<int,6>D,int r,Case&z,U sel){z.search++;nodesD++;if(!r){for(int j=1;j<6;j++)assert(D[j]==0);z.spec++;if(finalcheck(H,z,h)){survivors<<z.p.id<<" "<<z.p.c<<" "<<z.p.t<<" ";for(int s:chosen)survivors<<s<<",";survivors<<" ";for(U x=H;x;x&=x-1)survivors<<lo(x)<<",";survivors<<"\n";}return;}if(pc(A)<r)return;
 // A deletion changes each incident seat from h to h-1 and uses one tail unit at h.
 for(U x=A;x;x&=x-1){int v=lo(x);array<int,6>cnt{};bool ok=true;for(int s:seats[v])if(++cnt[h[s]]>D[h[s]]){ok=false;break;}if(!ok)A&=~(U(1)<<v);}if(pc(A)<r)return;
 // When a retained view has no possible c-palette, it must be deleted.
 // When a deleted/non-c view has no possible alternative palette, reject or force retention.
 for(int v=0;v<100;v++){
   bool in=H>>v&1,free=A>>v&1;
   if(in){bool keep=intervalok(v,z.p.c,A,h,r,z);if(!keep){if(!free)return;auto hh=h;auto DD=D;for(int s:seats[v]){assert(hh[s]>0);if(--DD[hh[s]--]<0)return;}delsearch(H^(U(1)<<v),A^(U(1)<<v),hh,DD,r-1,z,sel);return;}}
   else {bool ok=false;for(int c=0;c<3;c++)if(c!=z.p.c&&intervalok(v,c,A,h,r,z))ok=true;if(!ok)return;}
 }
 // All remaining tail reductions must be reachable. For a required threshold,
 // every crossing uses at least one hole from the union of possible crossing seats.
 U best=A;int bn=pc(A);for(int j=1;j<6;j++)if(D[j]){int cnt=0;U u=0,small=0;int sz=101;for(int s=0;s<120;s++)if(h[s]>=j){U x=view[s]&A;int n=pc(x);if(min(r,n)>=h[s]-j+1){cnt++;u|=x;if(n<sz)sz=n,small=x;}}if(cnt<D[j])return;if(cnt==D[j])u=small;int n=pc(u);if(n<bn){best=u;bn=n;}}
 for(U x=best;x;x&=x-1){int v=lo(x);U b=U(1)<<v;auto hh=h;auto DD=D;bool ok=true;for(int s:seats[v]){if(--DD[hh[s]--]<0){ok=false;break;}}A&=~b;if(ok)delsearch(H^b,A,hh,DD,r-1,z,sel);}
}
int main(int argc,char**argv){if(argc<7){cerr<<"usage: induced_projection30 profiles.txt pack-size orbit-file lo hi survivors.txt\n";return 2;}setup();target=atoi(argv[2]);init_cases(argv[1],target);ifstream f(argv[3]);survivors.open(argv[6]);int l=atoi(argv[4]),r=atoi(argv[5]);int n=0;string line;while(getline(f,line)){int i=n++;if(i<l||i>=r)continue;istringstream ss(line);chosen.clear();U sel=0,cov=0;int s;while(ss>>s){chosen.push_back(s);assert(!(cov&view[s]));sel|=U(1)<<s;cov|=view[s];}assert((int)chosen.size()==target);U H=((U(1)<<100)-1)^cov,A=H;array<int,120>h{};array<int,6>C{};for(int s=0;s<120;s++){h[s]=pc(view[s]&H);if(!h[s])assert(sel>>s&1);if(h[s]==1)A&=~(view[s]&H);for(int j=1;j<=h[s];j++)C[j]++;}for(auto&z:cases){auto&p=z.p;int d=p.d;if(d>pc(A))continue;array<int,6>D{};bool ok=true;for(int j=1;j<6;j++)if((D[j]=C[j]-p.cum[j])<0)ok=false;if(!ok)continue;z.roots++;delsearch(H,A,h,D,d,z,sel);}}
 cout<<"k="<<target<<" orbits="<<n<<" range="<<l<<","<<r<<" cases="<<cases.size()<<" nodes="<<nodesD<<"\n";for(auto&z:cases)cout<<"profile="<<z.p.id<<" c="<<z.p.c<<" d="<<z.p.d<<" roots="<<z.roots<<" nodes="<<z.search<<" spectrum="<<z.spec<<" palette="<<z.palette<<" survivors="<<z.p.full<<"\n";}
