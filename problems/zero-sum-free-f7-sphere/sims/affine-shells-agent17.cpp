#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <set>
#include <map>
#include <numeric>
using namespace std;
using U=uint64_t;
struct Vec { int x,y,z; bool operator==(Vec v)const{return x==v.x&&y==v.y&&z==v.z;} bool operator<(Vec v)const{return 49*x+7*y+z<49*v.x+7*v.y+v.z;} };
int norm(Vec v){return (v.x*v.x+v.y*v.y+v.z*v.z)%7;}
int dot(Vec v,Vec w){return (v.x*w.x+v.y*w.y+v.z*w.z)%7;}
Vec sub(Vec v,Vec w){return {(v.x+7-w.x)%7,(v.y+7-w.y)%7,(v.z+7-w.z)%7};}
Vec scale(Vec v,int t){return {v.x*t%7,v.y*t%7,v.z*t%7};}
int id(Vec v){return 49*v.x+7*v.y+v.z;}
using Mat=array<Vec,3>;
Vec act(const Mat&m,Vec v){return {(m[0].x*v.x+m[1].x*v.y+m[2].x*v.z)%7,(m[0].y*v.x+m[1].y*v.y+m[2].y*v.z)%7,(m[0].z*v.x+m[1].z*v.y+m[2].z*v.z)%7};}
struct Sums {
    array<U,7> p{};
    bool get(Vec v)const{return (p[v.x]>>(8*v.y+v.z))&1;}
    Sums extend(Vec v)const {
        Sums out=*this;
        constexpr U M=0x007f7f7f7f7f7f7fULL,R=0x00ffffffffffffffULL;
        const int by=8*v.y;
        const U hm=U((1<<v.z)-1)*0x0001010101010101ULL,lm=M^hm;
        for(int x=0;x<7;x++){
            U q=p[x];
            if(by)q=((q<<by)|(q>>(56-by)))&R;
            if(v.z)q=((q<<v.z)&lm)|((q>>(7-v.z))&hm);
            out.p[(x+v.x)%7]|=q;
        }
        return out;
    }
};
vector<Vec> V,neg;
vector<vector<int>> maps;
vector<U> solutions;
array<U,20> nodes{},canonical_pruned{};
int target;
U filter(U c,const Sums& s){
    U viable=0;
    for(;c;c&=c-1){int i=__builtin_ctzll(c);if(!s.get(neg[i]))viable|=U(1)<<i;}
    return viable;
}
U image(U s,const vector<int>&m){U u=0;for(;s;s&=s-1)u|=U(1)<<m[__builtin_ctzll(s)];return u;}
bool canonical(U s){for(const auto&m:maps){U u=image(s,m),diff=s^u;if(diff&&!(s&(diff&-diff)))return false;}return true;}
void dfs(U selected, U candidates, Sums const& s,int d){
    ++nodes[d];
    if((d<=4||d==target)&&!canonical(selected)){++canonical_pruned[d];return;}
    if(d==target){solutions.push_back(selected);return;}
    candidates=filter(candidates,s);
    while(__builtin_popcountll(candidates)>=target-d){
        int i=__builtin_ctzll(candidates); U bit=U(1)<<i;
        candidates^=bit;
        dfs(selected|bit,candidates,s.extend(V[i]),d+1);
    }
}
int main(int argc,char**argv){
    if(argc!=4){fprintf(stderr,"usage: affine centerType radius target; centerType in 0,1,3\n");return 1;}
    int c=atoi(argv[1]),a=atoi(argv[2]);target=atoi(argv[3]);
    Vec center=c==0?Vec{1,2,3}:c==1?Vec{0,0,1}:Vec{0,1,3};assert(norm(center)==c);
    assert(a>=0&&a<7&&target>=1&&target<=18);
    vector<Vec> shell,units;
    for(int x=0;x<7;x++)for(int y=0;y<7;y++)for(int z=0;z<7;z++){Vec v={x,y,z};if((x||y||z)&&norm(sub(v,center))==a)shell.push_back(v);if(norm(v)==1)units.push_back(v);}
    assert(shell.size()<=63);
    vector<pair<int,Mat>> group;int count=0;
    for(Vec u:units)for(Vec v:units)if(dot(u,v)==0)for(Vec w:units)if(dot(u,w)==0&&dot(v,w)==0){Mat m={u,v,w};++count;for(int t=1;t<=3;t++)if((t*t*a-a)%7==0&&scale(act(m,center),t)==center)group.push_back({t,m});}
    assert(count==672);
    set<Vec> remaining(shell.begin(),shell.end());vector<vector<Vec>> orbits;
    while(!remaining.empty()){
        Vec root=*remaining.begin();set<Vec> orb;
        for(auto [t,m]:group)orb.insert(scale(act(m,root),t));
        for(Vec v:orb){assert(remaining.count(v));remaining.erase(v);}
        orbits.emplace_back(orb.begin(),orb.end());
    }
    sort(orbits.begin(),orbits.end(),[](auto&x,auto&y){return x.size()!=y.size()?x.size()>y.size():x<y;});
    for(auto&orb:orbits)V.insert(V.end(),orb.begin(),orb.end());
    vector<int> idx(343,-1);for(int i=0;i<(int)V.size();i++)idx[id(V[i])]=i;
    for(auto [t,m]:group){vector<int> p;for(Vec v:V){int j=idx[id(scale(act(m,v),t))];assert(j>=0);p.push_back(j);}maps.push_back(p);}
    sort(maps.begin(),maps.end());maps.erase(unique(maps.begin(),maps.end()),maps.end());
    for(auto v:V)neg.push_back({(7-v.x)%7,(7-v.y)%7,(7-v.z)%7});
    Sums s;s.p[0]=1;U all=(U(1)<<V.size())-1;int i=0;
    for(auto&orb:orbits){U rem=all&~((U(1)<<(i+1))-1);dfs(U(1)<<i,rem,s.extend(V[i]),1);i+=orb.size();}
    map<int,U> hist;U total=0;for(U sol:solutions){set<U> orb;for(auto&m:maps)orb.insert(image(sol,m));hist[orb.size()]++;total+=orb.size();}
    printf("center=%d radius=%d points=%zu group=%zu orbits=%zu target=%d extremizer_orbits=%zu total=%llu\n",c,a,V.size(),maps.size(),orbits.size(),target,solutions.size(),(unsigned long long)total);
    printf("nodes:");for(int d=1;d<=target;d++)printf(" %llu",(unsigned long long)nodes[d]);puts("");
    printf("pruned:");for(int d=1;d<=target;d++)printf(" %llu",(unsigned long long)canonical_pruned[d]);puts("");
    printf("orbit hist:");for(auto [k,v]:hist)printf(" %d:%llu",k,(unsigned long long)v);puts("");
    for(U sol:solutions){for(int i=0;i<(int)V.size();i++)if(sol>>i&1)printf("%d%d%d ",V[i].x,V[i].y,V[i].z);puts("");}
}
