#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <set>
using namespace std;
using U=uint64_t;
struct Vec { int x,y,z; };
int norm(Vec v){return (v.x*v.x+v.y*v.y+v.z*v.z)%7;}
int dot(Vec v,Vec w){return (v.x*w.x+v.y*w.y+v.z*w.z)%7;}
struct Sums {
    // 7 planes, 7 bytes in each plane, 7 bits per byte.
    array<U,7> p{};
    bool get(Vec v)const{return (p[v.x]>>(8*v.y+v.z))&1;}
    Sums extend(Vec v)const {
        Sums out=*this;
        constexpr U M=0x007f7f7f7f7f7f7fULL;
        constexpr U R=0x00ffffffffffffffULL;
        // Translate y by rotating seven bytes; translate z by rotating seven bits inside each byte.
        const int by=8*v.y;
        const U hm=U((1<<v.z)-1)*0x0001010101010101ULL, lm=M^hm;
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
array<U,20> nodes{};
vector<U> solutions;
int target;
U filter(U c,const Sums& s){
    U viable=0;
    for(;c;c&=c-1){int i=__builtin_ctzll(c);if(!s.get(neg[i]))viable|=U(1)<<i;}
    return viable;
}
void dfs(U selected, U candidates, Sums const& s,int d){
    ++nodes[d];
    if(d==target){solutions.push_back(selected);return;}
    candidates=filter(candidates,s);
    while(__builtin_popcountll(candidates)>=target-d){
        int i=__builtin_ctzll(candidates); U bit=U(1)<<i;
        candidates^=bit;
        dfs(selected|bit,candidates,s.extend(V[i]),d+1);
    }
}
void selftest(){
    for(int x=0;x<7;x++)for(int y=0;y<7;y++)for(int z=0;z<7;z++){
        Sums s; s.p[x]=U(1)<<(8*y+z);
        for(int a=0;a<7;a++)for(int b=0;b<7;b++)for(int c=0;c<7;c++){
            auto t=s.extend({a,b,c}); Sums ref=s;ref.p[(x+a)%7]|=U(1)<<(8*((y+b)%7)+(z+c)%7);
            assert(t.p==ref.p);
        }
    }
}
int main(int argc,char**argv){
    selftest();
    int a=argc>1?atoi(argv[1]):3;target=argc>2?atoi(argv[2]):14;
    assert(a>=0&&a<7&&target>=1&&target<=18);
    for(int x=0;x<7;x++)for(int y=0;y<7;y++)for(int z=0;z<7;z++)if((x||y||z)&&norm({x,y,z})==a)V.push_back({x,y,z});
    assert(V.size()<=63);
    for(auto v:V)neg.push_back({(7-v.x)%7,(7-v.y)%7,(7-v.z)%7});
    Sums s;s.p[0]=1;dfs(1,((U(1)<<V.size())-1)^1,s.extend(V[0]),1);
    printf("norm=%d points=%zu target=%d root=(%d,%d,%d) rooted_solutions=%zu\n",a,V.size(),target,V[0].x,V[0].y,V[0].z,solutions.size());
    printf("nodes:");for(int d=1;d<=target;d++)printf(" %llu",(unsigned long long)nodes[d]);puts("");
    for(U sol:solutions){for(int i=0;i<(int)V.size();i++)if(sol>>i&1)printf("%d%d%d ",V[i].x,V[i].y,V[i].z);puts("");}
}
