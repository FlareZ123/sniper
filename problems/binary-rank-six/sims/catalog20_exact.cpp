#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <vector>
#include <unordered_set>
using namespace std; using U=__uint128_t;
struct Rect{U mask;int cost;unsigned R,C;};
vector<Rect> rects;vector<int> by[128];int weight[128], n,m,ncells,den;unsigned rows[32];int idx[32][32];
long long nodes=0,dead=0;vector<int> path;int bit(U u){uint64_t v=(uint64_t)u;return v?__builtin_ctzll(v):64+__builtin_ctzll((uint64_t)(u>>64));}
int pop(U u){return __builtin_popcountll((uint64_t)u)+__builtin_popcountll((uint64_t)(u>>64));}
struct Key{uint64_t a,b;int d;bool operator==(const Key&)const=default;};struct Hash{size_t operator()(const Key&k)const{return k.a*0x9e3779b97f4a7c15ull ^ k.b*0x94d049bb133111ebull ^ k.d;}};unordered_set<Key,Hash> seen;
bool dfs(U S,int deficit){++nodes;if(!S){assert(deficit==0);return true;}Key k{uint64_t(S),uint64_t(S>>64),deficit};if(!seen.insert(k).second)return false;
 int total=0;for(U u=S;u;u&=u-1)total+=weight[bit(u)];assert((total+deficit)%den==0);int num=(total+deficit)/den;if(num<=0)return false;
 int best=0x7fffffff;vector<int> opts;
 for(U u=S;u;u&=u-1){int i=bit(u),c=0;vector<int> here;for(int j:by[i]){auto&r=rects[j];if(r.cost<=deficit&&(r.mask&S)==r.mask){here.push_back(j);++c;if(c>=best)break;}}if(!c){++dead;return false;}if(c<best){best=c;opts=move(here);if(best==1)break;}}
 for(int j:opts){auto&r=rects[j];path.push_back(j);if(dfs(S^r.mask,deficit-r.cost))return true;path.pop_back();}return false;}
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);assert(f);f>>n>>m>>den;assert(n==18&&m==14&&den==4);for(int i=0;i<n;++i)f>>rows[i];int total=0;for(int i=0;i<n;++i)for(int j=0;j<m;++j)if(rows[i]>>j&1){idx[i][j]=ncells;assert(bool(f>>weight[ncells]));total+=weight[ncells++];}assert(ncells==126&&total==42);string extra;assert(!(f>>extra));
 // Bind the new lower certificate to the frozen catalogue and check every upper certificate.
 ifstream cat(argv[2]);int count;assert(bool(cat>>count)&&count==21);for(int z=1;z<=count;++z){int a,b,k;assert(bool(cat>>dec>>a>>b>>k)&&a>0&&a<31&&b>0&&b<31&&k>0&&k<=(z==20?12:11));vector<unsigned> rem(a);for(int i=0;i<a;++i){assert(bool(cat>>hex>>rem[i]));assert(rem[i]&&!(rem[i]>>b));}if(z==20){assert(a==n&&b==m&&k==12);for(int i=0;i<a;++i)assert(rem[i]==rows[i]);}for(int j=0;j<k;++j){unsigned R,C;assert(bool(cat>>hex>>R>>C));assert(R&&C&&!(R>>a)&&!(C>>b));for(int i=0;i<a;++i)if(R>>i&1){assert((rem[i]&C)==C);rem[i]&=~C;}}for(auto r:rem)assert(r==0);}assert(!(cat>>extra));
 int nrect=0,top=0;for(unsigned C=1;C<(1u<<m);++C){unsigned R=0;for(int i=0;i<n;++i)if((rows[i]&C)==C)R|=1u<<i;for(unsigned S=R;S;S=(S-1)&R){++nrect;U mask=0;int w=0;for(int i=0;i<n;++i)if(S>>i&1)for(int j=0;j<m;++j)if(C>>j&1){int b=idx[i][j];mask|=U(1)<<b;w+=weight[b];}assert(w<=den);if(w<den-2)continue;++top;int k=rects.size();rects.push_back({mask,den-w,S,C});for(U u=mask;u;u&=u-1)by[bit(u)].push_back(k);}}
 cerr<<"DUAL_OK total "<<total<<" rectangles "<<nrect<<" eligible "<<top<<"\n";assert(nrect==12458&&top==6683);bool yes=dfs((U(1)<<ncells)-1,2);cerr<<"DONE feasible11 "<<yes<<" nodes "<<nodes<<" distinct "<<seen.size()<<" dead "<<dead<<"\n";if(yes){assert(path.size()==11);for(int j:path)cout<<hex<<rects[j].R<<' '<<rects[j].C<<'\n';}return yes?1:0;}
