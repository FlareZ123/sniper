#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <limits>
#include <numeric>
#include <chrono>
using namespace std;
using u64=uint64_t;
template<int W> struct Bits {
    array<u64,W> a{};
    bool any()const{for(u64 z:a)if(z)return true;return false;}
    int count()const{int s=0;for(u64 z:a)s+=__builtin_popcountll(z);return s;}
    int first()const{for(int j=0;j<W;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
    bool has(int v)const{return (a[v/64]>>(v%64))&1;}
    void add(int v){a[v/64]|=1ULL<<(v%64);}
    void del(int v){a[v/64]&=~(1ULL<<(v%64));}
    Bits operator&(const Bits&b)const{Bits c;for(int j=0;j<W;j++)c.a[j]=a[j]&b.a[j];return c;}
    bool operator<(const Bits&b)const{for(int j=W-1;j>=0;j--)if(a[j]!=b.a[j])return a[j]<b.a[j];return false;}
    bool operator==(const Bits&b)const{return a==b.a;}
};
template<int W> struct Solver {
    using B=Bits<W>;
    vector<array<int,4>> words;
    vector<int> natural,rank;
    vector<B> comp,labels;
    vector<unsigned> marks;
    array<unsigned,4> axes{};
    vector<B> cells;
    uint64_t visits=0;
    static constexpr int cap=8;
    unsigned all=0;
    int n;
    Solver(array<int,4> q){
        n=q[0]*q[1]*q[2]*q[3];
        // Enumerate the largest alphabet's required groups first.  This is
        // only a search order; the subsequent matching uses natural order.
        for(int x=0;x<n;x++){
            int t=x;array<int,4>w{};
            for(int j=3;j>=0;j--){w[j]=t%q[j];t/=q[j];}
            words.push_back(w);
        }
        natural.resize(n);iota(natural.begin(),natural.end(),0);
        stable_sort(natural.begin(),natural.end(),[&](int a,int b){return (words[a][0]==0)<(words[b][0]==0);});
        auto old=words;rank.resize(n);
        for(int i=0;i<n;i++){words[i]=old[natural[i]];rank[natural[i]]=i;}
        int l=0;array<array<int,4>,4> id{};
        for(int j=0;j<4;j++)for(int x=1;x<q[j];x++){
            id[j][x]=l;axes[j]|=1U<<l;all|=1U<<l;labels.push_back(B{});l++;
        }
        marks.resize(n);comp.resize(n);
        for(int i=0;i<n;i++){
            for(int j=0;j<4;j++)if(words[i][j]){
                int z=id[j][words[i][j]];marks[i]|=1U<<z;labels[z].add(i);
            }
            for(int k=0;k<n;k++)if(i!=k){
                for(int j=0;j<4;j++)if(words[i][j]==words[k][j]){comp[i].add(k);break;}
            }
        }
    }
    bool feasible(const B&p,unsigned need2,unsigned need1,int left){
        for(unsigned ax:axes)if(2*__builtin_popcount(need2&ax)+__builtin_popcount(need1&ax)>left)return false;
        for(unsigned x=need2;x;x&=x-1){int l=__builtin_ctz(x);if((p&labels[l]).count()<2)return false;}
        for(unsigned x=need1;x;x&=x-1){int l=__builtin_ctz(x);if(!(p&labels[l]).any())return false;}
        return true;
    }
    void dfs(B s,B p,unsigned need2,unsigned need1,int sz){
        ++visits;
        if(!need2&&!need1)cells.push_back(s);
        if(sz==cap||!feasible(p,need2,need1,cap-sz))return;
        while(p.any()){
            // Every later branch is impossible if the remaining suffix
            // cannot meet the current deficits.
            if(!feasible(p,need2,need1,cap-sz))break;
            int v=p.first();p.del(v);B t=s;t.add(v);unsigned m=marks[v];
            dfs(t,p&comp[v],need2&~m,(need1&~m)|(need2&m),sz+1);
        }
    }
    int run(){
        B p;for(int i=0;i<n;i++)p.add(i);
        dfs(B{},p,all,0,0);
        fprintf(stderr,"enumeration visits %llu faces %zu\n",(unsigned long long)visits,cells.size());fflush(stderr);
        sort(cells.begin(),cells.end());
        for(size_t i=1;i<cells.size();i++)if(cells[i]==cells[i-1]){fprintf(stderr,"duplicate!\n");return 2;}
        size_t initial=cells.size();
        for(int x=0;x<n;x++){
            int v=rank[x];size_t N=cells.size();vector<unsigned char> gone(N);
            size_t i=0,j=0;
            // Within each list the projection that erases pivot v is
            // order preserving. Merge the two projected lists exactly.
            while(true){
                while(i<N&&cells[i].has(v))++i;
                while(j<N&&!cells[j].has(v))++j;
                if(i==N||j==N)break;
                B b=cells[j];b.del(v);
                if(cells[i]==b){gone[i]=gone[j]=1;++i;++j;}
                else if(cells[i]<b)++i;else ++j;
            }
            size_t k=0;for(size_t z=0;z<N;z++)if(!gone[z])cells[k++]=cells[z];
            cells.resize(k);
            if(x%16==0){fprintf(stderr,"pivot %d remaining %zu\n",x,k);fflush(stderr);}
        }
        int minimum=1000;for(const B&b:cells)minimum=min(minimum,b.count());
        printf("initial %zu critical %zu min %d visits %llu\n",initial,cells.size(),minimum,(unsigned long long)visits);fflush(stdout);
        return minimum<cap?1:0;
    }
};
int main(int argc,char**argv){if(argc!=5)return 2;array<int,4>q;int n=1;for(int i=0;i<4;i++){q[i]=atoi(argv[i+1]);if(q[i]<2||q[i]>4)return 2;n*=q[i];}sort(q.begin(),q.end(),greater<int>());if(n<=64)return Solver<1>(q).run();if(n<=128)return Solver<2>(q).run();if(n<=192)return Solver<3>(q).run();return Solver<4>(q).run();}
