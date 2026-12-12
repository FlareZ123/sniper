// Exact omitted-color projection with conditional interval-star/spectrum masks.
#define main pack30_main
#include "pack30.cpp"
#undef main
#include <unordered_map>
#include <numeric>
#include <tuple>
#include <cstring>
using A=array<int,3>;using H=array<int,6>;using ull=unsigned long long;
constexpr int WMAX=64;
using Mask=array<ull,WMAX>;
const U ALLV=(U(1)<<100)-1,ALLS=(U(1)<<120)-1;
int K,Z,DM,words;vector<A>T;vector<H> pats;map<H,int> patid;
struct Q{int id,k,z,d,c,idx;A m;array<int,11>S,N;int si;};vector<Q> Qs;
map<pair<int,H>,vector<int>> byhist;
vector<pair<int,H>> spectra;
vector<Mask> patmask[3]; // covered non-c, uncovered non-c, uncovered c
Mask full{},mind[101],maxd[101],upper[6][121],lower[6][121];
U co[100];array<array<int,6>,100> seats{};array<array<int,5>,120> vs{};
struct State{U unknown,Aset,extra;array<uint8_t,120>lo,hi;H lhist,hhist;int deleted;};
U pack,cov;FILE*surv;
ull roots=0,nodes47=0,pruneMask=0,pruneClosure=0,forced47=0,leaf47=0,pairs47=0,local47=0,block47=0,mom47=0;
vector<uint8_t> hit,loc,blo,mom;
// Cache keys describe exactly the multiset of six scalar intervals and the
// status of the central view, not a particular seating geometry or packing.
unordered_map<ull,Mask> intervalCache;
inline bool any(const Mask&a){for(int w=0;w<words;w++)if(a[w])return true;return false;}
inline int intersectCount(const Mask&a,const Mask&b){int n=0;for(int w=0;w<words;w++)n+=__builtin_popcountll(a[w]&b[w]);return n;}
inline bool intersect(Mask&a,const Mask&b){ull z=0;for(int w=0;w<words;w++)z|=(a[w]&=b[w]);return z;}
void addbit(Mask&a,int b){a[b/64]|=1ull<<(b%64);}
void genpat(int j,int r,H h){if(j==5){h[j]=r;patid[h]=pats.size();pats.push_back(h);return;}for(int k=0;k<=r;k++){h[j]=k;genpat(j+1,r-k,h);}}
void add_patterns(int state,int si,int j,int r,H h,const H&l,const H&u){if(j==5){if(l[j]<=r&&r<=u[j]){h[j]=r;addbit(patmask[state][patid.at(h)],si);}return;}int a=0,b=0;for(int k=j+1;k<6;k++){a+=l[k];b+=u[k];}for(int x=max(l[j],r-b);x<=min(u[j],r-a);x++){h[j]=x;add_patterns(state,si,j+1,r-x,h,l,u);}}
void query_palette(const Q&q,int state,int b,H&l,H&u,bool&ok){l={};u={};int c=q.c;const auto&t=T[q.S[q.idx]];if((state==2)!=(b==c)){ok=false;return;}if(state==0&&!t[b]){ok=false;return;}if(state!=0&&t[b]&&t[b]*q.N[q.idx]==q.m[b]){ok=false;return;}for(int i=0;i<11;i++)if(i!=q.idx&&T[q.S[i]][b]){int j=T[q.S[i]][c];u[j]++;l[j]+=T[q.S[i]][b]*q.N[i]==q.m[b];}if(state==0){l[0]++;u[0]++;}ok=true;}
void prepare(){genpat(0,6,{});assert(pats.size()==462);for(int g=0;g<3;g++)patmask[g].resize(pats.size());int i=0;for(auto&[key,ids]:byhist){spectra.push_back(key);for(int qi:ids)Qs[qi].si=i;addbit(full,i);int d=key.first;for(int x=0;x<=100;x++){if(d>=x)addbit(mind[x],i);if(d<=x)addbit(maxd[x],i);}int tail=0;for(int j=5;j>=1;j--){tail+=key.second[j];for(int x=0;x<=120;x++){if(tail<=x)addbit(upper[j][x],i);if(tail>=x)addbit(lower[j][x],i);}}i++;}words=(i+63)/64;assert(words<=WMAX);
 for(const auto&q:Qs)for(int state=0;state<3;state++)for(int b=0;b<3;b++){H l,u;bool ok;query_palette(q,state,b,l,u,ok);if(ok)add_patterns(state,q.si,0,6,{},l,u);}
 for(int v=0;v<100;v++){int i=0;for(U x=rows[v];x;x&=x-1){int s=lo(x);seats[v][i++]=s;co[v]|=view[s];}assert(i==6);}for(int s=0;s<120;s++){int i=0;for(U x=view[s];x;x&=x-1)vs[s][i++]=lo(x);assert(i==5);}hit.resize(Qs.size());loc.resize(Qs.size());blo.resize(Qs.size());mom.resize(Qs.size());
}
// Greedy interval matching: process the six required counts in ascending
// order, choosing the available interval with the smallest right endpoint.
bool match(const H&h,const array<int,6>&iv){unsigned used=0;for(int j=0;j<6;j++)for(int r=0;r<h[j];r++){int best=-1,bhi=7;for(int i=0;i<6;i++)if(!(used>>i&1)){int l=iv[i]/6,u=iv[i]%6;if(l<=j&&j<=u&&u<bhi){bhi=u;best=i;}}if(best<0)return false;used|=1u<<best;}return true;}
const Mask& intervalMask(const State&s,int v,int state){array<int,6>iv;int j=0;bool unknown=s.unknown>>v&1;for(int p:seats[v]){int l=s.lo[p]+(unknown&&state==2),u=s.hi[p]-(unknown&&state==1);if(Z==1&&!(pack>>p&1))l=max(l,1);if(l>u){static Mask zero{};return zero;}iv[j++]=6*l+u;}sort(iv.begin(),iv.end());ull key=state;for(int x:iv)key=(key<<6)|x;auto it=intervalCache.find(key);if(it!=intervalCache.end())return it->second;Mask a{};for(int k=0;k<(int)pats.size();k++)if(match(pats[k],iv))for(int w=0;w<words;w++)a[w]|=patmask[state][k][w];return intervalCache.emplace(key,a).first->second;}
// Keep all spectra consistent with the number of deletions and scalar tails.
bool viable(Mask&a,const State&s){int u=0,l=0,rem=pc(s.unknown);for(int w=0;w<words;w++)a[w]&=mind[s.deleted][w]&maxd[s.deleted+rem][w];for(int j=5;j>=1;j--){u+=s.hhist[j];l+=s.lhist[j];for(int w=0;w<words;w++)a[w]&=upper[j][u][w]&lower[j][l][w];}return any(a);}
U bipartitions(U extra){U left=extra,dp=1;while(left){U a=U(1)<<lo(left),b=0,front=a;left&=~a;while(front){int s=lo(front);front&=front-1;U nn=bad[s]&extra&~(U(1)<<s);U own=(a>>s&1)?a:b;if(nn&own)return 0;U add=nn&left;left&=~add;front|=add;if(a>>s&1)b|=add;else a|=add;}dp=(dp<<pc(a))|(dp<<pc(b));}return dp;}
bool tricolor(U rest,array<U,3>cls,int used=0){if(!rest)return true;int best=-1,mask=0,sat=-1,deg=-1;for(U x=rest;x;x&=x-1){int s=lo(x),m=0;for(int c=0;c<used;c++)if(bad[s]&cls[c])m|=1<<c;int a=__builtin_popcount((unsigned)m),d=pc(bad[s]&rest);if(a==3)return false;if(a>sat||(a==sat&&d>deg)){best=s;mask=m;sat=a;deg=d;}}U bit=U(1)<<best;for(int c=0;c<min(used+1,3);c++)if(!(mask>>c&1)){cls[c]|=bit;if(tricolor(rest^bit,cls,max(used,c+1)))return true;cls[c]^=bit;}return false;}
bool closure(U e){if(Z==1)return !e;if(Z==2){for(U x=e;x;x&=x-1)if(bad[lo(x)]&e&~(U(1)<<lo(x)))return false;return true;}if(Z==3)return bipartitions(e)!=0;if(Z==4)return tricolor(e,{});return true;}
// Assign one hole, retaining it in A or deleting it.  All state fields
// represent exact partial support information; new fully non-c seats are
// permanently extra and their closure coloring is a hereditary condition.
bool assign(State&s,int v,bool keep){assert(s.unknown>>v&1);s.unknown^=U(1)<<v;U old=s.extra;if(keep){s.Aset|=U(1)<<v;for(int p:seats[v]){int j=s.lo[p]++;s.lhist[j]--;s.lhist[j+1]++;}}else{s.deleted++;for(int p:seats[v]){int j=s.hi[p]--;assert(j>0);s.hhist[j]--;s.hhist[j-1]++;if(j==1)s.extra|=U(1)<<p;}if(old!=s.extra&&!closure(s.extra)){pruneClosure++;return false;}}return true;}
// Enforce interval-star masks at all affected views.  If a conditional
// membership choice has empty intersection, the other choice is forced.
// A shrinking spectrum mask need not trigger rechecking all previous views:
// that only weakens propagation, never removes a genuine completion.
bool propagate(State&s,Mask&a,U pending){if(!viable(a,s)){pruneMask++;return false;}while(pending){int v=lo(pending);pending&=pending-1;if(s.unknown>>v&1){const auto&k=intervalMask(s,v,2);const auto&d=intervalMask(s,v,1);int nk=intersectCount(a,k),nd=intersectCount(a,d);if(!nk&&!nd){pruneMask++;return false;}if(!nk||!nd){bool keep=nk>0;intersect(a,keep?k:d);if(!assign(s,v,keep))return false;forced47++;pending|=co[v];if(!viable(a,s)){pruneMask++;return false;}}else{for(int w=0;w<words;w++)a[w]&=k[w]|d[w];}}else{int state=(cov>>v&1)?0:(s.Aset>>v&1)?2:1;if(!intersect(a,intervalMask(s,v,state))){pruneMask++;return false;}}}return true;}
array<array<int,6>,100> freq{};array<int,100>dom{};
bool local_palette(const Q&q,const State&s){for(int v=0;v<100;v++){int state=(cov>>v&1)?0:(s.Aset>>v&1)?2:1;int opts=0;for(int b=0;b<3;b++){H l,u;bool ok;query_palette(q,state,b,l,u,ok);if(!ok)continue;for(int j=0;j<6;j++)if(freq[v][j]<l[j]||freq[v][j]>u[j]){ok=false;break;}if(ok)opts|=1<<b;}if(!opts)return false;dom[v]=opts;}return true;}
struct Block{vector<int> fixed,free;int need;};
bool build_blocks(const Q&q,const State&s,vector<Block>&blocks){int c=q.c,b=(c+1)%3;int quota=T[q.S[q.idx]][b];auto add=[&](U vv,int n){Block B;for(U x=vv;x;x&=x-1){int v=lo(x);if(dom[v]==(1<<b))B.fixed.push_back(v);else if(dom[v]&(1<<b))B.free.push_back(v);}B.need=n-(int)B.fixed.size();if(B.need<0||B.need>(int)B.free.size())return false;blocks.push_back(move(B));return true;};for(U p=pack;p;p&=p-1)if(!add(view[lo(p)],quota))return false;return add(ALLV&~cov&~s.Aset,q.m[b]-K*quota);}
bool moments(const Q&q,const vector<Block>&blocks){int c=q.c,b=(c+1)%3;H target{};for(int i=0;i<11;i++)target[T[q.S[i]][c]]+=T[q.S[i]][b]*q.N[i];for(int mask=1;mask<32;mask++){int t=0;for(int j=0;j<6;j++)if(mask>>j&1)t+=target[j];int l=0,u=0;for(auto&B:blocks){auto score=[&](int v){int x=0;for(int j=0;j<6;j++)if(mask>>j&1)x+=freq[v][j];return x;};for(int v:B.fixed){int x=score(v);l+=x;u+=x;}vector<int>w;for(int v:B.free)w.push_back(score(v));sort(w.begin(),w.end());for(int i=0;i<B.need;i++){l+=w[i];u+=w[w.size()-1-i];}}if(t<l||t>u)return false;}return true;}
void leaf(const State&s){leaf47++;assert(s.lhist==s.hhist);auto it=byhist.find({s.deleted,s.hhist});if(it==byhist.end())return;for(int v=0;v<100;v++){freq[v]={};for(int p:seats[v])freq[v][s.lo[p]]++;}for(int i:it->second){auto&q=Qs[i];pairs47++;hit[i]=1;if(!local_palette(q,s))continue;loc[i]=1;local47++;vector<Block>B;if(!build_blocks(q,s,B))continue;blo[i]=1;block47++;if(!moments(q,B))continue;mom[i]=1;mom47++;fprintf(surv,"%d %llu %llu %llu %llu\n",q.id,(ull)(pack>>64),(ull)pack,(ull)(s.Aset>>64),(ull)s.Aset);}}
// Branch on the hole minimizing the larger surviving spectrum count.
// This is an ordering heuristic only: both nonempty branches are visited.
void dfs47(State s,Mask a,U pending){nodes47++;if(!propagate(s,a,pending))return;if(!s.unknown){leaf(s);return;}int best=-1,score=1000000,tie=1000000;for(U x=s.unknown;x;x&=x-1){int v=lo(x);int nk=intersectCount(a,intervalMask(s,v,2)),nd=intersectCount(a,intervalMask(s,v,1));int sc=max(nk,nd),ti=min(nk,nd);if(!nk||!nd){best=v;break;}if(sc<score||(sc==score&&ti<tie)){score=sc;tie=ti;best=v;}}assert(best>=0);for(int keep=0;keep<=1;keep++){Mask child=a;if(!intersect(child,intervalMask(s,best,keep?2:1)))continue;State t=s;if(assign(t,best,keep))dfs47(t,child,co[best]);}}
int main(int argc,char**argv){assert(argc==7||argc==9);K=atoi(argv[1]);Z=atoi(argv[2]);DM=atoi(argv[3]);for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});setup();ifstream qf(argv[4]);assert(qf);Q q;while(qf>>q.id>>q.k>>q.z>>q.d>>q.c>>q.idx){for(int&i:q.m)qf>>i;for(int&i:q.S)qf>>i;for(int&i:q.N)qf>>i;assert(qf);if(q.k!=K||q.z!=Z||q.d>DM)continue;H h{};for(int i=0;i<11;i++)h[T[q.S[i]][q.c]]+=q.N[i];byhist[{q.d,h}].push_back(Qs.size());Qs.push_back(q);}assert(qf.eof()&&!Qs.empty());prepare();ifstream pf(argv[5]);assert(pf);surv=fopen(argv[6],"w");assert(surv);ull total=0,begin=0,end=~0ull;if(argc==9){begin=atoll(argv[7]);end=atoll(argv[8]);assert(begin<=end);}int p;
 while(pf>>p){pack=U(1)<<p;for(int i=1;i<K;i++){pf>>p;assert(pf);pack|=U(1)<<p;}assert(pc(pack)==K);ull index=total++;if(index<begin||index>=end)continue;cov=0;for(U x=pack;x;x&=x-1){assert(!(cov&view[lo(x)]));cov|=view[lo(x)];}assert(pc(cov)==5*K);State s{};s.unknown=ALLV&~cov;s.lhist[0]=120;for(int j=0;j<120;j++){int h=pc(view[j]&s.unknown);s.hi[j]=h;s.hhist[h]++;if(!h&&!(pack>>j&1))s.extra|=U(1)<<j;}if(!closure(s.extra))continue;roots++;dfs47(s,full,ALLV);if((roots%1000)==0)fprintf(stderr,"roots=%llu total=%llu nodes=%llu cache=%zu leaves=%llu pairs=%llu local=%llu\n",roots,total,nodes47,intervalCache.size(),leaf47,pairs47,local47);}
 assert(pf.eof());fclose(surv);ull n1=accumulate(hit.begin(),hit.end(),0ull),n2=accumulate(loc.begin(),loc.end(),0ull),n3=accumulate(blo.begin(),blo.end(),0ull),n4=accumulate(mom.begin(),mom.end(),0ull);printf("k=%d z=%d maxd=%d profiles=%zu spectra=%zu orbits=%llu range=%llu:%llu roots=%llu nodes=%llu forced=%llu maskprune=%llu closureprune=%llu leaves=%llu cache=%zu\n",K,Z,DM,Qs.size(),spectra.size(),total,begin,end,roots,nodes47,forced47,pruneMask,pruneClosure,leaf47,intervalCache.size());printf("profile_survival spectrum=%llu palette=%llu block=%llu moments=%llu\n",n1,n2,n3,n4);printf("pair_survival spectrum=%llu palette=%llu block=%llu moments=%llu\n",pairs47,local47,block47,mom47);}
