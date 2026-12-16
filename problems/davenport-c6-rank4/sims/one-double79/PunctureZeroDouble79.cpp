// Full zero-double orbit and all twelve punctured singleton domains.
#define main contraction_main
#include "ContractionOneDouble79.cpp"
#undef main
#include <map>
#include <fstream>
using Tuple=array<int,12>;
struct Coord{Mat inv;array<Vec,4>b;int rank;};
Coord coord(const Tuple&t,int omit){Coord c{};vector<Vec>b;for(int g=0;g<12&&b.size()<4;g++)if(g!=omit){auto v=b;v.push_back(dec(t[g]));if(rankv(v)>(int)b.size())b.push_back(v.back());}c.rank=b.size();assert(c.rank>=3);for(int j=0;j<4&&b.size()<4;j++){auto v=b;v.push_back(e(j));if(rankv(v)>(int)b.size())b.push_back(v.back());}assert(b.size()==4);copy(b.begin(),b.end(),c.b.begin());for(int j=0;j<4;j++){Lin<4>L;for(int i=0;i<4;i++){Lin<4>::R r{};for(int k=0;k<4;k++)r[k]=b[i][k];r[4]=i==j;L.add(r);}auto x=L.solve({});for(int k=0;k<4;k++)c.inv[j][k]=x[k];}return c;}
Tuple normalized(const Tuple&t,const Coord&c,int omit){Tuple v{};for(int g=0;g<12;g++)if(g!=omit)v[g]=enc(mv(c.inv,dec(t[g])));return v;}
int back(int v,const Coord&c){Vec x{},a=dec(v);for(int k=0;k<4;k++)x=plusv(x,c.b[k],a[k]);return enc(x);}
vector<array<int,12>> permutations;
void initperm(){array<int,3>p{0,1,2};do{array<int,3>l{1,2,3};do{for(int a=0;a<4;a++)for(int b=0;b<4;b++){array<int,3>s{a,b,a^b};array<int,12> q{};for(int r=0;r<3;r++)for(int j=0;j<4;j++){int k=j==0?0:l[j-1];q[4*r+j]=4*p[r]+(k^s[r]);}permutations.push_back(q);}}while(next_permutation(l.begin(),l.end()));}while(next_permutation(p.begin(),p.end()));assert(permutations.size()==576);}
Tuple permute(const Tuple&t,const array<int,12>&p){Tuple q{};for(int g=0;g<12;g++)q[g]=t[p[g]];return q;}
int main(int argc,char**argv){assert(argc==2);init();initperm();ifstream in(argv[1]);assert(in);set<Tuple> raw,canon;Tuple t{};while(in>>t[0]){for(int g=1;g<12;g++){in>>t[g];assert(in);}raw.insert(normalized(t,coord(t,-1),-1));}auto pending=raw;while(!pending.empty()){Tuple u=*pending.begin(),best{};best.fill(625);for(auto&p:permutations){auto v=permute(u,p);auto w=normalized(v,coord(v,-1),-1);best=min(best,w);pending.erase(w);}canon.insert(best);}cerr<<"raw "<<raw.size()<<" canonical "<<canon.size()<<"\n";
 array<map<Tuple,set<int>>,12> lookup;int lowrank=0;for(auto&u:canon){set<Tuple> orb;for(auto&p:permutations){auto v=permute(u,p);orb.insert(normalized(v,coord(v,-1),-1));}for(auto&v:orb)for(int g=0;g<12;g++){auto c=coord(v,g);auto key=normalized(v,c,g);if(c.rank==3){lookup[g][key].insert(625);++lowrank;}else lookup[g][key].insert(enc(mv(c.inv,dec(v[g]))));}}
 map<int,int> sizes;int total=0;for(auto&u:canon){for(int x:u)cout<<x<<" ";for(int g=0;g<12;g++){auto c=coord(u,g);auto p=lookup[g].find(normalized(u,c,g));assert(p!=lookup[g].end());vector<int> d;for(int x:p->second)if(x==625){assert(c.rank==3);for(int j=125;j<625;j++)d.push_back(back(j,c));}else d.push_back(back(x,c));sort(d.begin(),d.end());d.erase(unique(d.begin(),d.end()),d.end());assert(binary_search(d.begin(),d.end(),u[g]));cout<<d.size()<<" ";for(int x:d)cout<<x<<" ";++sizes[d.size()];total+=d.size();}cout<<"\n";}
 cerr<<"punctured total "<<total<<" lowrank orbit instances "<<lowrank;for(auto[k,n]:sizes)cerr<<" size "<<k<<":"<<n;cerr<<"\n";
}
