// Rank-six exclusions with one rank-four root and two additional cycles.
// The low-rank catalogue and fixed-point moments are shared with the sharp
// clique-sum checker. No floating point participates in this certificate.
#define main agent60_minimum_main
#include "rank6-clique-minimum-agent60.cpp"
#undef main
#include <fstream>
namespace R4 {
constexpr ll U=4*T*T;
constexpr int MAXD=40,STEP=512;
vector<Profile> small;
void initlow(){CAP=48;profiles.reserve(1400000);for(int c=3;c<=4;c++){auto before=profiles.size();theta(c,0,1,0);assert(profiles.size()-before==size_t(partitions(c,CAP+c-1-2*c)+partitions(c-1,CAP+c-1-(2*c-1))));}Kernel(3,{{0,1},{0,2},{0,2},{1,2},{1,2}},48).run();vector<pair<int,int>> e;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);Kernel(4,e,48).run();for(auto &h:profiles)if((h.r==2&&h.d>=12)||(h.r==3&&h.d>=11&&h.h[2]<6))small.push_back(h);vector<Profile>().swap(profiles);cout<<"LOW "<<small.size()<<endl;}
ll upper(const Profile&h,const Powers&a,const Powers&b,int w){auto x=eval(h,a),y=eval(h,b);ll delta=y.hi-x.lo;assert(delta>=0);return 4*max(x.E,y.E)+delta*delta-U*w;}
Profile cyc(int d){Profile h{};h.d=d;h.r=1;for(int j=0;j<d;j++)h.h[j]=1;return h;}
ll lowercycle(int w,const Powers&a,const Powers&b){auto h=cyc(w+2);ll l2=0,u0=0;for(int j=0;j<h.d;j++){l2+=a.lo[j]*j*(j+1);u0+=a.hi[j];}ll s=I(T)*l2/u0,u=eval(h,b).hi;return 4*(T*s-u*u)-U*(w+1);}
map<int,Powers> pcache;
const Powers& power(int a){return pcache.try_emplace(a,a).first->second;}
struct Interval{int a,b;const Powers *pa,*pb;array<ll,MAXD+1> any,tri;};
map<pair<int,int>,Interval> cache;
const Interval& getint(int a,int b){auto key=make_pair(a,b);auto it=cache.find(key);if(it!=cache.end())return it->second;const auto &x=power(a),&y=power(b);ll sk=U-I(U)*Q*Q/(ll(Q+a)*(Q+a))-1;array<ll,47> aa,tt,cc;aa.fill(BAD);tt.fill(BAD);cc.fill(BAD);for(auto &h:small){if(h.r==2){int w=h.d-1;if(w<=45)aa[w]=max(aa[w],upper(h,x,y,w));}else{int w=h.d-2;if(w<=45)tt[w]=max(tt[w],upper(h,x,y,w)-sk);}}
 for(int w=1;w<=45;w++)cc[w]=upper(cyc(w+1),x,y,w);
 for(int w=15;w<=45;w++)for(int k=1;2*k<=w;k++)aa[w]=max(aa[w],cc[k]+cc[w-k]);
 // A rank-reducing alternative with one extra vertex suffices by the rank<=5 theorem.
 for(int w=1;w<=45;w++){ll alt=max(ll(0),lowercycle(w,x,y));if(aa[w]<=alt)aa[w]=BAD;if(tt[w]<=alt)tt[w]=BAD;aa[w]=max(aa[w],aa[w-1]);tt[w]=max(tt[w],tt[w-1]);}
 Interval ans;ans.a=a;ans.b=b;ans.pa=&x;ans.pb=&y;ans.any.fill(BAD);ans.tri.fill(BAD);for(int d=4;d<=MAXD;d++){ans.any[d]=aa[49-d];ans.tri[d]=max(aa[49-d],tt[49-d]);}return cache.emplace(key,ans).first->second;}
