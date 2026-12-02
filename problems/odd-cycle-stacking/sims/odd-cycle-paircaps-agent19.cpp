#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <climits>
#include <vector>
using namespace std; using ll=long long; constexpr int MAXN=25;
struct Box {array<int,MAXN> l{},u{};};
int N,n,T;ll S;
long long nodes=0,propFail=0,affPass=0,exactPass=0,exactFail=0,stackCorner=0;
ll F(ll s){return s<=1?2*s-3:s/2-(s%2);}
ll G(ll s){return s<=1?2*s-3:s/2-1;}
ll H(ll s){return s<=1?2*s-3:s/2;}
ll f2(ll s){return min(4*s-6,s-3);}
ll score(array<int,MAXN> const& c,int r,int a,ll x=0,ll y=0){int b=N-1-a;ll p=0,q=0;bool ap=x+y>0,aq=ap;for(int d=a;d>=1;d--){ll v=c[(r+d)%N]+(d==a?y-2*x:0);ap|=v>0;if(ap)p=F(v+p);}for(int d=b;d>=1;d--){ll v=c[(r+N-d)%N]+(d==b?x-2*y:0);aq|=v>0;if(aq)q=F(v+q);}return c[r]+p+q+(a==0?y-2*x:0)+(b==0?x-2*y:0);}
bool exact(array<int,MAXN> const& c,int M){for(int r=0;r<N;r++)if(score(c,r,n)>0)return true;for(int r=0;r<N;r++)for(int a=0;a<N;a++)if(a!=n&&score(c,r,a)>0)return true;for(int x=0;x<M;x++)for(int y=0;y<min(3,M-x);y++)if(x+y)for(int r=0;r<N;r++)for(int a=0;a<N;a++)if(score(c,r,a,x,y)>0||score(c,r,a,y,x)>0)return true;return false;}
ll armlo(Box const& b,int r,int dir,int d){ll lo=0,hi=0;bool maybe=false,sure=false;for(int i=d;i>=1;i--){int v=(r+dir*i+N)%N;maybe|=b.u[v]>0;sure|=b.l[v]>0;if(!maybe)continue;ll L=lo+b.l[v],U=hi+b.u[v];lo=L==U?F(L):G(L);hi=L==U?F(U):H(U);if(!sure)lo=min(0LL,lo),hi=max(0LL,hi);}return lo;}
struct Aff {array<ll,MAXN> w{}; ll c=0;};
// Compute a dyadic affine lower bound for one forced-active branch.
Aff armaff(Box const& b,int r,int dir,int d){Aff a;ll lo=0,hi=0;bool maybe=false,sure=false;int used=0;for(int i=d;i>=1;i--){int v=(r+dir*i+N)%N;maybe|=b.u[v]>0;sure|=b.l[v]>0;if(!maybe)continue;ll L=lo+b.l[v],U=hi+b.u[v];assert(L<=U); // actual input, including zero on inactive branch
 // slope in quarter units, nearest chord; intercept in quarter units
 ll A=(L==U ? (L<=1?8:2) : (2*(f2(U)-f2(L))+(U-L)/2)/(U-L));A=max(2LL,min(8LL,A));
 ll B=LLONG_MAX;auto check=[&](ll s){if(s>=L&&s<=U)B=min(B,4*F(s)-A*s);};check(L);check(U);check(U-1);assert(B<LLONG_MAX);
 // all existing coeffs divisible by 4, since used < total path length
 for(int j=0;j<N;j++){assert(a.w[j]%4==0);a.w[j]=a.w[j]/4*A;}
 assert(a.c%4==0);a.c=a.c/4*A+B*(S/4);a.w[v]+=A*(S/4);
 lo=L==U?F(L):G(L);hi=L==U?F(U):H(U);if(!sure)lo=min(0LL,lo),hi=max(0LL,hi);used++;
 }
 return a;}
