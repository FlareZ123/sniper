#define main censusmain
#include "one_double103.cpp"
#undef main
#include <set>
#include <fstream>
#include <sstream>
using Tuple=array<int,12>;
struct Frame { array<Vec,4> cols{}; Mat inv{}; bool full=false; };
Frame frame(const Tuple&y,int omit=-1){Frame f;vector<Vec>b;for(int g=0;g<12;g++)if(g!=omit){Vec a=decode(y[g]);auto c=b;c.push_back(a);if(rowrank(c)>(int)b.size())b.push_back(a);if(b.size()==4)break;}if(b.size()!=4)return f;
 for(int j=0;j<4;j++)f.cols[j]=b[j];array<array<int,8>,4>m{};for(int i=0;i<4;i++){for(int j=0;j<4;j++)m[i][j]=b[j][i];m[i][i+4]=1;}for(int k=0;k<4;k++){int p=k;while(p<4&&!m[p][k])p++;assert(p<4);swap(m[p],m[k]);int s=inv[m[k][k]];for(int j=k;j<8;j++)m[k][j]=mod(s*m[k][j]);for(int i=0;i<4;i++)if(i!=k){int a=m[i][k];for(int j=k;j<8;j++)m[i][j]=mod(m[i][j]-a*m[k][j]);}}
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)f.inv[i][j]=m[i][j+4];f.full=true;return f;}
Tuple normalize(const Tuple&y,Frame const&f,int omit=-1){assert(f.full);Tuple t{};for(int g=0;g<12;g++)if(g!=omit)t[g]=encode(mv(f.inv,decode(y[g])));return t;}
Vec unnormalize(int x,const Frame&f){Vec v{},c=decode(x);for(int j=0;j<4;j++)v=sum(v,f.cols[j],c[j]);return v;}
template<class F> void orbit(const Tuple&y,F&&fun){for(int sw=0;sw<2;sw++)for(int shear=0;shear<2;shear++)for(int sa=0;sa<4;sa++)for(int sb=0;sb<4;sb++){int shift[3]={sa,sb,sa^sb};Tuple t;for(int r=0;r<3;r++)for(int i=0;i<4;i++){int j=i^(shear&&(i&2)?1:0);int rr=(sw&&r)?3-r:r;t[4*r+i]=y[4*rr+(j^shift[r])];}fun(t);}}
Tuple canon(const Tuple&y){Tuple best;best.fill(625);orbit(y,[&](const Tuple&z){auto f=frame(z);assert(f.full);best=min(best,normalize(z,f));});return best;}
int main(int argc,char**argv){init(4);set<Tuple> raw,can;uint64_t total=0;for(int i=1;i<argc;i++){ifstream f(argv[i]);assert(f);string s;while(getline(f,s))if(s.rfind("SURVIVOR ",0)==0){istringstream in(s);string word;in>>word;Tuple t;for(int&x:t)in>>x;assert(in);raw.insert(t);++total;}}
 for(const auto&t:raw)can.insert(canon(t));cerr<<"systems="<<total<<" raw labels="<<raw.size()<<" canonical="<<can.size()<<endl;
 // A punctured orbit key includes g as a separate index and all other labels
 // in their greedy basis. Any allowed replacement in B or C preserves A and
 // the full four-dimensional span of A with the unchanged other row.
 array<map<Tuple,set<int>>,12> domains;for(const auto&t:can)orbit(t,[&](const Tuple&y){for(int g=4;g<12;g++){auto f=frame(y,g);assert(f.full);auto key=normalize(y,f,g);domains[g][key].insert(encode(mv(f.inv,decode(y[g]))));}});
 map<int,int>sizes;uint64_t tot=0;for(const auto&t:can){for(int x:t)cout<<x<<" ";for(int g=4;g<12;g++){auto f=frame(t,g);auto key=normalize(t,f,g);auto it=domains[g].find(key);assert(it!=domains[g].end());vector<int> actual;for(int x:it->second)actual.push_back(encode(unnormalize(x,f)));sort(actual.begin(),actual.end());assert(binary_search(actual.begin(),actual.end(),t[g]));cout<<actual.size()<<" ";for(int x:actual)cout<<x<<" ";sizes[actual.size()]++;tot+=actual.size();}cout<<"\n";}
 cerr<<"punctured domain total="<<tot<<" sizes";for(auto[k,n]:sizes)cerr<<" "<<k<<":"<<n;cerr<<endl;
}
