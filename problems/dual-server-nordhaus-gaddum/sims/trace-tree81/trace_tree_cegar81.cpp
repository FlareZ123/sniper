#include <bits/stdc++.h>
using namespace std;
extern "C" {void* ipasir_init(); void ipasir_release(void*); void ipasir_add(void*,int); int ipasir_solve(void*); int ipasir_val(void*,int);}
using U=uint32_t;
struct W{U S,R,A;};
struct Solver{
 void* p=ipasir_init(); int n=0; long long m=0; vector<vector<int>> more;
 void add(const vector<int>& a, bool record=true){for(int x:a)ipasir_add(p,x);ipasir_add(p,0);m++;if(record)more.push_back(a);}
 void read(string file){ifstream f(file);string x,y;long long z;f>>x>>y>>n>>z; vector<int>a;int v;while(f>>v){if(v)a.push_back(v);else{add(a,false);a.clear();}}if(m!=z)throw runtime_error("clause mismatch");}
};
int main(int argc,char**argv){if(argc<5)return 2;int d=atoi(argv[1]),c=9-d,N=17-d;string base=argv[2],wfile=argv[3],out=argv[4];int E[16][16]={},T[16][8]={};int v=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)E[i][j]=E[j][i]=++v;for(int i=0;i<N;i++)for(int a=0;a<d;a++)T[i][a]=++v;
 Solver sol;sol.read(base);ofstream wf(wfile);vector<W> all;U full=(1u<<N)-1, tfull=(1u<<d)-1;for(U S=0;S<=full;S++)if(__builtin_popcount(S)==c){for(U R=S;;R=(R-1)&S){for(U A=1;A<(1u<<(d-1));A++)all.push_back({S,R,A});if(!R)break;}}
 mt19937 gen(20261213);shuffle(all.begin(),all.end(),gen);unordered_map<uint64_t,int> cache;set<tuple<U,U,U>> seen;
 auto miss=[&](int w,U C,U A){uint64_t key=(((uint64_t)w<<N)|C)<<d|A;auto it=cache.find(key);if(it!=cache.end())return it->second;int x=++sol.n;cache[key]=x;vector<int> cl{x};for(int u=0;u<N;u++)if(C>>u&1){sol.add({-x,-E[w][u]});cl.push_back(E[w][u]);}for(int a=0;a<d;a++)if(A>>a&1){sol.add({-x,-T[w][a]});cl.push_back(T[w][a]);}sol.add(cl);return x;};
 auto addw=[&](W w){vector<int> cl;for(int u=0;u<N;u++)if(!(w.S>>u&1)){cl.push_back(miss(u,w.R,w.A));cl.push_back(miss(u,w.S^w.R,tfull^w.A));}sol.add(cl);wf<<w.S<<' '<<w.R<<' '<<w.A<<'\n';seen.emplace(w.S,w.R,w.A);};
 int it=0;long long nw=0;int cap=argc>5?atoi(argv[5]):128;while(true){int stat=ipasir_solve(sol.p);if(stat!=10){cerr<<"solve status "<<stat<<" iterations "<<it<<" witnesses "<<nw<<" vars "<<sol.n<<" clauses "<<sol.m<<"\n";if(stat!=20)return 3;break;}U e[16]={},t[16]={};for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(ipasir_val(sol.p,E[i][j])>0){e[i]|=1u<<j;e[j]|=1u<<i;}for(int i=0;i<N;i++)for(int a=0;a<d;a++)if(ipasir_val(sol.p,T[i][a])>0)t[i]|=1u<<a;
 vector<W> good;for(auto w:all){bool ok=true;U white=full^w.S;while(white){int u=__builtin_ctz(white);white&=white-1;if(!((e[u]&w.R)||(t[u]&w.A))||!((e[u]&(w.S^w.R))||(t[u]&(tfull^w.A)))){ok=false;break;}}if(ok){if(seen.count({w.S,w.R,w.A}))throw runtime_error("previous witness satisfied");good.push_back(w);if((int)good.size()>=cap)break;}}
 if(good.empty()){cerr<<"REAL PROJECTION MODEL it="<<it<<"\n";for(int u=0;u<N;u++)cerr<<e[u]<<' '<<t[u]<<'\n';return 10;}for(auto w:good)addw(w);nw+=good.size();it++;wf.flush();if(it%10==0)cerr<<"iter "<<it<<" witnesses "<<nw<<" vars "<<sol.n<<" clauses "<<sol.m<<"\n";
 }
 wf.close();ifstream f(base);string line;getline(f,line);ofstream o(out);o<<"p cnf "<<sol.n<<' '<<sol.m<<'\n';while(getline(f,line))o<<line<<'\n';for(auto& cl:sol.more){for(int x:cl)o<<x<<' ';o<<"0\n";}ipasir_release(sol.p);
}
