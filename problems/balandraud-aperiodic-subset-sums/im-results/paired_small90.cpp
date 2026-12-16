// Independent rank-free small-order paired BGGH census.
// Direct invariant-factor decomposition and increasing-direction DFS.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
using V=std::vector<int>;
int F(int n){ assert(n>=0); return 1+(n+1)*(n+1)/4; }
void types(int left,int prev,V& cur,std::vector<V>& out){
    if(left==1){out.push_back(cur);return;}
    for(int k=prev;k<=left;++k) if(k>=2 && k%prev==0 && left%k==0){
        cur.push_back(k);types(left/k,k,cur,out);cur.pop_back();
    }
}
struct Group{
    int q; V factors,dirs; std::vector<V> add;
    std::vector<std::array<U,49>> trans;
    explicit Group(V f):q(1),factors(std::move(f)){
        for(int x:factors)q*=x;
        assert(q<=49);
        add.assign(q,V(q)); trans.resize(q);
        for(int x=0;x<q;++x)for(int y=0;y<q;++y){
            int a=x,b=y,c=0,stride=1;
            for(int d:factors){c+=((a%d+b%d)%d)*stride;a/=d;b/=d;stride*=d;}
            add[x][y]=c; trans[x][y]=U(1)<<c;
        }
        for(int x=1;x<q;++x){int y=0;while(add[x][y])++y;if(x<y)dirs.push_back(x);}
    }
    U shift(U a,int k) const {
        U out=0;while(a){int i=__builtin_ctzll(a);a&=a-1;out|=trans[k][i];}return out;
    }
};
struct Stats{U profiles=0,nodes=0,pruned=0,terminal=0,bad=0;};
struct Search{
    const Group& G; Stats& s; int threshold;
    void run(int idx,std::array<int,5> weights,int remain,U A,U Y){
        ++s.nodes;
        if(__builtin_popcountll(Y)>=threshold){++s.pruned;return;}
        if(!remain){++s.terminal;if(__builtin_popcountll(A)==G.q)++s.bad;return;}
        if(int(G.dirs.size())-idx<remain)return;
        // Choose next occupied direction, then its weight. Distinct from
        // equal-weight-block enumeration: each decorated subset occurs once.
        for(int i=idx;i<=int(G.dirs.size())-remain;++i){
            int a=G.dirs[i]; std::array<int,5> powers{};
            for(int k=1;k<=4;++k)powers[k]=G.add[powers[k-1]][a];
            for(int w=1;w<=4;++w)if(weights[w]){
                U nextA=A,nextY=Y;
                for(int k=1;k<=w;++k){U Ak=G.shift(A,powers[k]);nextA|=Ak;nextY|=G.shift(Y,powers[k]);if(w>=3 && k<w)nextY|=Ak;}
                --weights[w];run(i+1,weights,remain-1,nextA,nextY);++weights[w];
            }
        }
    }
};
int main(){
    std::array<Stats,2> stats{};int groupCount=0;
    for(int q=1;q<=49;++q){
        int M=2*q;std::vector<V> ts;V cur;types(q,1,cur,ts);
        for(auto f:ts){++groupCount;Group G(f);Stats& s=stats[q%2];
            for(int m=4;m<=19;++m){
                if(!(F(m-1)<M && q+1<F(m)))continue;
                int D=std::max(1,M-F(m)+1);
                for(int r=0;4*r<=m;++r)for(int j=0;4*r+3*j<=m;++j)
                for(int t=0;4*r+3*j+2*t<=m;++t){
                    int b=m-4*r-3*j-2*t, v=j+2*t+b;
                    if(v*v+4*D>2*m-3 || (m-v)%2)continue;
                    int d=(m-v)/2;
                    if(d<2)continue;
                    int z=F(d-1)+F(m-d-1)-1;
                    if(z>=q || q+z>=F(m) || q-z<D)continue;
                    int n=r+j+t+b;
                    if(n>int(G.dirs.size()))continue;
                    ++s.profiles;Search{G,s,std::min(q,F(m)-q)}.run(0,{0,b,t,j,r},n,1,0);
                }
            }
        }
    }
    std::cout<<"group types "<<groupCount<<'\n';
    for(int i=0;i<2;++i){auto s=stats[i];std::cout<<"q parity "<<i<<" profiles "<<s.profiles<<" nodes "<<s.nodes<<" pruned "<<s.pruned<<" terminal "<<s.terminal<<" bad "<<s.bad<<'\n';assert(s.bad==0);}
    assert(stats[0].profiles==203 && stats[1].profiles==117);
}
