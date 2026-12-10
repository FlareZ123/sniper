// Independent canonicalization of contraction-census label tuples and all
// possible single-label replacements, relative to the unchanged basis.
#define main contraction_main
#include "ContractionOneDouble79.cpp"
#undef main
#include <map>
#include <fstream>
using Tuple=array<int,12>;
struct Coord{Mat inv;array<Vec,4>b;};
Coord coord(const Tuple&t,int omit){Coord c{};vector<Vec>b;for(int g=0;g<12&&b.size()<4;g++)if(g!=omit){auto v=b;v.push_back(dec(t[g]));if(rankv(v)>(int)b.size())b.push_back(v.back());}assert(b.size()==4);copy(b.begin(),b.end(),c.b.begin());for(int j=0;j<4;j++){Lin<4>L;for(int i=0;i<4;i++){Lin<4>::R r{};for(int k=0;k<4;k++)r[k]=b[i][k];r[4]=i==j;L.add(r);}auto x=L.solve({});for(int k=0;k<4;k++)c.inv[j][k]=x[k];}return c;}
Tuple normalized(const Tuple&t,const Coord&c,int omit){Tuple v{};for(int g=0;g<12;g++)if(g!=omit)v[g]=enc(mv(c.inv,dec(t[g])));return v;}
int back(int v,const Coord&c){Vec x{},a=dec(v);for(int k=0;k<4;k++)x=plusv(x,c.b[k],a[k]);return enc(x);}
// All translations t_A+t_B+t_C=0, both common linear low-bit maps fixing
// direction 1, and B/C interchange. A remains the double row.
vector<Tuple> orbit(const Tuple&t){vector<Tuple> v;for(int sw=0;sw<2;sw++)for(int l=0;l<2;l++)for(int a=0;a<4;a++)for(int b=0;b<4;b++){array<int,3>s{a,b,a^b};Tuple q{};for(int r=0;r<3;r++)for(int j=0;j<4;j++){int k=j^((l&&(j&2))?1:0);q[4*r+j]=t[4*((sw&&r)?3-r:r)+(k^s[r])];}v.push_back(q);}return v;}
int main(int argc,char**argv){assert(argc==2);init();ifstream in(argv[1]);assert(in);set<Tuple> raw,canon;Tuple t{};while(in>>t[0]){for(int g=1;g<12;g++){in>>t[g];assert(in);}raw.insert(t);}for(auto&u:raw){Tuple best{};best.fill(625);for(auto&v:orbit(u))best=min(best,normalized(v,coord(v,-1),-1));canon.insert(best);}cerr<<"raw "<<raw.size()<<" canonical "<<canon.size()<<"\n";
 array<map<Tuple,set<int>>,12> lookup;for(auto&u:canon)for(auto&v:orbit(u))for(int g=4;g<12;g++){auto c=coord(v,g);lookup[g][normalized(v,c,g)].insert(enc(mv(c.inv,dec(v[g]))));}
 map<int,int> sizes;int total=0;for(auto&u:canon){for(int x:u)cout<<x<<" ";for(int g=4;g<12;g++){auto c=coord(u,g);auto p=lookup[g].find(normalized(u,c,g));assert(p!=lookup[g].end());vector<int> d;for(int x:p->second)d.push_back(back(x,c));sort(d.begin(),d.end());assert(binary_search(d.begin(),d.end(),u[g]));cout<<d.size()<<" ";for(int x:d)cout<<x<<" ";++sizes[d.size()];total+=d.size();}cout<<"\n";}
 cerr<<"punctured total "<<total;for(auto[k,n]:sizes)cerr<<" size "<<k<<":"<<n;cerr<<"\n";
}
