#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U=uint32_t;using G=std::vector<U>;
static U bit(int i){return U(1)<<i;}
static int take(U&m){int x=__builtin_ctz(m);m&=m-1;return x;}
static int literal(const G&g){int n=g.size();U all=bit(n)-1;
    for(int k=n;k>=0;--k)for(U s=0;s<=all;++s)if(__builtin_popcount(s)==k){U w=s;
        while(w){U b=all^w,t=0;while(b){U q=g[take(b)]&w;if(q&&!(q&(q-1))){t=q;break;}}
            if(!t)break;w^=t;}if(!w)return k;}
    std::abort();}
static G induce(const G&g,U s){std::vector<int>v;while(s)v.push_back(take(s));G a(v.size());
    for(int i=0;i<(int)v.size();++i)for(int j=0;j<(int)v.size();++j)if(g[v[i]]&bit(v[j]))a[i]|=bit(j);return a;}
static bool twin(const G&g,int a,int b){return !((g[a]^g[b])&~(bit(a)|bit(b)));}
static G trim(const G&g){U s=bit(g.size())-1,keep=0;while(s){int a=take(s);keep|=bit(a);bool second=false;
    for(U r=s;r;){int b=take(r);if(twin(g,a,b)){s^=bit(b);if(!second){keep|=bit(b);second=true;}}}}return induce(g,keep);}
// Residual triangular rank; B fixed, D shrinks strictly.
static int rank_rec(const G&g,const G&h,U B,U D,std::vector<int>&memo){int&ans=memo[D];if(ans>=0)return ans;ans=0;
    for(U r=B;r;){int a=take(r);if(g[a]&D)ans=std::max(ans,1+rank_rec(g,h,B,D&h[a],memo));}return ans;}
static std::pair<bool,bool> active_missing(const G&g,const G&h,U B,U D){U activeD=0,activeB=0;
    for(U r=B;r;){int a=take(r);U t=g[a]&D;if(t){activeD|=t;activeB|=bit(a);}}
    for(U r=activeB;r;){int a=take(r);if(h[a]&activeD)return {true,true};}return {activeD!=0,false};}
static int structural(const G&original,bool&f5,bool&f6,bool&f7,bool&q5,bool&q6){U s=0;for(int a=0;a<(int)original.size();++a)if(original[a])s|=bit(a);
    G g=induce(original,s);int n=g.size();U all=bit(n)-1;f5=f6=f7=q5=q6=false;if(!n)return 0;G h(n),nt(n);
    for(int a=0;a<n;++a){h[a]=all&~(g[a]|bit(a));for(int b=0;b<n;++b)if(!twin(g,a,b))nt[a]|=bit(b);}
    auto nonTwinPair=[&](U x){while(x){int a=take(x);if(nt[a]&x)return true;}return false;};int ans=1;
    if(nonTwinPair(all))ans=2;for(int x=0;x<n;++x)if(nonTwinPair(h[x]))ans=3;
    for(int x=0;x<n;++x)for(int z=x+1;z<n;++z)if(nt[x]&bit(z)){U D=h[x]&h[z];
        for(U du=D;du;){int u=take(du);for(U dv=du&nt[u];dv;){int v=take(dv);U B=h[u]&h[v];
            auto [edge,missing]=active_missing(g,h,B,D);f5|=edge;f6|=missing;
            for(U rr=B;rr;){int a=take(rr);if((g[a]&D)&&active_missing(g,h,B,D&h[a]).second)f7=true;}
            std::vector<int>memo(bit(n),-1);ans=std::max(ans,4+rank_rec(g,h,B,D,memo));}}}
    // Canonical looped twin quotient criterion for mz>=5.
    std::vector<int>rep,kind,cl(n,-1);for(int a=0;a<n;++a)if(cl[a]<0){int k=rep.size(),s=0,t=-1;rep.push_back(a);
        for(int b=a;b<n;++b)if(twin(g,a,b)){assert(cl[b]<0);cl[b]=k;++s;if(b!=a)t=b;}kind.push_back(s==1?0:((h[a]&bit(t))?1:-1));}
    int m=rep.size();G loop(m),weak(m);for(int a=0;a<m;++a){for(int b=0;b<m;++b)if(a!=b&&(h[rep[a]]&bit(rep[b])))loop[a]|=bit(b);
        weak[a]=loop[a];if(kind[a]==1)loop[a]|=bit(a);if(kind[a]!=-1)weak[a]|=bit(a);}
    for(int x=0;x<m;++x)for(int z=x+1;z<m;++z){U D=loop[x]&loop[z];for(U r=D;r;){int u=take(r);for(U vset=r;vset;){int v=take(vset);U B=loop[u]&loop[v],activeB=0,activeD=0;
        for(U bb=B;bb;){int a=take(bb);U missing=D&~weak[a];if(missing){q5=true;activeB|=bit(a);activeD|=missing;}}
        for(U bb=activeB;bb;){int a=take(bb);if(loop[a]&activeD)q6=true;}}}}
    return ans;}
static void check(const G&g,uint64_t&count){int mz=literal(g);bool f5,f6,f7,q5,q6;int a=structural(g,f5,f6,f7,q5,q6);
    if(a!=mz||f5!=(mz>=5)||f6!=(mz>=6)||f7!=(mz>=7)||q5!=f5||q6!=f6||literal(trim(g))!=mz){
        std::cerr<<"mismatch n="<<g.size()<<" literal="<<mz<<" rank="<<a<<" bits="<<f5<<f6<<f7<<q5<<q6<<'\n';for(auto x:g)std::cerr<<x<<' ';std::cerr<<'\n';std::abort();}++count;}
int main(int argc,char**argv){int max_n=argc>1?std::stoi(argv[1]):7;uint64_t total=0;
    for(int n=0;n<=max_n;++n){int e=n*(n-1)/2;uint64_t begin=total;for(uint64_t mask=0;mask<(uint64_t(1)<<e);++mask){G g(n);int k=0;
        for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if(mask&(uint64_t(1)<<k)){g[i]|=bit(j);g[j]|=bit(i);}check(g,total);}std::cout<<"n="<<n<<" graphs="<<total-begin<<" PASS"<<std::endl;}
    std::mt19937_64 rng(31042026);uint64_t begin=total;for(int n=8;n<=12;++n)for(int it=0;it<1000;++it){G g(n);unsigned threshold=it%9+1;
        for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(rng()%10<threshold){g[i]|=bit(j);g[j]|=bit(i);}check(g,total);}
    std::cout<<"seeded graphs="<<total-begin<<" PASS; total="<<total<<std::endl;}
