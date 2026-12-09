#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <sstream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t; using Z=__int128_t;
constexpr I Q=16384,W=1LL<<40,T=1LL<<20;
using V=array<int,5>;
struct Rat {I n,d; Rat(I a=0,I b=1):n(a),d(b){assert(a>=0&&b>0);I g=gcd(a,b);n/=g;d/=g;}};
bool lessr(Rat a,Rat b){return Z(a.n)*b.d<Z(b.n)*a.d;}
Rat minr(Rat a,Rat b){return lessr(a,b)?a:b;}
I ceildiv(Z a,Z b){assert(a>=0&&b>0);Z c=(a+b-1)/b;assert(c<=INT64_MAX);return I(c);}
Rat mix(Rat a,Rat b,I j,I k){Z n=Z(k-j)*a.n*b.d+Z(j)*b.n*a.d, d=Z(k)*a.d*b.d;assert(n<=INT64_MAX&&d<=INT64_MAX);return Rat(I(n),I(d));}
I uncap(int j){return I(j+1)*(j+2)*(j+3)*(j+4)/24;}
bool mondiv(const V& g,const V& x){for(int i=0;i<5;i++)if(g[i]>x[i])return false;return true;}
struct Box{V lo,hi;};
vector<Box> cut(vector<Box> b,const V&g,bool rev){vector<Box> out;for(auto u:b){if(!mondiv(g,u.hi)){out.push_back(u);continue;}for(int k=0;k<5;k++){int i=rev?4-k:k;if(u.lo[i]<g[i]){auto v=u;v.hi[i]=g[i]-1;out.push_back(v);u.lo[i]=g[i];}}}return out;}
vector<I> counts(Box b,int D){vector<I> p(D+1);int s=accumulate(b.lo.begin(),b.lo.end(),0);if(s>D)return p;p[s]=1;for(int i=0;i<5;i++){vector<I> q(D+1);I w=0;int width=b.hi[i]-b.lo[i];for(int j=0;j<=D;j++){w+=p[j];if(j>width)w-=p[j-width-1];q[j]=w;}p.swap(q);}return p;}
vector<Rat> boxcaps(vector<V> g,int D){vector<Rat> r(D+1);for(int j=1;j<=D;j++)r[j]=Rat(j+4,j);for(bool rev:{false,true}){Box b{};b.hi.fill(D);vector<Box> bs{b};for(auto a:g){bs=cut(move(bs),a,rev);vector<vector<I>> C;for(auto v:bs)C.push_back(counts(v,D));for(int j=1;j<=D;j++){Rat mx;bool bad=false;for(auto &p:C){if(!p[j-1]){if(p[j])bad=true;}else{Rat t(p[j],p[j-1]);if(lessr(mx,t))mx=t;}}if(!bad)r[j]=minr(r[j],mx);}}}for(int j=2;j<=D;j++)r[j]=minr(r[j],r[j-1]);return r;}
uint32_t key(const V& x){uint32_t k=0;for(int i=0;i<5;i++){assert(x[i]<64);k|=uint32_t(x[i])<<(6*i);}return k;}
vector<uint32_t> level(const vector<V>& gs,int j){vector<uint32_t> a;V x{};auto rec=[&](auto&&self,int i,int left)->void{if(i==4){x[i]=left;for(auto g:gs)if(mondiv(g,x))return;a.push_back(key(x));return;}for(x[i]=0;x[i]<=left;x[i]++)self(self,i+1,left-x[i]);};rec(rec,0,j);return a;}
struct Flow{struct E{int to,rev;I cap;};vector<vector<E>> g;vector<int>d,it;Flow(int n):g(n),d(n),it(n){}void add(int a,int b,I c){g[a].push_back({b,(int)g[b].size(),c});g[b].push_back({a,(int)g[a].size()-1,0});}bool bfs(int s,int t){fill(d.begin(),d.end(),-1);queue<int>q;q.push(s);d[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto e:g[u])if(e.cap&&d[e.to]<0){d[e.to]=d[u]+1;q.push(e.to);}}return d[t]>=0;}I dfs(int u,int t,I f){if(u==t)return f;for(int&i=it[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.cap&&d[e.to]==d[u]+1){I a=dfs(e.to,t,min(f,e.cap));if(a){e.cap-=a;g[e.to][e.rev].cap+=a;return a;}}}return 0;}I maxflow(int s,int t,I target){I f=0;while(f<target&&bfs(s,t)){fill(it.begin(),it.end(),0);I a;while(f<target&&(a=dfs(s,t,target-f)))f+=a;}return f;}};
struct Pair {int n,m;vector<array<int,5>> adj;Pair(const vector<uint32_t>&low,const vector<uint32_t>&high):n(low.size()),m(high.size()),adj(m){unordered_map<uint32_t,int> map;map.reserve(n*2+1);for(int i=0;i<n;i++)map.emplace(low[i],i);for(int i=0;i<m;i++){auto k=high[i];adj[i].fill(-1);for(int h=0;h<5;h++)if((k>>(6*h))&63){auto it=map.find(k-(1u<<(6*h)));assert(it!=map.end());adj[i][h]=it->second;}}}bool pass(Rat r)const{if(!m)return true;if(Z(n)*r.n<Z(m)*r.d)return false;int s=n+m,t=s+1;Flow f(t+1);for(int i=0;i<m;i++){f.add(s,i,r.d);for(int k:adj[i])if(k>=0)f.add(i,m+k,r.d);}for(int i=0;i<n;i++)f.add(m+i,t,r.n);assert(Z(m)*r.d<=INT64_MAX);return f.maxflow(s,t,m*r.d)==m*r.d;}};
vector<Rat> flowcaps(vector<V> gs,int D,bool verbose){auto caps=boxcaps(gs,D);auto prev=level(gs,0);for(int j=1;j<=D;j++){auto next=level(gs,j);if(next.empty()){caps[j]=Rat(0);prev.swap(next);continue;}Rat base(next.size(),prev.size());Pair p(prev,next);if(p.pass(base)){caps[j]=minr(caps[j],base);}else{constexpr I den=256;I lo=ceildiv(Z(base.n)*den,base.d),hi=ceildiv(Z(caps[j].n)*den,caps[j].d);if(lo<=hi&&p.pass(Rat(hi,den))){while(lo<hi){I mid=(lo+hi)/2;if(p.pass(Rat(mid,den)))hi=mid;else lo=mid+1;}caps[j]=minr(caps[j],Rat(lo,den));}}if(j>1)caps[j]=minr(caps[j],caps[j-1]);if(verbose)cerr<<"rank "<<j<<" "<<prev.size()<<" "<<next.size()<<" cap "<<caps[j].n<<"/"<<caps[j].d<<"\n";prev.swap(next);}return caps;}
struct Moments{I lo,hi,s;};
struct Check {int d,k,D;vector<Rat> R,q;I nodes=0;Check(int dd,int g,vector<Rat> r):d(dd),k(min(g-2,dd-1)),D(dd-1),R(move(r)){assert(d>=2&&d<=50&&g>=3);while(D&&R[D].n==0)D--;R.resize(D+1);assert(k<=D);for(int j=1;j<=D;j++){assert(R[j].n&&(!lessr(Rat(j+4,j),R[j])));if(j>1)assert(!lessr(R[j-1],R[j]));if(j<=k)assert(!lessr(R[j],Rat(j+4,j)));}q.push_back(Rat());for(int j=D;j>k;j--)if(lessr(q.back(),R[j]))q.push_back(R[j]);}
Moments moment(int p,Rat cap){I l=W,h=W;Z sl=l,sh=h,ml=0,mh=0,ss=0;for(int j=1;j<=D;j++){Rat r=R[j];if(j>k&&lessr(cap,r))r=cap;Z n=Z(p)*r.n,den=Z(Q)*r.d;l=I(Z(l)*n/den);h=ceildiv(Z(h)*n,den);assert(h<=Z(W+j)*uncap(j));sl+=l;sh+=h;ml+=Z(j)*l;mh+=Z(j)*h;ss+=Z(j)*(j+1)*h;}return {I(Z(T)*ml/sh),ceildiv(Z(T)*mh,sl),ceildiv(Z(T)*ss,sl)};}
bool rect(int a,int b,Rat l,Rat h){nodes++;array<Moments,4>m{moment(a,l),moment(a,h),moment(b,l),moment(b,h)};I lo=T*d,hi=0;for(auto u:m){lo=min(lo,u.lo);hi=max(hi,u.hi);}I t=(lo+hi)/2;Z v=Z(Q-a)*(Q-a),rhs=Z(T)*T*(Z(d)*v+Z(Q)*Q);for(auto u:m)if((Z(T)*u.s-2*Z(t)*u.lo+Z(t)*t)*v>=rhs)return false;return true;}
bool qseg(int a,int b,Rat l,Rat h,int j=0,int dep=0){I den=1LL<<dep;Rat x=mix(l,h,j,den),y=mix(l,h,j+1,den);if(rect(a,b,x,y))return true;if(dep==12)return false;return qseg(a,b,l,h,2*j,dep+1)&&qseg(a,b,l,h,2*j+1,dep+1);}
bool cell(int a,int b){if(Z(4*d+D*D)*Z(Q-a)*(Q-a)<4*(Z(d)*(Q-a)*(Q-a)+Z(Q)*Q))return true;if(q.size()==1)return rect(a,b,q[0],q[0]);for(size_t i=1;i<q.size();i++)if(!qseg(a,b,q[i-1],q[i]))return false;return true;}
pair<int,int> run(){int lo=0,hi=Q;for(int step:{256,64,16,4,1})while(lo<hi&&cell(lo,min(hi,lo+step)))lo=min(hi,lo+step);for(int step:{256,64,16,4,1})while(hi>lo&&cell(max(lo,hi-step),hi))hi=max(lo,hi-step);return {lo,hi};}};
V parse(string s){V x{};istringstream a(s);string v;for(int i=0;i<5;i++){assert(bool(getline(a,v,',')));x[i]=stoi(v);assert(x[i]>=0&&x[i]<=49);}assert(!getline(a,v,','));assert(accumulate(x.begin(),x.end(),0)>=2);return x;}
int main(int argc,char**argv){if(argc<6){cerr<<"usage: mixed-ratio box|flow dmin dmax girth g1 ... (gi comma-separated 5 exponents)\n";return 2;}string mode=argv[1];assert(mode=="box"||mode=="flow");int a=stoi(argv[2]),b=stoi(argv[3]),g=stoi(argv[4]);assert(a>=2&&b<=50&&a<=b);vector<V>gs;for(int i=5;i<argc;i++){auto v=parse(argv[i]);assert(accumulate(v.begin(),v.end(),0)>=g-1);gs.push_back(v);}auto r=mode=="flow"?flowcaps(gs,b-1,false):boxcaps(gs,b-1);for(int d=a;d<=b;d++){Check c(d,g,r);auto [l,h]=c.run();cout<<mode<<" d "<<d<<" g "<<g<<" : "<<l<<" "<<h<<" / "<<Q<<" nodes "<<c.nodes<<"\n";}}
