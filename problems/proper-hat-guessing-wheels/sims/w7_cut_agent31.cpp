// Exact W7/q8 pair-criterion CNFs: direct, 3+4 cut, 2/1/1/1/2 reachability.
// Build: g++ -std=c++17 -O3 -Wall -Wextra w7_cut_agent31.cpp -o w7cut
// Usage: ./w7cut MODE PREFIX [seedphase=0] [symmetry=0] [subgroup=1]
// MODE = direct, split, reach, reachhit, reacheq. subgroup is a bitmask of F2^3 translations.
// For an unrestricted theorem use subgroup=1, symmetry=0. Seedphase changes variable polarity only.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
constexpr int N=7,Q=8,RAW=N*Q*Q*Q*Q;
const string seed[N]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
int raw(int i,int h,int a,int b,int x){return ((((i*8+h)*8+a)*8+b)*8+x)+1;}
int sg(int i,int h,int a,int b){return (seed[i][7*((a^h)-1)+(b^h)-1]-'0')^h;}
struct Writer{
    ofstream out; int vars=RAW; uint64_t clauses=0,lits=0; int maxlen=0; string filename;
    Writer(string p):out(p+".cnf.tmp"),filename(p+".cnf"){ if(!out)throw runtime_error("open"); }
    int fresh(){return ++vars;}
    void clause(const vector<int>& v){for(int x:v){assert(x && abs(x)<=vars);out<<x<<' ';}out<<"0\n";clauses++;lits+=v.size();maxlen=max(maxlen,(int)v.size());}
    void close(){out.close();ifstream in(filename+".tmp");ofstream dst(filename);dst<<"p cnf "<<vars<<' '<<clauses<<"\n";dst<<in.rdbuf();dst.close();in.close();remove((filename+".tmp").c_str());cerr<<"vars "<<vars<<" clauses "<<clauses<<" lits "<<lits<<" maxlen "<<maxlen<<"\n";}
};
int subgroup=1;bool seedphase=false;
int rep(int h){int r=h;for(int s=0;s<8;s++)if((subgroup>>s)&1)r=min(r,h^s);return r;}
int hit(int i,int h,int a,int b,int x){int t=h^rep(h);h^=t;a^=t;b^=t;x^=t;assert(h!=a&&h!=b&&h!=x&&a!=x&&b!=x);int v=raw(i,h,a,b,x);return seedphase&&sg(i,h,a,b)==x?-v:v;}
using State=array<int,2>;
struct PairEncoding{
    int h,k;vector<int> C;vector<State> S;int idx[8][8];Writer& w; string mode;int H[N][8][8][8]={};
    PairEncoding(int a,int b,Writer& f,string m):h(a),k(b),w(f),mode(m){for(auto & row:idx)for(int & q:row)q=-1;for(int x=0;x<Q;x++)if(x!=h&&x!=k)C.push_back(x);for(int a:C)for(int b:C)if(a!=b){idx[a][b]=S.size();S.push_back({a,b});}assert(S.size()==30);}
    void addhits(vector<int>& cl,int i,int a,int x,int b){assert(i>=0&&i<N&&a!=x&&b!=x);if(mode=="reachhit"||mode=="reacheq"){int v=H[i][a][x][b];assert(v);cl.push_back(v);}else{cl.push_back(hit(i,h,a,b,x));cl.push_back(hit(i,k,a,b,x));}}
    void createH(){for(int i=0;i<N;i++)for(int x:C)for(int a:C)if(a!=x)for(int b:C)if(b!=x){int v=H[i][a][x][b]=w.fresh();int p=hit(i,h,a,b,x),q=hit(i,k,a,b,x);w.clause({-v,p,q});if(mode=="reacheq"){w.clause({-p,v});w.clause({-q,v});}}}
    void pathhits(vector<int>&cl,int start,const vector<int>&p){for(int j=0;j+2<(int)p.size();j++)addhits(cl,(start+j)%N,p[j],p[j+1],p[j+2]);}
    // p=(x6,x0,x1,...); after L arcs, terminal ordered state is (p[L],p[L+1]).
    template<class F> void paths(State s,int L,F f){vector<int> p={s[0],s[1]};auto rec=[&](auto&&self,int d)->void{if(d==L){f(p,idx[p[L]][p[L+1]]);return;}for(int x:C)if(x!=p.back()){p.push_back(x);self(self,d+1);p.pop_back();}};rec(rec,0);}
    void direct(){for(int si=0;si<30;si++)paths(S[si],7,[&](const vector<int>&p,int t){if(t!=si)return;vector<int>cl;pathhits(cl,0,p);w.clause(cl);});}
    void split(){int z[30][30];for(int s=0;s<30;s++)for(int t=0;t<30;t++)z[s][t]=w.fresh();for(int s=0;s<30;s++)paths(S[s],3,[&](const vector<int>&p,int t){vector<int>cl={-z[s][t]};pathhits(cl,0,p);w.clause(cl);});for(int t=0;t<30;t++)paths(S[t],4,[&](const vector<int>&p,int s){vector<int>cl={z[s][t]};pathhits(cl,3,p);w.clause(cl);});}
    // R_j(s,t) overapproximates reachability after j arcs. Only reachable/can-return states are allocated.
    void reach(){if(mode=="reachhit"||mode=="reacheq")createH();for(int si=0;si<30;si++){
        auto s=S[si];int R[6][30]={};for(int t=0;t<30;t++){if(S[t][0]!=s[1])R[2][t]=w.fresh();R[3][t]=w.fresh();R[4][t]=w.fresh();if(S[t][1]!=s[0])R[5][t]=w.fresh();}
        paths(s,2,[&](const vector<int>&p,int t){vector<int> cl={R[2][t]};pathhits(cl,0,p);w.clause(cl);});
        for(int j=2;j<=4;j++)for(int t=0;t<30;t++)if(R[j][t])for(int x:C)if(x!=S[t][1]){int u=idx[S[t][1]][x];if(!R[j+1][u])continue;vector<int> cl={-R[j][t],R[j+1][u]};addhits(cl,j,S[t][0],S[t][1],x);w.clause(cl);}
        for(int t=0;t<30;t++)if(R[5][t]){vector<int> cl={-R[5][t]};addhits(cl,5,S[t][0],S[t][1],s[0]);addhits(cl,6,S[t][1],s[0],s[1]);w.clause(cl);}
    }}
};
int main(int argc,char**argv){if(argc<3){cerr<<"usage mode prefix [seedphase] [symmetry] [subgroup]\n";return 2;}string mode=argv[1],prefix=argv[2];seedphase=argc>3&&atoi(argv[3]);bool symmetry=argc>4&&atoi(argv[4]);if(argc>5)subgroup=atoi(argv[5]);if(!(subgroup&1)||subgroup>=256)throw runtime_error("subgroup");for(int a=0;a<8;a++)for(int b=0;b<8;b++)if((subgroup>>a&1)&&(subgroup>>b&1)&&!(subgroup>>(a^b)&1))throw runtime_error("not subgroup");if(symmetry&&subgroup!=1)throw runtime_error("symmetry only trivial subgroup");
    Writer w(prefix);for(int i=0;i<N;i++)for(int h=0;h<Q;h++)if(rep(h)==h)for(int a=0;a<Q;a++)if(a!=h)for(int b=0;b<Q;b++)if(b!=h){vector<int>v;for(int x=0;x<Q;x++)if(x!=h&&x!=a&&x!=b)v.push_back(hit(i,h,a,b,x));w.clause(v);for(int a=0;a<(int)v.size();a++)for(int b=0;b<a;b++)w.clause({-v[a],-v[b]});}
    if(symmetry){w.clause({hit(0,0,1,1,6)});w.clause({hit(0,0,1,6,3)});}
    uint64_t base=w.clauses;int np=0;for(int h=0;h<Q;h++)for(int k=h+1;k<Q;k++){bool canonical=true;for(int s=0;s<Q;s++)if(subgroup>>s&1){int a=h^s,b=k^s;if(make_pair(min(a,b),max(a,b))<make_pair(h,k)){canonical=false;break;}}if(!canonical)continue;np++;PairEncoding pe(h,k,w,mode);if(mode=="direct")pe.direct();else if(mode=="split")pe.split();else if(mode=="reach"||mode=="reachhit"||mode=="reacheq")pe.reach();else throw runtime_error("mode");}
    cerr<<"onehot+symmetry "<<base<<" pairs "<<np<<" pair-clauses "<<w.clauses-base<<"\n";w.close();
    return 0;
}
