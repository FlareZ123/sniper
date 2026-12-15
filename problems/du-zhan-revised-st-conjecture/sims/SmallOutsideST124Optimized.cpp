// Exact bounded-|T| exclusion for Du--Zhan revised ST, Conjecture 4.
// g++ -O3 -std=c++17 SmallOutsideST124.cpp -o st124; ./st124 8
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U64=uint64_t;
using U128=__uint128_t;
static int pop(U128 a) {
    return __builtin_popcountll(U64(a))+__builtin_popcountll(U64(a>>64));
}
static int low(U128 a) {
    assert(a); return U64(a)?__builtin_ctzll(U64(a)):64+__builtin_ctzll(U64(a>>64));
}
static int high(U128 a) {
    assert(a); return (a>>64)?127-__builtin_clzll(U64(a>>64)):63-__builtin_clzll(U64(a));
}
struct Search {
    int lim,m=0,t=0,shard=0,shards=1;
    U64 roots=0;
    vector<int> w{0};
    U128 adj[128]{},N[11]{};
    U64 nodes=0,words=0,basePrunes=0,supplements=0,terminal=0,pathCalls=0,pathNodes=0,pairPrunes=0;
    explicit Search(int n,int s=0,int ns=1):lim(n),shard(s),shards(ns){}
    U128 reach(U128 q,U128 allowed) {
        U128 seen=q;
        while(q){int u=low(q);q&=q-1;U128 a=adj[u]&allowed&~seen;seen|=a;q|=a;}
        return seen;
    }
    bool pathDFS(int u,U128 used,int count,int target,int threshold) {
        ++pathNodes;
        if(u==target)return count>threshold;
        U128 allowed=~used,r=reach(U128(1)<<u,allowed);
        if(!(r&(U128(1)<<target))||count+pop(r)-1<=threshold)return false;
        U128 opts=adj[u]&allowed;
        while(opts){int v=high(opts);opts^=U128(1)<<v;
            if(pathDFS(v,used|(U128(1)<<v),count+1,target,threshold))return true;}
        return false;
    }
    bool augment(){++pathCalls;return pathDFS(0,1,1,m-1,m);}
    bool prefixAugment(){int a=w.back();if(pop(N[a])==1)return false;++pathCalls;return pathDFS(0,1|(U128(1)<<(m-1)),1,m+a,m-1);}
    // No repeated ordered adjacent label pair, nor adjacent/skip intersection.
    bool pairOK() {
        U128 e=0,s=0;
        for(int i=0;i<m;i++)for(int j=0;j<t;j++)if(N[j]>>i&1)
            for(int k=0;k<t;k++)if(j!=k){U128 b=U128(1)<<(j*t+k);
                if(i+1<m&&(N[k]>>(i+1)&1)){if(e&b)return false;e|=b;}
                if(i+2<m&&(N[k]>>(i+2)&1))s|=b;}
        return !(e&s);
    }
    void add(int a,int i){N[a]|=U128(1)<<i;adj[i]|=U128(1)<<(m+a);adj[m+a]|=U128(1)<<i;}
    void rem(int a,int i){N[a]^=U128(1)<<i;adj[i]^=U128(1)<<(m+a);adj[m+a]^=U128(1)<<i;}
    // Enumerate all viable local completions against the selected word graph.
    // If a label has none, no global completion is possible.
    struct Choice { int a; vector<U128> opts; };
    void genOptions(int a,int start,U128 extra,vector<U128>& out) {
        if(pop(N[a])>=3){out.push_back(extra);return;}
        for(int i=start;i<m;i++){
            if(w[i]>=a)continue;
            U128 bit=U128(1)<<i;if(N[a]&(bit|(bit<<1)|(bit>>1)))continue;
            add(a,i);++supplements;
            if(!pairOK())++pairPrunes;
            else if(!augment())genOptions(a,i+1,extra|bit,out);
            rem(a,i);
        }
    }
    bool combine(const vector<Choice>& cs,int k) {
        if(k==int(cs.size())){++terminal;cerr<<"SURVIVING COUNTEREXAMPLE m="<<m<<" t="<<t<<" w=";
            for(int x:w){cerr<<x<<',';}
            cerr<<" neighborhoods:";for(int j=0;j<t;j++){cerr<<" [";for(int i=0;i<m;i++)if(N[j]>>i&1)cerr<<i<<',';cerr<<']';}cerr<<'\n';return true;}
        int a=cs[k].a;
        for(U128 opt:cs[k].opts){for(U128 b=opt;b;b&=b-1)add(a,low(b));
            if(!pairOK())++pairPrunes;
            else if(!augment()&&combine(cs,k+1))return true;
            for(U128 b=opt;b;b&=b-1)rem(a,low(b));
        }
        return false;
    }
    bool fill(int,int) {
        vector<Choice> cs;
        // singleton labels are usually most constrained.
        for(int deg=1;deg<=2;deg++)for(int a=0;a<t;a++)if(pop(N[a])==deg){
            Choice c{a,{}};genOptions(a,0,0,c.opts);if(c.opts.empty())return false;cs.push_back(move(c));
        }
        sort(cs.begin(),cs.end(),[](const Choice& a,const Choice& b){return a.opts.size()<b.opts.size();});
        return combine(cs,0);
    }
    void build(int used) {
        m=int(w.size());t=used;assert(m+t<=128);
        fill_n(adj,128,U128(0));fill_n(N,11,U128(0));
        for(int i=0;i<m;i++){if(i)adj[i]|=U128(1)<<(i-1);if(i+1<m)adj[i]|=U128(1)<<(i+1);add(w[i],i);}
    }
    // Canonical restricted-growth words. Every augmentation of a prefix
    // extends to an augmentation of the whole path by its untouched suffix.
    bool wordsDFS(int used,U128 edges,U128 skip) {
        int n=int(w.size());
        if(n==7 && (roots++%shards)!=U64(shard))return false;
        ++nodes;
        if(n>=3){build(used);if(prefixAugment()){++basePrunes;return false;}
            if(n>=5&&used==lim){++words;if(fill(0,0))return true;}}
        for(int c=0;c<min(lim,used+1);c++){
            int b=w.back();if(c==b)continue;
            U128 e=U128(1)<<(b*lim+c);if((edges|skip)&e)continue;
            U128 s=0;if(n>=2&&w[n-2]!=c){s=U128(1)<<(w[n-2]*lim+c);if(edges&s)continue;}
            w.push_back(c);if(wordsDFS(max(used,c+1),edges|e,skip|s))return true;w.pop_back();
        }
        return false;
    }
    int run(){bool found=wordsDFS(1,0,0);cout<<"t="<<lim<<" found="<<found<<" nodes="<<nodes<<" words="<<words<<" basePrunes="<<basePrunes<<" supplements="<<supplements<<" pairPrunes="<<pairPrunes<<" terminal="<<terminal<<" pathCalls="<<pathCalls<<" pathNodes="<<pathNodes<<'\n';return found?1:0;}
};
int main(int argc,char**argv){if(argc!=2&&argc!=4)return 2;int n=atoi(argv[1]);if(n<1||n>11)return 2;int s=argc==4?atoi(argv[2]):0,ns=argc==4?atoi(argv[3]):1;if(ns<1||s<0||s>=ns|| (ns>1&&n<7))return 2;return Search(n,s,ns).run();}
