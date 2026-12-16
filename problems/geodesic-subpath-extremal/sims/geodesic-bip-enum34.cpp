// Exact bipartite geodesic maximization by doubly lex-ordered matrices.
// Every bipartite graph has such a matrix: choose the lexicographically
// smallest row-major bit string over independent row/column permutations.
// Rows and columns must then be lexicographically nondecreasing.
// This is a covering enumeration, not an isomorph-free enumeration.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
using I=uint64_t;
struct Solver {
    int a,b,n,best;
    U full, allrows;
    array<U,16> rows{},adj{};
    I tested=0,connected=0;
    set<vector<U>> maxclasses;
    Solver(int a_,int b_):a(a_),b(b_),n(a+b),best(-1),
        full((U(1)<<n)-1),allrows((U(1)<<b)-1){}
    bool score(int& s) {
        for(int i=0;i<n;++i)adj[i]=0;
        for(int i=0;i<a;++i) {
            U r=rows[i];adj[i]=r<<a;
            while(r){int j=countr_zero(r);r&=r-1;adj[a+j]|=U(1)<<i;}
        }
        // Directed sum counts each nontrivial geodesic twice.
        int sum=0;
        for(int root=0;root<n;++root){
            array<int,16> cnt{};
            cnt[root]=1;
            U seen=U(1)<<root, layer=seen;
            while(layer){
                U next=0,p=layer;
                while(p){int v=countr_zero(p);p&=p-1;next|=adj[v];}
                next&=~seen;
                if(!next)break;
                p=next;
                while(p){
                    int v=countr_zero(p);p&=p-1;
                    U parents=adj[v]&layer;
                    int c=0;
                    while(parents){int w=countr_zero(parents);parents&=parents-1;c+=cnt[w];}
                    cnt[v]=c;sum+=c;
                }
                seen|=next;layer=next;
            }
            if(seen!=full)return false;
        }
        if(sum%2)abort();
        s=n+sum/2;return true;
    }
    // Canonical key under independent row and column permutations:
    // enumerate every row permutation; lex sort column vectors for it.
    vector<U> canonical() const {
        vector<int> p(a);iota(p.begin(),p.end(),0);
        vector<U> ans;bool first=true;
        do {
            vector<U> cols(b);
            for(int j=0;j<b;++j){
                U c=0;
                for(int i=0;i<a;++i)c=(c<<1)|((rows[p[i]]>>j)&1);
                cols[j]=c;
            }
            sort(cols.begin(),cols.end());
            vector<U> rr(a,0);
            for(int i=0;i<a;++i)
                for(int j=0;j<b;++j)
                    rr[i]=(rr[i]<<1)|((cols[j]>>(a-1-i))&1);
            if(first||rr<ans){ans=rr;first=false;}
        }while(next_permutation(p.begin(),p.end()));
        // For equal sides, global bipartition exchange is also allowed.
        return ans;
    }
    void visit(){
        ++tested;int s;
        if(!score(s))return;
        ++connected;
        if(s<best)return;
        if(s>best){best=s;maxclasses.clear();}
        vector<U> key=canonical();
        if(a==b){
            auto original=rows;
            for(int j=0;j<b;++j){U mask=0;for(int i=0;i<a;++i)mask|=((original[i]>>j)&1)<<i;rows[j]=mask;}
            auto alt=canonical();rows=original;if(alt<key)key=alt;
        }
        maxclasses.insert(key);
    }
    // Columns having the same already assigned signature are contiguous
    // blocks in high-to-low bit order. Next row has a suffix of ones in
    // each block. This exactly enforces nondecreasing column signatures.
    void dfs(int depth,U minrow,U used,const vector<pair<int,int>>& blocks){
        if(depth==a){if(used==allrows)visit();return;}
        if(blocks.size()==size_t(b)){
            // All columns distinguished: any nondecreasing row is legal.
            for(U mask=max(U(1),minrow);mask<=allrows;++mask){
                if(depth==a-1&&(used|mask)!=allrows)continue;
                rows[depth]=mask;dfs(depth+1,mask,used|mask,blocks);
            }
            return;
        }
        vector<pair<int,int>> newblocks;
        newblocks.reserve(b);
        gen(depth,minrow,used,blocks,0,0,newblocks);
    }
    void gen(int depth,U minrow,U used,const vector<pair<int,int>>& blocks,
             size_t j,U mask,vector<pair<int,int>>& nb){
        if(j==blocks.size()){
            if(!mask||mask<minrow)return;
            if(depth==a-1&&(used|mask)!=allrows)return;
            rows[depth]=mask;dfs(depth+1,mask,used|mask,nb);return;
        }
        auto [lo,len]=blocks[j];
        size_t old=nb.size();
        for(int ones=0;ones<=len;++ones){
            // high-to-low order: zeros then ones at low end.
            if(len>ones)nb.emplace_back(lo+ones,len-ones);
            if(ones)nb.emplace_back(lo,ones);
            U part=((U(1)<<ones)-1)<<lo;
            gen(depth,minrow,used,blocks,j+1,mask|part,nb);
            nb.resize(old);
        }
    }
    void run(){
        dfs(0,1,0,{{0,b}});
        cout<<"n "<<n<<" a "<<a<<" b "<<b<<" tested "<<tested
            <<" connected "<<connected<<" best "<<best<<" classes "<<maxclasses.size()<<"\n";
        for(auto& rr:maxclasses){cout<<"key";for(auto x:rr)cout<<" "<<x;cout<<"\n";}
        cout.flush();
    }
};
int main(int argc,char** argv){
    int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):lo;
    for(int n=lo;n<=hi;++n)for(int a=1;a<=n/2;++a){Solver(a,n-a).run();}
}
