#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
using U=uint64_t;
constexpr int Q=7,N=343;
using P=std::array<int,3>;
int enc(P a){return (a[0]*Q+a[1])*Q+a[2];}
P dec(int r){return {r/49,(r/7)%7,r%7};}
int plus(int a,int b){auto x=dec(a),y=dec(b);return enc({(x[0]+y[0])%Q,(x[1]+y[1])%Q,(x[2]+y[2])%Q});}
int neg(int a){auto x=dec(a);return enc({(Q-x[0])%Q,(Q-x[1])%Q,(Q-x[2])%Q});}
int dot(int a,int b){auto x=dec(a),y=dec(b);return (x[0]*y[0]+x[1]*y[1]+x[2]*y[2])%Q;}
std::vector<int> sphere;
int idx[N];
std::array<std::array<uint16_t,N>,42> trans;
U forb[N]{};
bool seen[N]{};
int sums[N],ns=1;
U census[43]{};
int maximum=0;
std::set<U> maxima;
U extend(int i,U banned){int old=ns;assert(!seen[neg(sphere[i])]);for(int j=0;j<old;++j){int v=trans[i][sums[j]];if(!seen[v]){seen[v]=true;sums[ns++]=v;banned|=forb[v];}}return banned;}
void undo(int old){while(ns>old)seen[sums[--ns]]=false;}
void dfs(U remaining,U banned,U selected,int depth){++census[depth];if(depth>maximum){maximum=depth;maxima.clear();}if(depth==maximum)maxima.insert(selected);U choices=remaining&~banned;while(choices){int i=__builtin_ctzll(choices);U bit=U(1)<<i;choices^=bit;remaining&=~bit;int old=ns;U b=extend(i,banned);dfs(remaining,b,selected|bit,depth+1);undo(old);}}
int transform(int v,const P &a){auto x=dec(v);auto u=dec(a[0]),w=dec(a[1]),z=dec(a[2]);P out{};for(int j=0;j<3;j++)out[j]=(x[0]*u[j]+x[1]*w[j]+x[2]*z[j])%Q;return enc(out);}
int main(){for(int r=0;r<N;r++)idx[r]=-1;for(int r=0;r<N;r++)if(dot(r,r)==1){idx[r]=sphere.size();sphere.push_back(r);}assert(sphere.size()==42&&sphere[0]==1);for(int i=0;i<42;i++){for(int r=0;r<N;r++)trans[i][r]=plus(sphere[i],r);forb[neg(sphere[i])]=U(1)<<i;}seen[0]=true;sums[0]=0;U banned=extend(0,0);dfs(((U(1)<<42)-1)^1,banned,1,1);
std::cout<<"depth census (all valid sets containing e; no cardinality pruning)\n";for(int i=1;i<=maximum;i++)std::cout<<i<<" "<<census[i]<<"\n";std::cout<<"maximum "<<maximum<<" containing e "<<maxima.size()<<"\n";
assert(maximum==13&&maxima.size()==104);
// Check the subset sums of a published representative by direct, unpruned 2^13 enumeration.
std::vector<P> witness={{0,0,1},{0,1,0},{0,2,5},{0,5,5},{2,0,2},{2,0,5},{2,2,0},{2,3,3},{2,3,4},{2,4,3},{2,4,4},{2,5,0},{4,3,5}};
U rep=0;std::array<int,8192> direct{};std::set<int> reached={0};for(auto p:witness){assert(idx[enc(p)]>=0);rep|=U(1)<<idx[enc(p)];}assert(__builtin_popcountll(rep)==13&&maxima.count(rep));for(int m=1;m<(1<<13);m++){int j=__builtin_ctz(m);direct[m]=plus(direct[m&(m-1)],enc(witness[j]));assert(direct[m]!=0);reached.insert(direct[m]);}assert(reached.size()==343);
// Enumerate orthogonal maps by images of the standard basis; compare the exact sets, not just sizes.
std::set<U> orbit,through_e;int group=0,stabilizer=0;for(int a:sphere)for(int b:sphere)if(dot(a,b)==0)for(int c:sphere)if(dot(a,c)==0&&dot(b,c)==0){++group;U img=0;for(auto p:witness){int t=transform(enc(p),{a,b,c});assert(idx[t]>=0);img|=U(1)<<idx[t];}assert(__builtin_popcountll(img)==13);orbit.insert(img);if(img&1)through_e.insert(img);if(img==rep)++stabilizer;}assert(group==672&&orbit.size()==336&&stabilizer==2&&through_e==maxima);std::cout<<"group "<<group<<" orbit "<<orbit.size()<<" stabilizer "<<stabilizer<<" subset sums "<<reached.size()<<" exact sets match PASS\n";
}