ll affmin(Box const& b,Aff const& a,int suml){ll z=a.c;array<pair<ll,int>,MAXN> w;for(int j=0;j<N;j++){z+=a.w[j]*b.l[j];w[j]={a.w[j],j};}sort(w.begin(),w.begin()+N);int rem=T-suml;for(int i=0;i<N&&rem>0;i++){int j=w[i].second;int x=min(rem,b.u[j]-b.l[j]);z+=x*w[i].first;rem-=x;}assert(rem==0);return z;}
bool affine(Box const& b,int suml,int r,int a){Aff p=armaff(b,r,1,a),q=armaff(b,r,-1,N-1-a);for(int j=0;j<N;j++)p.w[j]+=q.w[j];p.c+=q.c;p.w[r]+=S;return affmin(b,p,suml)>0;}
// Inverse of monotone integer lower envelope: least s with G(s)>=z.
ll invG(ll z){return z<=-1?(z+3>=0?(z+4)/2:(z+3)/2):2*(z+1);}
// Every possible positive pile at depth i activates all nearer arm vertices.
// A backwards lower suffix pass and a forward inverse pass cap all piles at once.
bool caparm(Box& b,int r,int dir,int d,ll opposite,bool& changed){
 ll suff[MAXN+1]={},hi=0;bool maybe=false,sure=false;
 for(int i=d;i>=1;i--){int v=(r+dir*i+N)%N;maybe|=b.u[v]>0;sure|=b.l[v]>0;if(!maybe)continue;ll L=b.l[v]+suff[i+1],U=b.u[v]+hi;suff[i]=L==U?F(L):G(L);hi=L==U?F(U):H(U);if(!sure)suff[i]=min(0LL,suff[i]),hi=max(0LL,hi);}
 ll z=1-b.l[r]-opposite;
 for(int i=1;i<=d;i++){int v=(r+dir*i+N)%N;ll need=invG(z);ll cap=max(0LL,need-suff[i+1]-1);
  if(cap<b.l[v])return false;if(cap<b.u[v]){b.u[v]=cap;changed=true;}
  z=need-b.l[v];
 }
 return true;
}
bool paircaps(Box& b,int r,int a,bool& changed){ll p=armlo(b,r,1,a),q=armlo(b,r,-1,N-1-a);return caparm(b,r,1,a,q,changed)&&caparm(b,r,-1,N-1-a,p,changed);}
bool dfs(Box b,int depth){nodes++;if(nodes%1000000==0)cerr<<"nodes "<<nodes<<" depth "<<depth<<" prop "<<propFail<<" aff "<<affPass<<" exact "<<exactPass<<" corner "<<stackCorner<<"\n";
 for(int it=0;it<10;it++){
  bool changed=false;int sl=accumulate(b.l.begin(),b.l.begin()+N,0),su=accumulate(b.u.begin(),b.u.begin()+N,0);if(sl>T||su<T){propFail++;return true;}
  for(int j=0;j<N;j++){int l=max(b.l[j],T-su+b.u[j]),u=min(b.u[j],T-sl+b.l[j]);if(j)u=min(u,b.u[0]);else for(int k=1;k<N;k++)l=max(l,b.l[k]);if(j==1)l=max(l,b.l[N-1]);if(j==N-1)u=min(u,b.u[1]);if(l>u){propFail++;return true;}changed|=l>b.l[j]||u<b.u[j];b.l[j]=l;b.u[j]=u;}
  // Necessary root pile caps from a balanced path. Also try neighbouring cuts.
  for(int r=0;r<N;r++){ll m=armlo(b,r,1,n)+armlo(b,r,-1,n); // root score >= c_r+m
   if(b.u[r]>-m){for(int a=max(0,n-2);a<=min(N-1,n+2);a++){if(a==n)continue;m=max(m,armlo(b,r,1,a)+armlo(b,r,-1,N-1-a));}ll u=min<ll>(b.u[r],-m);if(u<b.l[r]){propFail++;return true;}changed|=u<b.u[r];b.u[r]=u;}}
  // Strong pairwise caps from the largest pile and any other sufficiently large lower pile.
  for(int r=0;r<N;r++)if(r==0||b.l[r]>=T/8){for(int a=0;a<N;a++){if(!paircaps(b,r,a,changed)){propFail++;return true;}}}
  if(!changed)break;
 }
 int sl=accumulate(b.l.begin(),b.l.begin()+N,0),su=accumulate(b.u.begin(),b.u.begin()+N,0);if(sl>T||su<T){propFail++;return true;}
 if(sl==T||su==T){auto c=sl==T?b.l:b.u;if(c[0]<*max_element(c.begin()+1,c.begin()+N)||c[1]<c[N-1]){propFail++;return true;}if(exact(c,T)){exactPass++;return true;}exactFail++;cout<<"COUNTEREXAMPLE:";for(int i=0;i<N;i++)cout<<" "<<c[i];cout<<endl;return false;}
 // Affine lower bound using exact dyadic slopes and the total mass constraint.
 // Try the roots with largest minimum pile first.
 array<int,MAXN> ids; iota(ids.begin(),ids.begin()+N,0);sort(ids.begin(),ids.begin()+N,[&](int i,int j){return b.l[i]>b.l[j];});
 for(int ii=0;ii<N;ii++){int r=ids[ii];if(affine(b,sl,r,n)){affPass++;return true;}}
 // Branch: resolve possible support of the furthest vertices first if lower pile is zero.
 int v=-1,quality=-1;for(int j=0;j<N;j++)if(b.u[j]>b.l[j]){int dist=min(j,N-j);int q=(b.l[j]==0?1000+dist*40:0)+(b.u[j]-b.l[j]);if(j==0)q+=200;if(q>quality){quality=q;v=j;}}
 assert(v>=0);int mid=b.l[v]==0?0:(b.l[v]+b.u[v])/2;
 Box x=b;x.u[v]=mid;if(!dfs(x,depth+1))return false;b.l[v]=mid+1;return dfs(b,depth+1);
}
int main(int argc,char**argv){n=atoi(argv[1]);N=2*n+1;assert(N<=MAXN&&N<=19);T=5*(1<<n)/2-3;if(argc>2)T=atoi(argv[2]);S=1LL<<(2*(N-1));Box b;for(int j=0;j<N;j++)b.u[j]=T;b.l[0]=(T+N-1)/N;if(argc>4){b.l[0]=atoi(argv[3]);b.u[0]=atoi(argv[4]);}bool pass=dfs(b,0);cout<<"n "<<n<<" T "<<T<<" pass "<<pass<<" nodes "<<nodes<<" prop "<<propFail<<" affine "<<affPass<<" exact "<<exactPass<<" fail "<<exactFail<<endl;return !pass;}