bool safe(ll v,int a){return I(v)*(Q-a)*(Q-a)<I(U)*Q*Q;}
struct Rat{int n,d;};
bool lessr(Rat a,Rat b){return ll(a.n)*b.d<ll(b.n)*a.d;}
Moments ref(int d,int h2,int z,Rat q){ll l=W,u=W,l0=l,u0=u,l1=0,u1=0,u2=0;for(int j=1;j<d;j++){Rat r=j==1?Rat{4,1}:j==2?Rat{h2,4}:Rat{j+3,j};if(j>2&&lessr(q,r))r=q;ll num=ll(z)*r.n,den=ll(Q)*r.d;l=I(l)*num/den;u=(I(u)*num+den-1)/den;l0+=l;u0+=u;l1+=l*j;u1+=u*j;u2+=u*j*(j+1);}ll lo=I(T)*l1/u0,hi=up(I(T)*u1,l0),s=up(I(T)*u2,l0);return {lo,hi,T*s-lo*lo};}
array<array<vector<const Interval*>,11>,MAXD+1> residual;
void prefilter(){ll total=0,bands=0;for(int d=4;d<=MAXD;d++)for(int h2=5;h2<=10;h2++){if(h2==10&&d>38)continue;Rat qmax=min(Rat{2,1},Rat{h2,4},lessr);vector<Rat> qs;for(int k=0;k<=256;k++)if(!lessr(qmax,Rat{k,128}))qs.push_back({k,128});qs.push_back(qmax);for(int j=3;j<d;j++)if(lessr(Rat{j+3,j},qmax))qs.push_back({j+3,j});sort(qs.begin(),qs.end(),lessr);qs.erase(unique(qs.begin(),qs.end(),[](Rat a,Rat b){return !lessr(a,b)&&!lessr(b,a);}),qs.end());vector<Moments> prev(qs.size()),next(qs.size());for(int j=0;j<(int)qs.size();j++)prev[j]=ref(d,h2,0,qs[j]);vector<int> bad;
 for(int a=0;a<Q;a+=STEP){int b=a+STEP;const auto&iv=getint(a,b);ll C=h2<10?iv.tri[d]:iv.any[d];for(int j=0;j<(int)qs.size();j++)next[j]=ref(d,h2,b,qs[j]);bool pass=C==BAD; if(!pass){pass=true;for(int j=0;j+1<(int)qs.size();j++){ll hi=max({prev[j].hi,prev[j+1].hi,next[j].hi,next[j+1].hi}),lo=min({prev[j].lo,prev[j+1].lo,next[j].lo,next[j+1].lo}),e=max({prev[j].E,prev[j+1].E,next[j].E,next[j+1].E});ll f=4*e+(hi-lo)*(hi-lo)-U*d+C;if(!safe(f,a)){pass=false;break;}}}if(!pass)bad.push_back(a);swap(prev,next);}
 total+=bad.size();if(!bad.empty()){int begin=bad.front(),last=bad.back()+STEP;for(int a=begin;a<last;){int b=min(last,a+2048);residual[d][h2].push_back(&getint(a,b));a=b;}bands+=residual[d][h2].size();}}
 cout<<"PREFILTER residual cells "<<total<<" widened bands "<<bands<<endl;for(int d=4;d<=MAXD;d++){cout<<"BANDS "<<d;for(int h2=5;h2<=10;h2++)cout<<" "<<residual[d][h2].size();cout<<endl;}}
