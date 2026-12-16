#include <algorithm>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <mutex>
#include <numeric>
#include <thread>
#include <vector>
using namespace std; using U=uint64_t;using W=__uint128_t;
const U S=1ull<<60;
struct G{int p,den;U mu;vector<U>cost;vector<int> order;inline int rem(U r)const{U q=(W(r)*mu)>>64;U v=r-q*p;return v>=U(p)?v-p:v;}};
vector<G> gs;U bound;U threshold;vector<int> block,rest;vector<U>M;vector<int>iv;vector<vector<vector<int>>> jump;vector<vector<U>> costsSorted;
atomic<int> next_task;atomic<U> progress;mutex out;
struct Cnt{U nodes=0,scan=0,leaf=0,pass=0;};
int inv(int a,int p){for(int i=1;i<p;i++)if(i*a%p==1)return i;abort();}
inline void finalcheck(U r,U low,Cnt &c){if(!r)return;c.leaf++;for(int i:rest){auto&G=gs[i];low+=G.cost[G.rem(r)];if(low>S)return;}c.pass++;lock_guard<mutex> lock(out);cout<<r<<'\n';cout.flush();}
inline void check(U r,U low,int at,Cnt&c){if(!r)return;c.scan++;for(int i=at;i<(int)block.size();i++){auto&G=gs[block[i]];low+=G.cost[G.rem(r)];if(low>threshold)return;}finalcheck(r,low,c);}
void rec(int at,U r,U low,Cnt&c){if(r>=bound)return;c.nodes++;if(at==(int)block.size()){for(U x=r;x<bound;){finalcheck(x,low,c);if(!M[at]||M[at]>=bound-x)break;x+=M[at];}return;}
 U md=M[at];if(!md||md>=bound){check(r,low,at,c);return;}
 U count=(bound-1-r)/md+1;
 if(count<=3){for(U k=0;k<count;k++)check(r+k*md,low,at,c);return;}
 auto&G=gs[block[at]];int a0=G.rem(r);U remain=threshold-low;
 int cnt=upper_bound(costsSorted[at].begin(),costsSorted[at].end(),remain)-costsSorted[at].begin();
 if(!cnt)return;
 if(count<=U(cnt)){for(U k=0;k<count;k++){U x=r+k*md;U l=low+G.cost[G.rem(x)];if(l<=threshold){if(M[at+1]&&M[at+1]<bound)rec(at+1,x,l,c);else check(x,l,at+1,c);}}return;}
 auto &js=jump[at][a0];for(int i=0;i<cnt;i++){W nr=W(r)+W(md)*js[i];if(nr<bound)rec(at+1,U(nr),low+costsSorted[at][i],c);}
}
int main(int argc,char**argv){if(argc<7){cerr<<"file exclusive_upper threshold_numerator threshold_denominator threads block_prime...\n";return 2;}ifstream f(argv[1]);int n;f>>n;for(int i=0;i<n;i++){G g;f>>g.p>>g.den;g.mu=(W(1)<<64)/g.p;for(int r=0;r<g.p;r++){U h;f>>h;g.cost.push_back((W(S)*h)/g.den);}g.order.resize(g.p);iota(g.order.begin(),g.order.end(),0);sort(g.order.begin(),g.order.end(),[&](int a,int b){return g.cost[a]<g.cost[b];});gs.push_back(move(g));}
 bound=stoull(argv[2]);threshold=W(S)*stoull(argv[3])/stoull(argv[4]);int nt=atoi(argv[5]);for(int i=6;i<argc;i++){int p=atoi(argv[i]);auto it=find_if(gs.begin(),gs.end(),[&](auto &g){return g.p==p;});assert(it!=gs.end());block.push_back(it-gs.begin());}assert(!block.empty());for(int i=0;i<n;i++)if(find(block.begin(),block.end(),i)==block.end())rest.push_back(i);M.push_back(1);for(int i:block){auto&G=gs[i];U md=M.back();if(md&&W(md)*G.p<=numeric_limits<U>::max()){M.push_back(md*G.p);iv.push_back(inv(md%G.p,G.p));}else{M.push_back(0);iv.push_back(md?inv(md%G.p,G.p):0);}vector<vector<int>> j(G.p,vector<int>(G.p));vector<U>cs;for(int a:G.order)cs.push_back(G.cost[a]);for(int a0=0;a0<G.p;a0++)for(int k=0;k<G.p;k++)j[a0][k]=((G.order[k]+G.p-a0)*iv.back())%G.p;jump.push_back(move(j));costsSorted.push_back(move(cs));}
 cerr<<"search upper="<<bound<<" threshold="<<threshold<<" block=";for(int i:block)cerr<<gs[i].p<<",";cerr<<"\n";vector<thread>threads;vector<Cnt> cs(nt);auto start=chrono::steady_clock::now();auto &G=gs[block[0]];for(int j=0;j<nt;j++)threads.emplace_back([&,j](){for(;;){int k=next_task.fetch_add(1);if(k>=G.p||G.cost[G.order[k]]>threshold)break;rec(1,G.order[k],G.cost[G.order[k]],cs[j]);U p=progress.fetch_add(1)+1;{lock_guard<mutex>lock(out);if(p%5==0)cerr<<"completed "<<p<<" first residues\n";}}});for(auto&t:threads)t.join();Cnt c;for(auto&x:cs){c.nodes+=x.nodes;c.scan+=x.scan;c.leaf+=x.leaf;c.pass+=x.pass;}cerr<<"nodes="<<c.nodes<<" scan="<<c.scan<<" leaf="<<c.leaf<<" pass="<<c.pass<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
