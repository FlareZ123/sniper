#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct M{Mask cells; unsigned r,c,s;};
int L[5][5], colused[5]; long long squares=0, p2=0,p3=0,failed2=0,failed3=0;
vector<array<int,5>> perms;
const int exceptions[18][3]={{10,12,36},{10,18,24},{10,18,36},{12,10,18},{12,36,40},{18,10,12},{18,10,18},{18,24,40},{18,36,40},{24,18,10},{24,40,36},{36,12,10},{36,18,10},{36,40,24},{36,40,36},{40,24,18},{40,36,12},{40,36,18}};
int pop(unsigned x){return __builtin_popcount(x);}
bool feasible(M x){if((pop((x.r^x.c^x.s)&0b101010))%2)return false;for(auto &e:exceptions)if(x.r==e[0]&&x.c==e[1]&&x.s==e[2])return false;return true;}
bool disj(M x,M y){return !(x.r&y.r)&&!(x.c&y.c)&&!(x.s&y.s);}
M join(M x,M y){return {x.cells|y.cells,x.r|y.r,x.c|y.c,x.s|y.s};}
bool shifts(M p,int k,const vector<M>& qs){for(M q:qs)if(!(p.cells&q.cells)){
 int O=3*(5-k-2)+pop(p.r&q.r)+pop(p.c&q.c)+pop(p.s&q.s);if(O<6)return true;
 }return false;}
void print_fail(M p,int k){cerr<<"fail k="<<k<<" P="<<p.cells<<" square\n";for(auto& row:L){for(int x:row)cerr<<x+1<<" ";cerr<<"\n";}}
void check(){squares++;vector<M> cells;for(int r=0;r<5;r++)for(int c=0;c<5;c++)cells.push_back({1u<<(5*r+c),1u<<(r+1),1u<<(c+1),1u<<(L[r][c]+1)});vector<M> pairs,qs;for(int i=0;i<25;i++)for(int j=i+1;j<25;j++)if(disj(cells[i],cells[j])){M p=join(cells[i],cells[j]);pairs.push_back(p);if(feasible(p))qs.push_back(p);}assert(pairs.size()==150);
 for(M p:pairs){p2++;if(!shifts(p,2,qs)){failed2++;if(failed2<=5)print_fail(p,2);}int j=31-__builtin_clz(p.cells);for(int k=j+1;k<25;k++)if(disj(p,cells[k])){p3++;M pp=join(p,cells[k]);if(!shifts(pp,3,qs)){failed3++;if(failed3<=5)print_fail(pp,3);}}}
}
void generate(int r){if(r==5){check();return;}for(auto p:perms){bool ok=true;for(int c=0;c<5;c++)if(colused[c]&(1<<p[c])){ok=false;break;}if(!ok)continue;for(int c=0;c<5;c++){L[r][c]=p[c];colused[c]|=1<<p[c];}generate(r+1);for(int c=0;c<5;c++)colused[c]^=1<<p[c];}}
int main(){array<int,5> p{0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));generate(0);cout<<"squares "<<squares<<" pairs "<<p2<<" triples "<<p3<<" fail2 "<<failed2<<" fail3 "<<failed3<<"\n";assert(squares==161280);assert(!failed2&&!failed3);}
