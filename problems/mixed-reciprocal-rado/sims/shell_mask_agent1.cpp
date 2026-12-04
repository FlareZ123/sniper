// Exact translated CRT shell sieve with progression bit masks, C++17.
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using W=__uint128_t;
constexpr U S=1ull<<40; constexpr int BINS=32; constexpr U Q=S/BINS;
struct Group {int p; U mu; vector<U> cost; vector<int> ord; inline int rem(U x)const{U q=(W(x)*mu)>>64;U v=x-q*p;return v>=U(p)?v-p:v;}};
struct Packet {
 U p=1,mu=0;vector<U>cost;
 Packet(const vector<Group>& gs,const vector<int>& ids){for(int i:ids)p*=gs[i].p;assert(p>=2&&p<1000000);mu=(W(1)<<64)/p;cost.resize(p);for(U r=0;r<p;r++)for(int i:ids)cost[r]+=gs[i].cost[r%gs[i].p];}
 inline U rem(U x)const{U q=(W(x)*mu)>>64;U v=x-q*p;return v>=p?v-p:v;}
 inline U operator()(U x)const{return cost[rem(x)];}
};
struct Mask {
 U p,mu;vector<U> tab; // [bin][residue], round budgets up to top of bin
 Mask(const Packet& P,U step):p(P.p),mu(P.mu),tab((BINS+1)*p){step%=p;for(U r=0;r<p;r++){
   U x=r;array<U,BINS+1> a{};
   for(int j=0;j<64;j++){U bin=P.cost[x]/Q;if(bin<=BINS)a[bin]|=U(1)<<j;x+=step;if(x>=p)x-=p;}
   U m=0;for(int bin=0;bin<=BINS;bin++){m|=a[bin];tab[U(bin)*p+r]=m;}
 }}
 inline U operator()(U x,U budget)const{U bin=budget/Q;assert(bin<=BINS);U q=(W(x)*mu)>>64;U r=x-q*p;if(r>=p)r-=p;return tab[bin*p+r];}
};
struct Cnt{U nodes=0,raw=0,exact=0,passblock=0,surv=0;};
vector<Group> gs;U lo,hi,bound,threshold;vector<int> block,other;vector<U> M;vector<vector<vector<int>>> jump;vector<vector<U>> costsSorted;vector<vector<Packet>> remain;vector<Packet> rest;
vector<vector<Mask>> blockmask,othermask;atomic<int> next_task;mutex out;int usemask=1;
int inv(int a,int p){for(int i=1;i<p;i++)if(i*a%p==1)return i;abort();}
vector<Packet> packets(const vector<int>& a,int start,U maxprod,int maxlen){vector<Packet> ret;for(int i=start;i<(int)a.size();){vector<int> ids{a[i++]};U prod=gs[ids[0]].p;while(i<(int)a.size()&&(int)ids.size()<maxlen&&prod*gs[a[i]].p<=maxprod){prod*=gs[a[i]].p;ids.push_back(a[i++]);}ret.emplace_back(gs,ids);}return ret;}
inline void finalcheck(U r,U low,Cnt &c){c.passblock++;for(const auto &P:rest){low+=P(r);if(low>S)return;}c.surv++;lock_guard<mutex> lk(out);cout<<"SURVIVOR "<<lo+r<<" lower "<<low<<" / "<<S<<endl;}
inline void check(U r,U low,int at,Cnt&c){c.exact++;for(const auto &P:remain[at]){low+=P(r);if(low>threshold)return;}finalcheck(r,low,c);}
// Filter every member of a short progression by upward-binned packet budgets;
// then apply exact lower-cost test to every remaining member.
inline void shortscan(U r,U low,int at,U md,U count,Cnt&c){
 c.raw+=count;U remainbudget=threshold-low;U global=S-low;
 for(U j=0;j<count;){int take=min<U>(64,count-j);U x=r+j*md;U mask=take==64?~U(0):(U(1)<<take)-1;
   for(auto &P:blockmask[at]){mask&=P(x,remainbudget);if(!mask)break;}
   if(mask)for(auto &P:othermask[at]){mask&=P(x,global);if(!mask)break;}
   while(mask){int k=__builtin_ctzll(mask);mask&=mask-1;check(x+U(k)*md,low,at,c);}
   j+=take;
 }
}
void rec(int at,U r,U low,Cnt&c){if(r>bound)return;c.nodes++;if(at==(int)block.size()){U md=M[at];for(U x=r;;){c.raw++;finalcheck(x,low,c);if(!md||md>bound-x)break;x+=md;}return;}
 U md=M[at];if(!md||md>bound){c.raw++;check(r,low,at,c);return;}
 U count=(bound-r)/md+1;
 auto&G=gs[block[at]];U remcost=threshold-low;int cnt=upper_bound(costsSorted[at].begin(),costsSorted[at].end(),remcost)-costsSorted[at].begin();
 if(!cnt)return;
 if(usemask&&count<=U(max(64,cnt*2))&& !blockmask[at].empty()){shortscan(r,low,at,md,count,c);return;}
 if(count<=U(cnt)){for(U x=r;;){c.raw++;check(x,low,at,c);if(md>bound-x)break;x+=md;}return;}
 int a0=G.rem(r);const auto& js=jump[at][a0];for(int i=0;i<cnt;i++){W nr=W(r)+W(md)*js[i];if(nr<=bound)rec(at+1,U(nr),low+costsSorted[at][i],c);}
}
int main(int argc,char**argv){if(argc<5){cerr<<"file threads split-percent block(0/1) [first-index] [end-index] [usemask]\n";return 2;}ifstream f(argv[1]);int n;f>>n>>lo>>hi;assert(f&&lo<=hi);bound=hi-lo;for(int i=0;i<n;i++){Group g;U den;f>>g.p>>den;g.mu=(W(1)<<64)/g.p;vector<U> cs;for(int r=0;r<g.p;r++){U h;f>>h;cs.push_back((W(S)*h)/den);}for(int r=0;r<g.p;r++)g.cost.push_back(cs[(r+lo%g.p)%g.p]);g.ord.resize(g.p);iota(g.ord.begin(),g.ord.end(),0);sort(g.ord.begin(),g.ord.end(),[&](int a,int b){return g.cost[a]<g.cost[b];});gs.push_back(move(g));}
 int nt=atoi(argv[2]),pct=atoi(argv[3]),which=atoi(argv[4]);assert(0<pct&&pct<100&&(which==0||which==1));threshold=which?S-S*pct/100:S*pct/100;if(argc>7)usemask=atoi(argv[7]);
 for(int i=0;i<n;i++)(i%2==which?block:other).push_back(i);
 auto cmp=[&](int a,int b){auto A=gs[a].cost[gs[a].ord.back()],B=gs[b].cost[gs[b].ord.back()];return A!=B?A>B:gs[a].p>gs[b].p;};sort(block.begin(),block.end(),cmp);sort(other.begin(),other.end(),cmp);
 M.push_back(1);for(int i:block){auto&G=gs[i];U md=M.back();int iv=md?inv(md%G.p,G.p):0;if(md&&W(md)*G.p<=numeric_limits<U>::max())M.push_back(md*G.p);else M.push_back(0);vector<vector<int>> j(G.p,vector<int>(G.p));vector<U>cs;for(int a:G.ord)cs.push_back(G.cost[a]);for(int a0=0;a0<G.p;a0++)for(int k=0;k<G.p;k++)j[a0][k]=((G.ord[k]+G.p-a0)*iv)%G.p;jump.push_back(move(j));costsSorted.push_back(move(cs));}
 for(int i=0;i<=(int)block.size();i++)remain.push_back(packets(block,i,250000,3));rest=packets(other,0,250000,3);
 blockmask.resize(block.size()+1);othermask.resize(block.size()+1);
 if(usemask)for(int at=0;at<(int)block.size();at++)if(M[at]&&M[at]<=bound&&bound/M[at]<1000){
   auto ps=packets(block,at,20000,2);for(auto&P:ps)blockmask[at].emplace_back(P,M[at]);
   auto os=packets(other,0,20000,2);for(int j=0;j<min(2,(int)os.size());j++)othermask[at].emplace_back(os[j],M[at]);
 }
 cerr<<"SHELL "<<lo<<" "<<hi<<" width="<<bound<<" threshold="<<threshold<<" block=";for(int i:block)cerr<<gs[i].p<<",";cerr<<"\n";
 int first=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):gs[block[0]].p;assert(first>=0&&end<=gs[block[0]].p&&first<=end);next_task=first;vector<thread> threads;vector<Cnt> counts(nt);auto start=chrono::steady_clock::now();auto&G=gs[block[0]];
 for(int j=0;j<nt;j++)threads.emplace_back([&,j](){for(;;){int k=next_task.fetch_add(1);if(k>=end||G.cost[G.ord[k]]>threshold)break;rec(1,G.ord[k],G.cost[G.ord[k]],counts[j]);}});for(auto&t:threads)t.join();Cnt c;for(auto&x:counts){c.nodes+=x.nodes;c.raw+=x.raw;c.exact+=x.exact;c.passblock+=x.passblock;c.surv+=x.surv;}
 cerr<<"DONE block="<<which<<" first="<<first<<" end="<<end<<" nodes="<<c.nodes<<" raw="<<c.raw<<" exact="<<c.exact<<" passblock="<<c.passblock<<" survivors="<<c.surv<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
