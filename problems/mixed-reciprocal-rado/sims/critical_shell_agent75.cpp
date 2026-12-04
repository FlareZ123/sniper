// Exact necessary maximal-power CRT filter on a translated finite interval.
// g++ -O3 -march=native -pthread -std=c++17 critical_shell_agent75.cpp -o critical_shell
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
const U S=1ull<<40;
struct G{int p,den;U mu;vector<U>cost;vector<int>ord;inline int rem(U r)const{U q=(W(r)*mu)>>64;U v=r-q*p;return v>=U(p)?v-p:v;}};
struct Packet{U p=1,mu;vector<U> c;Packet(const vector<G>& gs,const vector<int>& ids){for(int i:ids)p*=gs[i].p;assert(p>=2&&p<1000000);mu=(W(1)<<64)/p;c.resize(p);for(U r=0;r<p;r++)for(int i:ids)c[r]+=gs[i].cost[r%gs[i].p];}inline U operator()(U r)const{U q=(W(r)*mu)>>64;U x=r-q*p;return c[x>=p?x-p:x];}};
vector<G> gs;U lo,hi,bound;vector<int> block,other;vector<U>M;vector<vector<vector<int>>> jump;vector<vector<U>> costsSorted;vector<vector<Packet>> remain;vector<Packet> rest;
U threshold;atomic<int> next_task;mutex out;
struct Cnt{U nodes=0,scan=0,passblock=0,surv=0;};
int inv(int a,int p){for(int i=1;i<p;i++)if(i*a%p==1)return i;abort();}
inline void finalcheck(U r,U low,Cnt &c){c.passblock++;for(const auto &P:rest){low+=P(r);if(low>S)return;}c.surv++;lock_guard<mutex> lk(out);cout<<"SURVIVOR "<<lo+r<<" lower "<<low<<" / "<<S<<endl;}
inline void check(U r,U low,int at,Cnt&c){c.scan++;for(const auto &P:remain[at]){low+=P(r);if(low>threshold)return;}finalcheck(r,low,c);}
void rec(int at,U r,U low,Cnt&c){if(r>bound)return;c.nodes++;if(at==(int)block.size()){for(U x=r;;){finalcheck(x,low,c);if(!M[at]||M[at]>bound-x)break;x+=M[at];}return;}
 U md=M[at];if(!md||md>bound){check(r,low,at,c);return;}
 U count=(bound-r)/md+1;
 auto&G=gs[block[at]];U remcost=threshold-low;int cnt=upper_bound(costsSorted[at].begin(),costsSorted[at].end(),remcost)-costsSorted[at].begin();
 if(!cnt)return;
 if(count<=U(cnt)){for(U x=r;;){check(x,low,at,c);if(md>bound-x)break;x+=md;}return;}
 int a0=G.rem(r);const auto& js=jump[at][a0];for(int i=0;i<cnt;i++){W nr=W(r)+W(md)*js[i];if(nr<=bound)rec(at+1,U(nr),low+costsSorted[at][i],c);}
}
vector<Packet> packets(const vector<int>& a,int start){vector<Packet> ret;for(int i=start;i<(int)a.size();){vector<int> ids{a[i++]};U prod=gs[ids[0]].p;while(i<(int)a.size()&&ids.size()<3&&prod*gs[a[i]].p<=250000){prod*=gs[a[i]].p;ids.push_back(a[i++]);}ret.emplace_back(gs,ids);}return ret;}
int main(int argc,char**argv){if(argc<5){cerr<<"file threads split-percent block(0/1) [first-index] [end-index]\n";return 2;}ifstream f(argv[1]);int n;f>>n>>lo>>hi;assert(f&&lo<=hi);bound=hi-lo;for(int i=0;i<n;i++){G g;f>>g.p>>g.den;g.mu=(W(1)<<64)/g.p;vector<U> cs;for(int r=0;r<g.p;r++){U h;f>>h;cs.push_back((W(S)*h)/g.den);}for(int r=0;r<g.p;r++)g.cost.push_back(cs[(r+lo%g.p)%g.p]);g.ord.resize(g.p);iota(g.ord.begin(),g.ord.end(),0);sort(g.ord.begin(),g.ord.end(),[&](int a,int b){return g.cost[a]<g.cost[b];});gs.push_back(move(g));}
 int nt=atoi(argv[2]),pct=atoi(argv[3]),which=atoi(argv[4]);assert(0<pct&&pct<100&&(which==0||which==1));threshold=which?S-S*pct/100:S*pct/100;
 for(int i=0;i<n;i++)(i%2==which?block:other).push_back(i);
 auto cmp=[&](int a,int b){auto A=gs[a].cost[gs[a].ord.back()],B=gs[b].cost[gs[b].ord.back()];return A!=B?A>B:gs[a].p>gs[b].p;};sort(block.begin(),block.end(),cmp);sort(other.begin(),other.end(),cmp);
 M.push_back(1);for(int i:block){auto&G=gs[i];U md=M.back();int iv=md?inv(md%G.p,G.p):0;if(md&&W(md)*G.p<=numeric_limits<U>::max())M.push_back(md*G.p);else M.push_back(0);vector<vector<int>> j(G.p,vector<int>(G.p));vector<U>cs;for(int a:G.ord)cs.push_back(G.cost[a]);for(int a0=0;a0<G.p;a0++)for(int k=0;k<G.p;k++)j[a0][k]=((G.ord[k]+G.p-a0)*iv)%G.p;jump.push_back(move(j));costsSorted.push_back(move(cs));}
 for(int i=0;i<=(int)block.size();i++)remain.push_back(packets(block,i));rest=packets(other,0);
 cerr<<"SHELL "<<lo<<" "<<hi<<" width="<<bound<<" threshold="<<threshold<<" block=";for(int i:block)cerr<<gs[i].p<<",";cerr<<"\n";
 int first=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):gs[block[0]].p;assert(first>=0&&end<=gs[block[0]].p);next_task=first;vector<thread> threads;vector<Cnt> counts(nt);auto start=chrono::steady_clock::now();auto&G=gs[block[0]];
 for(int j=0;j<nt;j++)threads.emplace_back([&,j](){for(;;){int k=next_task.fetch_add(1);if(k>=end||G.cost[G.ord[k]]>threshold)break;rec(1,G.ord[k],G.cost[G.ord[k]],counts[j]);}});for(auto&t:threads)t.join();Cnt c;for(auto&x:counts){c.nodes+=x.nodes;c.scan+=x.scan;c.passblock+=x.passblock;c.surv+=x.surv;}
 cerr<<"DONE block="<<which<<" first="<<first<<" end="<<end<<" nodes="<<c.nodes<<" scan="<<c.scan<<" passblock="<<c.passblock<<" survivors="<<c.surv<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