struct Term{int s,k,c;};struct Core{int id,p;vector<int> sig;vector<vector<int>> aut;vector<Term> terms;vector<int> shortwords;};
vector<Core> load(string path){ifstream in(path);int r,n;in>>r>>n;assert(r==4&&n==16);vector<Core> cores;for(int z=0;z<n;z++){Core c;int na,nt,nw;in>>c.id>>c.p>>na>>nt>>nw;c.sig.resize(c.p);for(int &x:c.sig)in>>x;c.aut.assign(na,vector<int>(c.p));for(auto&v:c.aut)for(int &x:v)in>>x;c.terms.resize(nt);for(auto&t:c.terms)in>>t.s>>t.k>>t.c;for(int i=0;i<nw;i++){int w;in>>w;if(__builtin_popcount((unsigned)w)<=3)c.shortwords.push_back(w);}cores.push_back(c);}return cores;}
ll orbits=0,simple=0,tested=0,nodes4=0,fail=0;int maxdepth=0;
bool interval(const Profile&h,const Interval&iv,int depth=0){nodes4++;maxdepth=max(maxdepth,depth);ll C=h.h[2]<10?iv.tri[h.d]:iv.any[h.d];if(C==BAD)return true;ll f=upper(h,*iv.pa,*iv.pb,h.d)+C;if(safe(f,iv.a))return true;if(iv.b-iv.a<=1)return false;int m=(iv.a+iv.b)/2;return interval(h,getint(iv.a,m),depth+1)&&interval(h,getint(m,iv.b),depth+1);}
void run(const Core&c,int first,int last){int l[10]={};int cap=44,p=c.p;int split=p/2,sz1=1<<split,sz2=1<<(p-split);struct Sterm{int a,b,k,c;};vector<Sterm> ts;for(auto t:c.terms)ts.push_back({t.s&(sz1-1),t.s>>split,t.k,t.c});orbits=simple=tested=nodes4=fail=0;maxdepth=0;
 auto visit=[&](int M){orbits++;int nt=0;for(int w:c.shortwords){int s=0;while(w){int i=__builtin_ctz((unsigned)w);s+=l[i];w&=w-1;}if(s<3)return;if(s==3)nt++;}simple++;int d=M-4,h2=10-nt;assert(d>=4&&d<=MAXD&&h2>=5&&h2<=10);if(residual[d][h2].empty())return;tested++;
 int s1[32]={},s2[32]={};for(int m=1;m<sz1;m++)s1[m]=s1[m&(m-1)]+l[__builtin_ctz((unsigned)m)];for(int m=1;m<sz2;m++)s2[m]=s2[m&(m-1)]+l[split+__builtin_ctz((unsigned)m)];int h[D+R+2]={};for(auto t:ts){int a=s1[t.a]+s2[t.b]-t.k;assert(a>=0&&a<int(size(h)));h[a]+=t.c;}for(int k=0;k<4;k++){int s=0;for(int j=0;j<int(size(h));j++){s+=h[j];h[j]=s;}}assert(h[0]==1&&h[1]==4&&h[2]==h2);Profile H{};H.r=4;H.d=d;ll mass=0;for(int j=0;j<d;j++){assert(h[j]>=0&&h[j]<=65535);H.h[j]=h[j];mass+=h[j];}assert(mass<=choose(d+4,4));for(int j=d;j<int(size(h));j++)assert(h[j]==0);
 for(const Interval*iv:residual[d][h2])if(!interval(H,*iv)){fail++;cerr<<"FAIL "<<c.id<<" "<<M;for(int j=0;j<p;j++)cerr<<" "<<l[j];cerr<<" interval "<<iv->a<<" "<<iv->b<<"\n";if(fail>=10)exit(1);return;}};
 auto dfs=[&](auto&&self,int i,int sum)->void{if(i==p){visit(sum);return;}int low=i==0?first:1,hi=cap-sum-(p-i-1);if(i==0)hi=min(hi,last);for(int x=low;x<=hi;x++){l[i]=x;bool ok=true;for(auto&a:c.aut){for(int j=0;j<=i;j++){if(a[j]>i)break;int v=l[j],w=l[a[j]];if(v<w)break;if(v>w){ok=false;break;}}if(!ok)break;}if(ok)self(self,i+1,sum+x);}};dfs(dfs,0,0);
 cout<<"RESULT "<<c.id<<" "<<first<<" "<<last<<" "<<orbits<<" "<<simple<<" "<<tested<<" "<<nodes4<<" "<<fail<<" "<<maxdepth<<endl;}
}
int main(int argc,char**argv){using namespace R4;assert(argc==5);assert(I(W+D)*choose(MAXD+4,4)*MAXD*(MAXD+1)<numeric_limits<ll>::max());initlow();prefilter();auto cores=load(argv[1]);int core=atoi(argv[2]),first=atoi(argv[3]),last=atoi(argv[4]);if(core<0)return 0;run(cores.at(core),first,last);return fail!=0;}
